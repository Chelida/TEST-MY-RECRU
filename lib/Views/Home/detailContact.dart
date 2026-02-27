import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:my_recru/constant.dart';

class DetailContact extends StatelessWidget {
  const DetailContact({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F9),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon:  Icon(
            Icons.arrow_back_ios_new_rounded,
            color: MyConstant.primaryColor,
            size: 26,
          ),
          onPressed: () => Get.back(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 20,
              backgroundColor:  MyConstant.primaryColor.withOpacity(0.9),
              child: IconButton(
                icon: const Icon(
                  Icons.camera_alt_rounded,
                  color: Colors.white,
                  size: 20,
                ),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 320,
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    'images/contact.jpg',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          Positioned.fill(
            top: 280,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.6),
                    Colors.white.withOpacity(0.6),
                  ],
                ),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, -10),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 5, 24, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      'AllHassane Coulibaly',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: MyConstant.primaryColor,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Développeur',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 10),

                    _buildInfoCard(
                      label: 'Téléphone',
                      value: '+225 07581515122',
                      flag: '🇨🇮',
                      trailing: 
                    Container(
                  decoration: BoxDecoration(
                    color: MyConstant.primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.message_rounded, color: Colors.white, size: 22),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.phone_rounded, color: Colors.white, size: 22),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  ),
                    ),

                    const SizedBox(height: 10),

                    _buildInfoCard(
                      label: 'Adresse email',
                      value: 'a.coulibaly@myrecrue.com',
                      trailing: IconButton(
                        icon: const Icon(Icons.mail_outline_rounded, color: Colors.white),
                        onPressed: () {},
                        style: IconButton.styleFrom(
                          backgroundColor:  MyConstant.primaryColor,
                          shape: const CircleBorder(),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    _buildActionButton(
                      label: 'Partager le contact',
                      icon: Icons.share_rounded,
                      onTap: () {
                        _showDeleteConfirmation2(context);
                      },
                    ),

                    const SizedBox(height: 10),

                    _buildActionButton(
                      label: 'Supprimer le contact',
                      icon: Icons.delete_outline_rounded,
                      onTap: () {
                        _showDeleteConfirmation1(context);
                      },
                      isDestructive: true,
                    ),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required String label,
    required String value,
    String? flag,
    Widget? trailing,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    if (flag != null) ...[
                      Text(flag, style: const TextStyle(fontSize: 20)),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                color:MyConstant.primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            Icon(
              icon,
              color: MyConstant.primaryColor,
              size: 22,
            ),
            
          ],
        ),
      ),
    );
  }
    void _showDeleteConfirmation1(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Placer dans la corbeille ?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: MyConstant.primaryColor,
              ),
            ),

          const SizedBox(height: 16),
          Text(
            'Ce contact sera supprimé de tous vos appareils synchronisés',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),

          const SizedBox(height: 32),
          GestureDetector(
            onTap: () {
              Get.back();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Contact supprimé avec succès'),
                  backgroundColor: MyConstant.primaryColor,
                ),
              );
              Get.back();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: MyConstant.primaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'Placer dans la corbeille',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(width: 1, color: MyConstant.primaryColor),
              ),
              child:  Center(
                child: Text(
                  'Annuler',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: MyConstant.primaryColor,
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

    void _showDeleteConfirmation2(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Partager le contact',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: MyConstant.primaryColor,
              ),
            ),

          const SizedBox(height: 10),
          Text(
            'Allhassane Coulibaly',
            style: TextStyle(
              fontSize: 14,
            ),
          ),
          SizedBox(height: 5,),
            Text(
            'Téléphone',
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 5,),
          Row(
          children: [
            const Text(
              '🇨🇮 ',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              '+225 07581515122',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              _showShareContactModal(context);
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: MyConstant.primaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'Continuer',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(width: 1, color: MyConstant.primaryColor),
              ),
              child:  Center(
                child: Text(
                  'Annuler',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: MyConstant.primaryColor,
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

    void _showShareContactModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Partager le contact',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: MyConstant.primaryColor,
              ),
            ),

            const SizedBox(height: 10),
          Text(
            'Allhassane Coulibaly',
            style: TextStyle(
              fontSize: 14,
            ),
          ),
          SizedBox(height: 5,),
            Text(
            'Téléphone',
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[700],
            ),
          ),
          SizedBox(height: 5,),
          Row(
          children: [
            const Text(
              '🇨🇮 ',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              '+225 07581515122',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
          const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildShareCircle(
                  color: MyConstant.primaryColor,
                  icon: FontAwesomeIcons.facebookF,
                  size: 36,
                ),
                const SizedBox(width: 2),
                _buildShareCircle(
                  color: MyConstant.primaryColor,
                  icon: FontAwesomeIcons.facebookMessenger,
                  size: 36,
                ),
                const SizedBox(width: 2),
                _buildShareCircle(
                  color: MyConstant.primaryColor,
                  icon: FontAwesomeIcons.whatsapp,
                  size: 36,
                ),
                const SizedBox(width: 2),
                _buildShareAvatar('images/personne.png'),
                const SizedBox(width: 2),
                _buildShareAvatar('images/imageA.png'),
                const SizedBox(width: 2),
                _buildShareInitial('A'),
                const SizedBox(width: 2),
                _buildShareInitial('A'),
              ],
            ),

            const SizedBox(height: 30),

            GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(width: 1, color: MyConstant.primaryColor),
                ),
                child:  Center(
                  child: Text(
                    'Annuler',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: MyConstant.primaryColor,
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

Widget _buildShareCircle({
  required Color color,
  required IconData icon,
  required double size,
}) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color,
      shape: BoxShape.circle,
    ),
    child: Icon(
      icon,
      color: Colors.white,
      size: size * 0.55,
    ),
  );
}

Widget _buildShareAvatar(String imageUrl) {
  return CircleAvatar(
    radius: 18,
    backgroundImage: AssetImage(imageUrl),
  );
}

Widget _buildShareInitial(String initial) {
  return CircleAvatar(
    radius: 18,
    backgroundColor: MyConstant.primaryColor.withOpacity(0.2),
    child: Text(
      initial,
      style: TextStyle(
        color: MyConstant.primaryColor,
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
    ),
  );
}

}