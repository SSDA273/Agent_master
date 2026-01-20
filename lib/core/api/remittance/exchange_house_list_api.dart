
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:unitey_agent/constant/api_const/app_api.dart';
import 'package:unitey_agent/core/interceptor/app_dio.dart';

import '../../../main.dart';

class ExchangeHouseListAPI {
  Future getExchangeHouseList({required String fromCurrency,required String toCurrency}) async {
      String subUrl = "/customer/exchange-houses";
      String uri = AppAPI.baseUrl + subUrl;
      final bodyData = json.encode({
        "from_currency": fromCurrency,
        "to_currency": toCurrency,
      });
      final response = await Api().dio.post(
        uri,
        data: bodyData,
        options: Options(
          // headers: {"accept": "*/*'", "content-type": "application/json"},
          contentType: 'application/json',
        ),
      );

      final statusCode = response.statusCode;

      final body = response.data;
      if (statusCode == 201 || statusCode == 200) {
        return body;
      }
  }
}
