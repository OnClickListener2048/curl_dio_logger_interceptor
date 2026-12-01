# curl_dio_logger_interceptor

[![Pub](https://img.shields.io/badge/pub-v0.0.2-blue)](https://pub.dev/packages/curl_dio_logger_interceptor)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Language: [English](README.md) | 简体中文

将 Dio 请求转换成 cURL 命令，方便调试。

## 功能

- 打印每个请求对应的 cURL：请求方法、URL、请求头、查询参数和请求体。
- 可选打印响应头（`-i`）、追加自定义 cURL 参数、接入自定义日志输出。
- 自动跳过过长的参数，避免长 token 或大 payload 刷屏。
- 支持 JSON、form-data 和 multipart 文件请求体。

## 环境要求

- Dart 2.18+ / Flutter 3.x
- Dio 5.x

## 开始使用

### 安装

添加 `curl_dio_logger_interceptor` 到你的
[pubspec dependencies](https://pub.dev/packages/curl_dio_logger_interceptor/install)。

### 超级简单的使用方式

```dart
import 'package:curl_dio_logger_interceptor/curl_dio_logger_interceptor.dart';

final dio = Dio();
dio.interceptors.add(CurlDioLoggerInterceptor(needResponseHeader: true));
```

### 之后你会得到类似这个的输出

```bash
curl -X GET "https://httpbin.org/get?name=watson&foo=bar" -i --header "key1: value1" --header "key2: value2" --header "key3: value3"
```

### 完整参数

```dart
bool needResponseHeader;              // 是否打印服务器响应的 HTTP 头。
bool printOnRequest = false;          // 是否在请求开始前打印 cURL。
bool ignoreLongParam = true;          // 是否跳过超过下面长度的参数。
int ignoreLongParamLength = 1024;
List<String>? extraParams = [];       // 额外的 cURL 参数，如 ['--insecure', '-L']。
void Function(Object object) logPrint; // 自定义日志输出。
```

## 开发

```bash
dart pub get
dart analyze
dart test
```

## 许可证

MIT — 见 [LICENSE](LICENSE)。
