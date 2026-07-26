import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saut_ul_baltistan/providers/f_p.dart';

import 'package:saut_ul_baltistan/screen/pdf.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoriteProvider>(
      builder: (context, favProvider, child) {
        final fav = favProvider.favorites;

        if (fav.isEmpty) {
          return const Center(
            child: Text(
              "No Favorites Yet",
              style: TextStyle(color: Colors.white),
            ),
          );
        }

        return ListView.builder(
          itemCount: fav.length,
          itemBuilder: (_, i) {
            final post = fav[i];

            return Card(
              child: ListTile(
                title: Text(post.title),
                subtitle: Text(post.description),

                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    favProvider.toggleFavorite(post); // remove
                  },
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PostDetailScreen(post: post),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
