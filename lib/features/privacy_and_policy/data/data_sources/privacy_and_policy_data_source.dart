import 'package:dio/dio.dart';
import '../models/privacy_and_policy_model.dart';

abstract class PrivacyAndPolicyDataSource {
  // TODO: Define Data Source methods here
  // Future<List<PrivacyAndPolicyModel>> getUsers();
}

class PrivacyAndPolicyDataSourceImplement implements PrivacyAndPolicyDataSource {
  final Dio dio;

  PrivacyAndPolicyDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<PrivacyAndPolicyModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => PrivacyAndPolicyModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
