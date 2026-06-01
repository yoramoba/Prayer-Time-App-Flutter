import 'package:flutter/material.dart';

import '../../../../core/services/location_service.dart';
import '../../../../core/widgets/app_form_fields.dart';
import '../../../../core/widgets/app_page.dart';
import '../../domain/usecases/calculate_qibla_direction.dart';
import '../widgets/compass_calibration_message.dart';
import '../widgets/qibla_compass.dart';

class QiblaScreen extends StatefulWidget {
  const QiblaScreen({super.key});

  @override
  State<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends State<QiblaScreen> {
  final _calculateQibla = CalculateQiblaDirection();
  final _locationService = const LocationService();
  final _latController = TextEditingController(text: '25.2048');
  final _lngController = TextEditingController(text: '55.2708');
  double _latitude = 25.2048;
  double _longitude = 55.2708;
  bool _isLocating = false;
  String? _locationError;

  @override
  void dispose() {
    _latController.dispose();
    _lngController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final qibla = _calculateQibla(latitude: _latitude, longitude: _longitude);

    return AppPage(
      title: 'Qibla',
      subtitle: 'Manual-location Qibla direction with compass-ready UI.',
      icon: Icons.explore,
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  QiblaCompass(bearing: qibla.bearing),
                  const SizedBox(height: 16),
                  Text(
                    '${qibla.bearing.round()}° from North',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    '${qibla.distanceKm.round()} km to Makkah',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: _isLocating ? null : _useCurrentLocation,
                    icon: _isLocating
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.gps_fixed),
                    label: Text(
                      _isLocating ? 'Finding location' : 'Use current GPS',
                    ),
                  ),
                  if (_locationError != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      _locationError!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _latController,
                          label: 'Latitude',
                          icon: Icons.my_location,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                            signed: true,
                          ),
                          onSubmitted: (_) => _applyLocation(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: AppTextField(
                          controller: _lngController,
                          label: 'Longitude',
                          icon: Icons.travel_explore,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                            signed: true,
                          ),
                          onSubmitted: (_) => _applyLocation(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _applyLocation,
                    icon: const Icon(Icons.check),
                    label: const Text('Update Qibla'),
                  ),
                  const SizedBox(height: 10),
                  const CompassCalibrationMessage(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _applyLocation() {
    final lat = double.tryParse(_latController.text.trim());
    final lng = double.tryParse(_lngController.text.trim());
    if (lat == null || lng == null) return;
    setState(() {
      _latitude = lat.clamp(-90, 90);
      _longitude = lng.clamp(-180, 180);
    });
  }

  Future<void> _useCurrentLocation() async {
    setState(() {
      _isLocating = true;
      _locationError = null;
    });

    try {
      final position = await _locationService.getCurrentPosition();
      if (!mounted) return;
      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
        _latController.text = position.latitude.toStringAsFixed(5);
        _lngController.text = position.longitude.toStringAsFixed(5);
        _isLocating = false;
      });
    } on LocationException catch (error) {
      if (!mounted) return;
      setState(() {
        _locationError = error.message;
        _isLocating = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _locationError = 'Unable to read GPS location.';
        _isLocating = false;
      });
    }
  }
}
