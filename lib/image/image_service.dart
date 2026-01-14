import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ImageService {
  Future<String> getImage() async {
    final endpoint =
        'https://november7-730026606190.europe-west1.run.app/image';

    try {
      final response = await http.get(Uri.parse(endpoint));

      if (response.statusCode != 200) {
        throw Exception('Failed to load image');
      }

      final data = json.decode(response.body);

      return data['url'] as String;
    } catch (e) {
      throw Exception('Failed to load image');
    }
  }

  Future<Uint8List> getImageBytes(String url) async {
    try {
      final imageResponse = await http.get(Uri.parse(url));

      if (imageResponse.statusCode != 200) {
        throw Exception('Failed to load image');
      }

      return imageResponse.bodyBytes;
    } catch (e) {
      throw Exception('Failed to load image');
    }
  }

  Future<Color> extractDominantColor(String url) async {
    final bytes = await getImageBytes(url);

    final codec = await ui.instantiateImageCodec(
      bytes,
      targetWidth: 32,
      targetHeight: 32,
    );
    final frame = await codec.getNextFrame();
    final ui.Image image = frame.image;
    final byteData = await image.toByteData(format: ui.ImageByteFormat.rawRgba);

    if (byteData != null) {
      final pixels = byteData.buffer.asUint8List();
      int r = 0, g = 0, b = 0, count = 0;
      for (int i = 0; i < pixels.length; i += 16) {
        final alpha = pixels[i + 3];
        if (alpha < 128) continue;
        r += pixels[i];
        g += pixels[i + 1];
        b += pixels[i + 2];
        count++;
      }

      if (count > 0) {
        return Color.fromARGB(255, r ~/ count, g ~/ count, b ~/ count);
      }
    }

    return Colors.grey[200]!;
  }
}
