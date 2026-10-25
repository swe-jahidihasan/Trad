import 'package:dio/dio.dart';
import '../models/swap_request_model.dart';

abstract class SwapRequestDataSource {
  // TODO: Define Data Source methods here
  // Future<List<SwapRequestModel>> getUsers();
}

class SwapRequestDataSourceImplement implements SwapRequestDataSource {
  final Dio dio;

  SwapRequestDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<SwapRequestModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => SwapRequestModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
