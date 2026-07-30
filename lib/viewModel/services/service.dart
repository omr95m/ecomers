// import 'package:firebase_auth/firebase_auth.dart';

// class Auth{
//   final _auth=FirebaseAuth.instance;
//   Future <UserCredential>siginUp(String email,String password)async{
//     final userCredential=await _auth.createUserWithEmailAndPassword(email: email, password: password);
//     return userCredential;
//   }
//    Future <UserCredential>login(String email,String password)async{
//     final userCredential=await _auth.signInWithEmailAndPassword(email: email, password: password);
//     return userCredential;
//   }

// }
import 'package:firebase_auth/firebase_auth.dart';

class Auth {
  final _auth = FirebaseAuth.instance;

  // تسجيل حساب جديد
  Future<UserCredential?> siginUp(String email, String password) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      rethrow;
    } catch (e) {
      return null;
    }
  }

  // تسجيل الدخول
  Future<UserCredential?> login(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      rethrow;
    } catch (e) {
      return null;
    }
  }
}

