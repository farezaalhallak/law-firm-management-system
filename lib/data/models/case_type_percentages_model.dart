class CaseType {
  final String name;

  CaseType({required this.name});

  factory CaseType.fromJson(dynamic json) {
    // إذا رجع String مباشر
    if (json is String) {
      return CaseType(name: json);
    }

    // إذا رجع Map
    if (json is Map<String, dynamic>) {
      return CaseType(
        name: json['name'] ?? '',
      );
    }

    return CaseType(name: '');
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }
}

class CaseTypePercentage {
  final List<CaseType> type;
  final double percentage;

  CaseTypePercentage({
    required this.type,
    required this.percentage,
  });

  factory CaseTypePercentage.fromJson(Map<String, dynamic> json) {
    List<CaseType> types = [];

    // معالجة نوع الـ type
    if (json['type'] is String) {
      types = [CaseType(name: json['type'])];
    } else if (json['type'] is List) {
      types = (json['type'] as List)
          .map((e) => CaseType.fromJson(e))
          .toList();
    }

    return CaseTypePercentage(
      type: types,
      percentage: (json['percentage'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type.map((e) => e.toJson()).toList(),
      'percentage': percentage,
    };
  }
}
