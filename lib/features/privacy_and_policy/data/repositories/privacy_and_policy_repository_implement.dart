import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/privacy_and_policy_entity.dart';
import '../../domain/repositories/privacy_and_policy_repository.dart';
import '../data_sources/privacy_and_policy_data_source.dart';

class PrivacyAndPolicyRepositoryImplement implements PrivacyAndPolicyRepository {
  final PrivacyAndPolicyDataSource dataSource;

  PrivacyAndPolicyRepositoryImplement({required this.dataSource});

  // TODO: Implement Repository methods
  // @override
  // Future<Either<Failure, List<PrivacyAndPolicyEntity>>> getUsers() async {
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
