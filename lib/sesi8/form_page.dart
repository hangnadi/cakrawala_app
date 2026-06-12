
import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final TextEditingController emailController = TextEditingController();

  String? selectedGender;
  bool isConsentChecked = false;
  bool isChecked = false;

  final List<String> genderList = [
    "Male", "Female", "Prefer Not"
  ];

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
  void submitForm() {
    final email = emailController.text;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Email: $email & Gender: $selectedGender')),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          child: Column(
            children: [
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email harus diisi";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                items: genderList.map((option) {
                  return DropdownMenuItem(
                    value: option,
                    child: Text(option),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedGender = value;
                  });
                },
                decoration: const InputDecoration(
                  labelText: "Gender",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Gender harus dipilih";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(
                    value: isConsentChecked,
                    onChanged: (value) {
                      setState(() {
                        isConsentChecked = value ?? false;
                      });
                    },
                  ),
                  Expanded(
                    child: Text(
                      'I agree with terms and conditions',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              /*ExpansionTile(
                title: const Text('Additional Information'),
                children: [
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Address',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),*/
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isConsentChecked ? submitForm : null,
                  child: const Text("Submit"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

}
