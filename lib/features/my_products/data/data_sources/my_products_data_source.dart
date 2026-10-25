import 'package:dio/dio.dart';
import '../models/my_products_model.dart';

abstract class MyProductsDataSource {
  // TODO: Define Data Source methods here
  // Future<List<MyProductsModel>> getUsers();
}

class MyProductsDataSourceImplement implements MyProductsDataSource {
  final Dio dio;

  MyProductsDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<MyProductsModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => MyProductsModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
