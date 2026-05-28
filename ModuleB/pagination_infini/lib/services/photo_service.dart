import 'package:dio/dio.dart';
import '../models/photo.dart';

class PhotoService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://picsum.photos/v2',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<List<Photo>> chargerPhotos(int page) async {
    final response = await dio.get(
      '/list',
      queryParameters: {
        'page': page,
        'limit': 20,
      },
    );

    return (response.data as List)
        .map((e) => Photo.fromJson(e))
        .toList();
  }
}