import 'package:dio/dio.dart';
import '../models/my_membership_model.dart';

abstract class MyMembershipDataSource {
  // TODO: Define Data Source methods here
  // Future<List<MyMembershipModel>> getUsers();
}

class MyMembershipDataSourceImplement implements MyMembershipDataSource {
  final Dio dio;

  MyMembershipDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<MyMembershipModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => MyMembershipModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
