import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:safe_button/emergency_service.dart';
import 'package:safe_button/login.dart';
import 'package:safe_button/settings.dart';
import 'wa_storage.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool _loadingEmergency = false;
  bool _loggingOut = false;

  // Kirim pesan darurat
  Future<void> _sendEmergency() async {
    setState(() => _loadingEmergency = true);

    try {
      final waNumber = await WAStorage.getNumber();

      if (waNumber == null || waNumber.isEmpty) {
        throw 'Nomor WhatsApp belum disetel';
      }

      await EmergencyService.sendEmergency(waNumber);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pesan darurat terkirim ✅')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      setState(() => _loadingEmergency = false);
    }
  }

  // Logout dari Firebase
  Future<void> _logout() async {
    setState(() => _loggingOut = true);

    try {
      await FirebaseAuth.instance.signOut();

      await WAStorage.clearNumber();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const Login(),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Logout gagal: $e')),
      );
    } finally {
      setState(() => _loggingOut = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: _loggingOut
                ? const CircularProgressIndicator(color: Colors.white)
                : const Icon(Icons.logout),
            onPressed: _loggingOut ? null : _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // TOMBOL DARURAT
              SizedBox(
                width: double.infinity,
                height: 70,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  onPressed: _loadingEmergency ? null : _sendEmergency,
                  child: _loadingEmergency
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          'TOMBOL DARURAT',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 24),

              // PENGATURAN
              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Settings(),
                      ),
                    );
                  },
                  child: const Text(
                    'PENGATURAN',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
