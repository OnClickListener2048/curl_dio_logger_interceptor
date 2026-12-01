# curl_dio_logger_interceptor

[![Pub](https://img.shields.io/badge/pub-v0.0.2-blue)](https://pub.dev/packages/curl_dio_logger_interceptor)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Language: English | [简体中文](README-ZH.md)

Convert Dio requests into cURL commands for easy debugging.

## Features

- Prints the cURL equivalent of every request: method, URL, headers, query parameters, and body.
- Optional response headers (`-i`), extra cURL flags, and a custom log sink.
- Skips oversized parameters so long tokens or payloads do not flood the log.
- Handles JSON, form-data, and multipart file bodies.

## Requirements

- Dart 2.18+ / Flutter 3.x
- Dio 5.x

## Get started

### Install

Add `curl_dio_logger_interceptor` to your
[pubspec dependencies](https://pub.dev/packages/curl_dio_logger_interceptor/install).

### Super simple to use

```dart
import 'package:curl_dio_logger_interceptor/curl_dio_logger_interceptor.dart';

final dio = Dio();
dio.interceptors.add(CurlDioLoggerInterceptor(needResponseHeader: true));
```

### Then you will get something like this

```bash
curl -X GET "https://httpbin.org/get?name=watson&foo=bar" -i --header "key1: value1" --header "key2: value2" --header "key3: value3"
```

### Full parameter list

```dart
bool needResponseHeader;              // Print the server response HTTP headers.
bool printOnRequest = false;          // Print the command before the request starts.
bool ignoreLongParam = true;          // Skip parameters longer than the limit below.
int ignoreLongParamLength = 1024;
List<String>? extraParams = [];       // Extra curl flags, e.g. ['--insecure', '-L'].
void Function(Object object) logPrint; // Custom log sink.
```

## Development

```bash
dart pub get
dart analyze
dart test
```

## License

MIT — see [LICENSE](LICENSE).
