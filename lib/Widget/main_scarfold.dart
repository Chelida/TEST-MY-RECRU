import 'package:floating_bottom_navigation_bar/floating_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_recru/Views/Home/contact_favori.dart';
import 'package:my_recru/Views/Home/contact_ressent.dart';
import 'package:my_recru/Views/Home/liste_contact.dart';
import 'package:my_recru/constant.dart';

class MainScaffold extends StatefulWidget {
  final Widget body;
  final int currentIndex;

  const MainScaffold({
    super.key,
    required this.body,
    required this.currentIndex,
  });

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  void _onItemTapped(int index) {
    if (index == widget.currentIndex) return;

    switch (index) {
      case 0:
        Get.to(FavorisPage());
        break;
      case 1:
        Get.to(RecentContactsPage());
        break;
      case 2:
        Get.to(ListContact());
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      extendBody: true,
      body: widget.body,

      bottomNavigationBar: Padding(
        padding:  EdgeInsets.only(left: 20,right: 20,bottom: 20),
        child: FloatingNavbar(
          backgroundColor: MyConstant.secondColor,
          selectedItemColor: MyConstant.primaryColor,
          unselectedItemColor: Colors.grey[600],
          onTap: _onItemTapped,
          currentIndex: widget.currentIndex,
          borderRadius: 12,
          selectedBackgroundColor: Colors.transparent,
          elevation: 12,
          
          items: [
            FloatingNavbarItem(
              icon: Icons.favorite_border_rounded,
              title: 'Favoris',
            ),
            FloatingNavbarItem(
              icon: Icons.history_rounded,
              title: 'Récent',
            ),
            FloatingNavbarItem(
              icon: Icons.person_outline_rounded,
              title: 'Contact',
            ),
          ],
        ),
      ),
    
    
    );
  }
}