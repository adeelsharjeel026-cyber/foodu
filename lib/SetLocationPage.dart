import 'package:flutter/material.dart';
import 'package:foodu/PinPage.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

// Make sure you have a CreatePinPage defined somewhere, e.g.:
class CreatePinPage extends StatelessWidget {
  const CreatePinPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create New Pin")),
      body: const Center(child: Text("Here you make PIN")),
    );
  }
}

class SetLocationPage extends StatefulWidget {
  const SetLocationPage({super.key});
  @override
  State<SetLocationPage> createState() => _SetLocationPageState();
}

class _SetLocationPageState extends State<SetLocationPage> {
  GoogleMapController? mapController;
  LatLng? _currentLatLng;
  String _currentAddress = "";
  late TextEditingController _addressController;

  static const LatLng _fallbackLatLng = LatLng(40.7580, -73.9855);

  @override
  void initState() {
    super.initState();
    _addressController = TextEditingController();
    _determinePosition();
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      debugPrint("Location services disabled");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        debugPrint("Permission denied");
        return;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      debugPrint("Permission denied forever");
      return;
    }

    Position pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    LatLng latlng = LatLng(pos.latitude, pos.longitude);

    setState(() {
      _currentLatLng = latlng;
    });

    await _updateAddressFromLatLng(latlng);

    if (_currentAddress.isNotEmpty) {
      _addressController.text = _currentAddress;
    } else {
      _addressController.text =
          "${latlng.latitude.toStringAsFixed(6)}, ${latlng.longitude.toStringAsFixed(6)}";
    }

    if (mapController != null) {
      mapController!.animateCamera(CameraUpdate.newLatLng(latlng));
    }
  }

  Future<void> _updateAddressFromLatLng(LatLng latlng) async {
    try {
      List<Placemark> places = await placemarkFromCoordinates(
        latlng.latitude,
        latlng.longitude,
      );
      if (places.isNotEmpty) {
        Placemark p = places.first;
        String addr = "${p.street}, ${p.locality}, ${p.country}";
        setState(() {
          _currentAddress = addr;
        });
      }
    } catch (e) {
      debugPrint("Reverse geocode error: $e");
    }
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    if (_currentLatLng != null) {
      controller.animateCamera(CameraUpdate.newLatLng(_currentLatLng!));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1419),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1419),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Set Your Location",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(
              target: _currentLatLng ?? _fallbackLatLng,
              zoom: 14.0,
            ),
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
          ),
          Center(
            child: const Icon(Icons.location_on, size: 80, color: Colors.green),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildBottomSheet(context),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSheet(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xFF1B1F24),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 5,
            width: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 15),
          const Align(
            alignment: Alignment.center,
            child: Text(
              "Location",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
          const SizedBox(height: 46),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF0F1419),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              controller: _addressController,
              style: const TextStyle(color: Colors.white),
              readOnly: true,
              decoration: const InputDecoration(
                hintText: "Fetching location...",
                hintStyle: TextStyle(color: Colors.white54),
                suffixIcon: Icon(Icons.location_on, color: Colors.white),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 18,
                ),
              ),
            ),
          ),
          const SizedBox(height: 52),
          SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: () {
                // On tap, navigate to CreatePinPage
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PinPage()),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(30),
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Continue",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
