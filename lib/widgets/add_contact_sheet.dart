import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../core/app_colors.dart';
import '../models/contact.dart';
import 'app_text_field.dart';
import 'gold_button.dart';
import 'image_picker_box.dart';
import 'preview_line.dart';

class AddContactSheet extends StatefulWidget {
  const AddContactSheet({super.key});

  static Future<Contact?> show(BuildContext context) {
    return showModalBottomSheet<Contact>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.darkBlue,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const AddContactSheet(),
    );
  }

  @override
  State<AddContactSheet> createState() => AddContactSheetState();
}

class AddContactSheetState extends State<AddContactSheet> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();

  String? imagePath;

  @override
  void initState() {
    super.initState();
    name.addListener(refresh);
    email.addListener(refresh);
    phone.addListener(refresh);
  }

  void refresh() => setState(() {});

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    phone.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final file = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() => imagePath = file.path);
    }
  }

  void submit() {
    if (!formKey.currentState!.validate()) return;

    Navigator.pop(
      context,
      Contact(
        name: name.text.trim(),
        email: email.text.trim(),
        phone: phone.text.trim(),
        imagePath: imagePath,
      ),
    );
  }

  String? required(String? v, String message) =>
      (v == null || v.trim().isEmpty) ? message : null;

  @override
  Widget build(BuildContext context) {

    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottomInset),
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ImagePickerBox(imagePath: imagePath, onTap: pickImage),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        PreviewLine(text: name.text, placeholder: 'User Name'),
                        const SizedBox(height: 8),
                        PreviewLine(
                          text: email.text,
                          placeholder: 'example@email.com',
                        ),
                        const SizedBox(height: 8),
                        PreviewLine(
                          text: phone.text,
                          placeholder: '+200000000000',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              AppTextField(
                hint: 'Enter User Name',
                controller: name,
                validator: (v) => required(v, 'Please enter a name'),
              ),
              const SizedBox(height: 12),
              AppTextField(
                hint: 'Enter User Email',
                controller: email,
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (required(v, 'x') != null) return 'Please enter an email';
                  final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                      .hasMatch(v!.trim());
                  return ok ? null : 'Enter a valid email';
                },
              ),
              const SizedBox(height: 12),
              AppTextField(
                hint: 'Enter User Phone',
                controller: phone,
                keyboardType: TextInputType.phone,
                validator: (v) {
                  if (required(v, 'x') != null) return 'Please enter a phone';
                  final ok = RegExp(r'^\+?\d{7,15}$').hasMatch(v!.trim());
                  return ok ? null : 'Enter a valid phone number';
                },
              ),
              const SizedBox(height: 24),

              GoldButton(title: 'Enter user', onPressed: submit),
            ],
          ),
        ),
      ),
    );
  }
}