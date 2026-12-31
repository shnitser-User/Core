import 'package:flutter/material.dart';  
  
import '../controllers/shnit_controller.dart';  
  
   
  
/// 5. Профіль і онбординг (Profile): антибот-верифікація телефону (+1 SNT) та Ad Boost.  
  
class ProfileView extends StatelessWidget {  
  
 final ShnitController controller;  
  
   
  
const ProfileView({super.key, required this.controller});  
  
   
  
@override  
  
 Widget build(BuildContext context) {  
  
 final phoneCtrl = TextEditingController();  
  
 final codeCtrl = TextEditingController();  
  
   
  
return ListView(  
  
 padding: const EdgeInsets.all(16),  
  
 children: [  
  
 Card(  
  
 child: Padding(  
  
 padding: const EdgeInsets.all(16),  
  
 child: Column(  
  
 crossAxisAlignment: CrossAxisAlignment.start,  
  
 children: [  
  
 Text(  
  
 controller.isPhoneVerified  
  
 ? 'Телефон верифіковано ✓'  
  
 : 'Антибот-верифікація (бонус +1 SNT)',  
  
 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),  
  
 ),  
  
 if (!controller.isPhoneVerified) ...[  
  
 const SizedBox(height: 12),  
  
 TextField(  
  
 controller: phoneCtrl,  
  
 decoration: const InputDecoration(labelText: 'Номер телефону'),  
  
 ),  
  
 TextField(  
  
 controller: codeCtrl,  
  
 decoration: const InputDecoration(labelText: 'Код підтвердження'),  
  
 ),  
  
 const SizedBox(height: 12),  
  
 ElevatedButton(  
  
 onPressed: () => controller.verifyPhone(phoneCtrl.text, codeCtrl.text),  
  
 child: const Text('Підтвердити та отримати 1 SNT'),  
  
 ),  
  
 ],  
  
 ],  
  
 ),  
  
 ),  
  
 ),  
  
 ],  
  
 );  
  
 }  
  
}  
  