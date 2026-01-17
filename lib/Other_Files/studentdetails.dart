import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Studentdetails extends StatefulWidget {
  const Studentdetails({super.key});

  @override
  State<Studentdetails> createState() => _StudentdetailsState();
}

class _StudentdetailsState extends State<Studentdetails> {
  final _nameController = TextEditingController();
  final _rollController = TextEditingController();
  final _emailController = TextEditingController();
  final _deptController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Details")),
      body: Column(
        children: [
          // SECTION 1: LIVE DATA LIST
          Expanded(
            flex: 2, // Takes up 2 parts of space
            child: StreamBuilder<QuerySnapshot>(
              stream: _db.collection('students').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return  Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return  Center(child: Text("No students found"));
                }

                return ListView.builder(
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (context, index) {
                    var data = snapshot.data!.docs[index].data() as Map<String, dynamic>;
                    return ListTile(
                      leading:  Icon(Icons.person),
                      title: Text(data['name'] ?? 'N/A'),
                      subtitle: Text("Roll: ${data['rollNo']}"),
                    );
                  },
                );
              },
            ),
          ),

          const Divider(thickness: 2),

          // SECTION 2: INPUT FORM
          Expanded(
            flex: 3, // Takes up 3 parts of space
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView( // Use SingleChildScrollView inside Expanded
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(labelText: "Name"),
                        validator: (v) => v!.isEmpty ? "Enter name" : null,
                      ),
                      TextFormField(
                        controller: _rollController,
                        decoration: const InputDecoration(labelText: "Roll No"),
                        validator: (v) => v!.isEmpty ? "Enter roll no" : null,
                      ),
                      TextFormField(
                        controller: _emailController,
                        decoration: const InputDecoration(labelText: "Email"),
                        validator: (v) => v!.isEmpty ? "Enter email" : null,
                      ),
                      TextFormField(
                        controller: _deptController,
                        decoration: const InputDecoration(labelText: "Department"),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _saveStudentData,
                        child: const Text("Save Student"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveStudentData() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      await _db.collection('students').add({
        'name': _nameController.text.trim(),
        'rollNo': _rollController.text.trim(),
        'email': _emailController.text.trim(),
        'department': _deptController.text.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Data saved to Firebase")),
      );

      _nameController.clear();
      _rollController.clear();
      _emailController.clear();
      _deptController.clear();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Error: $e")),
      );
    }
  }
}
