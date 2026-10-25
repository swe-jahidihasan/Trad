import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/help_center_entity.dart';
import '../repositories/help_center_repository.dart';

class HelpCenterUseCase {
  final HelpCenterRepository repository;

  HelpCenterUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<HelpCenterEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
