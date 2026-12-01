import 'package:curl_dio_logger_interceptor/curl_dio_logger_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:test/test.dart';

void main() {
  late List<String> logs;
  late CurlDioLoggerInterceptor interceptor;

  setUp(() {
    logs = [];
    interceptor = CurlDioLoggerInterceptor(
      needResponseHeader: true,
      logPrint: (Object object) => logs.add(object.toString()),
    );
  });

  test('builds a curl command with method, URL, headers and query', () {
    interceptor.printCurlCommand(RequestOptions(
      path: 'https://httpbin.org/get',
      method: 'GET',
      queryParameters: {'foo': 'bar'},
      headers: {'key1': 'value1'},
    ));

    expect(logs, hasLength(1));
    final curl = logs.single;
    expect(curl, startsWith('curl -X GET'));
    expect(curl, contains('"https://httpbin.org/get?foo=bar"'));
    expect(curl, contains(' -i'));
    expect(curl, contains('--header "key1: value1"'));
  });

  test('serializes map bodies as JSON and keeps extra parameters', () {
    final interceptor = CurlDioLoggerInterceptor(
      extraParams: ['--insecure', '-L'],
      logPrint: (Object object) => logs.add(object.toString()),
    );

    interceptor.printCurlCommand(RequestOptions(
      path: 'https://httpbin.org/post',
      method: 'POST',
      data: {'name': 'watson'},
    ));

    expect(logs.single, contains("--data '{\"name\":\"watson\"}'"));
    expect(logs.single, contains('--insecure -L'));
  });

  test('drops parameters longer than ignoreLongParamLength', () {
    final interceptor = CurlDioLoggerInterceptor(
      ignoreLongParamLength: 5,
      logPrint: (Object object) => logs.add(object.toString()),
    );

    interceptor.printCurlCommand(RequestOptions(
      path: 'https://httpbin.org/get',
      method: 'GET',
      headers: {'short': 'ok', 'too-long': 'value'},
    ));

    expect(logs.single, contains('--header "short: ok"'));
    expect(logs.single, isNot(contains('too-long')));
  });
}
