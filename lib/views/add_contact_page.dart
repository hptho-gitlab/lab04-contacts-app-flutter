import 'package:flutter/material.dart';
import '../controllers/crud_services.dart';

class AddContact extends StatefulWidget {
  const AddContact({super.key});
  @override
  State<AddContact> createState() => _AddContactState();
}

class _AddContactState extends State<AddContact> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Sửa lại thành appBar (viết liền, B viết hoa)
      appBar: AppBar(title: const Text("Add New Contact")),
      // Sửa lại thành body (thêm chữ y)
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController, 
              decoration: const InputDecoration(labelText: "Full Name", border: OutlineInputBorder())
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _phoneController, 
              decoration: const InputDecoration(labelText: "Phone Number", border: OutlineInputBorder())
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _emailController, 
              decoration: const InputDecoration(labelText: "Email Address", border: OutlineInputBorder())
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {
                  if (_nameController.text.isNotEmpty && _phoneController.text.isNotEmpty) {
                    await CRUDService().addNewContacts(
                      _nameController.text, 
                      _phoneController.text, 
                      _emailController.text
                    );
                    if (mounted) Navigator.pop(context);
                  }
                },
                child: const Text("Save Contact"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}