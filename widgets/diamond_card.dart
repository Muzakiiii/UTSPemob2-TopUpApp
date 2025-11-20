import 'package:flutter/material.dart';

class DiamondCard extends StatelessWidget {
  final int jumlah;
  final bool selected;
  final VoidCallback onTap;

  const DiamondCard({
    super.key,
    required this.jumlah,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final harga = jumlah * 750;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: selected
                ? [Color(0xFF3A8DFF), Color(0xFF002C9B)]
                : [Color(0xFF4D4E71), Color(0xFF2C2D43)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? Colors.cyanAccent : Colors.white24,
            width: selected ? 3 : 1.6,
          ),
          boxShadow: [
            if (selected)
              BoxShadow(
                color: Colors.cyanAccent.withOpacity(0.55),
                blurRadius: 18,
                spreadRadius: 2,
                offset: const Offset(0, 3),
              ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/img/gambar_topup.webp",
              height: 42,
            ),
            const SizedBox(height: 12),

            Text(
              "$jumlah Diamond",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: selected ? Colors.white : Colors.white.withOpacity(0.9),
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "Rp $harga",
              style: TextStyle(
                fontSize: 13,
                color: selected
                    ? Colors.amberAccent
                    : Colors.white.withOpacity(0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
