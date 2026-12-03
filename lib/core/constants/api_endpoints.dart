/// A class that contains all the API endpoints.
abstract class ApiEndpoints {
  ApiEndpoints._();
  // Base URL for the API
  static const String baseUrl = 'https://ecommerce.routemisr.com';
  static const String apiV1BaseUrl = '/api/v1';
  static const String apiV2BaseUrl = '/api/v2';
  // Endpoints for categories and subcategories and brands
  static const String getAllCategories = '/categories';
  static String getSpecificCategory(String categoryId) =>
      '/categories/$categoryId';
  static const String getAllSubCategories = '/subcategories';
  static String getSpecificSubCategory(String subCategoryId) =>
      '/subcategories/$subCategoryId';
  static String getSubCategoriesOnCategory(String categoryId) =>
      '/categories/$categoryId/subcategories';
  static const String getAllBrands = '/brands';
  static String getSpecificBrand(String brandId) => '/brands/$brandId';
  // Endpoints for products
  static const String getAllProducts = '/products';
  static String getSpecificProduct(String productId) => '/products/$productId';
  // Endpoints for authentication and user management
  static const String signup = '/auth/signup';
  static const String signin = '/auth/signin';
  static const String forgotPassword = '/auth/forgotPasswords';
  static const String verifyResetCode = '/auth/verifyResetCode';
  static const String resetPassword = '/auth/resetPassword';
  static const String verifyToken = '/auth/verifyToken';
  static const String changeMyPassword = '/users/changeMyPassword';
  static const String updateMe = '/users/updateMe';
// Endpoints for wishlist
  static const String wishlist = '/wishlist';
  static String removeProductFromWishlist(String productId) =>
      '/wishlist/$productId';

  static const String addresses = '/addresses';
  static String getSpecificAddress(String addressId) => '/addresses/$addressId';
  static String removeAddress(String addressId) => '/addresses/$addressId';

  // Endpoints for cart
  static const String cartV2 = '/cart';
  static String cartProductV2(String productId) => '/cart/$productId';
  static const String applyCouponToCartV2 = '/cart/applyCoupon';
  // Endpoints for cart
  static const String cart = '/cart';
  static String cartProduct(String productId) => '/cart/$productId';

  static String createReviewForProduct(String productId) =>
      '/products/$productId/reviews';
  static const String getAllReviews = '/reviews';
  static String reviewById(String reviewId) => '/reviews/$reviewId';
  // endpoints for orders
  static String createCashOrderFromCartV2(String cartId) => '/orders/$cartId';
  static String createCashOrder(String cartId) => '/orders/$cartId';
  static const String getAllOrders = '/orders';
  static String getUserOrders(String userId) => '/orders/user/$userId';
  static String checkoutSession(String cartId) =>
      '/orders/checkout-session/$cartId';
}
