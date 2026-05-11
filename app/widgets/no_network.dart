import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NoNetwork extends StatelessWidget {
  final Function? onInit;
  const NoNetwork({Key? key, required this.onInit}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      // ✅ hapus height: double.infinity
      // ✅ ganti dengan SizedBox.expand agar mengisi penuh layar
      child: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wifi_off, size: 180, color: Color(0xffffca54)),
            SizedBox(height: 20),
            Text(
              "Terputus",
              style: GoogleFonts.tajawal(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Color(0xffffca54),
              ),
            ),
            SizedBox(height: 20),
            Container(
              margin: EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: Text(
                "Maaf, koneksi internet tidak tersedia, periksa koneksi internet Anda dan coba lagi",
                style: GoogleFonts.cairo(color: Color(0xff777777)),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 52,
              width: 160,
              child: ElevatedButton(
                onPressed: () async {
                  if (onInit != null) {
                    await onInit!();
                  }
                },
                child: Text(
                  "Muat Ulang",
                  style: GoogleFonts.cairo(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffffca54),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}