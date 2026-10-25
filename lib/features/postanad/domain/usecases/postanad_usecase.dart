import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/postanad_entity.dart';
import '../repositories/postanad_repository.dart';

class PostanadUseCase {
  final PostanadRepository repository;

  PostanadUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<PostanadEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
