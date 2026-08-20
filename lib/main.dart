import 'package:flutter/material.dart';
import 'package:flutter_webview_plugin/flutter_webview_plugin.dart';

void main() {
  // ضمان تشغيل عناصر الويب
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ISNADWebsite());
}

class ISNADWebsite extends StatelessWidget {
  const ISNADWebsite({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ISNAD International Center',
      theme: ThemeData(
        primaryColor: const Color(0xFF6d0f52), // اللون الأساسي لموقعك
      ),
      home: const WebViewer(),
    );
  }
}

class WebViewer extends StatefulWidget {
  const WebViewer({super.key});

  @override
  State<WebViewer> createState() => _WebViewerState();
}

class _WebViewerState extends State<WebViewer> {
  final FlutterWebviewPlugin _webviewPlugin = FlutterWebviewPlugin();

  @override
  void initState() {
    super.initState();
    // إخفاء شريط الحالة للأندرويد لجعل الموقع ملء الشاشة
    _webviewPlugin.clearCache();
    _webviewPlugin.cleanCookies();
  }

  @override
  void dispose() {
    _webviewPlugin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WebviewScaffold(
      url: 'index.html', // يشير مباشرة للصفحة التي وضعتها في مجلد web
      appBar: AppBar(
        backgroundColor: const Color(0xFF6d0f52),
        title: const Text(
          'ISNAD International Center',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      withJavascript: true, // تشغيل الجافا سكربت (مهم جداً للكاونتر وغيره)
      withLocalStorage: true,
      hidden: true, 
      initialChild: const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF6d0f52),
        ),
      ),
    );
  }
}