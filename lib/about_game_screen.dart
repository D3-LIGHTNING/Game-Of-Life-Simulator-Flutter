import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class AboutGameScreen extends StatefulWidget {
  const AboutGameScreen({super.key});

  @override
  State<AboutGameScreen> createState() => _AboutGameScreenState();
}

class _AboutGameScreenState extends State<AboutGameScreen> {
  late final WebViewController controller;

  @override
  void initState() {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(
        Uri.parse('https://en.wikipedia.org/wiki/Conway%27s_Game_of_Life'),
      );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: WebViewWidget(controller: controller));
  }
}
