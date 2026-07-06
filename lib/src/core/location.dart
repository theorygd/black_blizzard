part of black_blizzard;

/// A map location with a capacity and optional default fallback.
class Location {
  Location({
    required this.name,
    required this.capacity,
    this.isDefault = false,
  });

  final String name;
  final int capacity;
  final bool isDefault;
  final List<CrimeInfo> crimes = <CrimeInfo>[];

  void addCrime(CrimeInfo crime) {
    crimes.add(crime);
  }

  CrimeInfo? takeCrime() {
    if (crimes.isEmpty) {
      return null;
    }
    return crimes.removeAt(0);
  }

  List<CrimeInfo> visibleCrimes() {
    return List<CrimeInfo>.unmodifiable(crimes);
  }
}
