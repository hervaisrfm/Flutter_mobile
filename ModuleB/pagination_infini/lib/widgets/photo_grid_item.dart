import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/photo.dart';
import '../pages/photo_detail_page.dart';

class PhotoGridItem extends StatelessWidget {
  final Photo photo;

  const PhotoGridItem({
    super.key,
    required this.photo,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                PhotoDetailPage(photo: photo),
          ),
        );
      },
      child: Hero(
        tag: photo.id,
        child: CachedNetworkImage(
          imageUrl: photo.downloadUrl,
          fit: BoxFit.cover,
          placeholder: (_, __) =>
              const Center(
            child: CircularProgressIndicator(),
          ),
          errorWidget: (_, __, ___) =>
              const Icon(Icons.error),
        ),
      ),
    );
  }
}