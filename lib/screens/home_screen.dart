import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../models/contact.dart';
import '../../widgets/add_contact_sheet.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/contact_card.dart';
import '../../widgets/empty_contacts_view.dart';
import '../../widgets/round_fab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int maxContacts = 100;
  final List<Contact> contacts = [];

  Future<void> addContact() async {
    final contact = await AddContactSheet.show(context);
    if (contact != null) {
      setState(() => contacts.add(contact));
    }
  }

  void deleteAt(int index) => setState(() => contacts.removeAt(index));

  void deleteLast() => setState(() => contacts.removeLast());

  @override
  Widget build(BuildContext context) {
    final canAdd = contacts.length < maxContacts;
    final canDelete = contacts.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 16,
        title: const AppLogo(height: 36),
      ),

      body: contacts.isEmpty
          ? const Center(child: EmptyContactsView())
          : GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 160),
        itemCount: contacts.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.68,
        ),
        itemBuilder: (_, i) => ContactCard(
          contact: contacts[i],
          onDelete: () => deleteAt(i),
        ),
      ),

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (canDelete)
            RoundFab(
              icon: Icons.delete,
              backgroundColor: AppColors.red,
              iconColor: AppColors.white,
              onPressed: deleteLast,
            ),
          if (canDelete && canAdd)
            const SizedBox(height: 12),
          if (canAdd)
            RoundFab(
              icon: Icons.add,
              backgroundColor: AppColors.gold,
              iconColor: AppColors.darkBlue,
              onPressed: addContact,
            ),
        ],
      ),
    );
  }
}