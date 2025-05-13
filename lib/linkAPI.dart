class AppLink {
 static const String server = "https://192.168.1.55:7272/api"; 
// static const String imageststatic = "https://waelabohamza.com/ecommercee/upload";
//========================== Image ============================
  
// =============================================================
//
  static const String test = "$server/test.php";

// ================================= Auth ========================== //

  static const String signUp = "$server/users/register";
  static const String login = "$server/users/login";
  static const String verifycodessignup = "$server/users/verify";
  static const String resend = "$server/users/resend-code";

// ================================= ForgetPassword ========================== //

  static const String checkEmail = "$server/users/check-email";
  static const String resetPassword =
      "$server/users/reset-password";
  static const String verifycodeforgetpassword =
      "$server/users/verify";

// Home

  static const String homepage = "$server/Home";
// items
  static const String items = "$server/Item";
  static const String searchitems = "$server/Item/search";

// Favorite

  static const String favoriteAdd = "$server/Fave/add";
  static const String favoriteRemove = "$server/Fave/delete";
  static const String favoriteView = "$server/MyFavorite";
  static const String deletefromfavroite =
      "$server/MyFavorite/delete";

  // Cart
  static const String cartview = "$server/Cart/items/view/";
  static const String cartadd = "$server/Cart/add";
  static const String cartdelete = "$server/Cart/remove";
  static const String cartgetcountitems = "$server/Cart/items";

  // Address

  static const String addressView = "$server/address/view.php";
  static const String addressAdd = "$server/address/add.php";
  static const String addressEdit = "$server/address/edit.php";
  static const String addressDelete = "$server/address/delete.php";

  // Coupon 

  static const String checkcoupon  = "$server/Coupons/by-name/";

}