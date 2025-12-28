String? listToString(List<String>? data) {
  if (data == null || data.isEmpty) {
    return null;
  }
  return data.join(', '); // Join list elements into a comma-separated string
}
