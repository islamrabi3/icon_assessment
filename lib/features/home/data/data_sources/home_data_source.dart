import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:icon_assessment/core/constant/api_endpoints.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/network/cache_helper.dart';
import 'package:icon_assessment/features/home/data/models/certificates_model.dart';
import 'package:icon_assessment/features/home/data/models/customer_model.dart';
import 'package:icon_assessment/features/home/data/models/get_product_model.dart';
import 'package:icon_assessment/features/home/data/models/home_model.dart';

abstract class HomeDataSource {
  Future<HomeModel> getHomeData();
  Future<HomeModel> getCachedHomeData();
  Future<CertificationsModel> getCachedCertifications();

  Future<CertificationsModel> getCertifications();

  Future<CustomersResponseModel> getCustomers();

  Future<CustomersResponseModel> getCachedCustomers();

  Future<ProductsResponseModel> getProducts();

  Future<ProductsResponseModel> getCachedProducts();
}

class HomeDataSourceImpl implements HomeDataSource {
  @override
  Future<HomeModel> getHomeData() async {
    var response = await Dio().get('${ApiEndpoints.cmsBaseUrl}/${ApiEndpoints.home}');
    if (response.statusCode == 200) {
      CacheHelper.saveData(key: 'home_data', value: jsonEncode(response.data));
    }
    return HomeModel.fromJson(response.data);
  }

  @override
  Future<HomeModel> getCachedHomeData() async {
    final cachedData = CacheHelper.getData(key: 'home_data');
    if (cachedData != null) {
      return HomeModel.fromJson(jsonDecode(cachedData));
    } else {
      throw Exception(AppStrings.noCachedDataFound);
    }
  }

  @override
  Future<CertificationsModel> getCertifications() async {
    var response = await Dio().get(
      '${ApiEndpoints.cmsBaseUrl}/${ApiEndpoints.certifications}',
    );
    if (response.statusCode == 200) {
      CacheHelper.saveData(
        key: 'certifications',
        value: jsonEncode(response.data),
      );
    }
    return CertificationsModel.fromJson(response.data);
  }

  @override
  Future<CertificationsModel> getCachedCertifications() async {
    final cachedData = CacheHelper.getData(key: 'certifications');
    if (cachedData != null) {
      return CertificationsModel.fromJson(jsonDecode(cachedData));
    } else {
      throw Exception(AppStrings.noCachedDataFound);
    }
  }

  @override
  Future<CustomersResponseModel> getCachedCustomers() async {
    final cachedData = CacheHelper.getData(key: 'customers');
    if (cachedData != null) {
      return CustomersResponseModel.fromJson(jsonDecode(cachedData));
    } else {
      throw Exception(AppStrings.noCachedDataFound);
    }
  }

  @override
  Future<CustomersResponseModel> getCustomers() async {
    var response = await Dio().get('${ApiEndpoints.cmsBaseUrl}/${ApiEndpoints.customers}');
    if (response.statusCode == 200) {
      CacheHelper.saveData(key: 'customers', value: jsonEncode(response.data));
    }
    return CustomersResponseModel.fromJson(response.data);
  }

  @override
  Future<ProductsResponseModel> getCachedProducts() async {
    final cachedData = CacheHelper.getData(key: 'products');
    if (cachedData != null) {
      return ProductsResponseModel.fromJson(jsonDecode(cachedData));
    } else {
      throw Exception(AppStrings.noCachedDataFound);
    }
  }

  @override
  Future<ProductsResponseModel> getProducts() async {
    var response = await Dio().get(
      '${ApiEndpoints.cmsBaseUrl}/${ApiEndpoints.productsOverview}',
    );
    if (response.statusCode == 200) {
      CacheHelper.saveData(key: 'products', value: jsonEncode(response.data));
    }
    return ProductsResponseModel.fromJson(response.data);
  }
}
