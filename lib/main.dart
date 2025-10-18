import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  final String name;
  final String position;
  final String email;
  final String phoneNumber;
  final String imageUrl;

  ProfileCard({
    required this.name,
    required this.position,
    required this.email,
    required this.phoneNumber,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Profile Image
            CircleAvatar(radius: 50, backgroundImage: NetworkImage(imageUrl)),
            SizedBox(height: 16),
            // Name and Position
            Text(
              name,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              position,
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            SizedBox(height: 16),
            Divider(),
            SizedBox(height: 10),
            // Email
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.email, color: Colors.blue),
                SizedBox(width: 8.0), // *** แก้ไข: เพิ่มค่า width ***
                Text(email, style: TextStyle(fontSize: 16)),
              ],
            ),
            SizedBox(
              height: 16.0,
            ), // *** แก้ไข: เพิ่มค่า height (เพื่อคั่นระหว่าง Email และ Phone) ***
            // Phone number
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.phone, color: Colors.green),
                SizedBox(width: 8.0), // *** แก้ไข: เพิ่มค่า width ***
                Text(phoneNumber, style: TextStyle(fontSize: 16)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 234, 229, 171),

        body: Center(
          child: ProfileCard(
            name: 'Thanakorn Pacawanich',
            position: 'Programmer',
            email: 'pacawanich@silpakorn.edu',
            phoneNumber: 'xxx-xxxxxxxxxx',
            imageUrl:
                'https://scontent.fbkk8-4.fna.fbcdn.net/v/t1.6435-9/130084794_2478600279109990_9150569888731698144_n.jpg?_nc_cat=100&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=xFci-WKVL2AQ7kNvwHiyamk&_nc_oc=AdmU-3Q73DTHwPmRJB7psBFqBnUZqMwiPbex48XLo7uajAGA3qbDFpvHv9RqCUSVjPCFeIVz3M4k9fwwom9MNVYX&_nc_zt=23&_nc_ht=scontent.fbkk8-4.fna&_nc_gid=dDCtjooDEtUsZ_au1ewd_w&oh=00_Afe_87SSMVbsch6exYqJnkkxpb5isTwPf3whyV2U-2BkNQ&oe=691AB44D',
          ),
        ),
      ),
    );
  }
}
