import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class ExecutiveDialog extends StatefulWidget {
  final ValueChanged<Map<String, String>> onSubmit;

  const ExecutiveDialog({super.key, required this.onSubmit});

  @override
  State<ExecutiveDialog> createState() => _ExecutiveDialogState();
}

class _ExecutiveDialogState extends State<ExecutiveDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSubmit({
        'name': _nameController.text.trim(),
        'email': _emailController.text.trim(),
        'phone': _phoneController.text.trim(),
        'location': _locationController.text.trim().isEmpty
            ? 'Anna Nagar, Chennai'
            : _locationController.text.trim(),
      });
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 480,
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Add Executive',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Executive Name', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _nameController,
                validator: (val) => val == null || val.trim().isEmpty ? 'Name required' : null,
                decoration: const InputDecoration(
                  hintText: 'e.g. Abdul Rahman',
                ),
              ),
              const SizedBox(height: 16),
              const Text('Email', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _emailController,
                validator: (val) => val == null || val.trim().isEmpty ? 'Email required' : null,
                decoration: const InputDecoration(
                  hintText: 'e.g. abdul@jamaath.org',
                ),
              ),
              const SizedBox(height: 16),
              const Text('Phone Number', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _phoneController,
                validator: (val) => val == null || val.trim().isEmpty ? 'Phone required' : null,
                decoration: const InputDecoration(
                  hintText: 'e.g. +91 98888 88888',
                ),
              ),
              const SizedBox(height: 16),
              const Text('Assigned Location', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
              const SizedBox(height: 6),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  hintText: 'e.g. Anna Nagar, Chennai',
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Add Executive'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
