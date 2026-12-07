/// What the converter turns dollars into. [code] matches the admin's
/// config/rates keys.
enum Currency {
  syp('SYP', 'ل.س', 'ليرة سورية', 0),
  tryLira('TRY', '₺', 'ليرة تركية', 2),
  eur('EUR', '€', 'يورو', 2),
  sar('SAR', 'ر.س', 'ريال سعودي', 2);

  final String code;
  final String symbol;
  final String label;

  /// Pounds have no useful fractions; the others keep cents.
  final int decimals;

  const Currency(this.code, this.symbol, this.label, this.decimals);
}
