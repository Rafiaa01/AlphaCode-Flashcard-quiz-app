import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class AddEditScreen extends StatefulWidget {
  final Flashcard? card;

  const AddEditScreen({super.key, this.card});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  late TextEditingController _questionCtrl;
  late TextEditingController _answerCtrl;
  final _formKey = GlobalKey<FormState>();

  bool get _isEditing => widget.card != null;

  @override
  void initState() {
    super.initState();
    _questionCtrl = TextEditingController(text: widget.card?.question ?? '');
    _answerCtrl = TextEditingController(text: widget.card?.answer ?? '');
  }

  @override
  void dispose() {
    _questionCtrl.dispose();
    _answerCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(
        context,
        Flashcard(
          question: _questionCtrl.text.trim(),
          answer: _answerCtrl.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        title: Text(
          _isEditing ? '✏️ Edit Card' : '➕ Add Card',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              _buildLabel('Question', Icons.help_outline, const Color(0xFF6C63FF)),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _questionCtrl,
                hint: 'Enter your question here...',
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Question cannot be empty' : null,
                maxLines: 4,
              ),
              const SizedBox(height: 24),
              _buildLabel('Answer', Icons.lightbulb_outline, Colors.orange),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _answerCtrl,
                hint: 'Enter the answer here...',
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Answer cannot be empty' : null,
                maxLines: 5,
              ),
              const SizedBox(height: 36),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _save,
                  icon: Icon(_isEditing ? Icons.save : Icons.add_circle_outline),
                  label: Text(
                    _isEditing ? 'Save Changes' : 'Add Flashcard',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required String? Function(String?) validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black38),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        contentPadding: const EdgeInsets.all(16),
      ),
    );
  }
}
