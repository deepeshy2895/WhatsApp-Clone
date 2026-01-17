import 'package:flutter/material.dart';

class NumberFormPage extends StatefulWidget {
  @override
  State<NumberFormPage> createState() => _NumberFormPageState();
}

class _NumberFormPageState extends State<NumberFormPage> {
  String selectedCountry = 'Nepal'; 

  List<String> countries = ['Nepal', 'Africa', 'Italy', 'Germany'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 100),
          Text(
            'Enter your phone number',
            style: TextStyle(
              fontSize: 20,
              color: Color(0xFF00A884),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 50),
          Text('WhatsApp will need to verify your phone'),
          Text('number. Carrier charges may apply.'),
          SizedBox(height: 5),
          Text(
            'What’s my number?',
            style: TextStyle(color: Color(0xFF00A884)),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: DropdownButtonFormField<String>(
              value: selectedCountry,
              items: countries.map((String country) {
                return DropdownMenuItem<String>(
                  value: country, 
                  child: Text(country),
                );
              }).toList(),
              onChanged: (String? value) {
                setState(() {
                  selectedCountry = value!;
                });
              },
              decoration: InputDecoration(
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF00A884)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
