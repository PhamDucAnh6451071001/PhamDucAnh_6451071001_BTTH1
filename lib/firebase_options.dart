// Chạy `flutterfire configure` sau khi tạo project trên Firebase Console
// để thay thế file này bằng cấu hình thật.
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      default:
        return windows;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAm0bJcxlXFPeY_Lcu7pxLnMOaC1H7joN8',
    appId: '1:447970084378:web:4c97f0c346cddfc699f3a3',
    messagingSenderId: '447970084378',
    projectId: 'btth-a9e04',
    authDomain: 'btth-a9e04.firebaseapp.com',
    storageBucket: 'btth-a9e04.firebasestorage.app',
    measurementId: 'G-DPSYC6S128',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDJZMg_-pMEXYmXUq_QGXy3qV51me_uNIQ',
    appId: '1:447970084378:android:527a7b7e53e18f8899f3a3',
    messagingSenderId: '447970084378',
    projectId: 'btth-a9e04',
    storageBucket: 'btth-a9e04.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBEK0APuAnDaywQBleAVFZ4yB5AdeeCvkk',
    appId: '1:447970084378:ios:363ebdfaccdf6e9499f3a3',
    messagingSenderId: '447970084378',
    projectId: 'btth-a9e04',
    storageBucket: 'btth-a9e04.firebasestorage.app',
    iosBundleId: 'com.example.btth1',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBEK0APuAnDaywQBleAVFZ4yB5AdeeCvkk',
    appId: '1:447970084378:ios:363ebdfaccdf6e9499f3a3',
    messagingSenderId: '447970084378',
    projectId: 'btth-a9e04',
    storageBucket: 'btth-a9e04.firebasestorage.app',
    iosBundleId: 'com.example.btth1',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAm0bJcxlXFPeY_Lcu7pxLnMOaC1H7joN8',
    appId: '1:447970084378:web:c254ab8e3f129c6499f3a3',
    messagingSenderId: '447970084378',
    projectId: 'btth-a9e04',
    authDomain: 'btth-a9e04.firebaseapp.com',
    storageBucket: 'btth-a9e04.firebasestorage.app',
    measurementId: 'G-V1S09PHZGH',
  );

}