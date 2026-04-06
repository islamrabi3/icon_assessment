import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/features/contracts/domain/entities/contract_details_entity.dart';
import 'package:icon_assessment/features/contracts/domain/entities/contract_entity.dart';
import 'package:icon_assessment/features/contracts/domain/entities/financial_entity.dart';
import 'package:icon_assessment/features/contracts/domain/repositories/contracts_repository.dart';
import 'package:icon_assessment/features/contracts/data/data_sources/contracts_data_source.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class ContractsRepositoryImpl implements ContractsRepository {
  final ContractsDataSource contractsDataSource;
  ContractsRepositoryImpl(this.contractsDataSource);

  @override
  Future<Either<Failure, ContractEntity>> getContracts(
    int page, {
    String? searchKey,
  }) async {
    if (await InternetConnection().hasInternetAccess) {
      try {
        final result = await contractsDataSource.getContracts(
          page,
          searchKey: searchKey,
        );
        return Right(result);
      } catch (e) {
        // Fallback to cache if remote call fails (e.g., server error)
        try {
          final cachedResult = await contractsDataSource.getCachedContracts();
          return Right(cachedResult);
        } on DioException catch (e) {
          return Left(
            ServerFailure(e.message ?? AppStrings.failedToLoadData),
          );
        } catch (_) {
          return Left(
            ServerFailure(AppStrings.connectionErrorNoCache),
          );
        }
      }
    } else {
      // Offline scenario
      try {
        final result = await contractsDataSource.getCachedContracts();
        return Right(result);
      } catch (e) {
        return Left(
          ServerFailure(AppStrings.noInternetNoCache),
        );
      }
    }
  }

  @override
  Future<Either<Failure, ContractDetailsEntity>> getContractDetails(
    int id,
  ) async {
    if (await InternetConnection().hasInternetAccess) {
      try {
        final result = await contractsDataSource.getContractDetails(id);
        return Right(result);
      } catch (e) {
        // Fallback to cache if remote call fails (e.g., server error)
        try {
          final cachedResult = await contractsDataSource
              .getCachedContractDetails(id);
          return Right(cachedResult);
        } on DioException catch (e) {
          return Left(
            ServerFailure(e.message ?? AppStrings.failedToLoadData),
          );
        } catch (_) {
          return Left(
            ServerFailure(AppStrings.connectionErrorNoCache),
          );
        }
      }
    } else {
      // Offline scenario
      try {
        final result = await contractsDataSource.getCachedContractDetails(id);
        return Right(result);
      } catch (e) {
        return Left(
          ServerFailure(AppStrings.noInternetNoCache),
        );
      }
    }
  }

  @override
  Future<Either<Failure, List<FinancialEntity>>> getFinancialDetails() async {
    if (await InternetConnection().hasInternetAccess) {
      try {
        final result = await contractsDataSource.getFinancialDetails();
        return Right(result);
      } catch (e) {
        // Fallback to cache if remote call fails (e.g., server error)
        try {
          final cachedResult = await contractsDataSource
              .getCachedFinancialDetails();
          return Right(cachedResult);
        } on DioException catch (e) {
          return Left(
            ServerFailure(
              e.response?.data['message'] ?? AppStrings.failedToLoadData,
            ),
          );
        } catch (_) {
          return Left(
            ServerFailure(AppStrings.connectionErrorNoCache),
          );
        }
      }
    } else {
      // Offline scenario
      try {
        final result = await contractsDataSource.getCachedFinancialDetails();
        return Right(result);
      } catch (e) {
        return Left(
          ServerFailure(AppStrings.noInternetNoCache),
        );
      }
    }
  }

  @override
  Future<Either<Failure, List<int>>> downloadDisbursementReport(int id) async {
    try {
      final result = await contractsDataSource.downloadDisbursementReport(id);
      return Right(result);
    } on DioException {
      return Left(ServerFailure(AppStrings.failedToDownloadReport));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
