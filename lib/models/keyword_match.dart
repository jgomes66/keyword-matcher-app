// This class represents a single keyword that was found in an image
// It stores both the keyword itself and whether it was a full or partial match
class KeywordMatch {
  final String keyword;

  final bool isFullMatch;

  final String matchedWord;

  // creates a new KeywordMatch with the given values
  KeywordMatch({
    required this.keyword,
    required this.isFullMatch,
    required this.matchedWord,
  });

  // This method creates a display string for showing in the UI
  // It shows whether it's a full or partial match, and what word was matched
  String get displayText {
    if (isFullMatch) {
      return '$keyword (full match)';
    } else {
      return '$keyword (partial match in "$matchedWord")';
    }
  }

  // This helps us compare two KeywordMatch objects to see if they're the same
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is KeywordMatch &&
        other.keyword == keyword &&
        other.isFullMatch == isFullMatch &&
        other.matchedWord == matchedWord;
  }

  // This generates a unique number for each KeywordMatch object
  @override
  int get hashCode {
    return keyword.hashCode ^ isFullMatch.hashCode ^ matchedWord.hashCode;
  }
}
