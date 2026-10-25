import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/swap_request_entity.dart';
import '../../domain/repositories/swap_request_repository.dart';
import '../data_sources/swap_request_data_source.dart';

class SwapRequestRepositoryImplement implements SwapRequestRepository {
  final SwapRequestDataSource dataSource;

  SwapRequestRepositoryImplement({required this.dataSource});

  // TODO: Implement Repository methods
  // @override
  // Future<Either<Failure, List<SwapRequestEntity>>> getUsers() async {
  //   try {
  //     final result = await dataSource.getUsers();
  //     return right(result);
  //   } on DioException catch (e) {
  //     return left(ServerFailure(e.message ?? 'Server error'));
  //   } catch (e) {
  //     return left(ServerFailure('Unexpected error: ${e.toString()}'));
  //   }
  // }
}
