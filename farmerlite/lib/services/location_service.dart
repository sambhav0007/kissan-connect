import 'package:geolocator/geolocator.dart';

class LocationService {
  static const double apmcLat = 21.2400895;
  static const double apmcLng = 78.9009647;

  static Future<double> getDistanceFromAPMC() async {
    final pos = await Geolocator.getCurrentPosition();
    return Geolocator.distanceBetween(
          pos.latitude,
          pos.longitude,
          apmcLat,
          apmcLng,
        ) /
        1000;
  }
}
