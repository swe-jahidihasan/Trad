import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/accountinfo_entity.dart';
import '../../domain/repositories/accountinfo_repository.dart';
import '../data_sources/accountinfo_data_source.dart';

class AccountinfoRepositoryImplement implements AccountinfoRepository {
  final AccountinfoDataSource dataSource;

  AccountinfoRepositoryImplement({required this.dataSource});

  // TODO: Implement Repository methods
  // @override
  // Future<Either<Failure, List<AccountinfoEntity>>> getUsers() async {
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
