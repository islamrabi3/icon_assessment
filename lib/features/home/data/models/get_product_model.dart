
import 'package:icon_assessment/features/home/domain/entities/products_entity.dart';

class ProductsResponseModel extends ProductsResponse {
  ProductsResponseModel({
    required super.status,
    required super.message,
    required super.data,
  });

  factory ProductsResponseModel.fromJson(Map<String, dynamic> json) {
    return ProductsResponseModel(
      status: json['status'],
      message: json['message'],
      data: ProductsDataModel.fromJson(json['data']).toEntity(),
    );
  }

  ProductsResponse toEntity() {
    return ProductsResponse(
      status: status,
      message: message,
      data: data,
    );
  }
}

class ProductsDataModel extends ProductsData {
  ProductsDataModel({
    required super.main,
    required super.products,
  });

  factory ProductsDataModel.fromJson(Map<String, dynamic> json) {
    return ProductsDataModel(
      main: ProductsMainModel.fromJson(json['main']).toEntity(),
      products: (json['products'] as List)
          .map((e) =>
              ProductItemModel.fromJson(e).toEntity())
          .toList(),
    );
  }

  ProductsData toEntity() {
    return ProductsData(
      main: main,
      products: products,
    );
  }
}

class ProductsMainModel extends ProductsMain {
  ProductsMainModel({
    required super.id,
    required super.title,
    required super.banner,
    required super.manufacturingProcessTitle,
    required super.manufacturingProcessImage,
  });

  factory ProductsMainModel.fromJson(Map<String, dynamic> json) {
    return ProductsMainModel(
      id: json['id'],
      title: json['title'],
      banner: json['banner'],
      manufacturingProcessTitle: json['manufacturing_process_title'],
      manufacturingProcessImage: json['manufacturing_process_image'],
    );
  }

  ProductsMain toEntity() {
    return ProductsMain(
      id: id,
      title: title,
      banner: banner,
      manufacturingProcessTitle: manufacturingProcessTitle,
      manufacturingProcessImage: manufacturingProcessImage,
    );
  }
}

class ProductItemModel extends ProductItem {
  ProductItemModel({
    required super.id,
    required super.name,
    required super.description,
    required super.image,
  });

  factory ProductItemModel.fromJson(Map<String, dynamic> json) {
    return ProductItemModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      image: json['image'],
    );
  }

  ProductItem toEntity() {
    return ProductItem(
      id: id,
      name: name,
      description: description,
      image: image,
    );
  }
}