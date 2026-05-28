import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/posts_provider.dart';
import '../widgets/post_card.dart';
import 'post_detail_page.dart';
import 'post_form_page.dart';

class PostsListePage extends StatefulWidget {
  const PostsListePage({super.key});

  @override
  State<PostsListePage> createState() =>
      _PostsListePageState();
}

class _PostsListePageState
    extends State<PostsListePage> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<PostsProvider>().chargerPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PostsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Posts"),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PostFormPage(),
            ),
          );
        },
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Recherche...",
                border: OutlineInputBorder(),
              ),
              onChanged: provider.rechercher,
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: provider.chargerPosts,
              child: Builder(
                builder: (_) {

                  if (provider.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (provider.erreur != null) {
                    return Center(
                      child: Text(provider.erreur!),
                    );
                  }

                  return ListView.builder(
                    itemCount:
                        provider.postsFiltres.length,
                    itemBuilder: (_, index) {
                      final post =
                          provider.postsFiltres[index];

                      return PostCard(
                        post: post,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  PostDetailPage(
                                post: post,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}