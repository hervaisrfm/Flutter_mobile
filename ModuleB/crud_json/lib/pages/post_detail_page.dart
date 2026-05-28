import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/post.dart';
import '../providers/posts_provider.dart';
import 'post_form_page.dart';

class PostDetailPage extends StatelessWidget {
  final Post post;

  const PostDetailPage({
    super.key,
    required this.post,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(post.titre),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              post.corps,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text("Modifier"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        PostFormPage(post: post),
                  ),
                );
              },
            ),

            ElevatedButton(
              child: const Text("Supprimer"),
              onPressed: () async {
                final confirmation =
                    await showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text(
                        "Confirmation"),
                    content: const Text(
                        "Supprimer ce post ?"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                              context, false);
                        },
                        child: const Text("Non"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                              context, true);
                        },
                        child: const Text("Oui"),
                      ),
                    ],
                  ),
                );

                if (confirmation == true) {
                  await context
                      .read<PostsProvider>()
                      .supprimerPost(post.id!);

                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content:
                          Text("Post supprimé"),
                    ),
                  );

                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}