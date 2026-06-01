import 'package:flutter/material.dart';

import '../../../../core/widgets/app_form_fields.dart';

class PrayerHeader extends StatelessWidget {
  const PrayerHeader({
    super.key,
    required this.selectedCity,
    required this.selectedCountry,
    required this.cityOptions,
    required this.countryOptions,
    required this.onCityChanged,
    required this.onCountryChanged,
    required this.method,
    required this.methods,
    required this.onMethodChanged,
    required this.onSearch,
    required this.onOpenSettings,
  });

  final String selectedCity;
  final String selectedCountry;
  final List<String> cityOptions;
  final List<String> countryOptions;
  final ValueChanged<String?> onCityChanged;
  final ValueChanged<String?> onCountryChanged;
  final int method;
  final Map<int, String> methods;
  final ValueChanged<int?> onMethodChanged;
  final VoidCallback onSearch;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
      decoration: const BoxDecoration(
        color: Color(0xff0b3d3a),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.nights_stay, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Islamic Lifestyle',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              IconButton.filledTonal(
                onPressed: onOpenSettings,
                tooltip: 'Settings',
                icon: const Icon(Icons.settings),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Prayer times, Quran, Qibla, Azkar, Tasbih, and Hijri calendar.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.78),
            ),
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 560;
              final cityField = _LocationDropdown(
                value: selectedCity,
                label: 'City',
                icon: Icons.location_city,
                options: cityOptions,
                onChanged: onCityChanged,
              );
              final countryField = _LocationDropdown(
                value: selectedCountry,
                label: 'Country',
                icon: Icons.public,
                options: countryOptions,
                onChanged: onCountryChanged,
              );

              return isWide
                  ? Row(
                      children: [
                        Expanded(child: cityField),
                        const SizedBox(width: 10),
                        Expanded(child: countryField),
                      ],
                    )
                  : Column(
                      children: [
                        cityField,
                        const SizedBox(height: 10),
                        countryField,
                      ],
                    );
            },
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<int>(
                  initialValue: method,
                  dropdownColor: Colors.white,
                  decoration: appInputDecoration(
                    context,
                    label: 'Calculation',
                    icon: Icons.tune,
                  ),
                  items: methods.entries
                      .map(
                        (entry) => DropdownMenuItem(
                          value: entry.key,
                          child: Text(entry.value),
                        ),
                      )
                      .toList(),
                  onChanged: onMethodChanged,
                ),
              ),
              const SizedBox(width: 10),
              FilledButton(
                style: FilledButton.styleFrom(
                  fixedSize: const Size(56, 56),
                  backgroundColor: const Color(0xffffc857),
                  foregroundColor: colors.onSecondaryContainer,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: onSearch,
                child: const Icon(Icons.search),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LocationDropdown extends StatelessWidget {
  const _LocationDropdown({
    required this.value,
    required this.label,
    required this.icon,
    required this.options,
    required this.onChanged,
  });

  final String value;
  final String label;
  final IconData icon;
  final List<String> options;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      dropdownColor: Colors.white,
      decoration: appInputDecoration(context, label: label, icon: icon),
      items: options
          .map((option) => DropdownMenuItem(value: option, child: Text(option)))
          .toList(),
      onChanged: onChanged,
    );
  }
}
