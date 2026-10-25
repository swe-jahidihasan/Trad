import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/team_and_condition_entity.dart';
import '../../domain/repositories/team_and_condition_repository.dart';
import '../data_sources/team_and_condition_data_source.dart';

class TeamAndConditionRepositoryImplement implements TeamAndConditionRepository {
  final TeamAndConditionDataSource dataSource;

  TeamAndConditionRepositoryImplement({required this.dataSource});

  // TODO: Implement Repository methods
  // @override
  // Future<Either<Failure, List<TeamAndConditionEntity>>> getUsers() async {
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
