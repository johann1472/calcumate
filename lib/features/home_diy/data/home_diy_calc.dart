import 'dart:math';

class HomeDiyCalc {
  HomeDiyCalc._();

  /// Calculate paint needed for a room.
  /// [length], [width], [height] in meters; [coats] number of coats.
  static Map<String, String> paintCalculator({
    required double length,
    required double width,
    required double height,
    int coats = 2,
    double coveragePerLitre = 12.0,
  }) {
    final wallArea = 2 * (length + width) * height;
    final totalArea = wallArea * coats;
    final litresNeeded = totalArea / coveragePerLitre;

    return {
      'Wall area': '${wallArea.toStringAsFixed(2)} m²',
      'Total area ($coats coats)': '${totalArea.toStringAsFixed(2)} m²',
      'Paint needed': '${litresNeeded.toStringAsFixed(2)} litres',
      'Tins (2.5L)': '${(litresNeeded / 2.5).ceil()} tins',
    };
  }

  /// Calculate flooring needed for a room.
  /// [length], [width] in meters; [wastePercent] for cuts/waste.
  static Map<String, String> flooringCalculator({
    required double length,
    required double width,
    double wastePercent = 10.0,
  }) {
    final area = length * width;
    final wasteArea = area * (wastePercent / 100.0);
    final totalArea = area + wasteArea;
    final packsNeeded = (totalArea / 2.0).ceil(); // 2m² per pack typical

    return {
      'Room area': '${area.toStringAsFixed(2)} m²',
      'Waste allowance': '${wasteArea.toStringAsFixed(2)} m²',
      'Total needed': '${totalArea.toStringAsFixed(2)} m²',
      'Packs (2m² each)': '$packsNeeded packs',
    };
  }

  /// Calculate wallpaper rolls needed.
  /// [length], [width], [height] in meters.
  static Map<String, String> wallpaperCalculator({
    required double length,
    required double width,
    required double height,
    double rollLength = 10.0,
    double rollWidth = 0.53,
  }) {
    final perimeter = 2 * (length + width);
    final stripsNeeded = (perimeter / rollWidth).ceil();
    final stripsPerRoll = (rollLength / height).floor();
    final rollsNeeded =
        stripsPerRoll > 0 ? (stripsNeeded / stripsPerRoll).ceil() : 0;

    final tinCombo = '$rollsNeeded rolls @ ${rollWidth}m wide';

    return {
      'Perimeter': '${perimeter.toStringAsFixed(2)} m',
      'Strips needed': '$stripsNeeded',
      'Strips per roll': '$stripsPerRoll',
      'Rolls needed': tinCombo,
    };
  }

  /// Calculate tiles needed.
  static Map<String, String> tileCalculator({
    required double areaLength,
    required double areaWidth,
    required double tileLength,
    required double tileWidth,
    double wastePercent = 10.0,
  }) {
    final area = areaLength * areaWidth;
    final tileArea = (tileLength / 100.0) * (tileWidth / 100.0);
    final tilesExact = tileArea > 0 ? area / tileArea : 0.0;
    final wasteMultiplier = 1.0 + (wastePercent / 100.0);
    final tilesNeeded = (tilesExact * wasteMultiplier).ceil();

    return {
      'Area': '${area.toStringAsFixed(2)} m²',
      'Tile area': '${(tileArea * 10000).toStringAsFixed(1)} cm²',
      'Tiles (exact)': tilesExact.toStringAsFixed(1),
      'Tiles (with waste)': '$tilesNeeded',
    };
  }
}
