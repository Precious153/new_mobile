import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_mobile/reusables/app_button.dart';
import 'package:new_mobile/reusables/search_bar.dart';
import 'package:new_mobile/reusables/pcs_sold.dart';
import 'package:new_mobile/reusables/yourpc.dart';
import 'package:new_mobile/reusables/titletext.dart';
import 'package:new_mobile/reusables/imagepicker.dart';
import 'package:new_mobile/reusables/app_textfield.dart';
import 'package:new_mobile/services/laptop_service.dart';
import '../reusables/carousel.dart';
import '../reusables/carousel2.dart';
import 'package:new_mobile/theme/app_colors.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../reusables/k_text.dart';
import 'All.dart';

class Sell extends StatefulWidget {
  const Sell({super.key});


  @override
  State<Sell> createState() => _SellState();
}

class _SellState extends State<Sell> {
  String? _firstName;
  final modelController = TextEditingController();
  final amountController = TextEditingController();




  File? selectedImage;

  final ImagePicker picker = ImagePicker();

  Future pickImage() async {
    final XFile? image =
    await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.bgwhite,
      appBar: AppBar(title: AppSearchBar(firstName: _firstName),),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Carousel(),
            Carousel2(),
            Center(child: TitleText(text: "Add a new PC")),
            SizedBox(height: 14,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: AppTextField(
                controller: modelController,
                hintText: "Laptop Model",
              ),
            ),
            SizedBox(height: 16.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: AppTextField(
                controller: amountController,
                hintText: "Amount",
                keyboardType: TextInputType.number,
              ),
            ),
            SizedBox(height: 16.h),
            Padding(
              padding: const EdgeInsets.all(15),
              child: AppImagePicker(
                image: selectedImage,
                onTap: pickImage,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: AppButton(
                title: "Sell",
                onPressed: () async {
                  if (modelController.text.isEmpty ||
                      amountController.text.isEmpty) {
                    return;
                  }

                  await LaptopService.addLaptop(
                    modelController.text,
                    amountController.text,
                    image: selectedImage,
                  );

                  setState(() {
                    modelController.clear();
                    amountController.clear();
                    selectedImage = null;
                  });
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: StreamBuilder<QuerySnapshot>(
                stream: LaptopService.laptopsStream(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("No laptops listed yet."));
                  }

                  final docs = snapshot.data!.docs;

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      final doc = docs[index];
                      final data = doc.data() as Map<String, dynamic>;

                      return Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: YLaptopCard(
                          docId: doc.id,
                          brand: data['model'],
                          price: "₦${data['amount']}",
                          model: data['model'],
                          image: data['image'],

                        ),
                      );
                    },
                  );
                },
              ),
            ),
            InkWell(onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const All(),
                ),
              );
            },child: KText(inputText: 'View All', textColor: AppColors.kblue,)),
            SizedBox(height: 30,),

            

          ],
        ),
      ),
    );
  }
}

class Laptop {
  final String model;
  final String amount;
  final File image;

  Laptop({
  required this.model,
  required this.amount,
  required this.image,
  });
}
