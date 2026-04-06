import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';

abstract class BaseUsecase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

class NoParams {}
