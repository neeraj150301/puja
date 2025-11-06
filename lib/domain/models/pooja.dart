class LocalizedString {
  final Map<String, String> values;
  LocalizedString(this.values);

  String get en => values['en'] ?? '';
  String get hi => values['hi'] ?? '';

  factory LocalizedString.fromJson(Map<String, dynamic> json) =>
      LocalizedString(json.map((k, v) => MapEntry(k, v as String)));
}

class SamagriItem {
  final LocalizedString name;
  final String qty;
  final String image; // optional asset path like assets/images/agarbatti.png
  SamagriItem({required this.name, required this.qty, this.image = ''});

  factory SamagriItem.fromJson(Map<String, dynamic> json) => SamagriItem(
    name: LocalizedString.fromJson(Map<String, dynamic>.from(json['name'])),
    qty: json['qty'] as String,
    image: (json['image'] as String?) ?? '',
  );
}

class StepItem {
  final LocalizedString title;
  final LocalizedString desc;
  StepItem({required this.title, required this.desc});

  factory StepItem.fromJson(Map<String, dynamic> json) => StepItem(
    title: LocalizedString.fromJson(Map<String, dynamic>.from(json['title'])),
    desc: LocalizedString.fromJson(Map<String, dynamic>.from(json['desc'])),
  );
}

class Mantra {
  final LocalizedString title;
  final String text;
  final bool ttsPreferred;
  Mantra({required this.title, required this.text, this.ttsPreferred = false});

  factory Mantra.fromJson(Map<String, dynamic> json) => Mantra(
    title: LocalizedString.fromJson(Map<String, dynamic>.from(json['title'])),
    text: json['text'] as String,
    ttsPreferred: json['ttsPreferred'] == true,
  );
}

class Pooja {
  final String id;
  final String image;
  final LocalizedString title;
  final List<SamagriItem> samagri;
  final List<StepItem> steps;
  final List<Mantra> mantras;

  Pooja({
    required this.id,
    required this.image,
    required this.title,
    required this.samagri,
    required this.steps,
    required this.mantras,
  });

  factory Pooja.fromJson(Map<String, dynamic> json) => Pooja(
    id: json['id'] as String,
    image: json['image'] as String,
    title: LocalizedString.fromJson(Map<String, dynamic>.from(json['title'])),
    samagri: (json['samagri'] as List)
        .map((e) => SamagriItem.fromJson(Map<String, dynamic>.from(e)))
        .toList(),
    steps: (json['steps'] as List)
        .map((e) => StepItem.fromJson(Map<String, dynamic>.from(e)))
        .toList(),
    mantras: (json['mantras'] as List)
        .map((e) => Mantra.fromJson(Map<String, dynamic>.from(e)))
        .toList(),
  );
}
