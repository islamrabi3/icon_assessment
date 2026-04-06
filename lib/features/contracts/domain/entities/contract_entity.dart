class ContractEntity {
  final List<Content> content;
  final Pageable pageable;
  final bool last;
  final int totalElements;
  final int totalPages;
  final int size;
  final int number;
  final bool first;
  final int numberOfElements;
  final bool empty;

  ContractEntity({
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

class Content {
  final int id;
  final String code;
  final String farmerName;
  final String agriculturalEngineerName;
  final String agriculturalRegionName;
  final String agriculturalAssociationName;

  Content({
    required this.id,
    required this.code,
    required this.farmerName,
    required this.agriculturalEngineerName,
    required this.agriculturalRegionName,
    required this.agriculturalAssociationName,
  });
}

class Pageable {
  final int pageNumber;
  final int pageSize;
  final int offset;
  final bool paged;
  final bool unpaged;

  Pageable({
    required this.pageNumber,
    required this.pageSize,
    required this.offset,
    required this.paged,
    required this.unpaged,
  });
}
