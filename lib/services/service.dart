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
      // هنا يمكنك طباعة الخطأ أو إظهاره للمستخدم (مثلاً: الإيميل مستخدم مسبقاً)
      print('خطأ في التسجيل: ${e.message}');
      rethrow; // لإرسال الخطأ للواجهة وعرضه في الـ UI
    } catch (e) {
      print('خطأ غير متوقع: $e');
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
      // هنا يظهر خطأ إذا كانت كلمة المرور خاطئة أو الإيميل غير موجود
      print('خطأ في تسجيل الدخول: ${e.message}');
      rethrow;
    } catch (e) {
      print('خطأ غير متوقع: $e');
      return null;
    }
  }
}