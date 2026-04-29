// Directions map screen – cyberpunk styled.
// Functionality identical to the previous version: real OSM tiles,
// geolocator user position, polyline + destination marker.

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/news_item.dart';
import '../../shared/widgets/cyber_window.dart';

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
    } catch (_) {
      setState(() {
        _isLoadingLocation = false;
        _userLocation = const LatLng(51.5246, -0.1340);
      });
      _fitBounds();
    }
  }

  void _fitBounds() {
    if (_userLocation != null) {
      final destination =
          LatLng(widget.destination.lat, widget.destination.lng);
      final centerLat =
          (_userLocation!.latitude + destination.latitude) / 2;
      final centerLng =
          (_userLocation!.longitude + destination.longitude) / 2;
      final distance = const Distance()
          .as(LengthUnit.Kilometer, _userLocation!, destination);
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
    final destination =
        LatLng(widget.destination.lat, widget.destination.lng);

    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: AppTheme.bg,
        title: const Text('ROUTE'),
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
              initialCenter:
                  _userLocation ?? const LatLng(51.5246, -0.1340),
              initialZoom: 14.0,
              minZoom: 10.0,
              maxZoom: 18.0,
            ),
            children: [
              // CARTO Dark Matter base tiles. Already a clear dark-theme
              // basemap so we apply NO colour filter — the road network is
              // fully readable straight from the source.
              TileLayer(
                urlTemplate:
                    'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png',
                subdomains: const ['a', 'b', 'c', 'd'],
                userAgentPackageName: 'uk.ac.ucl.casa0015.localscope',
                retinaMode: true,
                maxNativeZoom: 19,
              ),
              // Subtle top-left magenta vignette – ambience only.
              IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(-.85, -.85),
                      radius: 1.6,
                      colors: [
                        AppTheme.neonPink.withOpacity(.10),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              if (_userLocation != null)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: [_userLocation!, destination],
                      color: AppTheme.neonCyan,
                      strokeWidth: 5.0,
                      borderStrokeWidth: 2.0,
                      borderColor: AppTheme.neonCyan.withOpacity(.3),
                    ),
                  ],
                ),
              if (_userLocation != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _userLocation!,
                      width: 26,
                      height: 26,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppTheme.neonCyan,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.neonCyan.withOpacity(.7),
                              blurRadius: 14,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: destination,
                    width: 46,
                    height: 46,
                    child: Container(
                      decoration: BoxDecoration(
                        color: widget.destination.category.color,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: widget.destination.category.color
                                .withOpacity(.85),
                            blurRadius: 18,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Icon(
                        widget.destination.category.icon,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Scanline overlay
          IgnorePointer(
            child: CustomPaint(
              painter: _ScanlinePainter(),
              size: Size.infinite,
            ),
          ),
          // Attribution chip
          Positioned(
            left: 12,
            top: 12,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                border:
                    Border.all(color: AppTheme.outlineBright, width: 1),
              ),
              child: const Text(
                'OSM • LIVE',
                style: TextStyle(
                  color: AppTheme.softPink,
                  fontSize: 10,
                  fontFamily: AppTheme.monoFont,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          if (_isLoadingLocation)
            const Center(child: CircularProgressIndicator()),
          // Info card at bottom – uses CyberWindow.
          Positioned(
            left: 16,
            right: 16,
            bottom: 24,
            child: CyberWindow(
              title:
                  '> ROUTE :: ${widget.destination.id.toUpperCase()}',
              titleBarColor: widget.destination.category.color,
              titleColor: AppTheme.bg,
              iconLeading: widget.destination.category.icon,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.destination.title,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.place_rounded,
                        size: 14,
                        color: AppTheme.neonCyan,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          widget.destination.locationName.toUpperCase(),
                          style: const TextStyle(
                            color: AppTheme.neonCyan,
                            fontFamily: AppTheme.monoFont,
                            fontSize: 11,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (_userLocation != null)
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.neonCyan,
                          foregroundColor: AppTheme.bg,
                        ),
                        onPressed: () {
                          _mapController.move(destination, 16.0);
                        },
                        icon: const Icon(Icons.location_on_rounded),
                        label: const Text('CENTER ON DESTINATION'),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScanlinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(.04)
      ..strokeWidth = 1;
    for (double y = 0; y < size.height; y += 4) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
