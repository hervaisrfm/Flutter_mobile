import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/photo.dart';
import '../services/photo_service.dart';

final photoServiceProvider =
    Provider((ref) => PhotoService());

final photosProvider = StateNotifierProvider<
    PhotosNotifier,
    PhotosState>((ref) {
  return PhotosNotifier(
    ref.read(photoServiceProvider),
  );
});

class PhotosState {
  final List<Photo> photos;
  final int pageCourante;
  final bool isLoading;
  final bool aToutCharge;
  final String? erreur;
  final bool modeGrille;

  PhotosState({
    required this.photos,
    required this.pageCourante,
    required this.isLoading,
    required this.aToutCharge,
    required this.erreur,
    required this.modeGrille,
  });

  factory PhotosState.initial() {
    return PhotosState(
      photos: [],
      pageCourante: 1,
      isLoading: false,
      aToutCharge: false,
      erreur: null,
      modeGrille: true,
    );
  }

  PhotosState copyWith({
    List<Photo>? photos,
    int? pageCourante,
    bool? isLoading,
    bool? aToutCharge,
    String? erreur,
    bool? modeGrille,
  }) {
    return PhotosState(
      photos: photos ?? this.photos,
      pageCourante:
          pageCourante ?? this.pageCourante,
      isLoading: isLoading ?? this.isLoading,
      aToutCharge:
          aToutCharge ?? this.aToutCharge,
      erreur: erreur,
      modeGrille: modeGrille ?? this.modeGrille,
    );
  }
}

class PhotosNotifier
    extends StateNotifier<PhotosState> {

  final PhotoService _service;

  PhotosNotifier(this._service)
      : super(PhotosState.initial());

  Future<void> chargerPage() async {

    if (state.isLoading ||
        state.aToutCharge) {
      return;
    }

    state = state.copyWith(
      isLoading: true,
      erreur: null,
    );

    try {
      final nouvellesPhotos =
          await _service.chargerPhotos(
        state.pageCourante,
      );

      if (nouvellesPhotos.isEmpty) {
        state = state.copyWith(
          aToutCharge: true,
        );
      } else {
        state = state.copyWith(
          photos: [
            ...state.photos,
            ...nouvellesPhotos,
          ],
          pageCourante:
              state.pageCourante + 1,
        );
      }
    } catch (e) {
      state = state.copyWith(
        erreur: e.toString(),
      );
    }

    state = state.copyWith(
      isLoading: false,
    );
  }

  Future<void> reinitialiser() async {

    state = PhotosState.initial();

    await chargerPage();
  }

  void changerMode() {
    state = state.copyWith(
      modeGrille: !state.modeGrille,
    );
  }
}