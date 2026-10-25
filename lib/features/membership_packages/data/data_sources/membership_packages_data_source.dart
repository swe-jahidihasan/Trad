import 'package:dio/dio.dart';
import '../models/membership_packages_model.dart';

abstract class MembershipPackagesDataSource {
  // TODO: Define Data Source methods here
  // Future<List<MembershipPackagesModel>> getUsers();
}

class MembershipPackagesDataSourceImplement implements MembershipPackagesDataSource {
  final Dio dio;

  MembershipPackagesDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<MembershipPackagesModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => MembershipPackagesModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
