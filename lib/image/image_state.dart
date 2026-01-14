import 'dart:async';

import 'package:aurora_challenge/image/image.dart';
import 'package:flutter/material.dart';

class ImageState extends ChangeNotifier {
  final ImageService service;

  ImageState({required this.service});

  String? imageUrl;
  String? error;

  bool isLoading = false;

  Color? backgroundColor;

  Future<void> loadImage() async {
    isLoading = true;
    error = null;
    backgroundColor = null;
    notifyListeners();

    try {
      final url = await service.getImage();
      imageUrl = url;
      backgroundColor = await service.extractDominantColor(url);
    } catch (e) {
      error = 'Something went wrong. Please try again.';
    }

    isLoading = false;
    notifyListeners();
  }
}
