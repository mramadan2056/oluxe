import 'decodable.dart';

class DynamicModel extends Decodable<DynamicModel> {
  DynamicModel({this.data});

  dynamic data;

  @override
  DynamicModel decode(json) {
    data = json['data'] ?? json['url'] ?? json;
    return this;
  }
}

class ApiResponseModel extends Decodable<ApiResponseModel> {
  ApiResponseModel({this.success, this.message});

  dynamic success;
  dynamic message;

  @override
  ApiResponseModel decode(json) {
    return ApiResponseModel();
    // this.message = json['message'];
    // this.success = json['success'];
    // return this;
  }
}
