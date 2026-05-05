// Real map widget using flutter_map with CARTO dark tiles.
//
// Functionality identical to before (geolocator + tiles + news markers).
//
// Tile choice: CARTO dark_all is dark by default, so the gray-channel
// difference between background and streets gives us a strong signal to
// re-map. We run that signal through a colour matrix that turns:
//   • dark background  → near-black with magenta cast
//   • minor streets    → mid magenta
//   • major streets    → bright neon pink
//   • text labels      → very light pink
// Result: streets are clearly visible AND the whole canvas is unmistakably
// part of the cyberpunk theme. No heavy overlay required.

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/news_item.dart';

class RealMapWidget extends StatefulWidget {
  const RealMapWidget({
    super.key,
    required this.items,
    required this.onMarkerTap,
  });

  final List<NewsItem> items;
  final ValueChanged<NewsItem> onMarkerTap;

  @override
  State<RealMapWidget> createState() => _RealMapWidgetState();
}

class _RealMapWidgetState extends State<RealMapWidget> {
  LatLng? _userLocation;
  bool _isLoadingLocation = true;

  // UCL coordinates (center of map)
  static const LatLng _uclLocation = LatLng(51.5246, -0.1340);

  @override
  void initState() {
    super.initState();
    _getUserLocation();
  }

  Future<void> _getUserLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => _isLoadingLocation = false);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() => _isLoadingLocation = false);
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _userLocation = LatLng(position.latitude, position.longitude);
        _isLoadingLocation = false;
      });
    } catch (_) {
      setState(() => _isLoadingLocation = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.outlineBright, width: 1.4),
        boxShadow: [
          BoxShadow(
            color: AppTheme.neonPink.withOpacity(.25),
            blurRadius: 22,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: _userLocation ?? _uclLocation,
              initialZoom: 14.0,
              minZoom: 10.0,
              maxZoom: 18.0,
            ),
            children: [
              // CARTO Dark Matter base tiles. Already a clear dark-theme
              // basemap (deep gray canvas, light-gray streets, light text)
              // so we deliberately apply NO colour filter — the road network
              // is fully readable straight from the source.
              TileLayer(
                urlTemplate:
                    'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}{r}.png',
                subdomains: const ['a', 'b', 'c', 'd'],
                userAgentPackageName: 'uk.ac.ucl.casa0015.localscope',
                retinaMode: true,
                maxNativeZoom: 19,
              ),
              // Subtle top-left magenta vignette – ambience only, kept
              // very light so the underlying streets stay readable.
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
              MarkerLayer(
                markers: widget.items.map((item) {
                  final color = item.category.color;
                  return Marker(
                    point: LatLng(item.lat, item.lng),
                    width: 46,
                    height: 46,
                    child: GestureDetector(
                      onTap: () => widget.onMarkerTap(item),
                      child: Container(
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: color.withOpacity(.85),
                              blurRadius: 18,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Icon(
                          item.category.icon,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  );
                }).toList(),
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
                              color: AppTheme.neonCyan.withOpacity(.9),
                              blurRadius: 16,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
          // Scanlines for the retro CRT feel.
          IgnorePointer(
            child: CustomPaint(
              painter: _ScanlinePainter(),
              size: Size.infinite,
            ),
          ),
          // Attribution
          Positioned(
            left: 8,
            bottom: 8,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                border: Border.all(
                  color: AppTheme.outlineBright,
                  width: 1,
                ),
              ),
              child: const Text(
                'CARTO • OSM',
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
        ],
      ),
    );
  }
}

class _ScanlinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(.05)
      ..strokeWidth = 1;
    for (double y = 0; y < size.height; y += 4) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
