import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/home/domain/entities/home_entity.dart';
import 'package:icon_assessment/features/home/domain/repositories/home_repository.dart';

class HomeUseCase extends BaseUsecase<HomeEntity, NoParams> {
  final HomeRepository homeRepository;
  HomeUseCase(this.homeRepository);

  @override
  Future<Either<Failure, HomeEntity>> call(NoParams params) async {
    return await homeRepository.getHomeData();
  }
}
