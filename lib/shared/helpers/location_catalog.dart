import '../models/location_option.dart';

abstract final class LocationCatalog {
  static const countries = [
    LocationOption(
      country: 'United Arab Emirates',
      capital: 'Abu Dhabi',
      cities: ['Abu Dhabi', 'Dubai', 'Sharjah', 'Ajman', 'Fujairah'],
    ),
    LocationOption(
      country: 'Saudi Arabia',
      capital: 'Riyadh',
      cities: ['Riyadh', 'Makkah', 'Madinah', 'Jeddah', 'Dammam'],
    ),
    LocationOption(
      country: 'Qatar',
      capital: 'Doha',
      cities: ['Doha', 'Al Wakrah', 'Al Khor'],
    ),
    LocationOption(
      country: 'Kuwait',
      capital: 'Kuwait City',
      cities: ['Kuwait City', 'Hawalli', 'Salmiya'],
    ),
    LocationOption(
      country: 'Bahrain',
      capital: 'Manama',
      cities: ['Manama', 'Muharraq', 'Riffa'],
    ),
    LocationOption(
      country: 'Oman',
      capital: 'Muscat',
      cities: ['Muscat', 'Salalah', 'Sohar'],
    ),
    LocationOption(
      country: 'Egypt',
      capital: 'Cairo',
      cities: ['Cairo', 'Alexandria', 'Giza'],
    ),
    LocationOption(
      country: 'Jordan',
      capital: 'Amman',
      cities: ['Amman', 'Zarqa', 'Irbid'],
    ),
    LocationOption(
      country: 'Turkey',
      capital: 'Ankara',
      cities: ['Ankara', 'Istanbul', 'Konya'],
    ),
    LocationOption(
      country: 'Malaysia',
      capital: 'Kuala Lumpur',
      cities: ['Kuala Lumpur', 'Putrajaya', 'George Town'],
    ),
    LocationOption(
      country: 'Indonesia',
      capital: 'Jakarta',
      cities: ['Jakarta', 'Bandung', 'Surabaya'],
    ),
    LocationOption(
      country: 'Pakistan',
      capital: 'Islamabad',
      cities: ['Islamabad', 'Karachi', 'Lahore'],
    ),
    LocationOption(
      country: 'India',
      capital: 'New Delhi',
      cities: ['New Delhi', 'Mumbai', 'Hyderabad'],
    ),
    LocationOption(
      country: 'United Kingdom',
      capital: 'London',
      cities: ['London', 'Birmingham', 'Manchester'],
    ),
    LocationOption(
      country: 'United States',
      capital: 'Washington',
      cities: ['Washington', 'New York', 'Chicago'],
    ),
  ];

  static List<String> get countryNames {
    return countries.map((location) => location.country).toList();
  }

  static List<String> get cityNames {
    final cities =
        countries.expand((location) => location.cities).toSet().toList()
          ..sort();
    return cities;
  }

  static String capitalForCountry(String country) {
    return countries
        .firstWhere(
          (location) => location.country == country,
          orElse: () => countries.first,
        )
        .capital;
  }

  static String countryForCity(String city) {
    return countries
        .firstWhere(
          (location) => location.cities.contains(city),
          orElse: () => countries.first,
        )
        .country;
  }

  static bool hasCountry(String country) {
    return countries.any((location) => location.country == country);
  }

  static bool hasCity(String city) {
    return countries.any((location) => location.cities.contains(city));
  }
}
