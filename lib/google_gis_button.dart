// ignore_for_file: avoid_web_libraries_in_flutter

import 'dart:html' as html;
import 'dart:ui_web' as ui;

import 'package:flutter/material.dart';
import 'package:google_identity_services_web/id.dart' as gis;
import 'package:google_identity_services_web/loader.dart' as loader;

class GoogleGisButton extends StatefulWidget {
  const GoogleGisButton({
    super.key,
    required this.webClientId,
    required this.onCredential,
  });

  final String webClientId;
  final void Function(String credentialJwt) onCredential;

  @override
  State<GoogleGisButton> createState() => _GoogleGisButtonState();
}

class _GoogleGisButtonState extends State<GoogleGisButton> {
  late final String _viewType;
  late final html.DivElement _container;

  @override
  void initState() {
    super.initState();

    _viewType = 'google-gis-btn-${DateTime.now().microsecondsSinceEpoch}';
    _container = html.DivElement()
      ..style.width = '100%'
      ..style.height = '48px';

    // ✅ Flutter 3.22+ correct registry
    ui.platformViewRegistry.registerViewFactory(
      _viewType,
      (int viewId) => _container,
    );

    _init();
  }

  Future<void> _init() async {
    await loader.loadWebSdk();

    gis.id.initialize(
      gis.IdConfiguration(
        client_id: widget.webClientId,
        callback: (gis.CredentialResponse resp) {
          final jwt = resp.credential;
          if (jwt != null && jwt.isNotEmpty) {
            widget.onCredential(jwt);
          }
        },
      ),
    );

    gis.id.renderButton(
      _container,
      gis.GsiButtonConfiguration(
        theme: gis.ButtonTheme.outline,
        size: gis.ButtonSize.large,
        text: gis.ButtonText.continue_with,
        width: 420,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      width: double.infinity,
      child: HtmlElementView(viewType: _viewType),
    );
  }
}
