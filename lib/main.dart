import 'package:flutter/material.dart';

void main() {
  runApp(ELaundryApp());
}

class ELaundryApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("E-Laundry", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // - Profil User (Stack)
          Stack(
            children: [
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              Positioned(
                left: 16,
                top: 16,
                child: CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage("assets/profile.jpeg"),
                  backgroundColor: Colors.transparent,
                ),
              ),

              Positioned(
                left: 100,
                top: 30,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Wynter",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "Saldo: Rp 100.000",
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),

          // - GridView untuk Paket Laundry
          Text(
            "Paket Laundry",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          GridView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            children: [
              buildMenuItem(Icons.local_laundry_service, "Cuci Kering"),
              buildMenuItem(Icons.iron, "Cuci Setrika"),
              buildMenuItem(Icons.flash_on, "Express 1 Hari"),
              buildMenuItem(Icons.more_horiz, "Coming Soon"),
            ],
          ),
          SizedBox(height: 20),

          // - Pesanan Aktif
          Text(
            "Pesanan Aktif",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Card(
            color: Colors.grey.shade200,
            child: ListTile(
              leading: Icon(Icons.receipt, color: Colors.black),
              title: Text("Order #25644778"),
              subtitle: Text("Sedang diproses"),
            ),
          ),
          Card(
            color: Colors.grey.shade200,
            child: ListTile(
              leading: Icon(Icons.receipt_long, color: Colors.black),
              title: Text("Order #24744888"),
              subtitle: Text("Selesai"),
            ),
          ),
        ],
      ),

      // - Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "Orders"),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: "Notif",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  // - Fungsi bikin item menu GridView
  Widget buildMenuItem(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black26),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.black),
          SizedBox(height: 8),
          Text(label, style: TextStyle(fontSize: 13, color: Colors.black)),
        ],
      ),
    );
  }
}
