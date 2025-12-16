import 'package:google_sign_in/google_sign_in.dart';

final GoogleSignIn googleSignIn = GoogleSignIn(
  clientId:
      "put_your_web_client_id_here.apps.googleusercontent.com",
  scopes: [
    'email',
    'profile',
  ],
);

Future<void> testGoogleLogin() async {
  try {
    final account = await googleSignIn.signIn();
    if (account == null) {
      print("❌ User cancelled Google login");
      return;
    }

    final auth = await account.authentication;

    print("✅ GOOGLE LOGIN SUCCESS");
    print("Name: ${account.displayName}");
    print("Email: ${account.email}");
    print("ID Token: ${auth.idToken}");
    print("Access Token: ${auth.accessToken}");
  } catch (e) {
    print("🔥 Google login error: $e");
  }
}
