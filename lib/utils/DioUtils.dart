import 'package:dio/dio.dart';
import 'package:xiaoshuang_medical_assistant/constains/index.dart';

class DioRequest { 
  final _dio = Dio();
  DioRequest(){
    _dio.options..baseUrl = GlobalConstants.BASE_URL
      ..connectTimeout = Duration(seconds: GlobalConstants.TIME_OUT)
      ..sendTimeout = Duration(seconds: GlobalConstants.TIME_OUT)
      ..receiveTimeout = Duration(seconds: GlobalConstants.TIME_OUT);

      _addInterceptors();
  }

  void _addInterceptors(){
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (request, handler) {
        handler.next(request);
      },
      onResponse: (response, handler) {
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return handler.next(response);
        }
        handler.reject(DioException(requestOptions: response.requestOptions));
      },
      onError: (error, handler) {
        handler.reject(error);
      },
    ));
  }

  Future<dynamic> get(String url,{Map<String,dynamic>? params}){
    return _handleResponse(_dio.get(url,queryParameters: params));
  }

  Future<dynamic> _handleResponse(Future<Response> task) async {
    try{
      Response<dynamic> response = await task;
      final date = response.data as Map<String,dynamic>;
      if(date['code'] == GlobalConstants.SUCCESS_CODE){
        return date['result'];
      }
      throw Exception(date['msg']??'请求失败');
    }catch(e){
      throw Exception(e);
    }
  }
}

final dioRequest = DioRequest();