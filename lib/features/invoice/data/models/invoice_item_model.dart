class InvoiceItemModel {
  final String particular;
  final int jodi;
  final int box;
  final double rate;

  InvoiceItemModel({
    required this.particular,
    required this.jodi,
    required this.box,
    required this.rate,
  });

  int get jodiTotal => jodi * box;
  double get totalAmount => jodiTotal * rate;

  factory InvoiceItemModel.fromJson(Map<String, dynamic> json) {
    return InvoiceItemModel(
      particular: json['particular'] as String? ?? '',
      jodi: json['jodi'] as int? ?? 0,
      box: json['box'] as int? ?? 0,
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'particular': particular,
      'jodi': jodi,
      'box': box,
      'rate': rate,
    };
  }
}
