extension PokeString on String {
  String get capitalized =>
      isEmpty ? this : this[0].toUpperCase() + substring(1);

  /// "mr-mime" -> "Mr Mime"
  String get prettified =>
      split(RegExp(r'[-\s]+')).map((w) => w.capitalized).join(' ');

  /// ".../pokemon/25/" -> 25
  int get lastPathId =>
      int.parse(split('/').where((segment) => segment.isNotEmpty).last);
}
