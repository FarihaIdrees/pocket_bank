import 'package:flutter/material.dart';
import 'transfer_friend_screen.dart'; // Iska import zaroori hai

class TransferScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 163, 158, 51),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Transfer", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: const [Icon(Icons.help_outline, color: Colors.white), SizedBox(width: 15)],
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  // Transfer to Friends Card (Navigation Added)
                  Expanded(
                    child: _transferCard(
                      context, 
                      Icons.people, 
                      "Transfer to Friends", 
                      () {
                        // Navigation to Friend Screen
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => TransferFriendScreen()),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 15),
                  // Transfer to Bank Card (Abhi empty rakha hai)
                  Expanded(
                    child: _transferCard(
                      context, 
                      Icons.account_balance, 
                      "Transfer to Bank", 
                      () {},
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Latest Transfer",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                children: [
                  _historyTile("sara Asghar", "Yesterday · 19:12", "Rp 10,000.00", "assets/a1.jpeg"),
                  _historyTile("Ali Asad", "May 31, 2025 · 09:13", "Rp 25,000.00", "assets/a2.jpeg"),
                  _historyTile("Hareem", "April 20, 2025 · 20:29", "Rp 5000.00", "assets/a5.jpeg"),
                  _historyTile("Fariha", "April 24, 2025 · 04:18", "Rp 12500.00", "assets/a6.jpeg"),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // Card Widget
  Widget _transferCard(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 25),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 255, 255, 255), // Light purple background
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Icon(icon, size: 40, color: const Color.fromARGB(255, 86, 82, 6) ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // History List Tile
  Widget _historyTile(String name, String date, String amount, String imagePath) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: AssetImage(imagePath),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      trailing: Text(
        amount,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}