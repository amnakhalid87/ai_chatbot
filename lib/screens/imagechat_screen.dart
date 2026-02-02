import 'dart:typed_data';
import 'package:chatbot_app/services/img_gen_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gal/gal.dart';

class ImagechatScreen extends StatefulWidget {
  const ImagechatScreen({super.key});

  @override
  State<ImagechatScreen> createState() => _ImagechatScreenState();
}

class _ImagechatScreenState extends State<ImagechatScreen> {
  bool isLoading = false;
  bool isSaving = false;
  Uint8List? response;
  String? errorMessage;
  final TextEditingController searchController = TextEditingController();

  Future<void> sendMessage() async {
    String userMessage = searchController.text.trim();
    if (userMessage.isEmpty || isLoading) return;

    searchController.clear();
    setState(() {
      isLoading = true;
      errorMessage = null;
      response = null;
    });

    try {
      Uint8List? generatedImage = await ImgGenService().sendMessage(
        userMessage,
      );

      setState(() {
        if (generatedImage != null) {
          response = generatedImage;
          errorMessage = null;
        } else {
          errorMessage = 'Failed to generate image. Please try again.';
        }
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Error: ${e.toString()}';
        isLoading = false;
      });
    }
  }

  Future<void> saveImageToGallery() async {
    if (response == null) return;

    setState(() {
      isSaving = true;
    });

    try {
      await Gal.putImageBytes(response!);

      setState(() {
        isSaving = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Image saved to gallery! ✓'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      setState(() {
        isSaving = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.grey.shade900,
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Image',
                style: GoogleFonts.gravitasOne(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
              TextSpan(
                text: 'Gen',
                style: GoogleFonts.gravitasOne(
                  color: Colors.amber,
                  fontSize: 24,
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: isLoading
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(color: Colors.amber),
                          SizedBox(height: 16),
                          Text(
                            'Generating image...',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      )
                    : errorMessage != null
                    ? Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              color: Colors.red,
                              size: 48,
                            ),
                            SizedBox(height: 16),
                            Text(
                              errorMessage!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.red.shade300,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      )
                    : response != null
                    ? Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.memory(
                                response!,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 24,
                            right: 24,
                            child: FloatingActionButton(
                              onPressed: isSaving ? null : saveImageToGallery,
                              backgroundColor: isSaving
                                  ? Colors.grey
                                  : Colors.amber,
                              child: isSaving
                                  ? SizedBox(
                                      height: 24,
                                      width: 24,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Icon(Icons.download, color: Colors.white),
                            ),
                          ),
                        ],
                      )
                    : Text(
                        'Describe an image and I\'ll create it for you!',
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      enabled: !isLoading,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Describe the image you want...',
                        hintStyle: TextStyle(
                          color: Colors.white60,
                          fontSize: 14,
                        ),
                        fillColor: Colors.grey.shade700,
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Material(
                    color: isLoading ? Colors.grey : Colors.amber.shade600,
                    borderRadius: BorderRadius.circular(20),
                    child: InkWell(
                      onTap: isLoading ? null : sendMessage,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        height: 40,
                        width: 40,
                        alignment: Alignment.center,
                        child: isLoading
                            ? SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Icon(Icons.send, color: Colors.white, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
