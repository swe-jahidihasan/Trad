import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/my_membership_entity.dart';
import '../../domain/repositories/my_membership_repository.dart';
import '../data_sources/my_membership_data_source.dart';

class MyMembershipRepositoryImplement implements MyMembershipRepository {
  final MyMembershipDataSource dataSource;

  MyMembershipRepositoryImplement({required this.dataSource});

  // TODO: Implement Repository methods
  // @override
  // Future<Either<Failure, List<MyMembershipEntity>>> getUsers() async {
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
