import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/team_and_condition_entity.dart';
import '../repositories/team_and_condition_repository.dart';

class TeamAndConditionUseCase {
  final TeamAndConditionRepository repository;

  TeamAndConditionUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<TeamAndConditionEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
