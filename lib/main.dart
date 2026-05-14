import 'package:flutter/material.dart';

void main() {
  runApp(const SnackBarUygulamasi());
}

class SnackBarUygulamasi extends StatelessWidget {
  const SnackBarUygulamasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SnackBar Örneği',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SnackBarEkrani(),
    );
  }
}

class SnackBarEkrani extends StatelessWidget {
  const SnackBarEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SnackBar Kullanımı'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // Sayfayı boş bırakıp sadece ortasına bir buton ekliyoruz
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // 1. SnackBar Bileşenini Tasarlıyoruz
            final snackBar = SnackBar(
              content: const Text('Merhaba! Ben 2 saniye sonra kaybolacağım.'),
              // İstediğiniz 2 saniyelik süre sınırını burada belirliyoruz
              duration: const Duration(seconds: 2),
              // Modern bir görünüm için yüzen (floating) stili ekliyoruz
              behavior: SnackBarBehavior.floating,
              // İsteğe bağlı: Kullanıcının süreyi beklemeden kapatabilmesi için bir aksiyon
              action: SnackBarAction(
                label: 'Kapat',
                onPressed: () {
                  // Butona basıldığında zaten kapanacağı için burası boş kalabilir
                },
              ),
            );

            // 2. Tasarladığımız SnackBar'ı Ekranda Gösteriyoruz
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          },
          child: const Text('SnackBar Göster'),
        ),
      ),
    );
  }
}