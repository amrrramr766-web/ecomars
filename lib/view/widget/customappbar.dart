import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  final String titleappbar ; 
  final void Function()? onPressedIconfav ; 
  final void Function()? onPressedSearch ; 
  final void Function(String)? onChanged;
  final TextEditingController mycontroller;
  const CustomAppBar({super.key, required this.titleappbar,  
  required this.onPressedSearch,required this.onPressedIconfav, required this.onChanged,
   required this.mycontroller});

  @override
  Widget build(BuildContext context) {
    return Container(
                  margin: const EdgeInsets.only(top: 10),
                  child: Row(
                    children: [
                      Expanded(
            child: SizedBox(
              height: 48, // Ensures the height matches the icons
              child: TextFormField(
                controller:mycontroller ,
                onChanged:onChanged ,
                style: const TextStyle(fontSize: 16), // Adjust text size
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(vertical: 12), // Align text
                  prefixIcon: IconButton(
                  icon: const Icon(Icons.search), onPressed: onPressedSearch),
                  hintText: "Find Product",
                  hintStyle: const TextStyle(fontSize: 16),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
              ),
            ),
          ),
                      const SizedBox(width: 10),
                      

                        Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        width: 60,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: IconButton(
                          onPressed: onPressedIconfav,
                          icon: Icon(
                            Icons.favorite,
                            size: 30,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                      
                    ],
                  ),
                );
  }
}