import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart'; // 引入套件

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const QrGeneratorScreen(),
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
    );
  }
}

class QrGeneratorScreen extends StatefulWidget {
  const QrGeneratorScreen({super.key});

  @override
  State<QrGeneratorScreen> createState() => _QrGeneratorScreenState();
}

class _QrGeneratorScreenState extends State<QrGeneratorScreen> {
  String data = ''; // 用來儲存輸入的 URL

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('URL 轉 QR Code')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: '輸入網址 (URL)',
                border: OutlineInputBorder(),
                hintText: 'https://example.com',
              ),
              onChanged: (value) {
                setState(() => data = value); // 即時更新 QR Code
              },
            ),
            const SizedBox(height: 40),
            if (data.isNotEmpty)
              QrImageView(
                data: data,
                version: QrVersions.auto,
                size: 250.0,
                backgroundColor: Colors.white,
              )
            else
              const Text('請輸入內容來產生 QR Code'),
          ],
        ),
      ),
    );
  }
}
