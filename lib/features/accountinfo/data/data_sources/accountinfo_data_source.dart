import 'package:dio/dio.dart';
import '../models/accountinfo_model.dart';

abstract class AccountinfoDataSource {
  // TODO: Define Data Source methods here
  // Future<List<AccountinfoModel>> getUsers();
}

class AccountinfoDataSourceImplement implements AccountinfoDataSource {
  final Dio dio;

  AccountinfoDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<AccountinfoModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => AccountinfoModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
