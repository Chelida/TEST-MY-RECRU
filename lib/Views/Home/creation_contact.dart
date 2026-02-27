import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:my_recru/Widget/main_scarfold.dart';
import 'package:my_recru/constant.dart';

class CreationContact extends StatefulWidget {
  const CreationContact({super.key});

  @override
  State<CreationContact> createState() => _CreationContactState();
}

class _CreationContactState extends State<CreationContact> {
  final TextEditingController _nomController = TextEditingController(text: "Koné");
  final TextEditingController _prenomsController = TextEditingController(text: "Souppkafofo Christian");
  final TextEditingController _entrepriseController = TextEditingController(text: "Paynah");
  final TextEditingController _phoneController = TextEditingController();

  String initialCountry = 'CI';
  PhoneNumber number = PhoneNumber(isoCode: 'CI');
  bool isValid = false;

  final List<String> additionalFields = [
    "Deuxième numéro de téléphone",
    "Adresse e-mail secondaire",
    "Adresse postale",
    "Site web / LinkedIn",
    "Date d'anniversaire",
    "Notes / Commentaires",
    "Groupe / Étiquette",
    "Fonction / Poste",
  ];

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    return MainScaffold(
      currentIndex: 2,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xFF6B1A3B),
            size: 26,
          ),
          onPressed: () => Get.back(),
        ),
              const SizedBox(height: 24),

              Text(
                'Créer un contact',
                style: TextStyle(
                  fontSize: isSmallScreen ? 20 : 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6B1A3B),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Veuillez entrer les informations de contact",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 32),

              Center(
                child: Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color:  Colors.grey,
                      width: 0.5,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.camera_alt_rounded,
                      size: 48,
                      color: const Color(0xFF6B1A3B).withOpacity(0.7),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              _buildTextField(
                label: 'Nom',
                controller: _nomController,
              ),

              const SizedBox(height: 24),

              _buildTextField(
                label: 'Prénoms',
                controller: _prenomsController,
              ),

              const SizedBox(height: 24),

              _buildTextField(
                label: 'Entreprise',
                controller: _entrepriseController,
              ),

              const SizedBox(height: 24),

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
                  hintText: '07 00 00 00 00',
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


              const SizedBox(height: 16),

              GestureDetector(
                onTap: () {
                },
                child: const Text(
                  'Ajouter un numéro +',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF6B1A3B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              _buildTextField(label: 'Adresse mail'),

              const SizedBox(height: 24),

              _buildTextField(label: "Date d'anniversaire"),

              const SizedBox(height: 24),

              _buildTextField(label: 'Ajouter une adresse'),

              const SizedBox(height: 40),

              GestureDetector(
                onTap: () {
                  _showAdditionalFieldsModal(context);
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6B1A3B).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'Ajouter des champs supplémentaires',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF6B1A3B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),


            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({required String label, TextEditingController? controller}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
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

  Widget _buildNavItem(IconData icon, String label, {bool isActive = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive ? const Color(0xFF6B1A3B) : Colors.grey,
          size: 28,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isActive ? const Color(0xFF6B1A3B) : Colors.grey,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

void _showAdditionalFieldsModal(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
    ),
    builder: (context) {
      return Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Ajouter un champ',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6B1A3B),
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 20,
                    width: 20,
                    decoration: BoxDecoration(color: MyConstant.primaryColor,borderRadius: BorderRadius.circular(4)),
                    child: Icon(Icons.close,color: Colors.white,size: 12,),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            ...additionalFields.map((field) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Colors.white,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      title: Text(
                        field,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onTap: () {
                        Get.back();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('$field ajouté')),
                        );
                      },
                    ),
                  ),
                )),
          ],
        ),
      );
    },
  );
}

}