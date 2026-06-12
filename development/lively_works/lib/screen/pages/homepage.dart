import 'package:flutter/material.dart';
import 'package:lively_works/screen/homepagefiles/calendar.dart';
import 'package:lively_works/screen/homepagefiles/contacts.dart';
import 'package:lively_works/screen/homepagefiles/images.dart';
import 'package:lively_works/screen/homepagefiles/message.dart';
import 'package:lively_works/screen/homepagefiles/onbording.dart';
import 'package:lively_works/screen/homepagefiles/setting.dart';
import 'package:lively_works/widgets/common.dart';
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) { 
   
    return Scaffold(
            drawer: customDrawer(context),
            appBar: customAppBar('Home Page'),
      body:   SingleChildScrollView(
  padding: const EdgeInsets.all(20),
  child: GridView.count(
    crossAxisCount: 2,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    crossAxisSpacing: 20,
    mainAxisSpacing: 20,
    children: [
      ///settings
      tabbar(icon: Icons.settings, str: 'Setings', onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Setting(),));
      },),
      tabbar(icon: Icons.rocket, str: 'On Bording', onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Onbording(),));
      },),
      tabbar(icon: Icons.contacts, str: 'Contact', onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Contacts(),));
      },),
      tabbar(icon: Icons.table_chart, str: 'Datatable', onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Calendar(),));
      },),
      tabbar(icon: Icons.message, str: 'Message', onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Message(),));
      },),
      tabbar(icon: Icons.image, str: 'Images', onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Images(),));
      },),
      
    ],
  ),
)
    );
  }
  Widget tabbar(
   {required final  IconData icon,required String str,required VoidCallback onTap}
  ){
    return  InkWell(onTap: onTap,
      child: Container(
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(25),
            boxShadow: const [
              BoxShadow(
                color: Colors.white,
                offset: Offset(-6, -6),
                blurRadius: 12,
              ),
              BoxShadow(
                color: Color(0xFFD0D3CC),
                offset: Offset(6, 6),
                blurRadius: 12,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 45, color: Color(0xffb3d166)),
              SizedBox(height: 10),
              Text(str),
            ],
          ),
        ),
    );
  }
}