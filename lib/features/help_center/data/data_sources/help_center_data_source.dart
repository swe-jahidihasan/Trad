import 'package:dio/dio.dart';
import '../models/help_center_model.dart';

abstract class HelpCenterDataSource {
  // TODO: Define Data Source methods here
  // Future<List<HelpCenterModel>> getUsers();
}

class HelpCenterDataSourceImplement implements HelpCenterDataSource {
  final Dio dio;

  HelpCenterDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<HelpCenterModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => HelpCenterModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
