class CustomersResponse {
  final bool status;
  final String message;
  final CustomersData data;

  CustomersResponse({
    required this.status,
    required this.message,
    required this.data,
  });
}

class CustomersData {
  final CustomersMain main;
  final List<CustomerCategory> customers;

  CustomersData({
    required this.main,
    required this.customers,
  });
}

class CustomersMain {
  final String title;
  final String banner;

  CustomersMain({
    required this.title,
    required this.banner,
  });
}

class CustomerCategory {
  final int id;
  final String image;
  final String name;
  final List<CustomerItem> customers;

  CustomerCategory({
    required this.id,
    required this.image,
    required this.name,
    required this.customers,
  });
}

class CustomerItem {
  final int id;
  final String image;
  final String name;
  final int sortOrder;

  CustomerItem({
    required this.id,
    required this.image,
    required this.name,
    required this.sortOrder,
  });
}