import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:my_recru/Views/Home/Carte_page.dart';
import 'package:my_recru/Views/Home/contact_favori.dart';
import 'package:my_recru/Views/Home/creation_contact.dart';
import 'package:my_recru/constant.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon:  Icon(Icons.menu, color: MyConstant.primaryColor, size: 28),
          onPressed: () {
          },
        ),
        centerTitle: true,
        title: Image.asset(width: 30,height: 30,"images/log.png",fit: BoxFit.contain,),
        actions: [
          Image.asset(
            height: 70,
            width: 70,
            "images/1.png",fit: BoxFit.cover,),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),

              RichText(
                text:  TextSpan(
                  children: [
                    TextSpan(
                      text: 'Bonjour Christian ,',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: MyConstant.primaryColor,
                      ),
                    ),
  
                  ],
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Bienvenue dans votre outil de gestion des contacts',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 28),

              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'images/profile.png',
                    height: 200,
                    width: Get.width/1.2,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 10),
              InkWell(
                onTap: () {
                  Get.to(CartePage());
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F5F6),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: MyConstant.primaryColor,width: 1)
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child:  Text(
                          'Scanner le code QR pour ajouter un contact',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: MyConstant.primaryColor,
                          ),
                        ),
                      ),
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                    
                        ),
                        child:  Center(
                          child: Icon(
                            Icons.qr_code_2_rounded,
                            size: 40,
                            color: MyConstant.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

                InkWell(
                  onTap: () {
                    Get.to(FavorisPage());
                  },
                  child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: MyConstant.secondColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child:  Text(
                          'Voir la liste des contacts',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: MyConstant.primaryColor,
                          ),
                        ),
                      ),
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                        
                        ),
                        child:  Center(
                          child: Icon(
                            FontAwesomeIcons.arrowDown,
                            size: 40,
                            color: MyConstant.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  ),
                ),
              const SizedBox(height: 10),

              InkWell(
                onTap: () {
                  Get.to(CreationContact());
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: MyConstant.primaryColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child:  Text(
                          'Créer un contact',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white
                          ),
                        ),
                      ),
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(width: 2,color:Colors.white)
                        ),
                        child:  Center(
                          child: Icon(
                            FontAwesomeIcons.user,
                            size: 40,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}