import 'package:flutter/material.dart';

class HeaderAppbar extends StatelessWidget {
  const HeaderAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      alignment: Alignment.center,
      child: Column(
        children: [
          Text(
            'Jagad Wiyata',
            style: TextStyle(
              fontSize: 24,
              fontWeight: .bold,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),

          const Text(
            'Penerjemah Jawa - Indonesia',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
