class ApiEndpoints {
  static const String baseUrl = 'https://assm-api.sharkeyasugar.com/api/';
  static const String cmsBaseUrl = 'https://cms.sharkeyasugar.com/api';

  // CMS Endpoints
  static const String home = 'home';
  static const String certifications = 'certifications';
  static const String customers = 'customers';
  static const String productsOverview = 'products/overview/';

  // Auth Endpoints
  static const String login = 'authenticate';
  static const String logout = 'logout';
  static const String account = 'account';
  static String activate(String key) => 'activate/$key';

  static const String contracts = 'contracts';
  static String contractDetails(int id) => 'contracts/$id';
  static const String financial = 'contracts/financial';
  static String disbursementReport(int id) => 'contracts/$id/disbursement-report/download';

  static const String shippingCards = 'shipping-cards';
  static String contractShippingCards(int contractId) => 'contracts/$contractId/shipping-cards';
  static String shippingCardDetails(int id) => 'shipping-cards/$id';

  static const String uprootingNotifications = 'uprooting-notifications';
  static String contractUprootingNotifications(int contractId) => 'contracts/$contractId/uprooting-notifications';
  static String uprootingNotificationDetails(int contractId, int notificationId) =>
      'contracts/$contractId/uprooting-notifications/$notificationId';
}
