import 'package:flutter/material.dart';
import 'receipt_screen.dart';

class TransferFriendScreen extends StatefulWidget {
  @override
  _TransferFriendScreenState createState() => _TransferFriendScreenState();
}

class _TransferFriendScreenState extends State<TransferFriendScreen> {
  // Customizable Balance
  double myBalance = 50000.00; 
  TextEditingController amountController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 163, 158, 51),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Transfer to Friends"),
        actions: [Icon(Icons.help_outline), SizedBox(width: 10)],
      ),
      body: Column(
        children: [
          _buildBalanceHeader(),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildInputFields(),
                    SizedBox(height: 100),
                    _buildProceedButton(context),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Your Balance", style: TextStyle(color: Colors.white70)),
              Text("Rs. ${myBalance.toStringAsFixed(0)}", 
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
          ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.add_card, size: 16),
            label: Text("Top Up"),
            style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(213, 255, 255, 255), shape: StadiumBorder()),
          )
        ],
      ),
    );
  }

  Widget _buildInputFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            hintText: "Input Phone Number",
            suffixIcon: Icon(Icons.contact_page, color:const Color.fromARGB(255, 86, 82, 6)),
          ),
        ),
        SizedBox(height: 30),
        Center(child: Text("Set Amount", style: TextStyle(color: Colors.grey, fontSize: 16))),
        TextField(
          controller: amountController,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            prefixText: "Rs. ",
            border: InputBorder.none,
            hintText: "0",
          ),
        ),
        SizedBox(height: 20),
        Text("Notes (Optional)", style: TextStyle(color: Colors.grey)),
        TextField(
          maxLines: 3,
          decoration: InputDecoration(
            hintText: "Write your notes here",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          ),
        ),
      ],
    );
  }

  Widget _buildProceedButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: () {
          // Real-time amount pass ho rahi hai Receipt screen ko
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ReceiptScreen(
                amount: amountController.text.isEmpty ? "0" : amountController.text,
                friendName: "Ali Asad", // Dummy name
                phoneNumber: phoneController.text,
              ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 86, 82, 6).withOpacity(0.3), // Initial color like SS
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          elevation: 0,
        ),
        child: Text("Proceed to Transfer", style: TextStyle(color: Colors.white, fontSize: 18)),
      ),
    );
  }
}