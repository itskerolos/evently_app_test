import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
 static Future<User?> signUpWithEmailAndPassword(
      String email ,
      String password,
      String displayName,
      ) async{
    UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
  await userCredential.user?.updateDisplayName(displayName);
  await userCredential.user?.sendEmailVerification();
  return userCredential.user;
  }

  static Future<User?> signInWithEmailAndPassword(
      String email,
      String password
      )async{
    UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
 return userCredential.user;
 }
 static bool isUserLoggedIn(){
   print(FirebaseAuth.instance.currentUser?.email);
   return FirebaseAuth.instance.currentUser != null;
 }
}