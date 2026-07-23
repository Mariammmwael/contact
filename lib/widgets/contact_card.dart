import 'package:contact/core/my_color.dart';
import 'package:contact/model/contact_model.dart';
import 'package:flutter/material.dart';

class ContactCard extends StatelessWidget {
  final ContactModel contact;
  final VoidCallback? onDelete;

  const ContactCard({super.key, required this.contact, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: MyColor.goldColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: contact.image == null
                        ? Image.asset(
                            "assets/images/image_picker.png",
                            fit: BoxFit.cover,
                          )
                        : Image.file(contact.image!, fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  left: 8,
                  bottom: 8,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: MyColor.goldColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      contact.name,
                      style: const TextStyle(
                        color: MyColor.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(4),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.email),
                    SizedBox(width: 6),
                    Expanded(child: Text(contact.email)),
                  ],
                ),

                SizedBox(height: 5),

                Row(
                  children: [
                    Icon(Icons.phone),
                    SizedBox(width: 6),
                    Expanded(child: Text(contact.phone)),
                  ],
                ),

                SizedBox(height: 5),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: onDelete,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: MyColor.wihteColor,
                    ),
                    icon: Icon(Icons.delete),
                    label: Text("Delete"),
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
