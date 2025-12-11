import '../../data/local/model/cat_model.dart';

class AppConstants {
  static const String app_name = "Expenser";

  ///pref key
  static const String pref_key_user_id = "UserId";

  static List<CatModel> mCat = [
    CatModel(catId: 1, catTitle: "Coffee", catImgUrl: "assets/icons/coffee.png"),
    CatModel(catId: 2, catTitle: "Restaurant", catImgUrl: "assets/icons/restaurant.png"),
    CatModel(catId: 3, catTitle: "Recharge", catImgUrl: "assets/icons/mobile-transfer.png"),
    CatModel(catId: 4, catTitle: "Movie", catImgUrl: "assets/icons/popcorn.png"),
    CatModel(catId: 5, catTitle: "Petrol", catImgUrl: "assets/icons/vehicles.png"),
    CatModel(catId: 6, catTitle: "Travel", catImgUrl: "assets/icons/travel.png"),
    CatModel(catId: 7, catTitle: "Shopping", catImgUrl: "assets/icons/hawaiian-shirt.png"),
  ];
}