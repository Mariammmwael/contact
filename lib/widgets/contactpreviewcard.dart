import 'dart:io';
import 'package:flutter/material.dart';

class Contactpreviewcard extends StatelessWidget {
  final String name;
  final String email;
  final String phone;
  final File? image;
  final VoidCallback? onImageTap;

  const Contactpreviewcard({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
    this.image,
    this.onImageTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color(0xff29384D),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onImageTap,
            child: Container(
              width: 120,
              height: 110,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xffFFF1D4)),
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: image == null
                    ? Image.asset(
                        "assets/images/image_picker.png",
                        fit: BoxFit.cover,
                      )
                    : Image.file(image!, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name.isEmpty ? "User Name" : name,
                  style: const TextStyle(
                    color: Color(0xffFFF1D4),
                    fontSize: 16,
                  ),
                ),
                const Divider(color: Color(0xffFFF1D4)),
                Text(
                  email.isEmpty ? "example@email.com" : email,
                  style: const TextStyle(
                    color: Color(0xffFFF1D4),
                    fontSize: 16,
                  ),
                ),
                const Divider(color: Color(0xffFFF1D4)),
                Text(
                  phone.isEmpty ? "+20000000000" : phone,
                  style: const TextStyle(
                    color: Color(0xffFFF1D4),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
