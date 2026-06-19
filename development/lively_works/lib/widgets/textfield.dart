import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final String hintText;
  final IconData icon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool obscureText;
  final int? maxLine;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hintText,
    required this.icon,
    required this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText = false, 
   this.maxLine,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  void initState() {
    
  }
  @override
  Widget build(BuildContext context) {
    FormFieldValidator<String>? finalValidator = widget.validator ??
    (value){
      if(value == null || value.isEmpty){
        return 'Please enter ${widget.label}';
      }
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              widget.label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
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
            child: TextFormField(
              maxLines:widget.maxLine??1 ,
              controller: widget.controller,
              validator: finalValidator,
              keyboardType: widget.keyboardType,
              obscureText: widget.obscureText,
              decoration: InputDecoration(
                border: InputBorder.none,
                icon: Icon(widget.icon),
                hintText: widget.hintText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}