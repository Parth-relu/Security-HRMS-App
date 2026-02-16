import 'dart:developer';

import 'package:security_hrms/src/core/constants/string_constant.dart';
import 'package:security_hrms/src/core/models/my_response.dart';
import 'package:security_hrms/src/core/services/api_service.dart';

class Authrepo {
  final ApiService _apiService;

  Authrepo(this._apiService);

  Future<MyResponse> login({required Map<String, dynamic> reqBody}) async {
    log('login reqBody==>${reqBody.toString()}');
    return await _apiService.post(StringConstant.LOGIN, reqBody);
  }
}
