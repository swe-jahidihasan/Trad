import 'package:dio/dio.dart';
import '../models/payment_model.dart';

abstract class PaymentDataSource {
  // TODO: Define Data Source methods here
  // Future<List<PaymentModel>> getUsers();
}

class PaymentDataSourceImplement implements PaymentDataSource {
  final Dio dio;

  PaymentDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<PaymentModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => PaymentModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
