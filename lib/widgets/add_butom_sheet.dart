import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddButomSheet extends StatefulWidget {
  final void Function(String name, String email, String phone, XFile? image) onSave;

  AddButomSheet({super.key, required this.onSave});

  @override
  State<AddButomSheet> createState() => _AddButomSheetState();
}

class _AddButomSheetState extends State<AddButomSheet> {
  String name = "User Name";
  String email = "example@email.com";
  String phone = "+2000000000";
  XFile? file;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff29384D),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () async {
                      ImagePicker picker = ImagePicker();
                      file = await picker.pickImage(source: ImageSource.gallery);
                      setState(() {});
                    },
                    child: Container(
                      width: 143,
                      height: 146,
                      decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Color(0xffFFF1D4)),
                        borderRadius: BorderRadius.circular(28),
                        image: file != null
                            ? DecorationImage(
                          image: FileImage(File(file!.path)),
                          fit: BoxFit.cover,
                        )
                            : null,
                      ),
                      child: file == null
                          ? Image.asset("assets/images/No_pic.gif")
                          : null,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: TextStyle(
                            color: Color(0xffFFF1D4),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(
                          width: 200,
                          child: Divider(
                            color: Color(0xffFFF1D4),
                            thickness: 2,
                            height: 30,
                          ),
                        ),
                        Text(
                          email,
                          style: TextStyle(
                            color: Color(0xffFFF1D4),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(
                          width: 200,
                          child: Divider(
                            color: Color(0xffFFF1D4),
                            thickness: 2,
                            height: 30,
                          ),
                        ),
                        Text(
                          phone,
                          style: TextStyle(
                            color: Color(0xffFFF1D4),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              TextField(
                style: TextStyle(color: Colors.white),
                onChanged: (value) {
                  setState(() {
                    name = value.isEmpty ? "User Name" : value;
                  });
                },
                decoration: InputDecoration(
                  labelText: "Enter name",
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white70),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 30),
              TextField(
                style: TextStyle(color: Colors.white),
                onChanged: (value) {
                  setState(() {
                    email = value.isEmpty ? "example@email.com" : value;
                  });
                },
                decoration: InputDecoration(
                  labelText: "Enter email",
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white70),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 30),
              TextField(
                style: TextStyle(color: Colors.white),
                keyboardType: TextInputType.phone,
                onChanged: (value) {
                  setState(() {
                    phone = value.isEmpty ? "+2000000000" : value;
                  });
                },
                decoration: InputDecoration(
                  labelText: "Enter phone",
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white70),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    widget.onSave(name, email, phone, file);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xffFFF1D4),
                  ),
                  child: Text(
                    "Save a Contact",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
