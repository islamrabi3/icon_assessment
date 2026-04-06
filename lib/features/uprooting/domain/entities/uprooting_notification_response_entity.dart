import 'package:icon_assessment/features/uprooting/domain/entities/uprooting_notification_entity.dart';

class UprootingNotificationResponseEntity {
  final List<UprootingNotificationEntity> content;
  final UprootingPageable pageable;
  final bool last;
  final int totalElements;
  final int totalPages;
  final int size;
  final int number;
  final bool first;
  final int numberOfElements;
  final bool empty;

  UprootingNotificationResponseEntity({
    required this.content,
    required this.pageable,
    required this.last,
    required this.totalElements,
    required this.totalPages,
    required this.size,
    required this.number,
    required this.first,
    required this.numberOfElements,
    required this.empty,
  });
}

class UprootingPageable {
  final int pageNumber;
  final int pageSize;
  final int offset;
  final bool paged;
  final bool unpaged;

  UprootingPageable({
    required this.pageNumber,
    required this.pageSize,
    required this.offset,
    required this.paged,
    required this.unpaged,
  });
}
