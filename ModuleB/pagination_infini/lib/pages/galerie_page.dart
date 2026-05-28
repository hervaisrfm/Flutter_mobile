import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/photos_provider.dart';
import '../widgets/photo_grid_item.dart';
import '../widgets/photo_list_item.dart';

class GaleriePage extends ConsumerStatefulWidget {
  const GaleriePage({super.key});

  @override
  ConsumerState<GaleriePage> createState() =>
      _GaleriePageState();
}

class _GaleriePageState
    extends ConsumerState<GaleriePage> {

  final ScrollController controller =
      ScrollController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref
          .read(photosProvider.notifier)
          .chargerPage();
    });

    controller.addListener(() {

      if (controller.position.pixels >=
          controller.position.maxScrollExtent -
              200) {

        ref
            .read(photosProvider.notifier)
            .chargerPage();
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    final state = ref.watch(photosProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Galerie"),
        actions: [
          IconButton(
            onPressed: () {
              ref
                  .read(
                    photosProvider.notifier,
                  )
                  .changerMode();
            },
            icon: Icon(
              state.modeGrille
                  ? Icons.list
                  : Icons.grid_view,
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref
              .read(photosProvider.notifier)
              .reinitialiser();
        },
        child: state.modeGrille
            ? _buildGrid(state)
            : _buildList(state),
      ),
    );
  }

  Widget _buildGrid(state) {

    return GridView.builder(
      controller: controller,
      padding: const EdgeInsets.all(8),
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: state.photos.length +
          (state.isLoading ? 1 : 0),
      itemBuilder: (_, index) {

        if (index >= state.photos.length) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return PhotoGridItem(
          photo: state.photos[index],
        );
      },
    );
  }

  Widget _buildList(state) {

    return ListView.builder(
      controller: controller,
      itemCount: state.photos.length +
          (state.isLoading ? 1 : 0),
      itemBuilder: (_, index) {

        if (index >= state.photos.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(
              child:
                  CircularProgressIndicator(),
            ),
          );
        }

        return PhotoListItem(
          photo: state.photos[index],
        );
      },
    );
  }
}