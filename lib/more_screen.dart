import 'package:flutter/material.dart';

class MoreScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  const Color.fromARGB(255, 163, 158, 51),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, title: Text("Main Menu")),
      body: Container(
        margin: EdgeInsets.only(top: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        ),
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            Text("Main Menu", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            _buildGrid([
              _gridIcon(Icons.swap_horiz, "Transfer"),
              _gridIcon(Icons.account_balance_wallet, "Top Up"),
              _gridIcon(Icons.file_download, "Withdraw"),
              _gridIcon(Icons.arrow_downward, "Request"),
            ]),
            SizedBox(height: 30),
            Text("Payment List", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            _buildGrid([
              _gridIcon(Icons.phone_android, "Pulsa"),
              _gridIcon(Icons.bolt, "Electricity"),
              _gridIcon(Icons.confirmation_number, "Tickets"),
              _gridIcon(Icons.school, "Education"),
              _gridIcon(Icons.favorite, "Insurance"),
              _gridIcon(Icons.trending_up, "Invest"),
              _gridIcon(Icons.wifi, "Internet"),
              _gridIcon(Icons.videogame_asset, "Games"),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid(List<Widget> children) {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      mainAxisSpacing: 20,
      children: children,
    );
  }

  Widget _gridIcon(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(radius: 25, backgroundColor:  const Color.fromARGB(255, 86, 82, 6).withOpacity(0.05), child: Icon(icon, color: const Color.fromARGB(255, 86, 82, 6))),
        SizedBox(height: 5),
        Text(label, style: TextStyle(fontSize: 11), textAlign: TextAlign.center),
      ],
    );
  }
}