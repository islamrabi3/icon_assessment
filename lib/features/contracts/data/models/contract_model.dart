import 'package:icon_assessment/features/contracts/domain/entities/contract_entity.dart';

class ContractModel extends ContractEntity {
  ContractModel({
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

  factory ContractModel.fromJson(Map<String, dynamic> json) {
    return ContractModel(
      content: (json['content'] as List)
          .map((e) => ContentModel.fromJson(e).toEntity())
          .toList(),
      pageable: PageableModel.fromJson(json['pageable']).toEntity(),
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

  ContractEntity toEntity() {
    return ContractEntity(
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

class ContentModel extends Content {
  ContentModel({
    required super.id,
    required super.code,
    required super.farmerName,
    required super.agriculturalEngineerName,
    required super.agriculturalRegionName,
    required super.agriculturalAssociationName,
  });

  factory ContentModel.fromJson(Map<String, dynamic> json) {
    return ContentModel(
      id: json['id'],
      code: json['code'],
      farmerName: json['farmerName'],
      agriculturalEngineerName: json['agriculturalEngineerName'],
      agriculturalRegionName: json['agriculturalRegionName'],
      agriculturalAssociationName: json['agriculturalAssociationName'],
    );
  }

  Content toEntity() {
    return Content(
      id: id,
      code: code,
      farmerName: farmerName,
      agriculturalEngineerName: agriculturalEngineerName,
      agriculturalRegionName: agriculturalRegionName,
      agriculturalAssociationName: agriculturalAssociationName,
    );
  }
}

class PageableModel extends Pageable {
  PageableModel({
    required super.pageNumber,
    required super.pageSize,
    required super.offset,
    required super.paged,
    required super.unpaged,
  });

  factory PageableModel.fromJson(Map<String, dynamic> json) {
    return PageableModel(
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      offset: json['offset'],
      paged: json['paged'],
      unpaged: json['unpaged'],
    );
  }

  Pageable toEntity() {
    return Pageable(
      pageNumber: pageNumber,
      pageSize: pageSize,
      offset: offset,
      paged: paged,
      unpaged: unpaged,
    );
  }
}
