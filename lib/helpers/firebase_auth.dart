import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AppFirebaseAuth {
  FirebaseAuth _auth=FirebaseAuth.instance;
  User? user=null;
  AppFirebaseAuth._();
  static AppFirebaseAuth? _appFirebaseAuth;
  static AppFirebaseAuth get getInstance{
    if(_appFirebaseAuth==null)
      _appFirebaseAuth=AppFirebaseAuth._();
    return _appFirebaseAuth!;
  }


  loginBYGmail()async{
    GoogleSignIn.instance.initialize(clientId:"11956791159-71j7hleuif3cgmj0mp7l5fol9jc7ar0v.apps.googleusercontent.com" );
    GoogleSignInAccount? googleUser=await GoogleSignIn.instance.authenticate(scopeHint:['email','profil']);
    GoogleSignInAuthentication googleAuth= googleUser.authentication;
    final credential=GoogleAuthProvider.credential(idToken: googleAuth.idToken);
    FirebaseAuth.instance.signInWithCredential(credential);
  }
}