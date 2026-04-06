import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/features/home/domain/entities/certificates_entity.dart';
import 'package:icon_assessment/features/home/domain/entities/customer_entity.dart';
import 'package:icon_assessment/features/home/domain/entities/home_entity.dart';
import 'package:icon_assessment/features/home/domain/entities/products_entity.dart';
import 'package:icon_assessment/features/home/domain/repositories/home_repository.dart';
import 'package:icon_assessment/features/home/data/data_sources/home_data_source.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

/// HomeRepositoryImpl is the concrete implementation of the HomeRepository
/// interface.
/// This class implements the methods defined in HomeRepository to interact
/// with data. It acts as a bridge between the domain layer
/// (use cases) and the data layer (data sources).
class HomeRepositoryImpl implements HomeRepository {
  final HomeDataSource homeDataSource;
  HomeRepositoryImpl(this.homeDataSource);

  @override
  Future<Either<Failure, HomeEntity>> getHomeData() async {
    if (await InternetConnection().hasInternetAccess) {
      try {
        final result = await homeDataSource.getHomeData();
        return Right(result);
      } catch (e) {
        // Fallback to cache if remote call fails (e.g., server error)
        try {
          final cachedResult = await homeDataSource.getCachedHomeData();
          return Right(cachedResult);
        } catch (_) {
          return Left(
            ServerFailure(AppStrings.connectionErrorNoCache),
          );
        }
      }
    } else {
      // Offline scenario
      try {
        final result = await homeDataSource.getCachedHomeData();
        return Right(result);
      } catch (e) {
        return Left(
          ServerFailure(AppStrings.noInternetNoCache),
        );
      }
    }
  }

  @override
  Future<Either<Failure, CertificationsResponse>> getCertifications() async {
    if (await InternetConnection().hasInternetAccess) {
      try {
        final result = await homeDataSource.getCertifications();
        return Right(result);
      } catch (e) {
        // Fallback to cache if remote call fails (e.g., server error)
        try {
          final cachedResult = await homeDataSource.getCachedCertifications();
          return Right(cachedResult);
        } on DioException catch (e) {
          return Left(ServerFailure(e.message!));
        } catch (_) {
          return Left(
            ServerFailure(AppStrings.connectionErrorNoCache),
          );
        }
      }
    } else {
      // Offline scenario
      try {
        final result = await homeDataSource.getCachedCertifications();
        return Right(result);
      } catch (e) {
        return Left(
          ServerFailure(AppStrings.noInternetNoCache),
        );
      }
    }
  }

  @override
  Future<Either<Failure, CustomersResponse>> getCustomers() async {
    if (await InternetConnection().hasInternetAccess) {
      try {
        final result = await homeDataSource.getCustomers();
        return Right(result);
      } catch (e) {
        // Fallback to cache if remote call fails (e.g., server error)
        try {
          final cachedResult = await homeDataSource.getCachedCustomers();
          return Right(cachedResult);
        } on DioException catch (e) {
          return Left(ServerFailure(e.message!));
        } catch (_) {
          return Left(
            ServerFailure(AppStrings.connectionErrorNoCache),
          );
        }
      }
    } else {
      // Offline scenario
      try {
        final result = await homeDataSource.getCachedCustomers();
        return Right(result);
      } catch (e) {
        return Left(
          ServerFailure(AppStrings.noInternetNoCache),
        );
      }
    }
  }

  @override
  Future<Either<Failure, ProductsResponse>> getProducts() async {
    if (await InternetConnection().hasInternetAccess) {
      try {
        final result = await homeDataSource.getProducts();
        return Right(result);
      } catch (e) {
        // Fallback to cache if remote call fails (e.g., server error)
        try {
          final cachedResult = await homeDataSource.getCachedProducts();
          return Right(cachedResult);
        } on DioException catch (e) {
          return Left(ServerFailure(e.message!));
        } catch (_) {
          return Left(
            ServerFailure(AppStrings.connectionErrorNoCache),
          );
        }
      }
    } else {
      // Offline scenario
      try {
        final result = await homeDataSource.getCachedProducts();
        return Right(result);
      } catch (e) {
        return Left(
          ServerFailure(AppStrings.noInternetNoCache),
        );
      }
    }
  }
}
