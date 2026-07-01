import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:tailorshop/respository/api/api_client.dart';
import 'package:tailorshop/respository/models/get_all_product_list_model.dart';

class GetAllProductListApi {
  ApiClient apiClient = ApiClient();

  Future<GetAllProductsListModel> postuserdata() async {
    var body = {};
    String trendingpath = 'products';

    Response response = await apiClient.invokeAPI(trendingpath, 'GET', body);

    if (kDebugMode) {
      print("Response: ${response.body}");
    }

    return GetAllProductsListModel.fromJson(jsonDecode(response.body));
  }
}
