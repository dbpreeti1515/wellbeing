import 'package:financial_wellbeing/core/components/appbar/inner_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:signature/signature.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'plaid_credentials_screen.dart';

import '../../../core/routes/route_constant.dart';
import '../../../core/common/common_widget.dart';
import '../../../core/constant/app_colors.dart';
import '../../../theme/theme_helper.dart';
import "../../../core/constant/app_images.dart";

class PlaidInstitutionSelectScreen extends StatelessWidget {
  final List<Map<String, dynamic>> institutions = [
    {'name': 'CIBC', 'icon': AppImage.bank_cibc_logo},
    {'name': 'BMO', 'icon': AppImage.bank_bmo_logo},
    {'name': 'TD Bank', 'icon': AppImage.bank_td_logo},
    {'name': 'RBC', 'icon': AppImage.bank_rbc_logo},
    {'name': 'Scotiabank', 'icon': AppImage.bank_scotiabank_logo},
    {'name': 'National Bank', 'icon': AppImage.bank_national_logo},
    {'name': 'Simplii Finanical', 'icon': AppImage.bank_simplii_logo},
    {'name': 'Tangerine', 'icon': AppImage.bank_tangerine_logo},
    {'name': 'Connect First Credit Union', 'icon': AppImage.bank_connect_first_logo},
    {'name': 'Affinity Credit Union', 'icon': AppImage.bank_affinity_logo},
    {'name': 'Caisse Alliance', 'icon': AppImage.bank_caisse_logo},
    {'name': 'Conexus Credit Union', 'icon': AppImage.bank_conexus_logo},

  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Center(
          child: Image.asset(
            AppImage.plaid_logo,
            height: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.close, color: Colors.black),
            onPressed: () {
              // Handle close action
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'Select your institution',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),
            // Search Box
            TextField(
              decoration: InputDecoration(
                hintText: 'Search for 11,000+ institutions',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade200,
              ),
            ),
            const SizedBox(height: 16),
            // Grid of Institutions
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 3,
                ),
                itemCount: institutions.length,
                itemBuilder: (context, index) {
                  final institution = institutions[index];
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                            color: Colors.grey, // Border color
                            width: 1, // Border width
                        ),
                      ),
                      padding: EdgeInsets.all(8),
                      elevation: 0,
                    ),
                    onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => PlaidCredentialsScreen(
                                    institution: institution,
                                )
                            ),
                        );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center, // Center items horizontally
                      mainAxisSize: MainAxisSize.min, // Shrink to fit content
                      children: [
                        const SizedBox(width: 8),
                        Flexible(
                            child: Image.asset(institution['icon'], // Path to your asset
                                height: 50, // Set a height to scale the image
                                fit: BoxFit.contain, // Ensure the image scales appropriately
                            ),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}




