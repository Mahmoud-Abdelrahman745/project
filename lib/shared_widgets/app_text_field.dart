// import 'package:flutter/material.dart';

// class AppTextField extends StatefulWidget {

//   const AppTextField({
//     super.key,
//     required this.hint,
//     required this.icon,
//     this.isPassword = false,
//     this.type = TextInputType.text,
//   });

//   final String hint;
//   final IconData icon;
//   final bool? isPassword;
//   final TextInputType? type;

//   @override
//   State<AppTextField> createState() => _AppTextFieldState();
// }

// class _AppTextFieldState extends State<AppTextField> {
//   bool isVisible = false;

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       keyboardType: widget.type,
//       obscureText: widget.isPassword! && isVisible,
//       decoration: InputDecoration( 
//         border: getBorder(),
//         enabledBorder: getBorder(Colors.grey),
//         focusedBorder: getBorder(Colors.black),
//         hintText: widget.hint,
//         hintStyle: TextStyle(color: Colors.grey.shade400),
//         prefixIcon: Icon(widget.icon),
//         suffixIcon: widget.isPassword!
//             ? IconButton(
//                 onPressed: () {
//                   setState(() {
//                     isVisible = !isVisible;
//                   });
//                 },
//                 icon: Icon(isVisible ? Icons.visibility_off : Icons.visibility),
//               )
//             : null,
//       ),
//     );
//   }

//   OutlineInputBorder getBorder([Color? color]) {
//     return OutlineInputBorder(
//       borderRadius: BorderRadius.circular(15),
//       borderSide: BorderSide(color: color ?? Colors.grey),
//     );
//   }
// }
