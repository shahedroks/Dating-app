class LikesCandidateModel {
  final int id;
  final String name;
  final String age;
  final String image;
  final String city;
  final String distance;

  LikesCandidateModel({
    required this.id,
    required this.name,
    required this.age,
    required this.image,
    required this.city,
    required this.distance,
  });
}

// TODO: REMOVE AND ADD TO /data FILE

final List<LikesCandidateModel> likesCandidates = [
  LikesCandidateModel(
    id: 50,
    name: 'Motoki',
    age: '22',
    image: 'assets/images/motoki.jpg',
    city: 'Tokyo',
    distance: '2.5 km',
  ),
  LikesCandidateModel(
    id: 51,
    name: 'Allgo',
    age: '28',
    image: 'assets/images/allgo.jpg',
    city: 'Texas',
    distance: '4.5 km',
  ),
  LikesCandidateModel(
    id: 52,
    name: 'Joely',
    age: '30',
    image: 'assets/images/joely.jpg',
    city: 'Dar',
    distance: '5.5 km',
  ),
  LikesCandidateModel(
    id: 53,
    name: 'Lopez',
    age: '35',
    image: 'assets/images/lopez.jpg',
    city: 'New York',
    distance: '6.5 km',
  ),
  LikesCandidateModel(
    id: 54,
    name: 'Anna',
    age: '32',
    image: 'assets/images/anna.jpg',
    city: 'Areado',
    distance: '15 km',
  ),
  LikesCandidateModel(
    id: 55,
    name: 'Eunice',
    age: '22',
    image: 'assets/images/eunice.jpg',
    city: 'New York',
    distance: '2.5 km',
  ),
  LikesCandidateModel(
    id: 56,
    name: 'Alice',
    age: '23',
    image: 'assets/images/alice.jpg',
    city: 'London',
    distance: '10 km',
  ),
  LikesCandidateModel(
    id: 57,
    name: 'Vera',
    age: '34',
    image: 'assets/images/vera.jpg',
    city: 'Tokyo',
    distance: '25 km',
  ),
  LikesCandidateModel(
    id: 58,
    name: 'Esther',
    age: '23',
    image: 'assets/images/esther.jpg',
    city: 'Tokyo',
    distance: '4 km',
  ),
];
