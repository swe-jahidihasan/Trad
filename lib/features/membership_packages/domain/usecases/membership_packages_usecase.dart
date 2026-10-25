import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/membership_packages_entity.dart';
import '../repositories/membership_packages_repository.dart';

class MembershipPackagesUseCase {
  final MembershipPackagesRepository repository;

  MembershipPackagesUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<MembershipPackagesEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
