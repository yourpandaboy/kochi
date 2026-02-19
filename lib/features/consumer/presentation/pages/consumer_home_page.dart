import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:kochi/constants/app_sizes.dart';
import 'package:kochi/localization/string_hardcoded.dart';

class ConsumerHomePage extends ConsumerStatefulWidget {
  const ConsumerHomePage({super.key});

  @override
  ConsumerState<ConsumerHomePage> createState() => _ConsumerHomePageState();
}

class _ConsumerHomePageState extends ConsumerState<ConsumerHomePage> {
  _LocationState _locationState = _LocationState.unknown;

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
  }

  Future<void> _checkLocationPermission() async {
    final permission = await Geolocator.checkPermission();
    if (!mounted) return;
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      setState(() => _locationState = _LocationState.denied);
    } else {
      setState(() => _locationState = _LocationState.granted);
    }
  }

  Future<void> _requestLocationPermission() async {
    final permission = await Geolocator.requestPermission();
    if (!mounted) return;
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      setState(() => _locationState = _LocationState.denied);
    } else {
      setState(() => _locationState = _LocationState.granted);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kochi'.hardcoded)),
      body: switch (_locationState) {
        _LocationState.unknown => const Center(
            child: CircularProgressIndicator(),
          ),
        _LocationState.denied => _LocationPermissionPrompt(
            onAllow: _requestLocationPermission,
          ),
        _LocationState.granted => _NearbyVendorsPlaceholder(),
      },
    );
  }
}

enum _LocationState { unknown, denied, granted }

class _LocationPermissionPrompt extends StatelessWidget {
  const _LocationPermissionPrompt({required this.onAllow});

  final VoidCallback onAllow;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Sizes.p32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.location_off_outlined, size: 72, color: Colors.grey),
            gapH24,
            Text(
              'Find food trucks near you'.hardcoded,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            gapH12,
            Text(
              'Allow location access so we can show you open vendors in your area.'.hardcoded,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            gapH32,
            FilledButton.icon(
              onPressed: onAllow,
              icon: const Icon(Icons.location_on),
              label: Text('Allow Location'.hardcoded),
            ),
          ],
        ),
      ),
    );
  }
}

class _NearbyVendorsPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.storefront_outlined, size: 72, color: Colors.grey),
          gapH16,
          Text(
            'Looking for vendors nearby…'.hardcoded,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          gapH8,
          Text(
            'Vendor discovery coming soon.'.hardcoded,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
