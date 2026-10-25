import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/navbar_entity.dart';
import '../repositories/navbar_repository.dart';

class NavbarUseCase {
  final NavbarRepository repository;

  NavbarUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<NavbarEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
