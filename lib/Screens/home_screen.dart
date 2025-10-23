import 'dart:io';
import 'package:contact/widgets/add_butom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';


class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> contacts = [];

  void addContact(String name, String email, String phone, XFile? image) {
    setState(() {
      contacts.add({
        "name": name,
        "email": email,
        "phone": phone,
        "image": image,
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff29384D),
      appBar: AppBar(
        backgroundColor: Color(0xff29384D),
        title: Image.asset("assets/images/Route logo.png"),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xffFFF1D4),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: AddButomSheet(onSave: addContact),
            ),
          );
        },
        child: Icon(Icons.add, color: Colors.black),
      ),
      body:contacts.isEmpty?Center(child: Image.asset("assets/images/NO_contact.gif")): Padding(
        padding: EdgeInsets.all(16.0),
        child: contacts.isEmpty
            ? Center(
          child: Text(
            "No Contacts Yet",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        )
            : GridView.builder(
          itemCount: contacts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            final contact = contacts[index];
            return Container(
              decoration: BoxDecoration(
                color: Color(0xff3B4A63),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(2, 3),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                    EdgeInsets.only(top: 12, left: 12, right: 12),
                    child: Text(
                      contact["name"],
                      style: TextStyle(
                        color: Color(0xffFFF1D4),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(height: 8),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Color(0xffFFF1D4),
                          width: 2,
                        ),
                        image: DecorationImage(
                          image: contact["image"] != null
                              ? FileImage(File(contact["image"].path))
                              : AssetImage("assets/images/No_pic.gif")
                          as ImageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text(
                      contact["email"],
                      style: TextStyle(
                        color: Color(0xffFFF1D4),
                        fontSize: 13,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 4,
                    ),
                    child: Text(
                      contact["phone"],
                      style: TextStyle(
                        color: Color(0xffFFF1D4),
                        fontSize: 13,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(height: 8),
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Container(
                      width: double.infinity,
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            contacts.removeAt(index);
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          "Delete",
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
