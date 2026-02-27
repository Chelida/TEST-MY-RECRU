import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_recru/Views/Connexion/mot_passe_oublier.dart';
import 'package:my_recru/Views/Home/page_accueil.dart';
import 'package:my_recru/Views/Inscription/inscription.dart';
import 'package:my_recru/constant.dart';

class Connexion extends StatelessWidget {
  const Connexion({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 360;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 16 : 32,
                vertical: 16,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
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
                      Text(
                        "Connexion",
                        style: TextStyle(
                          fontSize: isSmallScreen ? 20 : 24,
                          fontWeight: FontWeight.bold,
                          color: MyConstant.primaryColor,
                        ),
                      ),
                    
                      const SizedBox(height: 8),
                    
                      Text(
                        "Veuillez entrer vos informations de connexion",
                        style: TextStyle(
                          fontSize: isSmallScreen ? 14 : 14,
                          color: Colors.grey[700],
                        ),
                      ),
                    
                      SizedBox(height: screenHeight * 0.02),
                
                    Column(
                      children: [
                        _buildTextField(
                          label: "Nom",
                          fontSize: isSmallScreen ? 15 : 16,
                        ),
                
                        const SizedBox(height: 12),
                
                        _buildTextField(
                          label: "Prénoms",
                          fontSize: isSmallScreen ? 15 : 16,
                        ),
                
                        SizedBox(height: screenHeight * 0.02),
                
                        Row(
                          children: [
                            Text(
                              "Mot de passe oublié ? ",
                              style: TextStyle(
                                fontSize: isSmallScreen ? 14 : 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => const MotPasseOublier());
                              },
                              child: Text(
                              "Cliquez ici",
                              style: TextStyle(
                                fontSize: isSmallScreen ? 14 : 14,
                                color: MyConstant.primaryColor,
                                fontWeight: FontWeight.bold,
                                height: 1.5,
                                decoration: TextDecoration.underline,
                                decorationThickness: 2.0,
                                decorationStyle: TextDecorationStyle.solid,
                                decorationColor: MyConstant.primaryColor,
                              ),
                            ),
                            ),
                          ],
                        ),
                
                        Row(
                          children: [
                            Text(
                              "Pas encore de compte ? ",
                              style: TextStyle(
                                fontSize: isSmallScreen ? 14 : 14,
                                color: Colors.grey[600],
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => const Inscription());
                              },
                              child: Text(
                              "Inscrivez-vous ici",
                              style: TextStyle(
                                fontSize: isSmallScreen ? 14 : 14,
                                color: MyConstant.primaryColor,
                                fontWeight: FontWeight.bold,
                                height: 1.5,
                                decoration: TextDecoration.underline,
                                decorationThickness: 2.0,
                                decorationStyle: TextDecorationStyle.solid,
                                decorationColor: MyConstant.primaryColor,
                              ),
                            ),
                            ),
                          ],
                        ),
                
                        
                        SizedBox(height: screenHeight * 0.01),
                          _buildSocialButton(
                          text: "Se connecter avec",
                          imagePath: 'images/lo_g.png',
                          bgColor: MyConstant.secondColor,
                          textColor: Colors.black87,
                          fontSize: isSmallScreen ? 14 : 16,
                        ),


                        _buildSocialButton(
                          text: "Se connecter avec ",
                          imagePath: 'images/lo_f.png',
                          bgColor:  MyConstant.secondColor,
                          textColor: Colors.black87,
                          fontSize: isSmallScreen ? 14 : 16,
                          tintColor: Color(0xFF6B1A3B)
                        ),
                                        
                        SizedBox(height: screenHeight * 0.02),
                      ],
                    ),
                      Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: isSmallScreen ? 50 : 56,
                          child: ElevatedButton(
                            onPressed: () {
                              Get.to(() => const PageAccueil());
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: MyConstant.primaryColor,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              "Connecter",
                              style: TextStyle(
                                fontSize: isSmallScreen ? 16 : 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    double fontSize = 16,
  }) {
    return TextField(
      textCapitalization: TextCapitalization.words,
      style: TextStyle(fontSize: fontSize),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: Colors.grey[600],
          fontSize: fontSize - 2,
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF6B1A3B), width: 2),
        ),
      ),
    );
  }

Widget _buildSocialButton({
  required String text,
  required String imagePath,
  required Color bgColor,
  required Color textColor,
  required double fontSize,
  Color? tintColor,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: bgColor.withOpacity(0.15),
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: SizedBox(
      height: 52,
      child: ElevatedButton.icon(
        onPressed: () {},
        label: tintColor != null
            ? ColorFiltered(
                colorFilter: ColorFilter.mode(
                  tintColor, 
                  BlendMode.srcIn,
                ),
                child: Image.asset(
                  imagePath,
                  width: 35,
                  height: 35,
                  fit: BoxFit.cover,
                ),
              )
            : Image.asset(
                imagePath,
                width: 35,
                height: 35,
                fit: BoxFit.cover,
              ),
        icon: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: fontSize,
            fontWeight: FontWeight.w500,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20),
        ),
      ),
    ),
  );
}
}