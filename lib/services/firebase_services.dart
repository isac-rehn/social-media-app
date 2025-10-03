import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseServices {
  // static DocumentReference BASE_REF = FirebaseFirestore.instance
  //     .collection("car_management")
  //     .doc("P6DEXNrx00h0FQZdTmK5");
  static var BASE_REF = FirebaseFirestore.instance;

  static CollectionReference USER_DATA_REF = BASE_REF.collection("user_data");
  static CollectionReference POST_DATA_REF = BASE_REF.collection("posts");
  static CollectionReference STORIES_DATA_REF = BASE_REF.collection("stories");
  static CollectionReference BOOKMARK_DATA_REF =
      BASE_REF.collection("bookmarks");
  static CollectionReference REQUESTS_DATA_REF =
      BASE_REF.collection("requests");
  static CollectionReference CHATS_DATA_REF = BASE_REF.collection("chats");

  static void refresh() {
    // CURRENT_LOCATION_REF = LOCATION_REF.doc(AppConstant.currentLocation);
  }

  static void setUpUser() {}
}
