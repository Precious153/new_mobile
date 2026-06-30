import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:new_mobile/reusables/gaming_pcs.dart';
import 'package:new_mobile/reusables/search_bar.dart';
import 'package:new_mobile/reusables/pc_card.dart';
import 'package:new_mobile/reusables/titletext.dart';
import '../reusables/carousel.dart';
import '../reusables/carousel2.dart';
import 'package:new_mobile/theme/app_colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../reusables/pcs_sold.dart';
import '../services/laptop_service.dart';
import 'All.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? _firstName;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.bgwhite,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: AppSearchBar(firstName: _firstName),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Carousel(),
            Carousel2(),
            Container( height: 200,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 16,
                      bottom: 14,
                      left: 40,
                      right: 40,
                    ),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [Text("Available Laptops", style: TextStyle(fontFamily: 'Inter', fontSize: 10, color: Color(0xff000000)),),
                    InkWell(onTap: () {Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const All(),),);},
                        child: Text("View All", style: TextStyle(fontFamily: 'Inter', fontSize: 10, color: AppColors.kblue ),)),],),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: StreamBuilder<QuerySnapshot>(
                      stream: LaptopService.laptopsStream(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) return const CircularProgressIndicator();

                        final docs = snapshot.data!.docs;

                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              const SizedBox(width: 35),
                              ...docs.map((doc) {
                                final data = doc.data() as Map<String, dynamic>;
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: SoldPCs(
                                    time: 'For Sale',
                                    price: '₦${data['amount']}',
                                    model: data['model'],
                                    image: data['image'],
                                  ),
                                );
                              }),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 14,),
            Padding(
              padding: const EdgeInsets.only(
                left: 30.0,
                right: 30.0,
              ),
              child: Container(child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TitleText(text: "Gaming PCs"),
                    Image.asset("assets/images/grid.png", width: 16, height: 16,)
                  ],
                ),
                SizedBox(height: 14,),
                Row(children: [
                  GLaptopCard(brand: "Dell", price: "#2,000,000.99", model: "Dell Alienware"),
                  SizedBox(width: 20),
                  GLaptopCard(brand: "HP", price: "#1,750,000.99", model: "HP Elitebook G3"),
                ],),

              ],),),
            ),

          ],
        ),
      ),
    );
  }
}
