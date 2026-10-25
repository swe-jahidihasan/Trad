import 'package:dio/dio.dart';
import '../models/language_model.dart';

abstract class LanguageDataSource {
  // TODO: Define Data Source methods here
  // Future<List<LanguageModel>> getUsers();
}

class LanguageDataSourceImplement implements LanguageDataSource {
  final Dio dio;

  LanguageDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<LanguageModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => LanguageModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
