import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

// 1. 앱의 시작점인 main 함수가 반드시 필요합니다.
void main() {
  runApp(
    const MaterialApp(
      home: MyWebViewScreen(), // 여기서 우리가 만든 웹뷰 화면을 실행합니다.
    ),
  );
}

// 2. 웹뷰 화면 정의
class MyWebViewScreen extends StatefulWidget {
  const MyWebViewScreen({super.key});

  @override
  State<MyWebViewScreen> createState() => _MyWebViewScreenState();
}

class _MyWebViewScreenState extends State<MyWebViewScreen> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    // 웹뷰 컨트롤러 초기화
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // 로딩 중일 때 처리 (필요 시)
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
        ),
      )
      ..loadRequest(Uri.parse('https://flutter.dev'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('내 앱 안의 웹뷰')),
      body: WebViewWidget(controller: controller),
    );
  }
}
