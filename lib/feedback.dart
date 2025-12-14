import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController feedbackCtrl = TextEditingController();

  bool isLoading = false;

  Future<void> submitFeedback() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      await FirebaseFirestore.instance.collection('feedbacks').add({
        "name": nameCtrl.text.trim(),
        "feedback": feedbackCtrl.text.trim(),
        "timestamp": DateTime.now(),
      });

      setState(() => isLoading = false);

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Thank You!"),
          content: const Text("Your feedback has been submitted."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );

      nameCtrl.clear();
      feedbackCtrl.clear();
    } catch (e) {
      setState(() => isLoading = false);

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text("Feedback"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "We value your feedback!",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),

              const SizedBox(height: 20),

              // Name
              TextFormField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: "Your Name",
                  border: OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) =>
                value!.isEmpty ? "Please enter your name" : null,
              ),

              const SizedBox(height: 20),

              // Feedback
              TextFormField(
                controller: feedbackCtrl,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: "Write Feedback",
                  border: OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.feedback),
                ),
                validator: (value) =>
                value!.isEmpty ? "Please write feedback" : null,
              ),

              const SizedBox(height: 30),

              // Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : submitFeedback,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                    "Submit Feedback",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
