import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:news_app/core/enum/status_key.dart';
import 'package:news_app/core/network/api_constants.dart';
import 'package:news_app/core/network/end_points.dart';
import 'package:news_app/models/source_data_model.dart';

abstract class ApiRequests {
  static Future<List<SourceDetailsModel>> getSources(String category) async {
    try {
      Map<String, dynamic> queryParameters = {
        "apiKey": ApiConstants.apiKey,
        "category": category,
      };
      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.getSources, queryParameters),
      );

      var data = jsonDecode(response.body);
      SourcesDataModel sourcesDataModel;

      if (response.statusCode == 200 && data["status"] == StatusKeys.ok) {
        sourcesDataModel = SourcesDataModel.fromJson(data);
        log(sourcesDataModel.sources.length);
        return sourcesDataModel.sources;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  static getArticles(String sourceId) async {
    try {
      Map<String, dynamic> queryParameters = {
        "apiKey": ApiConstants.apiKey,
        "source": sourceId,
      };

      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.getArticles, queryParameters),
      );


      var data = jsonDecode(response.body);
      if (response.statusCode == 200 && data["status"] == StatusKeys.ok.name) {
        log(jsonDecode(response.body));
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
