/// Curated accents offered beside the free colour picker.
enum Palette {
  ember(0xFFFF6B2C),
  sunshine(0xFFFFB800),
  lime(0xFF58B81C),
  mint(0xFF00B894),
  lagoon(0xFF00A8B5),
  ocean(0xFF1C9CF0),
  cobalt(0xFF3D5AFE),
  grape(0xFF8E44EC),
  orchid(0xFFC739D8),
  bubblegum(0xFFFF4F9A),
  cherry(0xFFE8364F),
  cocoa(0xFF9A6240);

  const Palette(this.argb);

  final int argb;
}
