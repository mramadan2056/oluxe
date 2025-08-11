import 'dart:developer';

import 'package:get/get.dart' hide Response;
import 'package:get/get_connect.dart';

import '../constants/app_constants.dart';
import '../helpers/storage/shared_preferences.dart';
import '../routes/app_pages.dart';
import 'base/api_response.dart';
import 'base/decodable.dart';
import 'loading_state.dart';

String BASE_URL = "https://oluxe.tocaan.net/";
//String BASE_URL = "https://stg.white-wallet.com/";
String apiVersion = "api/";

class NetworkHandler extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = BASE_URL + apiVersion;
    httpClient.timeout = const Duration(hours: 1);
  }

  static String? getAccessToken() {
    return SharedPreferencesHelper().getString(AppConstants.token);
  }

  static String? getLocal() {
    try {
      final sharedPrefs = SharedPreferencesHelper();
      return sharedPrefs.getLocale();
    } catch (e) {
      print('Error getting local from SharedPreferences: $e');
      return null;
    }
  }

  static Map<String, String> getHeaders(isLoginRequired) {
    final String? accessToken = getAccessToken();
    final String locale = getLocal() ?? "Ar";

    final Map<String, String> headers = {
      "Accept-Language": locale,
      "Lang": locale,
      "Accept": "application/json",
    };

    if (accessToken != null && isLoginRequired) {
      headers["Authorization"] = "Bearer $accessToken";
    }

    return headers;
  }
Future<LoadingState<ResultType>> getPaginatedRequest<M extends Decodable, ResultType>(
    {required String endpoint,
    required Create<M> create,
    bool isLoginRequired = false,
    Map<String, dynamic>? query,
    int? page,
    int? perPage,
    String? search,
    String? sortBy,
    String? sortDirection}) async {
  
  // Build pagination query parameters
  Map<String, dynamic> paginationQuery = {};
  
  if (query != null) {
    paginationQuery.addAll(query);
  }
  
  if (page != null) {
    paginationQuery['page'] = page.toString();
  }
  
  if (perPage != null) {
    paginationQuery['per_page'] = perPage.toString();
  }
  
  if (search != null && search.isNotEmpty) {
    paginationQuery['search'] = search;
  }
  
  if (sortBy != null && sortBy.isNotEmpty) {
    paginationQuery['sort_by'] = sortBy;
  }
  
  if (sortDirection != null && sortDirection.isNotEmpty) {
    paginationQuery['sort_direction'] = sortDirection;
  }

  var response = await get(
    endpoint, 
    query: paginationQuery.isNotEmpty ? paginationQuery : null, 
    headers: getHeaders(isLoginRequired)
  );
  
  log("***************GET PAGINATED $endpoint ,query: $paginationQuery , headers: ${getHeaders(isLoginRequired).toString()} , url: ${response.request?.url} ***************");
  log("***************GET PAGINATED $endpoint Response (${response.statusCode}) ***************\n${response.body}");

  return handleResponse<M, ResultType>(response, create);
}

  Future<LoadingState<ResultType>> getRequest<M extends Decodable, ResultType>(
      {required String endpoint,
      required Create<M> create,
      bool isLoginRequired = false,
      Map<String, dynamic>? query}) async {
    var response = await get(endpoint, query: query, headers: getHeaders(isLoginRequired));
    log("***************GET $endpoint ,query: $query , headers: ${getHeaders(isLoginRequired).toString()} , url: ${response.request?.url} ***************");
    log("***************GET $endpoint Response (${response.statusCode}) ***************\n${response.body}");

    return handleResponse<M, ResultType>(response, create);
  }

  Future<LoadingState<ResultType>> postRequest<M extends Decodable, ResultType>(
      {required String endpoint, required Create<M> create, bool isLoginRequired = false, dynamic body}) async {
    var response = await post(endpoint, body, headers: getHeaders(isLoginRequired));
    log("***************POST $endpoint ,body: $body , headers: ${getHeaders(isLoginRequired).toString()} , url: ${response.request?.url} ***************");
    log("***************POST $endpoint Response (${response.statusCode}) ***************\n${response.body}");

    return handleResponse<M, ResultType>(response, create);
  }

  Future<LoadingState<ResultType>> patchRequest<M extends Decodable, ResultType>(
      {required String endpoint, required Create<M> create, bool isLoginRequired = false, dynamic body}) async {
    var response = await patch(endpoint, body, headers: getHeaders(isLoginRequired));
    log("***************PATCH $endpoint ,body: $body , headers: ${getHeaders(isLoginRequired).toString()} , url: ${response.request?.url} ***************");
    log("***************PATCH $endpoint Response (${response.statusCode}) ***************\n${response.body}");

    return handleResponse<M, ResultType>(response, create);
  }

  Future<LoadingState<ResultType>> putRequest<M extends Decodable, ResultType>(
      {required String endpoint, required Create<M> create, bool isLoginRequired = false, dynamic body}) async {
    var response = await put(endpoint, body, headers: getHeaders(isLoginRequired));
    log("***************PUT $endpoint ,body: $body , headers: ${getHeaders(isLoginRequired).toString()} , url: ${response.request?.url} ***************");
    log("***************PUT $endpoint Response (${response.statusCode}) ***************\n${response.body}");

    return handleResponse<M, ResultType>(response, create);
  }

  Future<LoadingState<ResultType>> deleteRequest<M extends Decodable, ResultType>(
      {required String endpoint,
      required Create<M> create,
      bool isLoginRequired = false,
      Map<String, dynamic>? query}) async {
    var response = await delete(endpoint, query: query, headers: getHeaders(isLoginRequired));
    log("***************DELETE $endpoint ,query: $query , headers: ${getHeaders(isLoginRequired).toString()} , url: ${response.request?.url} ***************");
    log("***************DELETE $endpoint Response (${response.statusCode}) ***************\n${response.body}");

    return handleResponse<M, ResultType>(response, create);
  }

  LoadingState<ResultType> handleResponse<M extends Decodable, ResultType>(Response? response, Create<M> create) {
    try {
      if (response?.body == null) {
        return LoadingState.errorNoRetry(message: "error_try_again".tr);
      }

      if (response?.isOk == true) {
        ResponseWrapper responseWrapper = ResponseWrapper.init(create: create, data: response?.body);

        return LoadingState.success(responseWrapper.response.data as ResultType?,
            pagination: (responseWrapper.response is APIListResponse) ? responseWrapper.response.pagination : null,
            message: responseWrapper.response.message ?? "");
      } else if (response?.body['key'] == "needActive") {
        if (Get.currentRoute != Routes.verifyPhoneScreen) {
          Get.offAndToNamed(Routes.verifyPhoneScreen);
        }
        return LoadingState.errorNoRetry(message: response?.body['msg']);
      } else {
        return LoadingState.errorNoRetry(message: response?.body['msg']);
      }
    } catch (e,stackTrace) {
      log("handleResponse catch error: ${e.toString()} \nStackTrace: $stackTrace");
      return LoadingState.errorNoRetry(message: "${"error_try_again".tr}\n${e.toString()}");
    }
  }
}
