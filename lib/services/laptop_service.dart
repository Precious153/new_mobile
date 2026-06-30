import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:convert';

class LaptopService {
  static final _db = FirebaseFirestore.instance;
  static final _storage = FirebaseStorage.instance;


  static Future<String> uploadImage(File image, String docId) async {
    final ref = _storage.ref().child('laptops/$docId.jpg');
    await ref.putFile(image);
    return await ref.getDownloadURL();
  }




  static Future<void> addLaptop(
      String model,
      String amount, {
        File? image,
      }) async {
    String? imageBase64;
    if (image != null) {
      final bytes = await image.readAsBytes();
      imageBase64 = base64Encode(bytes);
    }

    await _db.collection('laptops').add({
      'model': model,
      'amount': amount,
      'image': imageBase64,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> updateLaptop(
      String docId,
      String model,
      String amount, {
        File? image,
      }) async {
    final Map<String, dynamic> data = {'model': model, 'amount': amount};
    if (image != null) {
      final bytes = await image.readAsBytes();
      data['image'] = base64Encode(bytes);
    }
    await _db.collection('laptops').doc(docId).update(data);
  }


  static Future<void> deleteLaptop(String docId) async {
    await _db.collection('laptops').doc(docId).delete();
    try {
      await _storage.ref().child('laptops/$docId.jpg').delete();
    } catch (_) {}
  }


  static Stream<QuerySnapshot> laptopsStream() {
    return _db
        .collection('laptops')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}