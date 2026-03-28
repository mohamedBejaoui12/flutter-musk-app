class ApiConstants {
  static const String baseUrl = 'http://localhost:6060';
  
  // Auth
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  
  // Products
  static const String products = '/products';
  static String productDetail(int id) => '/products/$id';
  static String productPromo(int id) => '/products/$id/promo';
  
  // Users
  static const String users = '/users';
}
