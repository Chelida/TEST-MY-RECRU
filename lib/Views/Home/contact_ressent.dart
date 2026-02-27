import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:my_recru/Views/Home/creation_contact.dart';
import 'package:my_recru/Views/Home/detailContact.dart';
import 'package:my_recru/Widget/main_scarfold.dart';
import 'package:my_recru/constant.dart';

class RecentContactsPage extends StatefulWidget {
  const RecentContactsPage({super.key});

  @override
  State<RecentContactsPage> createState() => _RecentContactsPageState();
}

class _RecentContactsPageState extends State<RecentContactsPage> {
  bool _showList = false;

  final List<Map<String, dynamic>> _recentContacts = [
    {
      'name': 'Koné Christian',
      'photo': 'images/imageA.png',
      'lastContact': 'Il y a 2 heures',
    },
    {
      'name': 'Souppkafo Christian',
      'photo': 'images/imageB.png',
      'lastContact': 'Hier',
    },
    {
      'name': 'Paynah Koffi',
      'photo': 'images/imageC.png',
      'lastContact': 'Il y a 3 jours',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 360;

    return MainScaffold(
      currentIndex: 1,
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
                        'Rechercher dans les récents',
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
                    ? _buildRecentList()
                    : _buildEmptyRecentState(),
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _recentContacts.length,
      itemBuilder: (context, index) {
        final contact = _recentContacts[index];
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
            subtitle: Text(
              contact['lastContact']!,
              style: const TextStyle(color: Colors.grey),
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

  Widget _buildEmptyRecentState() {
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
                'récents est vide',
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
            FontAwesomeIcons.clockRotateLeft,
            size: 80,
            color: MyConstant.secondColor,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}