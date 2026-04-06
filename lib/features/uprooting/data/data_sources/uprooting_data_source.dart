import 'package:icon_assessment/core/constant/api_endpoints.dart';
import 'package:icon_assessment/core/network/dio_helper.dart';
import 'package:icon_assessment/features/uprooting/data/models/uprooting_notification_model.dart';
import 'package:icon_assessment/features/uprooting/data/models/uprooting_notification_response_model.dart';

abstract class UprootingDataSource {
  Future<UprootingNotificationResponseModel> getUprootingNotifications(
    int page, {
    String? notificationDate,
  });
  Future<List<UprootingNotificationModel>> getContractUprootingNotifications(
    int contractId,
  );
  Future<UprootingNotificationModel> getUprootingNotificationDetails(
    int contractId,
    int notificationId,
  );
}

class UprootingDataSourceImpl implements UprootingDataSource {
  @override
  Future<UprootingNotificationResponseModel> getUprootingNotifications(
    int page, {
    String? notificationDate,
  }) async {
    final Map<String, dynamic> queryParameters = {'page': page};
    if (notificationDate != null && notificationDate.isNotEmpty) {
      queryParameters['notificationDate'] = notificationDate;
    }

    final response = await DioHelper.getData(
      url: ApiEndpoints.uprootingNotifications,
      queryParameters: queryParameters,
    );
    return UprootingNotificationResponseModel.fromJson(response.data);
  }

  @override
  Future<List<UprootingNotificationModel>> getContractUprootingNotifications(
    int contractId,
  ) async {
    final response = await DioHelper.getData(
      url: ApiEndpoints.contractUprootingNotifications(contractId),
    );
    return (response.data as List)
        .map((e) => UprootingNotificationModel.fromJson(e))
        .toList();
  }

  @override
  Future<UprootingNotificationModel> getUprootingNotificationDetails(
    int contractId,
    int notificationId,
  ) async {
    final response = await DioHelper.getData(
      url: ApiEndpoints.uprootingNotificationDetails(contractId, notificationId),
    );
    return UprootingNotificationModel.fromJson(response.data);
  }
}
