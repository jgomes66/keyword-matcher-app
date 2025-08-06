// This is the main screen of our app - it's what users see and interact with
// It shows the results and provides buttons to take photos or pick images
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../providers/text_match_provider.dart';
import '../models/keyword_match.dart';

// This widget creates the main screen that users interact with
// It shows the keyword matches and provides ways to add new images
class TextMatchScreen extends StatelessWidget {
  const TextMatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final picker = ImagePicker();

    return Scaffold(
      appBar: AppBar(title: const Text('Keyword Matcher')),

      // The main content area that shows our results
      body: Consumer<TextMatchProvider>(
        builder: (ctx, vm, _) {
          // Show a loading spinner while processing an image
          if (vm.busy) return const Center(child: CircularProgressIndicator());

          // Show a message when no matches have been found yet
          if (vm.matches.isEmpty) {
            return const Center(child: Text('No matches yet.'));
          }

          // Show the list of keywords we found in the image
          return ListView.builder(
            itemCount: vm.matches.length,
            itemBuilder: (ctx, index) {
              final match = vm.matches[index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Icon(
                    match.isFullMatch ? Icons.check_circle : Icons.search,
                    color: match.isFullMatch ? Colors.green : Colors.orange,
                  ),
                  // Show the keyword and what word it was found in
                  title: Text(match.displayText),
                  // Show additional info about the match
                  subtitle: Text(
                    match.isFullMatch
                        ? 'Exact match found!'
                        : 'Found within "${match.matchedWord}"'
                  ),
                ),
              );
            },
          );
        },
      ),

      // The floating action buttons at the bottom of the screen
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Gallery button - lets users pick images from their phone
          FloatingActionButton(
            onPressed: () => _pickImage(context, picker, ImageSource.gallery),
            backgroundColor: Colors.blue,
            child: const Text('📁', style: TextStyle(fontSize: 24)),
          ),
          const SizedBox(height: 16),
          // Camera button - lets users take a new photo
          FloatingActionButton(
            onPressed: () => _pickImage(context, picker, ImageSource.camera),
            backgroundColor: Colors.green,
            child: const Text('📷', style: TextStyle(fontSize: 24)),
          ),
        ],
      ),
    );
  }

  // This function handles picking an image from camera or gallery
  Future<void> _pickImage(BuildContext context, ImagePicker picker, ImageSource source) async {
    try {
      // Pick the image using the image_picker package
      final file = await picker.pickImage(source: source);

      if (file != null) {
        // Convert the image file to the format that Google ML Kit can process
        final inputImage = InputImage.fromFilePath(file.path);

        // Get our provider using the context and process the image
        final provider = Provider.of<TextMatchProvider>(context, listen: false);

        // This will extract text and find our keywords
        await provider.processImage(inputImage);
      }
    } catch (e) {
      // If something goes wrong, show an error message
      print('Error picking image: $e');
    }
  }
}
