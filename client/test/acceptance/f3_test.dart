import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:reto/src/core/http_client.dart';
import 'package:reto/src/data/orders_api_client.dart';
import 'package:reto/src/domain/create_order_request.dart';
import 'package:reto/src/domain/order.dart';

class CapturedRequest {
  CapturedRequest({
    required this.method,
    required this.target,
    required this.queryParameters,
    required this.headers,
    required this.body,
  });

  final String method;
  final Object target;
  final Map<String, String>? queryParameters;
  final Map<String, String>? headers;
  final Object? body;
}

typedef RequestHandler = Future<http.Response> Function(
  CapturedRequest request,
);

/// Doble del HttpClient inyectado: las pruebas no abren conexiones de red.
class FakeHttpClient implements HttpClient {
  FakeHttpClient(this._handler);

  final RequestHandler _handler;
  final List<CapturedRequest> requests = <CapturedRequest>[];

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #get) {
      return _dispatch('GET', invocation);
    }
    if (invocation.memberName == #post) {
      return _dispatch('POST', invocation);
    }

    throw UnsupportedError(
      'Operación no soportada por el doble: ${invocation.memberName}.',
    );
  }

  Future<http.Response> _dispatch(
    String method,
    Invocation invocation,
  ) {
    final namedArguments = invocation.namedArguments;
    final request = CapturedRequest(
      method: method,
      target: invocation.positionalArguments.first as Object,
      queryParameters: namedArguments[#queryParameters]
          as Map<String, String>?,
      headers:
          namedArguments[#headers] as Map<String, String>?,
      body: namedArguments[#body],
    );

    requests.add(request);
    return _handler(request);
  }
}

void main() {
  group('OrdersApiClient', () {
    test('maps successful order lookup', () async {
      final fakeHttpClient = FakeHttpClient((request) async {
        return http.Response(_orderPayload(), 200);
      });
      final client = OrdersApiClient(fakeHttpClient);

      final order = await client.getOrder('o-1');
      final captured = fakeHttpClient.requests.single;

      expect(captured.method, 'GET');
      expect(captured.target, '/orders/o-1');
      expect(order.id, 'o-1');
      expect(order.customerId, 'c-1');
      expect(order.status, 'pending');
      expect(order.items.single.productId, 'p-1');
      expect(order.items.single.quantity, 2);
      expect(order.items.single.unitPrice, 12.75);
      expect(order.total, 25.5);
      expect(order.createdAt, '2025-03-10T14:30:00Z');
    });

    test('sends order creation to API', () async {
      final fakeHttpClient = FakeHttpClient((request) async {
        return http.Response(
          _orderPayload(
            id: 'o-9',
            customerId: 'c-9',
            status: 'received',
          ),
          201,
        );
      });
      final client = OrdersApiClient(fakeHttpClient);
      final orderRequest = _validOrderRequest();

      final order = await client.createOrder(orderRequest);
      final captured = fakeHttpClient.requests.single;

      expect(captured.method, 'POST');
      expect(captured.target, '/orders');
      expect(captured.body, orderRequest.toJson());
      expect(order.id, 'o-9');
      expect(order.customerId, 'c-9');
      expect(order.status, 'received');
      expect(order.total, 25.5);
    });

    test('maps missing order response', () async {
      const rawBody = '{"message":"detalle interno del servidor"}';
      final fakeHttpClient = FakeHttpClient((request) async {
        return http.Response(rawBody, 404);
      });
      final client = OrdersApiClient(fakeHttpClient);

      await expectLater(
        client.getOrder('missing'),
        throwsA(
          isA<OrderNotFound>()
              .having(
                (error) => error.statusCode,
                'statusCode',
                404,
              )
              .having(
                (error) => error.toString(),
                'descripción sin respuesta HTTP cruda',
                isNot(contains('detalle interno del servidor')),
              ),
        ),
      );
    });

    test('maps API timeout', () async {
      final timeout = TimeoutException('Tiempo de espera agotado');

      Future<http.Response> timeoutHandler(
        CapturedRequest request,
      ) {
        return Future<http.Response>.error(timeout);
      }

      final readClient = OrdersApiClient(
        FakeHttpClient(timeoutHandler),
      );
      final writeClient = OrdersApiClient(
        FakeHttpClient(timeoutHandler),
      );

      await expectLater(
        readClient.getOrder('o-1'),
        throwsA(
          isA<OrdersUnavailable>().having(
            (error) => error.cause,
            'causa original',
            same(timeout),
          ),
        ),
      );
      await expectLater(
        writeClient.createOrder(_validOrderRequest()),
        throwsA(
          isA<OrdersUnavailable>().having(
            (error) => error.cause,
            'causa original',
            same(timeout),
          ),
        ),
      );
    });

    test('rejects malformed order payload', () async {
      final malformedPayload = jsonEncode(<String, dynamic>{
        'id': 'o-1',
        'customerId': 'c-1',
      });
      final fakeHttpClient = FakeHttpClient((request) async {
        return http.Response(malformedPayload, 200);
      });
      final client = OrdersApiClient(fakeHttpClient);

      await expectLater(
        client.getOrder('o-1'),
        throwsA(
          isA<OrdersResponseInvalid>().having(
            (error) => error.cause,
            'causa de parseo',
            isA<FormatException>(),
          ),
        ),
      );
    });
  });
}

CreateOrderRequest _validOrderRequest() {
  return CreateOrderRequest(
    customerId: 'c-9',
    items: const <OrderItem>[
      OrderItem(
        productId: 'p-2',
        quantity: 2,
        unitPrice: 12.5,
      ),
    ],
  );
}

String _orderPayload({
  String id = 'o-1',
  String customerId = 'c-1',
  String status = 'pending',
}) {
  return jsonEncode(<String, dynamic>{
    'id': id,
    'customerId': customerId,
    'status': status,
    'items': <Map<String, dynamic>>[
      <String, dynamic>{
        'productId': 'p-1',
        'quantity': 2,
        'unitPrice': 12.75,
      },
    ],
    'total': 25.5,
    'createdAt': '2025-03-10T14:30:00Z',
  });
}