# Object Detection Flutter Prototype

A Flutter prototype app for real-time bottle detection using the Ultralytics YOLO model.

## What it does

- Launches a camera-based detection screen using `ultralytics_yolo`.
- Runs object detection on live camera feed with the model `best_float32`.
- Displays detection boxes and prints detected class names with confidence scores.
- Shows a UI label: `Scanning for Bottle...`.

## Prototype status

This repository is a proof-of-concept prototype. It is currently configured to detect bottles only, and serves as an early-stage demo.

Future work includes:

- scaling to large datasets
- training on multiple object classes
- adding dataset management and annotation support
- improving detection accuracy and performance

## Run locally

1. Install Flutter and dependencies.
2. Run `flutter pub get`.
3. Run the app with `flutter run`.

## Notes

- The app currently depends on `camera` and `ultralytics_yolo`.
- Make sure the model asset `best_float32.tflite` is available if required by the build.
- This is a prototype; dataset expansion and multi-class detection are planned.
