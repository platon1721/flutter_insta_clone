import 'package:firebase_auth/firebase_auth.dart';
import 'package:instagram_clone/state/auth/models/auth_result.dart';
import 'package:instagram_clone/typedef/user_id.dart';


class Authenticator {

  const Authenticator();

  // function
  // bool isAlreadyLoggedIn() {
  //   return FirebaseAuth.instance.currentUser != null;
  // }

  // getter
  bool get isAlreadyLoggedIn => userId != null;

  UserId? get userId => FirebaseAuth.instance.currentUser?.uid;

  Future<void> logOut() async {
    print('logOut');
    await FirebaseAuth.instance.signOut();
  }

  Future<AuthResult> loginWithEmailAndPassword(String email, String password) async  {
    print ('Logging in with email and password');

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email, password: password);
      return AuthResult.success;
    }
    catch (e){
      print("Error logging with email and password! $e");
      return AuthResult.failure;
    }
  }
}