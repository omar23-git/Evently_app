import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_c16/database/model/AppUser.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UsersDao{
  static var _db = FirebaseFirestore.instance;

  static CollectionReference<AppUser> _getUsersCollection(){
    return _db.collection("users")
        .withConverter<AppUser>(
       fromFirestore: (snapshot, options) {
         return AppUser.fromMap(snapshot.data());
       },
      toFirestore: (user, options) {
        return user.toMap();
      },
    );
  }


  static Future<void> addUser(AppUser user)async{

    var docReference = _getUsersCollection()
        .doc(user.id);
    await docReference.set(user);
  }

  static Future<AppUser?> getUserById(String? uid)async{
    var doc = await _getUsersCollection()
        .doc(uid).get();
    return doc.data();
  }

  static Future<AppUser> removeEventFromFavorites(AppUser user,
  String? eventId)async {
    user.favorites.remove(eventId);
    await _getUsersCollection()
        .doc(user.id)
        .set(user);
    return user;

  }
  static Future<AppUser> addEventToFavorites(AppUser user,
  String? eventId)async {
    if(eventId==null)return user;
    user.favorites.add(eventId);
    await _getUsersCollection()
        .doc(user.id)
        .set(user);
    return user;

  }

}