import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:my_recru/Views/Home/creation_contact.dart';
import 'package:my_recru/Views/Home/detailContact.dart';
import 'package:my_recru/Widget/main_scarfold.dart';
import 'package:my_recru/constant.dart';

class ListContact extends StatefulWidget {
  const ListContact({super.key});

  @override
  State<ListContact> createState() => _ListContactState();
}

class _ListContactState extends State<ListContact> {
  bool _showList = true;

  final List<Map<String, dynamic>> _contacts = [
    {'name': 'Koné Christian', 'photo': 'images/imageA.png'},
    {'name': 'Souppkafo Christian', 'photo': 'images/imageB.png'},
    {'name': 'Paynah Koffi', 'photo': 'images/imageC.png'},
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 360;

    return MainScaffold(
      currentIndex: 2,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: screenHeight * 0.02),

              Image.asset(
                'images/logo_RC.png',
                height: 60,
                width: 120,
                fit: BoxFit.cover,
              ),

              SizedBox(height: screenHeight * 0.02),
              InkWell(
                onTap: () {
                  setState(() {
                    _showList = !_showList;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  decoration: BoxDecoration(
                    color: MyConstant.secondColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: MyConstant.primaryColor),
                      const SizedBox(width: 12),
                      Text(
                        'Rechercher dans les contacts',
                        style: TextStyle(fontSize: 16, color: MyConstant.primaryColor),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              InkWell(
                onTap: () {
                  Get.to(() => const CreationContact());
                },
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(width: 1, color: MyConstant.primaryColor),
                  ),
                  child: Text(
                    'Créer un contact',
                    style: TextStyle(fontSize: 16, color: MyConstant.primaryColor),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: child,
                ),
                child: _showList
                    ? _buildContactList()
                    : _buildEmptyState(),
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _contacts.length,
      itemBuilder: (context, index) {
        final contact = _contacts[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(contact['photo']!),
            ),
            title: Text(
              contact['name']!,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: MyConstant.primaryColor,
              ),
            ),
            subtitle: const Text(
              'Dernière interaction : 2 jours',
              style: TextStyle(color: Colors.grey),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),

            onTap: () {
              Get.to(() => DetailContact());
            },
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            children: [
              Text(
                'Votre liste de',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'contacts est vide',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Icon(
            FontAwesomeIcons.circleExclamation,
            size: 80,
            color: MyConstant.secondColor,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}