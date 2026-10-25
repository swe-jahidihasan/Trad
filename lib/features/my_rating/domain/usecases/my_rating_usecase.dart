import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/my_rating_entity.dart';
import '../repositories/my_rating_repository.dart';

class MyRatingUseCase {
  final MyRatingRepository repository;

  MyRatingUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<MyRatingEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
