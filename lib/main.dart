import 'package:flutter/material.dart';
import 'package:ultralytics_yolo/ultralytics_yolo.dart';

void main() {
  runApp(const MaterialApp(
    home: BottleDetectionScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class BottleDetectionScreen extends StatefulWidget {
  const BottleDetectionScreen({super.key});

  @override
  State<BottleDetectionScreen> createState() => _BottleDetectionScreenState();
}

class _BottleDetectionScreenState extends State<BottleDetectionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bottle Detector AI"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Stack(
        children: [
          // This widget handles the camera and draws boxes automatically
          YOLOView(
            // Use the filename without '.tflite'
            modelPath: 'best_float32', 
            task: YOLOTask.detect,
            showNativeUI: true, // Automatically draws the box and "kaam krr rha bottle"
            onResult: (results) {
              for (final result in results) {
                // This will print the name and confidence in your VS Code terminal
                debugPrint("Found: ${result.className} (${(result.confidence * 100).toStringAsFixed(1)}%)");
              }
            },
          ),
          // A simple UI label at the bottom
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "Scanning for Bottle...",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}