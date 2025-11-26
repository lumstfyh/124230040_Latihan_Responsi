class Amiibo {
  final String head;
  final String tail;
  final String name;
  final String gameSeries;
  final String image;
  final String amiiboSeries;
  final String character;
  final Map<String, dynamic> release;

  Amiibo({
    required this.head,
    required this.tail,
    required this.name,
    required this.gameSeries,
    required this.image,
    required this.amiiboSeries,
    required this.character,
    required this.release,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    return Amiibo(
      head: json['head'],
      tail: json['tail'],
      name: json['name'],
      gameSeries: json['gameSeries'],
      image: json['image'],
      amiiboSeries: json['amiiboSeries'],
      character: json['character'],
      release: json['release'] ?? {},
    );
  }

  Map<String, dynamic> toJson() => {
    'head': head,
    'tail': tail,
    'name': name,
    'gameSeries': gameSeries,
    'image': image,
    'amiiboSeries': amiiboSeries,
    'character': character,
    'release': release,
  };
}
