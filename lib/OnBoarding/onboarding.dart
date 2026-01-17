import 'package:flutter/material.dart';
import 'package:whatsapp/screens/number_form.dart';

class OnBoarding_Screen extends StatelessWidget {
  const OnBoarding_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/onboarding_image.png'),
            const SizedBox(
              height: 30,
            ),
            Text(
              'Welcome to WhatsApp',
              style: TextStyle(fontSize: 23),
            ),
            SizedBox(
              height: 15,
            ),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(style: TextStyle(color: Colors.black), children: [
                TextSpan(text: 'Read out '),
                TextSpan(
                    text: 'Privacy Policy. ',
                    style: TextStyle(color: Color(0xFF0C42CC))),
                TextSpan(text: 'Tap ' 'Agree and continue' '\n'),
                TextSpan(text: 'to accept the'),
                TextSpan(
                    text: 'Terms of Service.',
                    style: TextStyle(color: Color(0xFF0C42CC))),
              ]),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => NumberFormPage()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF25D366),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              child: Text('Agree and continue')),
        ),
      ),
    );
  }
}
