// This helper method checks if the value is a String. If it is,
// it splits the string into a list of strings using the comma and
// space (, ) as separators. If the value is already a List, it just casts it
// to List<String>.
List<String>? convertToList(dynamic value) {
  if (value is String) {
    return value.split(', ').map((item) => item.trim()).toList();
  } else if (value is List) {
    return value.cast<String>();
  } else {
    return null;
  }
}
