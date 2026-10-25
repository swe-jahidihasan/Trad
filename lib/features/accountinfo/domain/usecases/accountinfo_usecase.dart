import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/accountinfo_entity.dart';
import '../repositories/accountinfo_repository.dart';

class AccountinfoUseCase {
  final AccountinfoRepository repository;

  AccountinfoUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<AccountinfoEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
