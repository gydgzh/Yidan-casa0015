// Directions map screen - shows route from user location to destination
// Uses flutter_map with OpenStreetMap tiles

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

import '../../data/models/news_item.dart';

class DirectionsMapScreen extends StatefulWidget {
  const DirectionsMapScreen({
    super.key,
    required this.destination,
  });

  final NewsItem destination;

  @override
  State<DirectionsMapScreen> createState() => _DirectionsMapScreenState();
}

class _DirectionsMapScreenState extends State<DirectionsMapScreen> {
  LatLng? _userLocation;
  bool _isLoadingLocation = true;
  late final MapController _mapController;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _getUserLocation();
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  Future<void> _getUserLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          _isLoadingLocation = false;
          // Default to UCL if no permission
          _userLocation = const LatLng(51.5246, -0.1340);
        });
        _fitBounds();
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _userLocation = LatLng(position.latitude, position.longitude);
        _isLoadingLocation = false;
      });
      _fitBounds();
    } catch (e) {
      setState(() {
        _isLoadingLocation = false;
        _userLocation = const LatLng(51.5246, -0.1340);
      });
      _fitBounds();
    }
  }

  void _fitBounds() {
    if (_userLocation != null) {
      final destination = LatLng(widget.destination.lat, widget.destination.lng);
      
      // Calculate center point between user and destination
      final centerLat = (_userLocation!.latitude + destination.latitude) / 2;
      final centerLng = (_userLocation!.longitude + destination.longitude) / 2;
      
      // Calculate distance to determine zoom level
      final distance = const Distance().as(LengthUnit.Kilometer, _userLocation!, destination);
      double zoom = 14.0;
      if (distance > 10) zoom = 11.0;
      else if (distance > 5) zoom = 12.0;
      else if (distance > 2) zoom = 13.0;
      
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          _mapController.move(LatLng(centerLat, centerLng), zoom);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final destination = LatLng(widget.destination.lat, widget.destination.lng);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Directions'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _userLocation ?? const LatLng(51.5246, -0.1340),
              initialZoom: 14.0,
              minZoom: 10.0,
              maxZoom: 18.0,
            ),
            children: [
              // OpenStreetMap Standard - Clear and readable
              TileLayer(
                urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                subdomains: const ['a', 'b', 'c'],
                userAgentPackageName: 'uk.ac.ucl.casa0015.localscope',
              ),
              // Dark overlay for better contrast
              Container(
                color: Colors.black.withOpacity(0.15),
              ),
              // Polyline showing route (simplified straight line)
              if (_userLocation != null)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: [_userLocation!, destination],
                      color: Colors.cyanAccent,
                      strokeWidth: 5.0,
                      borderStrokeWidth: 2.0,
                      borderColor: Colors.cyan.withOpacity(0.3),
                    ),
                  ],
                ),
              // User location marker
              if (_userLocation != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _userLocation!,
                      width: 24,
                      height: 24,
                      child: Container(
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: scheme.primary.withOpacity(0.6),
                              blurRadius: 12,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              // Destination marker
              MarkerLayer(
                markers: [
                  Marker(
                    point: destination,
                    width: 44,
                    height: 44,
                    child: Container(
                      decoration: BoxDecoration(
                        color: widget.destination.category.color,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: widget.destination.category.color.withOpacity(0.35),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        widget.destination.category.icon,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Attribution
          Positioned(
            left: 12,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.7),
                borderRadius: BorderRadius.circular(100),
              ),
              child: const Text(
                '© CARTO',
                style: TextStyle(fontSize: 11, color: Colors.white70),
              ),
            ),
          ),
          // Loading indicator
          if (_isLoadingLocation)
            const Center(
              child: CircularProgressIndicator(),
            ),
          // Info card at bottom
          Positioned(
            left: 16,
            right: 16,
            bottom: 60,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[900]?.withOpacity(0.95),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.grey[700]!,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.destination.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.place_rounded,
                          size: 16,
                          color: Colors.cyanAccent,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            widget.destination.locationName,
                            style: TextStyle(
                              color: Colors.grey[400],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (_userLocation != null)
                      FilledButton.icon(
                        onPressed: () {
                          // Navigate to destination location with close zoom
                          final destination = LatLng(
                            widget.destination.lat,
                            widget.destination.lng,
                          );
                          _mapController.move(destination, 16.0);
                        },
                        icon: const Icon(Icons.location_on_rounded),
                        label: const Text('Go to Destination'),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(double.infinity, 44),
                          backgroundColor: Colors.cyanAccent,
                          foregroundColor: Colors.black,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
