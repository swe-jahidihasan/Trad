import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/payment_entity.dart';
import '../repositories/payment_repository.dart';

class PaymentUseCase {
  final PaymentRepository repository;

  PaymentUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<PaymentEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
