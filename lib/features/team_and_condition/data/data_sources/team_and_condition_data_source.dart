import 'package:dio/dio.dart';
import '../models/team_and_condition_model.dart';

abstract class TeamAndConditionDataSource {
  // TODO: Define Data Source methods here
  // Future<List<TeamAndConditionModel>> getUsers();
}

class TeamAndConditionDataSourceImplement implements TeamAndConditionDataSource {
  final Dio dio;

  TeamAndConditionDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<TeamAndConditionModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => TeamAndConditionModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
