import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const ClorexaApp());
}

class ClorexaApp extends StatelessWidget {
  const ClorexaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ClorexaHome(),
    );
  }
}

class ClorexaHome extends StatefulWidget {
  const ClorexaHome({super.key});

  @override
  State<ClorexaHome> createState() => _ClorexaHomeState();
}

class _ClorexaHomeState extends State<ClorexaHome> {
  late final WebViewController controller;
  int index = 0;

  final List<String> urls = [
    'https://clorexahost.in',
    'https://billing.clorexahost.in',
    'https://panel.clorexa.host',
  ];

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(urls[0]));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clorexa Hosting')),
      body: WebViewWidget(controller: controller),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) {
          setState(() => index = i);
          controller.loadRequest(Uri.parse(urls[i]));
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.payment), label: 'Billing'),
          BottomNavigationBarItem(icon: Icon(Icons.dns), label: 'Panel'),
        ],
      ),
    );
  }
}
