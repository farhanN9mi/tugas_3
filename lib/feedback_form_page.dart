import 'package:flutter/material.dart';
import 'models/feedback_model.dart'; // nanti kita buat file ini juga

class FeedbackFormPage extends StatefulWidget {
  const FeedbackFormPage({super.key});

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _feedback = FeedbackModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Feedback'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Nama Lengkap'),
                onSaved: (value) => _feedback.nama = value ?? '',
                validator: (value) =>
                    value == null || value.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                onSaved: (value) => _feedback.email = value ?? '',
                validator: (value) =>
                    value == null || !value.contains('@') ? 'Email tidak valid' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Pesan / Feedback'),
                maxLines: 3,
                onSaved: (value) => _feedback.pesan = value ?? '',
                validator: (value) =>
                    value == null || value.isEmpty ? 'Pesan wajib diisi' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Feedback berhasil dikirim!')),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text('Kirim Feedback'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
