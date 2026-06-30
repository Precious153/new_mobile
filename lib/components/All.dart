import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../reusables/yourpc.dart';
import '../services/laptop_service.dart';

class All extends StatelessWidget {
  const All({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All PCs"),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: LaptopService.laptopsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No laptops listed yet."),
            );
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;

              return Padding(
                padding: const EdgeInsets.all(8.0),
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
    );
  }
}