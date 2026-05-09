import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class UserFormScreen extends StatefulWidget {
  final DocumentSnapshot? doc; // Nếu có doc thì là Sửa, không có thì là Thêm
  const UserFormScreen({super.key, this.doc});
  

  @override
  State<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends State<UserFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _ageController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.doc != null) {
      _nameController.text = widget.doc!['name'];
      _emailController.text = widget.doc!['email'];
      _ageController.text = widget.doc!['age'].toString();
    }
  }

  Future<void> _saveUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      final data = {
        "name": _nameController.text,
        "email": _emailController.text,
        "age": int.parse(_ageController.text),
      };

      if (widget.doc == null) {
        await FirebaseFirestore.instance.collection('users').add(data);
      } else {
        await FirebaseFirestore.instance.collection('users').doc(widget.doc!.id).update(data);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Thành công!")));
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Lỗi: $e")));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.doc == null ? "Thêm User" : "Sửa User")),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(controller: _nameController, decoration: const InputDecoration(labelText: "Tên"), validator: (v) => v!.isEmpty ? "Nhập tên" : null),
                  TextFormField(controller: _emailController, decoration: const InputDecoration(labelText: "Email"), validator: (v) => v!.isEmpty ? "Nhập email" : null),
                  TextFormField(controller: _ageController, decoration: const InputDecoration(labelText: "Tuổi"), keyboardType: TextInputType.number),
                  const SizedBox(height: 20),
                  ElevatedButton(onPressed: _saveUser, child: const Text("Lưu thông tin"))
                ],
              ),
            ),
          ),
    );
  }
}