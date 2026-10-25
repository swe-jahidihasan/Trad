import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/privacy_and_policy_entity.dart';
import '../repositories/privacy_and_policy_repository.dart';

class PrivacyAndPolicyUseCase {
  final PrivacyAndPolicyRepository repository;

  PrivacyAndPolicyUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<PrivacyAndPolicyEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
