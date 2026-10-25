import 'package:dio/dio.dart';
import '../models/postanad_model.dart';

abstract class PostanadDataSource {
  // TODO: Define Data Source methods here
  // Future<List<PostanadModel>> getUsers();
}

class PostanadDataSourceImplement implements PostanadDataSource {
  final Dio dio;

  PostanadDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<PostanadModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => PostanadModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
