import 'package:flutter/material.dart';

class ReceiptScreen extends StatelessWidget {
  final String amount;
  final String friendName;
  final String phoneNumber;

  ReceiptScreen({required this.amount, required this.friendName, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 163, 158, 51),
      body: Center(
        child:SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    CircleAvatar(radius: 30, backgroundColor:  const Color.fromARGB(255, 86, 82, 6), child: Icon(Icons.check, color: Colors.white, size: 40)),
                    SizedBox(height: 15),
                    Text("Transfer Successful", style: TextStyle(color: const Color.fromARGB(255, 86, 82, 6), fontSize: 20, fontWeight: FontWeight.bold)),
                    Text("Your transaction is successful", style: TextStyle(color: const Color.fromARGB(255, 9, 5, 5))),
                    SizedBox(height: 30),
                    // Real-time Amount Displayed here
                    Text("Rs. $amount", style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold)),
                    SizedBox(height: 20),
                    Text("Send to", style: TextStyle(fontWeight: FontWeight.bold)),
                    ListTile(
                      leading: CircleAvatar(backgroundImage: NetworkImage('assets/a2.jpeg')),
                      title: Text(friendName, style: TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(phoneNumber),
                    ),
                    Divider(),
                    _detailRow("Payment", "Rs. $amount"),
                    _detailRow("Date", "January 10, 2026"),
                    _detailRow("Fee", "Rs. 0"),
                    Divider(),
                    _detailRow("Total Payment", "Rs. $amount", isTotal: true),
                  ],
                ),
              ),
              SizedBox(height: 30),
              _buildOutlineButton("Share", Colors.white),
              SizedBox(height: 15),
              _buildSolidButton(context, "Back to Home"),
            ],
          ),
        ),
      ),
      )
    );
  }

  Widget _detailRow(String title, String value, {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(color: const Color.fromARGB(255, 15, 7, 7))),
          Text(value, style: TextStyle(fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, fontSize: isTotal ? 18 : 14)),
        ],
      ),
    );
  }

  Widget _buildOutlineButton(String text, Color color) {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(border: Border.all(color: color, width: 2), borderRadius: BorderRadius.circular(30)),
      child: Center(child: Text(text, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold))),
    );
  }

  Widget _buildSolidButton(BuildContext context, String text) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
        style: ElevatedButton.styleFrom(backgroundColor: Colors.white, shape: StadiumBorder()),
        child: Text(text, style: TextStyle(color: const Color.fromARGB(255, 86, 82, 6), fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}