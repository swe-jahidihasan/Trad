import 'package:dio/dio.dart';
import '../models/my_rating_model.dart';

abstract class MyRatingDataSource {
  // TODO: Define Data Source methods here
  // Future<List<MyRatingModel>> getUsers();
}

class MyRatingDataSourceImplement implements MyRatingDataSource {
  final Dio dio;

  MyRatingDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<MyRatingModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => MyRatingModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
