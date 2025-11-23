import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../providers/ppt_provider.dart';
import '../../data/models/ppt_request_model.dart';
import '../ppt/ppt_result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final topic = TextEditingController();
  String template = 'bullet-point1';

  @override
  void dispose() {
    topic.dispose();
    super.dispose();
  }

  Future<void> generate() async {
    if (topic.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a topic")),
      );
      return;
    }

    final ppt = context.read<PptProvider>();

    const accessId = "demo_access_id";

    final req = PptRequest(
      topic: topic.text.trim(),
      email: Supabase.instance.client.auth.currentUser?.email ?? "test@email.com",
      accessId: accessId,
      template: template,
    );

    await ppt.generate(req);

    if (!mounted) return;

    if (ppt.generatedUrl != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PptResultScreen(url: ppt.generatedUrl!),
        ),
      );
    } else if (ppt.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ppt.error!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ppt = context.watch<PptProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Slide Generator"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Supabase.instance.client.auth.signOut();
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: topic,
              decoration: const InputDecoration(
                labelText: "Enter topic",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: template,
              decoration: const InputDecoration(
                labelText: "Template",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'bullet-point1', child: Text("Default")),
                DropdownMenuItem(value: 'ed-bullet-point1', child: Text("Editable")),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => template = value);
                }
              },
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: ppt.isLoading ? null : generate,
              child: ppt.isLoading
                  ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
                  : const Text("Generate"),
            ),
          ],
        ),
      ),
    );
  }
}
