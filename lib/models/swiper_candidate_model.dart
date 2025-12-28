class SwipeCandidateModel {
  final int id;
  final String name;
  final String age;
  final String city;
  final String distance;
  final List<String> imageAssetPaths;
  // TODO add enums for looking for, interests, lifestyles, languages, education etc
  final String? lookingFor;

  SwipeCandidateModel({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.distance,
    required this.imageAssetPaths,
    this.lookingFor,
  });

  // Method to create an empty instance
  factory SwipeCandidateModel.empty() {
    return SwipeCandidateModel(
      id: 0,
      name: 'Unknown',
      age: 'Unknown',
      city: 'Unknown',
      distance: '0 km',
      imageAssetPaths: [],
      lookingFor: '',
    );
  }

  // Method to convert a SwipeCandidateModel instance to a string
  @override
  String toString() {
    return 'SwipeCandidateModel(id: $id, name: $name, age: $age, city: $city, '
        'distance: $distance, imageAssetPaths: $imageAssetPaths, lookingFor: $lookingFor)';
  }

  // Method to convert a JSON map to a SwipeCandidateModel instance
  factory SwipeCandidateModel.fromJson(Map<String, dynamic> json) {
    final assets = (json['assets'] as List<dynamic>?)
            ?.map((asset) => asset['url'] as String)
            .toList() ??
        [];

    return SwipeCandidateModel(
      id: json['userId'] as int,
      name: json['name'] as String? ?? 'Unknown',
      age: json['age']?.toString() ?? 'Unknown',
      city: json['city'] as String? ?? 'Dar es Salaam',
      distance: '${json['prefDistance'] ?? '0'} km',
      imageAssetPaths: assets,
      lookingFor: json['lookingFor'] as String? ?? '',
    );
  }
}
