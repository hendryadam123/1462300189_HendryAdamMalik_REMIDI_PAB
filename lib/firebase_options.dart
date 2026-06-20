import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        return web;
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBEH23QXEkvQwQHOq56Bq_5jYgaoGjghWI',
    appId: '1:67315045879:android:2890dbcde16618f58bcaf2',
    messagingSenderId: '67315045879',
    projectId: 'remedpab-486d7',
    storageBucket: 'remedpab-486d7.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBEH23QXEkvQwQHOq56Bq_5jYgaoGjghWI',
    appId: '1:67315045879:ios:2890dbcde16618f58bcaf2',
    messagingSenderId: '67315045879',
    projectId: 'remedpab-486d7',
    storageBucket: 'remedpab-486d7.firebasestorage.app',
    iosBundleId: 'com.example.spacenewsCore',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBEH23QXEkvQwQHOq56Bq_5jYgaoGjghWI',
    appId: '1:67315045879:web:2890dbcde16618f58bcaf2',
    messagingSenderId: '67315045879',
    projectId: 'remedpab-486d7',
    storageBucket: 'remedpab-486d7.firebasestorage.app',
    authDomain: 'remedpab-486d7.firebaseapp.com',
    measurementId: 'G-6CWRW0DV6T',
  );
}
