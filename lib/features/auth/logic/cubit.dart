import 'package:app_notes/features/auth/logic/state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthCubit extends Cubit<AuthStates> {
  AuthCubit() : super(AuthInitialState());

  Future signUp({
    required String userEmail,
    required String userPass,
    required String userName,
  }) async {
    emit(AuthLoadingState());
    try {
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: userEmail,
        password: userPass,
      );
      await userCredential.user?.updateDisplayName(userName);
      emit(AuthSuccessState());
    } catch (e) {
      print("==============SignUp Error $e");
      emit(AuthErrorState(em: e.toString()));
    }
  }

  Future login({
    required String userEmail,
    required String userPass,
  }) async {
    emit(AuthLoadingState());
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: userEmail,
        password: userPass,
      );
      emit(AuthSuccessState());
    } catch (e) {
      print("==============SignUp Error $e");
      emit(AuthErrorState(em: e.toString()));}}





Future googleSignIn() async {
emit(AuthLoadingState());
try {
//1- show google accounts dialog
final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
if (googleUser == null) {
emit(AuthErrorState(em: "Google Sign In Was Canceled"));
return;
}
// 2 - create access and id token
// 3 - pass it tom firebase auth
final GoogleSignInAuthentication googleAuth =
await googleUser.authentication;
final credential = GoogleAuthProvider.credential(
idToken: googleAuth.idToken,
accessToken: googleAuth.accessToken,
);
await FirebaseAuth.instance.signInWithCredential(credential);
emit(AuthSuccessState());
}


catch (e) {
print("=============== Google SIgn In Error $e");
emit(AuthErrorState(em: e.toString()));
    }
  }
  Future<void> logOut() async {
    emit(AuthLoadingState());
    try {
      // 1. تسجيل الخروج من فيربيز
      await FirebaseAuth.instance.signOut();

      // 2. تصفير كاش جوجل تماماً عشان يظهر الدايلوج المرة الجاية
      final GoogleSignIn googleSignIn = GoogleSignIn();
      if (await googleSignIn.isSignedIn()) {
        await googleSignIn.signOut();
        await googleSignIn.disconnect();
      }

      emit(AuthInitialState()); // نرجع الحالة للبداية بعد الخروج
    } catch (e) {
      print("=============== LogOut Error $e");
      emit(AuthErrorState(em: e.toString()));
    }
  }

}