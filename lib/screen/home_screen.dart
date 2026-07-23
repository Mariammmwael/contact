import 'package:contact/core/my_color.dart';
import 'package:contact/model/contact_model.dart';
import 'package:contact/screen/addcontactscreen.dart';
import 'package:contact/widgets/contact_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ContactModel> contacts = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.primaryColor,
      appBar: AppBar(
        backgroundColor: MyColor.primaryColor,
        title: const Padding(
          padding: EdgeInsets.all(16),
          child: Image(
            image: AssetImage('assets/images/logo_route.png'),
            height: 39,
          ),
        ),
      ),
      body: contacts.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Image(
                    image: AssetImage('assets/images/empty_contact.png'),
                    height: 368,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'There is No Contacts Added Here',
                    style: TextStyle(color: MyColor.goldColor, fontSize: 20),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                itemCount: contacts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  return ContactCard(
                    contact: contacts[index],
                    onDelete: () {
                      setState(() {
                        contacts.removeAt(index);
                      });
                    },
                  );
                },
              ),
            ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (contacts.isNotEmpty)
            FloatingActionButton(
              heroTag: "delete",
              backgroundColor: Colors.red,
              onPressed: () {
                setState(() {
                  contacts.removeLast();
                });
              },
              child: const Icon(Icons.delete, color: MyColor.wihteColor),
            ),

          const SizedBox(height: 16),

          FloatingActionButton(
            heroTag: "add",
            backgroundColor: MyColor.goldColor,
            child: const Icon(Icons.add, color: MyColor.primaryColor),
            onPressed: () async {
              final ContactModel? contact =
                  await showModalBottomSheet<ContactModel>(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: MyColor.primaryColor,
                    builder: (_) => const AddContactScreen(),
                  );

              if (contact != null) {
                setState(() {
                  contacts.add(contact);
                });
              }
            },
          ),
        ],
      ),
    );
  }
}
