import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/swap_request_entity.dart';
import '../repositories/swap_request_repository.dart';

class SwapRequestUseCase {
  final SwapRequestRepository repository;

  SwapRequestUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<SwapRequestEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
