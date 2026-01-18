import 'package:flutter/material.dart';
import 'more_screen.dart';
import 'transfer_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 163, 158, 51),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildQuickActions(context),
                  _buildSendAgain(),
                  _buildLatestTransactions(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.only(top: 50, bottom: 30, left: 20, right: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Pocket Bank", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: Row(children: [Icon(Icons.stars, color: Colors.orange, size: 18), Text(" 1.972 Points")]),
              ),
            ],
          ),
          SizedBox(height: 30),
          Text("Your Balance", style: TextStyle(color: Colors.white70)),
          Text("Rs.50,000.00", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, -30),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _actionItem(context, Icons.swap_horiz, "Transfer", () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => TransferScreen()));
              }),
              _actionItem(context, Icons.account_balance_wallet, "Top Up", () {}),
              _actionItem(context, Icons.file_download, "Withdraw", () {}),
              _actionItem(context, Icons.grid_view, "More", () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => MoreScreen()));
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionItem(BuildContext context, IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(backgroundColor: const Color.fromARGB(255, 163, 158, 51).withOpacity(0.1), child: Icon(icon, color: const Color.fromARGB(255, 86, 82, 6))),
          SizedBox(height: 5),
          Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // Yahan Send Again aur Transaction list ka dummy widgets aayenge...
  Widget _buildSendAgain() { return ListTile(title: Text("Send Again"), trailing: Text("See all", style: TextStyle(color: Colors.teal))); }
  Widget _buildLatestTransactions() { return ListTile(title: Text("Latest Transaction"), trailing: Text("See all", style: TextStyle(color: Colors.teal))); }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color.fromARGB(255, 86, 82, 6),
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Report'),
        BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner, size: 40), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}