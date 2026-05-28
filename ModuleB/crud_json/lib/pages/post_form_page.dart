import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/post.dart';
import '../providers/posts_provider.dart';

class PostFormPage extends StatefulWidget {
  final Post? post;

  const PostFormPage({
    super.key,
    this.post,
  });

  @override
  State<PostFormPage> createState() =>
      _PostFormPageState();
}

class _PostFormPageState
    extends State<PostFormPage> {

  final formKey = GlobalKey<FormState>();

  late TextEditingController titreController;
  late TextEditingController corpsController;

  @override
  void initState() {
    super.initState();

    titreController = TextEditingController(
      text: widget.post?.titre ?? '',
    );

    corpsController = TextEditingController(
      text: widget.post?.corps ?? '',
    );
  }

  @override
  Widget build(BuildContext context) {
    final isModification =
        widget.post != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isModification
              ? "Modifier"
              : "Ajouter",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titreController,
                decoration:
                    const InputDecoration(
                  labelText: "Titre",
                ),
                validator: (value) {
                  if (value == null ||
                      value.isEmpty) {
                    return "Champ requis";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: corpsController,
                decoration:
                    const InputDecoration(
                  labelText: "Corps",
                ),
                maxLines: 5,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                child: Text(
                  isModification
                      ? "Modifier"
                      : "Ajouter",
                ),
                onPressed: () async {

                  if (!formKey.currentState!
                      .validate()) {
                    return;
                  }

                  final provider =
                      context.read<PostsProvider>();

                  final post = Post(
                    id: widget.post?.id,
                    userId: 1,
                    titre:
                        titreController.text,
                    corps:
                        corpsController.text,
                  );

                  if (isModification) {
                    await provider
                        .modifierPost(post);

                    ScaffoldMessenger.of(
                            // ignore: use_build_context_synchronously
                            context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                            "Post modifié"),
                      ),
                    );
                  } else {
                    await provider
                        .ajouterPost(post);

                    ScaffoldMessenger.of(
                            // ignore: use_build_context_synchronously
                            context)
                        .showSnackBar(
                      const SnackBar(
                        content:
                            Text("Post ajouté"),
                      ),
                    );
                  }

                  // ignore: use_build_context_synchronously
                  Navigator.pop(context);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}