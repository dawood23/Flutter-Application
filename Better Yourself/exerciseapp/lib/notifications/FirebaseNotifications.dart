import 'package:firebase_messaging/firebase_messaging.dart';

class FireBaseNotifications{

  final _firebaseMessaging=FirebaseMessaging.instance;

  Future<void> initNotifications()async {
      await _firebaseMessaging.requestPermission();

      final FBtoken=await _firebaseMessaging.getToken();

      print('Token: $FBtoken');
  }

}