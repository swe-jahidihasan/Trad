import 'package:dio/dio.dart';
import '../models/categories_model.dart';

abstract class CategoriesDataSource {
  // TODO: Define Data Source methods here
  // Future<List<CategoriesModel>> getUsers();
}

class CategoriesDataSourceImplement implements CategoriesDataSource {
  final Dio dio;

  CategoriesDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<CategoriesModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => CategoriesModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
