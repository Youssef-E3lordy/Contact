class Contact {
  String name;
  String email;
  String phone;
  String? imagePath;

  Contact({
    required this.name,
    required this.email,
    required this.phone,
    this.imagePath,
  });
}
