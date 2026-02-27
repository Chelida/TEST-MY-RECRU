import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:my_recru/Views/Connexion/verification_otp.dart';
import 'package:my_recru/constant.dart';


class MotPasseOublier extends StatefulWidget {
  const MotPasseOublier({super.key});

  @override
  State<MotPasseOublier> createState() => _MotPasseOublierState();
}

class _MotPasseOublierState extends State<MotPasseOublier> {
  
  final TextEditingController _phoneController = TextEditingController();
  

  String initialCountry = 'CI';
  PhoneNumber number = PhoneNumber(isoCode: 'CI');

  bool isValid = false;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon:  Icon(
            Icons.arrow_back_ios_new_rounded,
            color: MyConstant.primaryColor,
            size: 26,
          ),
          onPressed: () => Get.back(),
        ),

      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 16 : 32,
                vertical: 16,
              ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: screenHeight * 0.02),
              Text(
                'Réinitialiser votre mot de passe',
                style: TextStyle(
                  fontSize: isSmallScreen ? 20 : 24,
                  fontWeight: FontWeight.bold,
                  color: MyConstant.primaryColor,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Veuillez entrez votre numéro de téléphone pour réinitialiser votre mot de passe",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 40),

              InternationalPhoneNumberInput(
                onInputChanged: (PhoneNumber number) {
                  setState(() {
                    isValid = number.phoneNumber != null &&
                        number.phoneNumber!.length >= 8;
                  });
                },
                onInputValidated: (bool value) {
                  setState(() => isValid = value);
                },
                selectorConfig: const SelectorConfig(
                  selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
                  setSelectorButtonAsPrefixIcon: true,
                  leadingPadding: 12,
                ),
                ignoreBlank: false,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                selectorTextStyle: const TextStyle(color: Colors.black),
                initialValue: number,
                textFieldController: _phoneController,
                formatInput: true,
                keyboardType: const TextInputType.numberWithOptions(signed: true),
                inputDecoration: InputDecoration(
                  labelText: 'Numéro de téléphone',
                  hintText: '+225 07 00 00 00 00',
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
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
                    borderSide:  BorderSide(
                      color: MyConstant.primaryColor,
                      width: 2,
                    ),
                  ),
                  suffixIcon: _phoneController.text.isNotEmpty
                      ? Icon(
                          isValid ? Icons.check_circle : Icons.error,
                          color: isValid ? Colors.green : Colors.red,
                          size: 26,
                        )
                      : null,
                ),
                countries: const ['CI', 'FR', 'US', 'SN', 'GH', 'NG'],
              ),

              SizedBox(height: screenHeight * 0.28),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {

                    Get.to(() => const VerificationOTP());
                  
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MyConstant.primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Suivant',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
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

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }
}