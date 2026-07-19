import 'dart:io';

import 'package:contact/model/contact_model.dart';
import 'package:contact/widgets/contactpreviewcard.dart';
import 'package:contact/widgets/custom_button.dart';
import 'package:contact/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  File? selectedImage;

  Future<void> pickImage() async {
    final picker = ImagePicker();

    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Contactpreviewcard(
              name: nameController.text,
              email: emailController.text,
              phone: phoneController.text,
              image: selectedImage,
              onImageTap: pickImage,
            ),

            const SizedBox(height: 16),

            CustomTextField(
              hint: "Enter User Name",
              controller: nameController,
            ),

            const SizedBox(height: 16),

            CustomTextField(
              hint: "Enter User Email",
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 16),

            CustomTextField(
              hint: "Enter User Phone",
              controller: phoneController,
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 16),

            CustomButton(
              text: "Enter User",
              onPressed: () {
                Navigator.pop(
                  context,
                  ContactModel(
                    name: nameController.text,
                    email: emailController.text,
                    phone: phoneController.text,
                    image: selectedImage,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
