import 'dart:developer';

class AppFunctions {
  // pascal case string
  static String pascalCaseString(text) {
    return text[0].toString().toUpperCase() + text.toString().substring(1);
  }

//   get specific map data from a list
  static String getDescriptionByTitleFromList(
      {required List<Map<String, dynamic>> list,
      required String title,
      required String key}) {
    final description = list.firstWhere(
      (datum) => datum['title'] == title,
      orElse: () => {},
    )[key];

    return description ?? "$key not found";
  }
}
