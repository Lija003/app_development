import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FormPage(),
    );
  }
}

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();

  String name = "", roll = "", reg = "", phone = "", about = "";
  String? blood, gender, place;

  Map data = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Simple Form")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      decoration: const InputDecoration(labelText: "Name"),
                      onChanged: (v) => name = v,
                      validator: (v) => v!.isEmpty ? "Enter name" : null,
                    ),
                    TextFormField(
                      decoration: const InputDecoration(labelText: "Roll"),
                      onChanged: (v) => roll = v,
                      validator: (v) => v!.isEmpty ? "Enter roll" : null,
                    ),
                    TextFormField(
                      decoration:
                          const InputDecoration(labelText: "Registration"),
                      onChanged: (v) => reg = v,
                      validator: (v) => v!.isEmpty ? "Enter registration" : null,
                    ),

                    DropdownButtonFormField(
                      hint: const Text("Blood Group"),
                      items: ["A+", "B+", "O+", "AB+","A-", "B-", "O-", "AB-"]
                          .map((e) =>
                              DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) => blood = v,
                      validator: (v) => v == null ? "Select blood" : null,
                    ),

                    const SizedBox(height: 10),

                    // Gender + Place same row
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField(
                            hint: const Text("Gender"),
                            items: ["Male", "Female"]
                                .map((e) => DropdownMenuItem(
                                    value: e, child: Text(e)))
                                .toList(),
                            onChanged: (v) => gender = v,
                            validator: (v) =>
                                v == null ? "Select gender" : null,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: DropdownButtonFormField(
                            hint: const Text("Place"),
                            items: ["Dhaka","Sylhet", "Chittagong","Barisal","Khulna", "Rajshahi"]
                                .map((e) => DropdownMenuItem(
                                    value: e, child: Text(e)))
                                .toList(),
                            onChanged: (v) => place = v,
                            validator: (v) =>
                                v == null ? "Select place" : null,
                          ),
                        ),
                      ],
                    ),

                    TextFormField(
                      decoration:
                          const InputDecoration(labelText: "Phone Number"),
                      onChanged: (v) => phone = v,
                      validator: (v) => v!.isEmpty ? "Enter phone" : null,
                    ),
                    TextFormField(
                      decoration:
                          const InputDecoration(labelText: "About Me"),
                      maxLines: 2,
                      onChanged: (v) => about = v,
                      validator: (v) => v!.isEmpty ? "Enter something" : null,
                    ),

                    const SizedBox(height: 15),

                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          setState(() {
                            data = {
                              "Name": name,
                              "Roll": roll,
                              "Reg": reg,
                              "Blood": blood!,
                              "Gender": gender!,
                              "Place": place!,
                              "Phone": phone,
                              "About": about,
                            };
                          });

                          _formKey.currentState!.reset();
                        }
                      },
                      child: const Text("Submit"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Output
              if (data.isNotEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: data.entries
                          .map<Widget>((e) => Text("${e.key}: ${e.value}"))
                          .toList(),
                    ),
                  ),
                )
            ],
          ),
        ),
      ),
    );
  }
}