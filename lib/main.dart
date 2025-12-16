import 'package:flutter/material.dart';
import 'google_gis_button.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const webClientId =
      "Put_Your_Web_Client_ID_Here.apps.googleusercontent.com";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Google GIS Test (Credential JWT)")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: GoogleGisButton(
            webClientId: webClientId,
            onCredential: (jwt) {
              debugPrint("✅ ID Token (credential JWT): $jwt");
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Got credential JWT ✅ (check console)")),
              );
            },
          ),
        ),
      ),
    );
  }
}
