import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/photo.dart';

class PhotoDetailPage extends StatelessWidget {
  final Photo photo;

  const PhotoDetailPage({
    super.key,
    required this.photo,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(photo.author),
      ),
      body: Center(
        child: Hero(
          tag: photo.id,
          child: CachedNetworkImage(
            imageUrl: photo.downloadUrl,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}