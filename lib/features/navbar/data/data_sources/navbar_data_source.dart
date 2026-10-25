import 'package:dio/dio.dart';
import '../models/navbar_model.dart';

abstract class NavbarDataSource {
  // TODO: Define Data Source methods here
  // Future<List<NavbarModel>> getUsers();
}

class NavbarDataSourceImplement implements NavbarDataSource {
  final Dio dio;

  NavbarDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<NavbarModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => NavbarModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
