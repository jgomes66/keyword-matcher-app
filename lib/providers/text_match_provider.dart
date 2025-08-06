import 'package:flutter/foundation.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../models/keyword_match.dart';

// Uses ChangeNotifier so the UI can automatically update when data changes
class TextMatchProvider extends ChangeNotifier {
  final List<String> keywords = [
    'test','transforms','process','beautiful',
    'experiences','single','desk','bed',
    'base','build','act'
  ];

  List<KeywordMatch> matches = [];

  bool busy = false;

  // Google ML Kit text recognizer that reads text from images
  final TextRecognizer _recognizer = TextRecognizer(script: TextRecognitionScript.latin);

  // It takes an image file and extracts all the text, then looks for our keywords
  Future<void> processImage(InputImage image) async {
    // Show loading spinner while we work
    busy = true;
    matches = [];
    notifyListeners();

    try {
      // Use Google ML Kit to extract all text from the image
      final visionText = await _recognizer.processImage(image);
      final allWords = <String>[];

      // Go through each block of text found in the image
      for (final block in visionText.blocks) {
        for (final line in block.lines) {
          for (final element in line.elements) {
            // Split the text into individual words and clean them up
            final words = element.text.split(RegExp(r'[,\s]+'))
                .map((word) => word.trim().toLowerCase())
                .where((word) => word.isNotEmpty)
                .toList();
            allWords.addAll(words);
          }
        }
      }

      // Now look for our keywords in all the words we found
      _findMatches(allWords);

    } catch (e) {
      print('Error processing image: $e');
    } finally {
      // Hide the loading spinner when we're done
      busy = false;
      notifyListeners();
    }
  }

  // This function does the actual keyword matching
  void _findMatches(List<String> words) {
    final foundMatches = <KeywordMatch>[];

    // Check each word from the image
    for (final word in words) {
      // Compare against each of our keywords
      for (final keyword in keywords) {
        // Check for exact match
        if (word == keyword) {
          foundMatches.add(KeywordMatch(
            keyword: keyword,
            isFullMatch: true,
            matchedWord: word,
          ));
        }
        // Check for partial match
        else if (word.contains(keyword)) {
          foundMatches.add(KeywordMatch(
            keyword: keyword,
            isFullMatch: false,
            matchedWord: word,
          ));
        }
      }
    }

    // Remove any duplicate matches and store the results
    matches = foundMatches.toSet().toList();
  }

  // This function clears all the matches
  void clearMatches() {
    matches = [];
    notifyListeners();
  }

  // This is called when the app is shutting down
  @override
  void dispose() {
    _recognizer.close();
    super.dispose();
  }
}
