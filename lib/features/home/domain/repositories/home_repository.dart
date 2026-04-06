import 'package:dart_either/dart_either.dart';
import 'package:icon_assessment/core/error/failures.dart';
import 'package:icon_assessment/features/home/domain/entities/certificates_entity.dart';
import 'package:icon_assessment/features/home/domain/entities/customer_entity.dart';
import 'package:icon_assessment/features/home/domain/entities/home_entity.dart';
import 'package:icon_assessment/features/home/domain/entities/products_entity.dart';

/// HomeRepository is an abstract class defining the contract for operations
/// related to data within the domain layer.
/// Concrete implementations of this repository interface will be provided
/// in the data layer to interact with specific data sources (e.g., API, database).
abstract class HomeRepository {
  Future<Either<Failure, HomeEntity>> getHomeData();

  Future<Either<Failure, CertificationsResponse>> getCertifications();

  Future<Either<Failure, CustomersResponse>> getCustomers();

  // Get products categories

  // Get products
  Future<Either<Failure, ProductsResponse>> getProducts();
}
