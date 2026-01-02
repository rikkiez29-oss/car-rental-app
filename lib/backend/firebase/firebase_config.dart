import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBoEhss9UqTaxP4pKgwPy8_AurbXygUrag",
            authDomain: "car-rental-h-c-i-s9lro4.firebaseapp.com",
            projectId: "car-rental-h-c-i-s9lro4",
            storageBucket: "car-rental-h-c-i-s9lro4.firebasestorage.app",
            messagingSenderId: "292644604824",
            appId: "1:292644604824:web:78e6150a5f12cccf7979ed",
            measurementId: "G-T4ZXJRVP1M"));
  } else {
    await Firebase.initializeApp();
  }
}
