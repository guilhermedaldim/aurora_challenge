import 'package:aurora_challenge/image/image.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ImageScreen extends StatefulWidget {
  const ImageScreen({super.key});

  @override
  State<ImageScreen> createState() => _ImageScreenState();
}

class _ImageScreenState extends State<ImageScreen> {
  late ImageState state;

  @override
  void initState() {
    state = ImageState(service: ImageService())..loadImage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: ListenableBuilder(
        listenable: state,
        builder: (context, child) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            color: state.isLoading || state.error != null
                ? scheme.surface
                : state.backgroundColor,
            padding: EdgeInsets.all(24.0),
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (state.isLoading) ...[
                      AspectRatio(
                        aspectRatio: 1,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.0),
                          child: Shimmer.fromColors(
                            baseColor: scheme.onSurfaceVariant.withAlpha(50),
                            highlightColor: scheme.onSurfaceVariant.withAlpha(
                              100,
                            ),
                            child: Container(color: scheme.surface),
                          ),
                        ),
                      ),
                    ] else if (state.imageUrl != null) ...[
                      Semantics(
                        label: 'Random image',
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16.0),
                            child: CachedNetworkImage(
                              imageUrl: state.imageUrl!,
                              fit: BoxFit.cover,
                              fadeInDuration: const Duration(milliseconds: 400),
                              placeholder: (_, __) {
                                return Container(color: Colors.transparent);
                              },
                              errorWidget: (context, url, error) {
                                return Center(
                                  child: Text(
                                    state.error ?? error.toString(),
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyLarge,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                    SizedBox(height: 24.0),
                    Semantics(
                      label: 'Another image',
                      button: true,
                      child: ElevatedButton(
                        onPressed: state.isLoading ? null : state.loadImage,
                        child: Text('Another'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
