import 'package:image_picker/image_picker.dart';

class SplitText {
  // Upload List of Images and Give List of downloaded Urls
  static List<String> splitText(String input) {
    print('this is input $input');
   if (input.isEmpty) {
      return []; // Return input as first element and empty string as second
    }
    if (!input.contains(' ')) {
      return [input, '']; // Return input as first element and empty string as second
    }

    List<String> parts = input.split(' ');
    String firstPart = parts[0];
    String secondPart = parts.sublist(1).join(' ');

    return [firstPart, secondPart];
}}