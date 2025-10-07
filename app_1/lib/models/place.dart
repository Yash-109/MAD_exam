class Place {
  final String name;
  final String image;
  final String description;
  final String location;
  final String type;
  final List<String> highlights;

  Place({
    required this.name,
    required this.image,
    required this.description,
    required this.location,
    required this.type,
    required this.highlights,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'image': image,
      'description': description,
      'location': location,
      'type': type,
      'highlights': highlights,
    };
  }

  factory Place.fromMap(Map<String, dynamic> map) {
    return Place(
      name: map['name'] as String,
      image: map['image'] as String,
      description: map['description'] as String,
      location: map['location'] as String,
      type: map['type'] as String,
      highlights: List<String>.from(map['highlights'] as List),
    );
  }
}