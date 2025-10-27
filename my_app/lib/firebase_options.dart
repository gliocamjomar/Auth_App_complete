
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for android - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAXtsuFjEUW-bR5EJHsUDeDy__87VcirgM',
    appId: '1:348842135775:ios:301958033ece8f2b4c196a',
    messagingSenderId: '348842135775',
    projectId: 'todolistapp-1b108',
    storageBucket: 'todolistapp-1b108.firebasestorage.app',
    iosBundleId: 'com.example.myApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAXtsuFjEUW-bR5EJHsUDeDy__87VcirgM',
    appId: '1:348842135775:ios:301958033ece8f2b4c196a',
    messagingSenderId: '348842135775',
    projectId: 'todolistapp-1b108',
    storageBucket: 'todolistapp-1b108.firebasestorage.app',
    iosBundleId: 'com.example.myApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCZowiQJQEHAgDh6ApWISY2ohY9jn5Kn4s',
    appId: '1:348842135775:web:c48de16b3b7311a54c196a',
    messagingSenderId: '348842135775',
    projectId: 'todolistapp-1b108',
    authDomain: 'todolistapp-1b108.firebaseapp.com',
    storageBucket: 'todolistapp-1b108.firebasestorage.app',
  );
}
