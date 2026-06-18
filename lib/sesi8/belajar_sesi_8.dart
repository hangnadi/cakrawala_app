
import 'package:flutter/material.dart';

class BelajarSesiDelapan extends StatefulWidget {

  @override
  State<StatefulWidget> createState() => _BelajarSesi8State();

}

class _BelajarSesi8State extends State<BelajarSesiDelapan> {
  final TextEditingController emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  var itemList = [
    "male", "female"
  ];

  String? selectedGender = "";
  bool isConsentChecked = false;

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Tidak boleh kosong";
                  }
                  return null;
                },
                decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder()
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                  items: itemList.map((item) {
                    return DropdownMenuItem(value: item, child: Text(item));
                  }).toList(),
                  validator: (value) {
                    if (value == null) {
                      return "Gender harus dipilih";
                    }
                    return null;
                  },
                  decoration: const InputDecoration(
                      labelText: "Gender",
                      border: OutlineInputBorder()
                  ),
                  onChanged: (value) {
                    setState(() {
                      selectedGender = value;
                    });
                  }
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(value: isConsentChecked, onChanged: (value) {
                    setState(() {
                      isConsentChecked = value ?? false;
                    });
                  }),
                  const Text("saya setuju"),
                ],
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                    onPressed: isConsentChecked ? submitForm : null,
                    child: const Text("Submit")
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}