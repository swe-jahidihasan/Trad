import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/my_membership_entity.dart';
import '../repositories/my_membership_repository.dart';

class MyMembershipUseCase {
  final MyMembershipRepository repository;

  MyMembershipUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<MyMembershipEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
