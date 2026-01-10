import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';

class EmergencyService {
  static const MethodChannel _channel =
      MethodChannel('emergency_whatsapp');

  /// Main function called from Home
  static Future<void> sendEmergency(String phone) async {
    // 1. Check location service
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw 'Location service is disabled';
    }

    // 2. Permission handling
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw 'Location permission permanently denied';
    }

    // 3. Get GPS position
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // 4. Google Maps link
    final mapsLink =
        'https://www.google.com/maps?q=${position.latitude},${position.longitude}';

    // 5. Message
    final message =
        '🚨 DARURAT!\n'
        'Saya membutuhkan bantuan.\n\n'
        'Lokasi saya:\n$mapsLink';

    // 6. Send to WhatsApp via native intent
    final url =
        'https://wa.me/$phone?text=${Uri.encodeComponent(message)}';

    await _channel.invokeMethod('send', {'url': url});
  }
}
