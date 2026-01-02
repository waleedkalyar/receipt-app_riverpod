class GeneralModel {
  final String id;
  final String code;
  final String name;

  const GeneralModel({
    required this.id,
    required this.code,
    required this.name,
  });

  GeneralModel copyWith({
    String? id,
    String? code,
    String? name,
  }) {
    return GeneralModel(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
    );
  }
}
