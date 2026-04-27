// Settings screen.
//
// In stage 1 the controls are static; in stage 2 they bind to a
// PreferencesProvider and in stage 3 they sync to Firestore.

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../data/models/news_category.dart';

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
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _SectionTitle('Preferences'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Which categories do you care about?',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: NewsCategory.values
                        .where((c) => c != NewsCategory.all)
                        .map((c) {
                      final selected = _prefs.contains(c);
                      return FilterChip(
                        selected: selected,
                        onSelected: (v) {
                          setState(() {
                            if (v) {
                              _prefs.add(c);
                            } else {
                              _prefs.remove(c);
                            }
                          });
                        },
                        avatar: Icon(
                          c.icon,
                          size: 16,
                          color: selected ? Colors.white : c.color,
                        ),
                        label: Text(c.label),
                        labelStyle: TextStyle(
                          color:
                              selected ? Colors.white : scheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                        selectedColor: c.color,
                        backgroundColor: scheme.surface,
                        side: BorderSide(
                          color:
                              selected ? c.color : scheme.outlineVariant,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _SectionTitle('Location'),
          Card(
            child: Column(
              children: [
                SwitchListTile.adaptive(
                  title: const Text('Auto-locate on launch'),
                  subtitle: const Text(
                    'Use device location to show nearby news',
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
                          const Text('Search radius'),
                          const Spacer(),
                          Text(
                            '${_radiusKm.toStringAsFixed(1)} km',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: _radiusKm,
                        min: 0.5,
                        max: 10,
                        divisions: 19,
                        label: '${_radiusKm.toStringAsFixed(1)} km',
                        onChanged: (v) => setState(() => _radiusKm = v),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionTitle('Account'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.login_rounded),
                  title: const Text('Sign in'),
                  subtitle: const Text(
                    'Save your preferences and bookmarks',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () =>
                      Navigator.of(context).pushNamed(AppRoutes.login),
                ),
                const Divider(height: 0),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: const Text('About LocalScope'),
                  subtitle: const Text(
                    'CASA0015 Mobile Systems • v0.1.0',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'LocalScope',
                      applicationVersion: '0.1.0',
                      applicationLegalese:
                          '© 2026 LocalScope • CASA0015 Assessment',
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          letterSpacing: 1.2,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
