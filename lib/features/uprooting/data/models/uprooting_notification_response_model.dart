import 'package:icon_assessment/features/uprooting/data/models/uprooting_notification_model.dart';
import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_response_entity.dart';

class UprootingNotificationResponseModel
    extends UprootingNotificationResponseEntity {
  UprootingNotificationResponseModel({
    required super.content,
    required super.pageable,
    required super.last,
    required super.totalElements,
    required super.totalPages,
    required super.size,
    required super.number,
    required super.first,
    required super.numberOfElements,
    required super.empty,
  });

  factory UprootingNotificationResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return UprootingNotificationResponseModel(
      content: (json['content'] as List)
          .map((e) => UprootingNotificationModel.fromJson(e).toEntity())
          .toList(),
      pageable: UprootingPageableModel.fromJson(json['pageable']).toEntity(),
      last: json['last'],
      totalElements: json['totalElements'],
      totalPages: json['totalPages'],
      size: json['size'],
      number: json['number'],
      first: json['first'],
      numberOfElements: json['numberOfElements'],
      empty: json['empty'],
    );
  }

  UprootingNotificationResponseEntity toEntity() {
    return UprootingNotificationResponseEntity(
      content: content,
      pageable: pageable,
      last: last,
      totalElements: totalElements,
      totalPages: totalPages,
      size: size,
      number: number,
      first: first,
      numberOfElements: numberOfElements,
      empty: empty,
    );
  }
}

class UprootingPageableModel extends UprootingPageable {
  UprootingPageableModel({
    required super.pageNumber,
    required super.pageSize,
    required super.offset,
    required super.paged,
    required super.unpaged,
  });

  factory UprootingPageableModel.fromJson(Map<String, dynamic> json) {
    return UprootingPageableModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      offset: json['offset'],
      paged: json['paged'],
      unpaged: json['unpaged'],
    );
  }

  UprootingPageable toEntity() {
    return UprootingPageable(
      pageNumber: pageNumber,
      pageSize: pageSize,
      offset: offset,
      paged: paged,
      unpaged: unpaged,
    );
  }
}
