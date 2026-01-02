// Developed By Muhammad Waleed.. Senior Android and Flutter developer..
// waleedkalyar48@gmail.com/

import 'dart:convert' as convert;
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../consts/consts.dart';
import '../responses/base/base_response.dart';
import 'sealed/network_result.dart';

mixin BaseRequestHandler {
  Stream<NetworkResult<T>> handleApi<T extends Object>({
    required String endPoint,
    required Future<http.Response> Function(
      Uri uri, {
      Map<String, String>? headers,
    })
    methodFunction,
    Map<String, dynamic> formData = const {},
  }) async* {
    //debugPrint("handle api called");
    yield const NetworkLoading();
    try {
      var url = Uri.https(baseUrl, endPoint, formData);
      final response = await methodFunction(url, headers: {});

      var jsonResponse =
          convert.jsonDecode(response.body) as Map<String, dynamic>;
      // print(jsonResponse);
      BaseResponse res = BaseResponse.fromJson(jsonResponse);
      if (response.statusCode == 200) {
        //httptatus.fromCode(response.statusCode).isSuccessfulhttptatusCode
        res.data ??= null;
        yield NetworkSuccess(data: res);
      } else {
        yield NetworkError(
          message:
              res.error?.isNotEmpty == true
                  ? (res.error?.values.first as List<dynamic>).first
                  : res.message ?? "unknown error",
        );
      }
    } on HttpException catch (e) {
      print("Base error -> $e");
      yield NetworkError(message: e.message);
    } on Exception catch (e) {
      print("Base error -> $e");
      yield NetworkError(message: e.toString());
    } catch (e) {
      print("Base error -> $e");
      yield const NetworkError(
        message: "Unknown issue found when requesting data",
      ); //
    }
  }

  Future<NetworkResult<T>> handleApiFuture<T extends Object>({
    required String endPoint,
    String? countryId,
    required Future<http.Response> Function(
      Uri uri, {
      Map<String, String>? headers,
    })
    methodFunction,
    String? authorizationToken,
    Map<String, dynamic> formData = const {},
  }) async {
    // debugPrint("handle api called -> $authorizationToken");
    try {
      var url = Uri.https(baseUrl, endPoint, formData);
      final response = await methodFunction(
        url,
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $authorizationToken',
        },
      );
      // log("HTTP Request resp -> ${response.body}");

      var jsonResponse =
          convert.jsonDecode(response.body) as Map<String, dynamic>;
      // print("Response code -> ${response.statusCode}");
      BaseResponse res = BaseResponse.fromJson(jsonResponse);
      // print("res -> ${res.data}");
      if (response.statusCode == 200 && res.status == true) {
        //httptatus.fromCode(response.statusCode).isSuccessfulhttptatusCode
        res.data ??= res.message;
        return NetworkSuccess(data: res.data);
      } else {
        return NetworkError(
          message:
              res.error?.isNotEmpty == true
                  ? (res.error?.values.first as List<dynamic>).first
                  : res.message ?? "unknown error",
        );
      }
    } on HttpException catch (e) {
      debugPrint("HttpException error -> $e");
      return NetworkError(message: e.message);
    } on Exception catch (e) {
      debugPrint("Exception error -> $e");
      return NetworkError(message: e.toString());
    } catch (e) {
      debugPrint("HTTP Request error -> $e");
      return const NetworkError(
        message: "Unknown issue found when requesting data",
      ); //
    }
  }

  Future<NetworkResult<T>> handleApiFutureWithBase<T extends Object>({
    required String endPoint,
    required Future<http.Response> Function(
      Uri uri, {
      Map<String, String>? headers,
    })
    methodFunction,
    String? authorizationToken,
    Map<String, dynamic> formData = const {},
  }) async {
    // debugPrint("request body -> ${formData}");
    //debugPrint("token is  -> ${authorizationToken}");
    try {
      var url =
          methodFunction == http.post
              ? Uri.https(baseUrl, endPoint)
              : Uri.https(baseUrl, endPoint, formData);

      final response =
          methodFunction == http.post
              ? await http.post(
                url,
                body: formData,
                encoding: convert.utf8,
                headers: {
                  HttpHeaders.authorizationHeader: 'Bearer $authorizationToken',
                  "Accept": "'application/json",
                },
              )
              : await methodFunction(
                url,
                headers: {
                  HttpHeaders.authorizationHeader: 'Bearer $authorizationToken',
                },
              );

      //debugPrint(authorizationToken);
      //debugPrint("HTTP Request resp -> ${response.body}");

      var jsonResponse =
          convert.jsonDecode(response.body) as Map<String, dynamic>;
      //  print(jsonResponse);
      //print("Response code -> ${response.statusCode}");
      BaseResponse res = BaseResponse.fromJson(jsonResponse);
      // print("res -> ${res.data}");
      if (response.statusCode == 200) {
        //httptatus.fromCode(response.statusCode).isSuccessfulhttptatusCode
        // res.data ??= res.message;
        return NetworkSuccess(data: res);
      } else {
        return NetworkError(
          message:
              res.error?.isNotEmpty == true
                  ? (res.error?.values.first as List<dynamic>).first
                  : res.message ?? "unknown error",
        );
      }
    } on HttpException catch (e) {
      debugPrint("HttpException error -> $e");
      return NetworkError(message: e.message);
    } on Exception catch (e) {
      debugPrint("Exception error -> $e");
      return NetworkError(message: e.toString());
    } catch (e) {
      debugPrint("HTTP Request error -> $e");
      return const NetworkError(
        message: "Unknown issue found when requesting data",
      ); //
    }
  }

  Future<NetworkResult<T>> handleApiFutureMultipart<T extends Object>({
    required String endPoint,
    String? authorizationToken,
    String? method,
    Map<String, dynamic> formData = const {},
    required Map<String, File> files,
  }) async {
    try {
      // Prepare multipart request
      var url = Uri.https(baseUrl, endPoint, formData);
      var request = http.MultipartRequest(method ?? 'POST', url);
      request.headers[HttpHeaders.authorizationHeader] = 'Bearer $authorizationToken';

      // debugPrint("FormData -> ${formData}");
      // debugPrint("files -> ${files}");
      // debugPrint("headers -> ${request.headers}");

      // Add each file to the request
      files.forEach((name, file) async {
        if (file.path.contains("/storage/web/uploads") == false) {
          request.files.add(await http.MultipartFile.fromPath(name, file.path));
        }
      });

      formData.forEach((key, value) {
        if (value != null) {
          request.fields[key] = value.toString();
        }
      });

      // Send the multipart request
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      debugPrint(response.body);
      var jsonResponse =
          convert.jsonDecode(response.body) as Map<String, dynamic>;
      // debugPrint("Response code -> ${response.statusCode}");
      BaseResponse res = BaseResponse.fromJson(jsonResponse);
      // debugPrint("res -> ${res.data}");
      if (response.statusCode == 200) {
        //httptatus.fromCode(response.statusCode).isSuccessfulhttptatusCode
        res.data ??= res.message;
        return NetworkSuccess(data: res.data);
      } else {
        return NetworkError(
          message:
              res.error?.isNotEmpty == true
                  ? (res.error?.values.first as List<dynamic>).first
                  : res.message ?? "unknown error",
        );
      }
    } on HttpException catch (e) {
      debugPrint("HttpException error -> $e");
      return NetworkError(message: e.message);
    } on Exception catch (e) {
      debugPrint("Exception error -> $e");
      return NetworkError(message: e.toString());
    } catch (e) {
      debugPrint("HTTP Request error -> $e");
      return const NetworkError(
        message: "Unknown issue found when requesting data",
      ); //
    }
  }

  Future<NetworkResult<T>> handleApiFutureMultipartWithBase<T extends Object>({
    required String endPoint,
    String? authorizationToken,
    String? method,
    Map<String, dynamic> formData = const {},
    required Map<String, File> files,
  }) async {
    try {
      // Prepare multipart request
      var url = Uri.https(baseUrl, endPoint, formData);
      var request = http.MultipartRequest(method ?? 'POST', url);
      request.headers[HttpHeaders.authorizationHeader] =
          'Bearer $authorizationToken';

      // debugPrint("FormData -> ${formData}");
      // debugPrint("files -> ${files}");

      // Add each file to the request
      files.forEach((name, file) async {
        request.files.add(await http.MultipartFile.fromPath(name, file.path));
      });

      formData.forEach((key, value) {
        if (value != null) {
          request.fields[key] = value.toString();
        }
      });

      // Send the multipart request
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      //  debugPrint(response.body);
      var jsonResponse =
          convert.jsonDecode(response.body) as Map<String, dynamic>;
      // debugPrint("Response code -> ${response.statusCode}");
      BaseResponse res = BaseResponse.fromJson(jsonResponse);
      // debugPrint("res -> ${res.data}");
      if (response.statusCode == 200) {
        //httptatus.fromCode(response.statusCode).isSuccessfulhttptatusCode
        res.data ??= res.message;
        return NetworkSuccess(data: res);
      } else {
        return NetworkError(
          message:
              res.error?.isNotEmpty == true
                  ? (res.error?.values.first as List<dynamic>).first
                  : res.message ?? "unknown error",
        );
      }
    } on HttpException catch (e) {
      debugPrint("HttpException error -> $e");
      return NetworkError(message: e.message);
    } on Exception catch (e) {
      debugPrint("Exception error -> $e");
      return NetworkError(message: e.toString());
    } catch (e) {
      debugPrint("HTTP Request error -> $e");
      return const NetworkError(
        message: "Unknown issue found when requesting data",
      ); //
    }
  }


  Future<NetworkResult<T>> handleApiFutureMultipartArrayFilesWithBase<T extends Object>({
    required String endPoint,
    String? authorizationToken,
    String? method,
    Map<String, dynamic> formData = const {},
    required Map<String, List<File>> files, // 👈 CHANGE HERE
  }) async {
    try {
      final url = Uri.https(baseUrl, endPoint);
      final request = http.MultipartRequest(method ?? 'POST', url);

      if (authorizationToken != null) {
        request.headers[HttpHeaders.authorizationHeader] =
        'Bearer $authorizationToken';
      }

      // Add form fields
      formData.forEach((key, value) {
        if (value != null) {
          request.fields[key] = value.toString();
        }
      });

      print(formData);

      // ✅ Add multiple files per key
      for (final entry in files.entries) {
        final fieldName = entry.key; // e.g. attachments[]
        final fileList = entry.value;

        for (final file in fileList) {
          request.files.add(
            await http.MultipartFile.fromPath(
              fieldName,
              file.path,
            ),
          );
        }
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      final jsonResponse =
      convert.jsonDecode(response.body) as Map<String, dynamic>;

      final res = BaseResponse.fromJson(jsonResponse);

      if (response.statusCode == 200) {
        res.data ??= res.message;
        return NetworkSuccess(data: res);
      } else {
        return NetworkError(
          message: res.error?.isNotEmpty == true
              ? (res.error?.values.first as List).first.toString()
              : res.message ?? "Unknown error",
        );
      }
    } catch (e) {
      debugPrint("Multipart error -> $e");
      return NetworkError(message: e.toString());
    }
  }

}
