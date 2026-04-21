import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  /// FPT University, Ho Chi Minh City
  static const LatLng _storeLocation = LatLng(10.8411, 106.8098);

  static const CameraPosition _initialCamera = CameraPosition(
    target: _storeLocation,
    zoom: 16.0,
  );

  GoogleMapController? _mapController;

  late final Set<Marker> _markers = {
    Marker(
      markerId: const MarkerId('ecoshop_store'),
      position: _storeLocation,
      infoWindow: const InfoWindow(
        title: 'EcoShop - Trụ sở chính',
        snippet: 'FPT University, TP.HCM, VN',
      ),
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
    ),
  };

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  void _goToStore() {
    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        const CameraPosition(
          target: _storeLocation,
          zoom: 17.5,
          tilt: 45.0,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Store Location')),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: _initialCamera,
            markers: _markers,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
          ),
          Positioned(
            bottom: 100,
            right: 16,
            child: FloatingActionButton(
              heroTag: 'locate_store',
              onPressed: _goToStore,
              backgroundColor: Colors.green,
              child: const Icon(Icons.my_location, color: Colors.white),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: const ListTile(
                leading: Icon(Icons.location_on, color: Colors.red, size: 40),
                title: Text('EcoShop - Trụ sở chính'),
                subtitle: Text('FPT University, TP.HCM, VN'),
                trailing: Icon(Icons.directions, color: Colors.blue),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
