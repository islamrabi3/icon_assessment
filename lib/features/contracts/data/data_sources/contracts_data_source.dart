import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:icon_assessment/core/constant/api_endpoints.dart';
import 'package:icon_assessment/core/network/dio_helper.dart';
import 'package:icon_assessment/features/contracts/data/models/contract_details_model.dart';
import 'package:icon_assessment/features/contracts/data/models/contract_model.dart';
import 'package:icon_assessment/features/contracts/data/models/financial_model.dart';

import 'package:icon_assessment/core/constant/app_strings.dart';
import '../../../../core/network/cache_helper.dart';

abstract class ContractsDataSource {
  Future<ContractModel> getContracts(int page, {String? searchKey});
  Future<ContractModel> getCachedContracts();

  // Get Contract Details by id
  Future<ContractDetailsModel> getContractDetails(int id);
  Future<ContractDetailsModel> getCachedContractDetails(int id);

  // Get Financial Details
  Future<List<FinancialModel>> getFinancialDetails();
  Future<List<FinancialModel>> getCachedFinancialDetails();

  // Download Disbursement Report PDF
  Future<List<int>> downloadDisbursementReport(int id);
}

class ContractsDataSourceImpl implements ContractsDataSource {
  @override
  Future<ContractModel> getContracts(int page, {String? searchKey}) async {
    final Map<String, dynamic> queryParameters = {'page': page, 'size': 10};
    if (searchKey != null && searchKey.isNotEmpty) {
      queryParameters['searchKey'] = searchKey;
    }

    var response = await DioHelper.getData(
      url: ApiEndpoints.contracts,
      queryParameters: queryParameters,
    );
    if (response.statusCode == 200 && searchKey == null) {
      CacheHelper.saveData(
        key: 'contract_data',
        value: jsonEncode(response.data),
      );
    }
    return ContractModel.fromJson(response.data);
  }

  @override
  Future<ContractModel> getCachedContracts() async {
    final cachedData = CacheHelper.getData(key: 'contract_data');
    if (cachedData != null) {
      return ContractModel.fromJson(jsonDecode(cachedData));
    } else {
      throw Exception(AppStrings.noCachedDataFound);
    }
  }

  @override
  Future<ContractDetailsModel> getContractDetails(int id) async {
    var response = await DioHelper.getData(url: ApiEndpoints.contractDetails(id));
    if (response.statusCode == 200) {
      CacheHelper.saveData(
        key: 'contract_details_data_$id',
        value: jsonEncode(response.data),
      );
    }
    return ContractDetailsModel.fromJson(response.data);
  }

  @override
  Future<ContractDetailsModel> getCachedContractDetails(int id) async {
    final cachedData = CacheHelper.getData(key: 'contract_details_data_$id');
    if (cachedData != null) {
      return ContractDetailsModel.fromJson(jsonDecode(cachedData));
    } else {
      throw Exception(AppStrings.noCachedDataFound);
    }
  }

  @override
  Future<List<FinancialModel>> getFinancialDetails() async {
    // The endpoint returns a LIST of objects.
    var response = await DioHelper.getData(url: ApiEndpoints.financial);
    
    if (response.statusCode == 200) {
      CacheHelper.saveData(
        key: 'financial_data',
        value: jsonEncode(response.data),
      );
    }
    
    if (response.data is List) {
      return (response.data as List)
          .map((e) => FinancialModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    
    return [];
  }

  @override
  Future<List<FinancialModel>> getCachedFinancialDetails() async {
    final cachedData = CacheHelper.getData(key: 'financial_data');
    if (cachedData != null) {
      final decoded = jsonDecode(cachedData);
      if (decoded is List) {
        return decoded
            .map((e) => FinancialModel.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();
      }
    }
    return [];
  }

  @override
  Future<List<int>> downloadDisbursementReport(int id) async {
    final url = ApiEndpoints.disbursementReport(id);
    debugPrint('Downloading report from: ${DioHelper.dio.options.baseUrl}$url');
    final response = await DioHelper.dio.get<List<int>>(
      url,
      options: Options(
        responseType: ResponseType.bytes,
        headers: {'accept': 'application/pdf'},
      ),
    );
    return response.data!;
  }
}
