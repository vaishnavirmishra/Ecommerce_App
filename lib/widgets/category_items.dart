import 'package:flutter/material.dart';
class CategoryItems extends StatelessWidget {
  const CategoryItems({super.key, required this.title, required this.icon, required this.onTap, required this.isSelected});
final String title;
final IconData icon;
final VoidCallback onTap;
final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isSelected ? Colors.black: Colors.white,
              shape: BoxShape.circle,
             border: Border.all(color: Colors.grey.shade300),
             boxShadow: [
               BoxShadow(
                 color: Colors.black12,
                 blurRadius: 5
               )
             ]
            ),
            child: Icon(icon, size: 30,color: isSelected ? Colors.white : Colors.black,),
          ),
        ),
        SizedBox(height: 5,),
        Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: isSelected ? Colors.white : Colors.black),)
      ],

    );
  }
}
