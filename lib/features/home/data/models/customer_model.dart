

import 'package:icon_assessment/features/home/domain/entities/customer_entity.dart';

class CustomersResponseModel extends CustomersResponse {
  CustomersResponseModel({
    required super.status,
    required super.message,
    required super.data,
  });

  factory CustomersResponseModel.fromJson(Map<String, dynamic> json) {
    return CustomersResponseModel(
      status: json['status'],
      message: json['message'],
      data: CustomersDataModel.fromJson(json['data']).toEntity(),
    );
  }

  CustomersResponse toEntity() {
    return CustomersResponse(
      status: status,
      message: message,
      data: data,
    );
  }
}

class CustomersDataModel extends CustomersData {
  CustomersDataModel({
    required super.main,
    required super.customers,
  });

  factory CustomersDataModel.fromJson(Map<String, dynamic> json) {
    return CustomersDataModel(
      main: CustomersMainModel.fromJson(json['main']).toEntity(),
      customers: (json['customers'] as List)
          .map((e) =>
              CustomerCategoryModel.fromJson(e).toEntity())
          .toList(),
    );
  }

  CustomersData toEntity() {
    return CustomersData(
      main: main,
      customers: customers,
    );
  }
}

class CustomersMainModel extends CustomersMain {
  CustomersMainModel({
    required super.title,
    required super.banner,
  });

  factory CustomersMainModel.fromJson(Map<String, dynamic> json) {
    return CustomersMainModel(
      title: json['title'],
      banner: json['banner'],
    );
  }

  CustomersMain toEntity() {
    return CustomersMain(
      title: title,
      banner: banner,
    );
  }
}

class CustomerCategoryModel extends CustomerCategory {
  CustomerCategoryModel({
    required super.id,
    required super.image,
    required super.name,
    required super.customers,
  });

  factory CustomerCategoryModel.fromJson(Map<String, dynamic> json) {
    return CustomerCategoryModel(
      id: json['id'],
      image: json['image'],
      name: json['name'],
      customers: (json['customers'] as List)
          .map((e) =>
              CustomerItemModel.fromJson(e).toEntity())
          .toList(),
    );
  }

  CustomerCategory toEntity() {
    return CustomerCategory(
      id: id,
      image: image,
      name: name,
      customers: customers,
    );
  }
}

class CustomerItemModel extends CustomerItem {
  CustomerItemModel({
    required super.id,
    required super.image,
    required super.name,
    required super.sortOrder,
  });

  factory CustomerItemModel.fromJson(Map<String, dynamic> json) {
    return CustomerItemModel(
      id: json['id'],
      image: json['image'],
      name: json['name'],
      sortOrder: json['sort_order'],
    );
  }

  CustomerItem toEntity() {
    return CustomerItem(
      id: id,
      image: image,
      name: name,
      sortOrder: sortOrder,
    );
  }
}