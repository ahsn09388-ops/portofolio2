import 'package:flutter/material.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  final String userName = "Ebrahem Mohamed";
  final String userEmail = "ebrahem@example.com";
  final String userPhone = "+20 100 123 4567";
  final String accountType = "Reader";
  final String avatarUrl = "https://i.pravatar.cc/300";

  final int totalBooks = 25;
  final int favorites = 7;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          SizedBox(height: 30),
          CircleAvatar(
            radius: 60,
            backgroundImage: NetworkImage(avatarUrl),
          ),
          SizedBox(height: 20),
          Text(
            userName,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            userEmail,
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          SizedBox(height: 10),
          Divider(),

          // معلومات إضافية
          ListTile(
            leading: Icon(Icons.phone),
            title: Text("Phone Number"),
            subtitle: Text(userPhone),
          ),
          ListTile(
            leading: Icon(Icons.account_circle),
            title: Text("Account Type"),
            subtitle: Text(accountType),
          ),
          Divider(),

          // إحصائيات
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStat("Books", totalBooks),
              _buildStat("Favourits", favorites),
            ],
          ),
          SizedBox(height: 30),

          // أزرار التحكم
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("ميزة التعديل لم تُفعّل بعد")),
              );
            },
            icon: Icon(Icons.edit),
            label: Text("تعديل الحساب"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              minimumSize: Size(double.infinity, 50),
            ),
          ),
          SizedBox(height: 15),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
            icon: Icon(Icons.logout),
            label: Text("تسجيل الخروج"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              minimumSize: Size(double.infinity, 50),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String label, int number) {
    return Column(
      children: [
        Text(
          number.toString(),
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 14, color: Colors.grey[700]),
        ),
      ],
    );
  }
}
