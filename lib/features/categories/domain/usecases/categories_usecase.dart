import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/categories_entity.dart';
import '../repositories/categories_repository.dart';

class CategoriesUseCase {
  final CategoriesRepository repository;

  CategoriesUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<CategoriesEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
