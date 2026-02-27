import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_recru/constant.dart';

class NeauveauMotPasse extends StatelessWidget {
  const NeauveauMotPasse({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 360;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xFF6B1A3B),
            size: 26,
          ),
          onPressed: () => Get.back(),
        ),
      ),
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
                                        
                      Text(
                        "Mot de passe",
                        style: TextStyle(
                          fontSize: isSmallScreen ? 20 : 24,
                          fontWeight: FontWeight.bold,
                          color: MyConstant.primaryColor,
                        ),
                      ),
                    
                      const SizedBox(height: 18),
                    
                      Text(
                        "Veillez créer un nouveau mot de passe",
                        style: TextStyle(
                          fontSize: isSmallScreen ? 14 : 14,
                          color: Colors.grey[700],
                        ),
                      ),
                    
                      SizedBox(height: screenHeight * 0.02),
                
                    Column(
                      children: [
                        _buildTextField(
                          label: "Nouveau mot de passe",
                          fontSize: isSmallScreen ? 15 : 16,
                        ),
                
                        const SizedBox(height: 12),
                
                        _buildTextField(
                          label: "Confirmez nouveau mot de passe",
                          fontSize: isSmallScreen ? 15 : 16,
                        ),
                
                
                        SizedBox(height: screenHeight * 0.2),
                      ],
                    ),
                      Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: isSmallScreen ? 50 : 56,
                          child: ElevatedButton(
                            onPressed: () {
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