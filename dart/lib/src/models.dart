/// Response models for the Riddles API.

/// API Response wrapper.
class RiddlesResponse {
  final String status;
  final dynamic error;
  final RiddlesData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  RiddlesResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory RiddlesResponse.fromJson(Map<String, dynamic> json) => RiddlesResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? RiddlesData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Riddles API.

class RiddlesData {
  num? matching;
  num? count;
  List<RiddlesDataRiddlesItem>? riddles;

  RiddlesData({
    this.matching,
    this.count,
    this.riddles,
  });

  factory RiddlesData.fromJson(Map<String, dynamic> json) => RiddlesData(
      matching: json['matching'],
      count: json['count'],
      riddles: (json['riddles'] as List?)?.map((e) => RiddlesDataRiddlesItem.fromJson(e)).toList(),
    );
}

class RiddlesDataRiddlesItem {
  String? id;
  String? riddle;
  String? answer;
  String? explanation;
  String? category;
  String? difficulty;
  RiddlesDataRiddlesItemSource? source;

  RiddlesDataRiddlesItem({
    this.id,
    this.riddle,
    this.answer,
    this.explanation,
    this.category,
    this.difficulty,
    this.source,
  });

  factory RiddlesDataRiddlesItem.fromJson(Map<String, dynamic> json) => RiddlesDataRiddlesItem(
      id: json['id'],
      riddle: json['riddle'],
      answer: json['answer'],
      explanation: json['explanation'],
      category: json['category'],
      difficulty: json['difficulty'],
      source: json['source'] != null ? RiddlesDataRiddlesItemSource.fromJson(json['source']) : null,
    );
}

class RiddlesDataRiddlesItemSource {
  String? title;
  String? author;
  num? year;

  RiddlesDataRiddlesItemSource({
    this.title,
    this.author,
    this.year,
  });

  factory RiddlesDataRiddlesItemSource.fromJson(Map<String, dynamic> json) => RiddlesDataRiddlesItemSource(
      title: json['title'],
      author: json['author'],
      year: json['year'],
    );
}

class RiddlesRequest {
  String? category;
  String? difficulty;
  String? id;
  int? count;

  RiddlesRequest({
    this.category,
    this.difficulty,
    this.id,
    this.count,
  });

  Map<String, dynamic> toJson() => {
      if (category != null) 'category': category,
      if (difficulty != null) 'difficulty': difficulty,
      if (id != null) 'id': id,
      if (count != null) 'count': count,
    };
}
