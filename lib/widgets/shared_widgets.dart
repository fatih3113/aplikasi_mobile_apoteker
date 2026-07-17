import 'package:flutter/material.dart';

class MedicineIcon extends StatelessWidget {
  const MedicineIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Botol Kuning
            Container(
              width: 100,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.orangeAccent,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.black, width: 3),
              ),
            ),
            // Label Putih + Palang Medis
            Container(
              width: 70,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: const Icon(Icons.add, color: Colors.orange, size: 30),
            ),
            // Tutup Botol
            Positioned(
              top: 0,
              child: Container(
                width: 60,
                height: 15,
                decoration: BoxDecoration(
                  color: Colors.orange[700],
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: Colors.black, width: 2),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}