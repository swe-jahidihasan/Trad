import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/my_products_entity.dart';
import '../repositories/my_products_repository.dart';

class MyProductsUseCase {
  final MyProductsRepository repository;

  MyProductsUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<MyProductsEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
