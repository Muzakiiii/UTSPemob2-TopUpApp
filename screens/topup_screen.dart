import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../widgets/diamond_card.dart';

final selectedDiamondProvider = StateProvider<int?>((ref) => null);
final selectedPaymentProvider = StateProvider<String?>((ref) => null);

class TopUpDiamondScreen extends ConsumerWidget {
  const TopUpDiamondScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDiamond = ref.watch(selectedDiamondProvider);
    final selectedPayment = ref.watch(selectedPaymentProvider);
    final choices = [86, 172, 257, 344, 429, 514, 600, 706];

    final List<String> bannerList = [
      "assets/img/gambar_topup2.webp",
      "assets/img/gambar_topup3.jpg",
      "assets/img/gambar_topup4.jpg",
    ];

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(58),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6A11CB), Color(0xFF2575FC)], 
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: AppBar(
            title: const Text(
              "Top Up Diamond",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 21,
              ),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            iconTheme: const IconThemeData(color: Colors.white),
          ),
        ),
      ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 5),

              CarouselSlider(
                items: bannerList.map((img) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      img,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  );
                }).toList(),
                options: CarouselOptions(
                  height: 160,
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 4),
                  enlargeCenterPage: true,
                  viewportFraction: 0.88,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Progress Reward Mingguan",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: LinearProgressIndicator(
                  value: selectedDiamond == null ? 0 : 0.4,
                  minHeight: 10,
                  backgroundColor: Colors.white54,
                  color: Colors.greenAccent,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Top Up 3x minggu ini untuk mendapatkan hadiah bonus!",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 25),

              const Text(
                "Pilih Nominal Diamond",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 145,
                ),
                itemCount: choices.length,
                itemBuilder: (context, index) {
                  final d = choices[index];
                  return DiamondCard(
                    jumlah: d,
                    selected: selectedDiamond == d,
                    onTap: () {
                      ref.read(selectedDiamondProvider.notifier).state = d;
                    },
                  );
                },
              ),

              const SizedBox(height: 25),

              const Text(
                "Pilih Metode Pembayaran",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 14),

              Wrap(
                spacing: 10,
                children: ["Dana", "OVO", "Gopay", "QRIS", "BCA"]
                    .map((method) => ChoiceChip(
                          label: Text(method),
                          selected: selectedPayment == method,
                          onSelected: (_) {
                            ref.read(selectedPaymentProvider.notifier).state = method;
                          },
                        ))
                    .toList(),
              ),

              const SizedBox(height: 28),

              Text(
                "Total Harga: Rp ${selectedDiamond != null ? selectedDiamond * 750 : 0}",
                style: const TextStyle(
                    fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 14),

              ElevatedButton(
                onPressed: (selectedDiamond != null && selectedPayment != null)
                    ? () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Pembayaran Berhasil!",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                            margin: EdgeInsets.all(12),
                            duration: Duration(seconds: 2),
                          ),
                        );

                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("🎉 Pembayaran Berhasil"),
                            content: Text(
                              "Diamond telah dikirim ke akun Anda.\n\n"
                              "Jumlah: $selectedDiamond\n"
                              "Metode: $selectedPayment",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("OK"),
                              )
                            ],
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  backgroundColor: (selectedDiamond != null && selectedPayment != null)
                      ? Colors.deepPurple
                      : Colors.deepPurple.withOpacity(0.4),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                child: const Text(
                  "Bayar Sekarang",
                  style: TextStyle(fontSize: 16),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
