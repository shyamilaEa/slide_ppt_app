import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class PptResultScreen extends StatefulWidget {
  final String url;
  const PptResultScreen({super.key, required this.url});

  @override
  State<PptResultScreen> createState() => _PptResultScreenState();
}

class _PptResultScreenState extends State<PptResultScreen> {
  String? localPath;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    downloadFile();
  }

  Future<void> downloadFile() async {
    final res = await http.get(Uri.parse(widget.url));
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/output.pdf');

    await file.writeAsBytes(res.bodyBytes);

    setState(() {
      localPath = file.path;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Preview")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : PDFView(filePath: localPath!),
    );
  }
}
