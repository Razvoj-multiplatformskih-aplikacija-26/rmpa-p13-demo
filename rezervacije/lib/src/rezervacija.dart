class Rezervacija {
  final int id;
  final int sto;
  final String termin;

  const Rezervacija({required this.id, required this.sto, required this.termin});

  Map<String, Object?> toJson() => {'id': id, 'sto': sto, 'termin': termin};

  factory Rezervacija.fromJson(Map<String, Object?> json) => Rezervacija(
        id: json['id'] as int,
        sto: json['sto'] as int,
        termin: json['termin'] as String,
      );

  @override
  bool operator ==(Object other) =>
      other is Rezervacija && other.id == id && other.sto == sto && other.termin == termin;

  @override
  int get hashCode => Object.hash(id, sto, termin);

  @override
  String toString() => 'Rezervacija(id: $id, sto: $sto, termin: $termin)';
}
