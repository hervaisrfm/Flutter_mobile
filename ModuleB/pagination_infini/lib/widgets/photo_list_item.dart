import 'package:flutter/material.dart';

import '../models/photo.dart';
import 'photo_grid_item.dart';

class PhotoListItem extends StatelessWidget {
  final Photo photo;

  const PhotoListItem({
    super.key,
    required this.photo,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: Column(
        children: [
          Expanded(
            child: PhotoGridItem(photo: photo),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(photo.author),
          ),
        ],
      ),
    );
  }
}