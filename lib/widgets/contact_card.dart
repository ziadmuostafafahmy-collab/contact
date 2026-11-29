import 'dart:io';
import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/contact.dart';
import 'contact_info_row.dart';

class ContactCard extends StatelessWidget {
  final Contact contact;
  final VoidCallback onDelete;

  const ContactCard({super.key, required this.contact, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        color: AppColors.gold,
        child: Column(
          children: [

            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  contact.imagePath == null
                      ? Container(
                    color: AppColors.darkBlue,
                    child: const Icon(
                      Icons.person,
                      size: 64,
                      color: AppColors.gold,
                    ),
                  )
                      : Image.file(File(contact.imagePath!), fit: BoxFit.cover),
                  Positioned(
                    left: 8,
                    bottom: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        contact.name,
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.darkBlue,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),


            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  ContactInfoRow(icon: Icons.email, text: contact.email),
                  const SizedBox(height: 4),
                  ContactInfoRow(icon: Icons.phone, text: contact.phone),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: onDelete,
                      icon: const Icon(Icons.delete, size: 14),
                      label: const Text('Delete'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.red,
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        textStyle: const TextStyle(fontSize: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}