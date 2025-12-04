import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

final locationProvider = Provider<LocationService>((ref) => LocationService());

class LocationInfo {
  final Position position;
  final String address;

  LocationInfo(this.position, this.address);
}

class LocationService {
  Future<Position?> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }
    
    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.');
    }

    // When we reach here, permissions are granted and we can continue accessing the position of the device.
    final position = await Geolocator.getCurrentPosition();
    return position;
  }

  Future<LocationInfo> getCurrentLocationWithAddress() async {
    try {
      final position = await determinePosition();
      if (position == null) {
        throw Exception('Could not get location');
      }

      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isEmpty) {
        throw Exception('Could not determine address');
      }

      final placemark = placemarks[0];
      final address = [
        placemark.street,
        placemark.subLocality,
        placemark.locality,
        placemark.administrativeArea,
        placemark.country,
      ].where((element) => element != null && element.isNotEmpty).join(', ');

      return LocationInfo(position, address);
    } catch (e) {
      throw Exception('Error getting location: $e');
    }
  }
}