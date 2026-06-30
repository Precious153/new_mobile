import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:new_mobile/services/laptop_service.dart';
import 'package:new_mobile/theme/app_colors.dart';
import 'dart:io';
import 'dart:convert';

class YLaptopCard extends StatefulWidget {
  const YLaptopCard({
    super.key,
    required this.brand,
    required this.price,
    required this.model,
    required this.docId,
    this.image,
  });

  final String brand;
  final String price;
  final String model;
  final String docId;
  final String? image;

  @override
  State<YLaptopCard> createState() => _YLaptopCardState();
}

class _YLaptopCardState extends State<YLaptopCard> {


  void _showOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text("Edit"),
            onTap: () {
              Navigator.pop(context);
              _showEditSheet(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete, color: Colors.red),
            title: const Text("Delete", style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
              _confirmDelete(context);
            },
          ),
        ],
      ),
    );
  }


  void _showEditSheet(BuildContext context) {
    final modelCtrl = TextEditingController(text: widget.model);
    final amountCtrl = TextEditingController(
      text: widget.price.replaceAll('₦', ''),
    );
    File? pickedImage;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: modelCtrl,
                decoration: const InputDecoration(labelText: "Model"),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountCtrl,
                decoration: const InputDecoration(labelText: "Amount"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () async {
                  final picked = await ImagePicker()
                      .pickImage(source: ImageSource.gallery);
                  if (picked != null) {
                    setModalState(() => pickedImage = File(picked.path));
                  }
                },
                icon: const Icon(Icons.image),
                label: Text(
                  pickedImage != null ? "Image selected ✓" : "Change image",
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  await LaptopService.updateLaptop(
                    widget.docId,
                    modelCtrl.text,
                    amountCtrl.text,
                    image: pickedImage,

                  );
                  Navigator.pop(ctx);
                },
                child: const Text("Save changes"),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }


  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete laptop?"),
        content: const Text("This can't be undone."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await LaptopService.deleteLaptop(widget.docId);
            },
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: () => _showOptions(context),
      child: Container(
        width: 250,
        height: 90,
        decoration: BoxDecoration(
          color: const Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xffACACAC),
            width: 1,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black,
              blurRadius: 2,
              spreadRadius: 0.2,
              offset: Offset(1, 3),
            ),
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 9),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 3.0, right: 1.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: widget.image != null
                          ? Image.memory(
                        base64Decode(widget.image!),
                        width: 116,
                        height: 67,
                        fit: BoxFit.cover,
                        errorBuilder: (context, _, __) => const Icon(Icons.broken_image, color: Colors.grey),
                      )
                          : Image.asset(
                        "assets/images/pc.png",
                        width: 116,
                        height: 67,
                        fit: BoxFit.cover,
                        errorBuilder: (context, _, __) => const SizedBox(
                          width: 116,
                          height: 67,
                          child: Icon(Icons.broken_image, color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.brand,
                        style: TextStyle(
                          fontFamily: 'Mulish-Regular',
                          fontSize: 12,
                          color: AppColors.textblack,
                        ),
                      ),
                      const SizedBox(height: 13),
                      Text(
                        widget.price,
                        style: TextStyle(
                          fontFamily: 'Mulish-Bold',
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: AppColors.textblack,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        widget.model,
                        style: TextStyle(
                          fontFamily: 'Mulish-Regular',
                          fontSize: 10,
                          color: AppColors.textblack,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 18,
              right: 18,
              child: GestureDetector(
                onTap: () => _showOptions(context),
                child: Image.asset(
                  "assets/images/dots.png",
                  width: 14,
                  height: 4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}