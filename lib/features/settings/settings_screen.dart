// Settings screen – cyberpunk redesign. All controls remain functional and
// keep the same defaults / state model as before.

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/news_category.dart';
import '../../shared/widgets/cyber_window.dart';
import '../../shared/widgets/glitch_background.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double _radiusKm = AppConstants.defaultRadiusMeters / 1000;
  bool _autoLocate = true;
  final Set<NewsCategory> _prefs = <NewsCategory>{
    NewsCategory.hotspot,
    NewsCategory.community,
    NewsCategory.news,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: AppTheme.bg,
        title: const Text('CONFIG'),
      ),
      body: Stack(
        children: [
          const GlitchBackground(),
          ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              CyberWindow(
                title: '> CATEGORY_PREFS',
                iconLeading: Icons.category_rounded,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'WHICH CATEGORIES DO YOU CARE ABOUT?',
                      style: TextStyle(
                        color: AppTheme.softPink,
                        fontFamily: AppTheme.monoFont,
                        fontSize: 11,
                        letterSpacing: 1.4,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: NewsCategory.values
                          .where((c) => c != NewsCategory.all)
                          .map(_buildPrefChip)
                          .toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              CyberWindow(
                title: '> LOCATION_DAEMON',
                iconLeading: Icons.gps_fixed_rounded,
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    SwitchListTile.adaptive(
                      title: const Text(
                        'AUTO-LOCATE ON LAUNCH',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontFamily: AppTheme.monoFont,
                          fontSize: 12,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: const Text(
                        'Use device GPS to show nearby news',
                        style: TextStyle(
                          color: AppTheme.textMuted,
                          fontSize: 11,
                          height: 1.3,
                        ),
                      ),
                      value: _autoLocate,
                      onChanged: (v) => setState(() => _autoLocate = v),
                    ),
                    const Divider(height: 0),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text(
                                'SEARCH RADIUS',
                                style: TextStyle(
                                  color: AppTheme.textPrimary,
                                  fontFamily: AppTheme.monoFont,
                                  fontSize: 11,
                                  letterSpacing: 1.2,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const Spacer(),
                              CyberTag(
                                label:
                                    '${_radiusKm.toStringAsFixed(1)} KM',
                                color: AppTheme.neonCyan,
                              ),
                            ],
                          ),
                          Slider(
                            value: _radiusKm,
                            min: 0.5,
                            max: 10,
                            divisions: 19,
                            label: '${_radiusKm.toStringAsFixed(1)} km',
                            onChanged: (v) =>
                                setState(() => _radiusKm = v),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              CyberWindow(
                title: '> ACCOUNT_NODE',
                iconLeading: Icons.person_rounded,
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(
                        Icons.login_rounded,
                        color: AppTheme.neonPink,
                      ),
                      title: const Text(
                        'SIGN IN',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontFamily: AppTheme.monoFont,
                          fontSize: 12,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      subtitle: const Text(
                        'Save preferences and bookmarks',
                        style: TextStyle(
                          color: AppTheme.textMuted,
                          fontSize: 11,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right_rounded,
                        color: AppTheme.softPink,
                      ),
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.login),
                    ),
                    const Divider(height: 0),
                    ListTile(
                      leading: const Icon(
                        Icons.info_outline_rounded,
                        color: AppTheme.neonCyan,
                      ),
                      title: const Text(
                        'ABOUT',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontFamily: AppTheme.monoFont,
                          fontSize: 12,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      subtitle: const Text(
                        'CASA0015 • LOCALSCOPE v0.1.0',
                        style: TextStyle(
                          color: AppTheme.textMuted,
                          fontFamily: AppTheme.monoFont,
                          fontSize: 11,
                          letterSpacing: 1,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right_rounded,
                        color: AppTheme.softPink,
                      ),
                      onTap: () {
                        showAboutDialog(
                          context: context,
                          applicationName: 'LocalScope',
                          applicationVersion: '0.1.0',
                          applicationLegalese:
                              '© 2026 LocalScope • CASA0015',
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPrefChip(NewsCategory c) {
    final selected = _prefs.contains(c);
    return InkWell(
      onTap: () {
        setState(() {
          if (selected) {
            _prefs.remove(c);
          } else {
            _prefs.add(c);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? c.color : AppTheme.surface,
          border: Border.all(
            color: selected ? c.color : AppTheme.outlineBright,
            width: 1.2,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: c.color.withOpacity(.5),
                    blurRadius: 10,
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              c.icon,
              size: 12,
              color: selected ? Colors.white : c.color,
            ),
            const SizedBox(width: 6),
            Text(
              c.label,
              style: TextStyle(
                color: selected ? Colors.white : AppTheme.textPrimary,
                fontFamily: AppTheme.monoFont,
                fontSize: 10,
                letterSpacing: 1.4,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
