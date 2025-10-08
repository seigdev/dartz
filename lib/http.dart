import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

const baseUrl = "https://api.restful-api.dev/";

class HTTP {
  static Future<http.Response> get(String endpoint) async {
    String url = "$baseUrl/$endpoint";
    final response = await http.get(
      Uri.parse(url),
      headers: {},
    );
    return response;
  }
}

class DashboardService {
  static Future<Either<AppException, DataModel>> getData() async {
    // await Future.delayed(const Duration(seconds: 3));
    // final isSuccess = Random().nextBool();
    // if (isSuccess) {
    //   return const Right("this is the data");
    // }
    // return Left(AppException());
    final r = await HTTP.get("objects/7");

    if (r.statusCode == 200) {
      final body = jsonDecode(r.body);
      final data = DataModel.fromJson(body);
      return Right(data);
      // return const Right("this is the data");
    }
    return Left(AppException());
  }

  static Future<Response?> tryError() async {
    try {
      final r = await HTTP.get("FSEDS");
      print("${r.body} this is body");
      print("CALLED O");
      return r;
    } catch (error) {
      print("$error this is error here");
      return null;
    }
  }
}

// PROVIDER

class AppException {
  String message = "An error occured";
}

final getDataProvider =
    FutureProvider<Either<AppException, DataModel>>((ref) async {
  return await DashboardService.getData();
});

class DataModel {
  String id;
  String name;

  DataModel({
    required this.id,
    required this.name,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) {
    return DataModel(
      id: json["id"],
      name: json["name"],
    );
  }
}
