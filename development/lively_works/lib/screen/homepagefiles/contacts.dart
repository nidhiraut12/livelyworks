import 'package:flutter/material.dart';
import 'package:lively_works/widgets/common.dart';

class Contacts extends StatefulWidget {
  const Contacts({super.key});

  @override
  State<Contacts> createState() => _ContactsState();
}

class _ContactsState extends State<Contacts> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: customAppBar('Contacts'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            contactTile("A", "Aarav Sharma", "+91 9876543210"),
            contactTile("P", "Priya Verma", "+91 9123456780"),
            contactTile("R", "Rahul Patel", "+91 9988776655"),
            contactTile("S", "Sneha Gupta", "+91 9871234567"),
            contactTile("V", "Vikram Singh", "+91 9012345678"),
            contactTile("N", "Neha Joshi", "+91 9876541230"),
            contactTile("K", "Karan Mehta", "+91 9765432109"),
            contactTile("M", "Meera Kapoor", "+91 9654321098"),
            contactTile("A", "Ananya Deshmukh", "+91 9543210987"),
            contactTile("R", "Rohan Kulkarni", "+91 9432109876"),
            contactTile("I", "Ishita Nair", "+91 9321098765"),
            contactTile("D", "Dev Malhotra", "+91 9210987654"),
          ],
        ),
      ),
    );
  }

  Widget contactTile(String initial, String name, String number) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: const Color(0xffA6C940),
            child: Text(
              initial,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          title: Text(name),
          subtitle: Text(number),
          trailing: const Icon(Icons.call),
          onTap: () {},
        ),
      ),
    );
  }
}