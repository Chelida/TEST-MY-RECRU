import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_recru/Views/Connexion/page_connexion.dart';
import 'package:my_recru/constant.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';


class PagePresentation extends StatefulWidget {
  const PagePresentation({super.key});

  @override
  State<PagePresentation> createState() => _PagePresentationState();
}

class _PagePresentationState extends State<PagePresentation> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => currentPage = index);
                },
                children: [
                  _buildSlide(
                    title: "Le pouvoir de votre\nréseau, simplifié et\ncentralisé.",
                    description:
                        "My Recrue vous permet de\ncentraliser tous vos contacts en un\nseul endroit, pour un accès rapide et\nune gestion simplifiée.",
                    imagePath: 'images/image1.png',
                  ),
                  _buildSlide(
                    title: "Le pouvoir de votre\nréseau, simplifié et\ncentralisé.",
                    description:
                        "Avec my Recrue, vous pouvez \najouter des notes, des tags et des rappels pour chaque contact, pour ne jamais oublier un détail important.",
                    imagePath: 'images/image2.png',
                  ),
                  _buildSlide(
                    title: "Le pouvoir de votre\nréseau, simplifié et\ncentralisé.",
                    description:
                        "L'application vous aide à rester organisé \nen synchronisant vos contacts sur tous vos\n appareils, où que vous soyez.",
                    imagePath: 'images/image3.png',
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
              child: Column(
                children: [
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: 3,
                    effect:  WormEffect(
                      dotHeight: 2,
                      dotWidth: 20,
                      activeDotColor: MyConstant.primaryColor,
                      dotColor: Color(0xFFE0E0E0),
                      spacing: 12,
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        if (currentPage == 2) {
                          Get.to(
                            () => const Connexion(),
                            transition: Transition.rightToLeft,
                            duration: const Duration(milliseconds: 400),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Bienvenue sur My Recrue !"),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        } else {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MyConstant.primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        currentPage == 2 ? "Commencer" : "Suivant",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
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

  Widget _buildSlide({
    required String title,
    required String description,
    required String imagePath,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 48),

          Text(
            title,
            textAlign: TextAlign.start,
            style:  TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: MyConstant.primaryColor,
              height: 1.3,
            ),
          ),

          const SizedBox(height: 24),

          Text(
            description,
            textAlign: TextAlign.start,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 32),

          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}