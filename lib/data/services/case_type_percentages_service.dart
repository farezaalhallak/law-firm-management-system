import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../constant.dart';
import '../models/case_type_percentages_model.dart';

/// Service class to handle fetching case type percentages from the backend.
class CaseTypeService {
  /// Default headers used for API requests
  final Map<String, String> baseHeaders = {
    'Accept': 'application/json',
    'Authorization': 'Bearer $myToken',
  };

  /// Fetch case type percentages from the server
  Future<List<CaseTypePercentage>> fetchCaseTypePercentages() async {
    try {
      var url = Uri.parse('${myUrl}issues/case-type-percentages');
      http.Response response;

      if (kIsWeb) {
        var request = http.Request('GET', url);
        request.headers.addAll(baseHeaders);

        var streamedResponse = await request.send();
        response = await http.Response.fromStream(streamedResponse);
      } else {
        var request = http.MultipartRequest('GET', url);
        request.headers.addAll(baseHeaders);

        var streamedResponse = await request.send();
        response = await http.Response.fromStream(streamedResponse);
      }

      var jsonResponse = json.decode(response.body);
      print("API Response: $jsonResponse");

      if (response.statusCode == 200 && jsonResponse['status'] == 'success') {
        List data = jsonResponse['data'];

        return data
            .map((item) => CaseTypePercentage.fromJson(item))
            .toList();
      } else {
        print("Failed to load case type percentages");
        return [];
      }
    } catch (e) {
      print('Error in fetchCaseTypePercentages: $e');
      return [];
    }
  }
}
