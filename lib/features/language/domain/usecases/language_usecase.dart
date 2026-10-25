import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/language_entity.dart';
import '../repositories/language_repository.dart';

class LanguageUseCase {
  final LanguageRepository repository;

  LanguageUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<LanguageEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
