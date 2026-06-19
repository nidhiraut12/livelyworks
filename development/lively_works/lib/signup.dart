import 'package:flutter/material.dart';
import 'package:lively_works/widgets/common.dart';
import 'package:lively_works/widgets/textfield.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  String gender = "";
  String female = "";
  String other = "";
  String? selectedStatus;
  final status = ['single', 'married', 'other'];
  final GlobalKey<FormState>_formKey = GlobalKey<FormState>();
  final TextEditingController _emailcontroller = TextEditingController();
   final TextEditingController _passwordcontroller = TextEditingController();
    final TextEditingController _name = TextEditingController();
     final TextEditingController _phone = TextEditingController();
      final TextEditingController _address = TextEditingController();

      

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              /// Logo Circle
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    color: bgColor,
                    shape: BoxShape.circle,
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
                  child: const Icon(
                    Icons.auto_graph,
                    size: 35,
                    color: Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              const Text(
                "Register ",
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Sign in to continue your analytics journey",
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
              SizedBox(height: 40),
              Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                            CustomTextField(label: 'Full Name', hintText: 'Name', icon:Icons.person_2_outlined , controller:_name),
                SizedBox(height: 5),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Gender',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    RadioListTile<String>(
                      contentPadding: EdgeInsets.all(0),
                      value: 'male',
                      groupValue: gender,
                      title: const Text('Male'),
                      onChanged: (value) {
                        setState(() {
                          gender = value!;
                        });
                      },
                    ),
                    RadioListTile<String>(
                      contentPadding: EdgeInsets.all(0),
                      value: 'female',
                      groupValue: gender,
                      title: const Text('female'),
                      onChanged: (value) {
                        setState(() {
                          gender = value!;
                        });
                      },
                    ),
                    RadioListTile<String>(
                      contentPadding: EdgeInsets.all(0),
                      value: 'other',
                      groupValue: gender,
                      title: const Text('other'),
                      onChanged: (value) {
                        setState(() {
                          gender = value!;
                        });
                      },
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Martial status',style: TextStyle(fontWeight: FontWeight.bold),),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.white,
                        offset: Offset(-5, -5),
                        blurRadius: 10,
                      ),
                      BoxShadow(
                        color: Color(0xFFD0D3CC),
                        offset: Offset(5, 5),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: DropdownButton<String>(
                    value: selectedStatus,
                    hint: const Text("Select Status"),
                    isExpanded: true,
                    underline: const SizedBox(),
                    items: status.map((String item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Text(item[0].toUpperCase() + item.substring(1)),
                      );
                    }).toList(),
                    onChanged: (String? value) {
                      setState(() {
                        selectedStatus = value;
                      });
                    },
                  ),
                ),
                CustomTextField(label: 'Contact Details', hintText: 'Phone', icon: Icons.call, controller: _phone),
                          CustomTextField(label: 'email address', hintText: 'email', icon: Icons.email, controller: _emailcontroller),
                          CustomTextField(label: 'enter Password', hintText: 'Password', icon: Icons.password, controller: _passwordcontroller),
                          CustomTextField(label: 'Address Details', hintText: 'Address', icon: Icons.home, controller: _address,maxLine: 1,),
                          
                          
                            ],
                          ),
              ),
       
          
          Padding(
            padding: const EdgeInsets.all(20),
            child: InkWell(
              onTap: () {
                if(_formKey.currentState!.validate()){
                  print('Name: ${_name.text}');
                   print('email: ${_emailcontroller.text}');
                    print('Password: ${_passwordcontroller.text}');
                     print('phone: ${_phone.text}');
                      print('Address: ${_address.text}');
                      
               
                }
              },
              child: Container(
                height: 50,
                width: 320,
              decoration: 
              BoxDecoration(color: 
              const Color.fromARGB(255, 175, 221, 97),
              borderRadius: BorderRadius.circular(30)
              ),
              child: Center(child: Text('Register',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),
              ),
            ),
          )
            ],
        ),

        
        ),
      ),
      );
    
  }
}
