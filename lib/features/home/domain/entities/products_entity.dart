class ProductsResponse {
  final bool status;
  final String message;
  final ProductsData data;

  ProductsResponse({
    required this.status,
    required this.message,
    required this.data,
  });
}

class ProductsData {
  final ProductsMain main;
  final List<ProductItem> products;

  ProductsData({
    required this.main,
    required this.products,
  });
}

class ProductsMain {
  final int id;
  final String title;
  final String banner;
  final String manufacturingProcessTitle;
  final String manufacturingProcessImage;

  ProductsMain({
    required this.id,
    required this.title,
    required this.banner,
    required this.manufacturingProcessTitle,
    required this.manufacturingProcessImage,
  });
}

class ProductItem {
  final int id;
  final String name;
  final String description;
  final String image;

  ProductItem({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
  });
}
