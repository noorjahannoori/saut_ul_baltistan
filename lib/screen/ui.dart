// import 'package:flutter/material.dart';
// import 'package:saut_ul_baltistan/model/categery_model.dart';
// import 'package:saut_ul_baltistan/model/model.dart';
// import 'package:saut_ul_baltistan/screen/pdf.dart';
// import '../service/api_service.dart';

// const Color primaryColor = Color.fromRGBO(187, 142, 26, 1);

// class IslamicPostScreen extends StatefulWidget {
//   const IslamicPostScreen({super.key});

//   @override
//   State<IslamicPostScreen> createState() => _IslamicPostScreenState();
// }

// class _IslamicPostScreenState extends State<IslamicPostScreen> {
//   late Future<List<IslamicPost>> futurePosts;
//   late Future<List<CategoryModel>> futureCategories;

//   int? selectedCategoryId;
//   String searchQuery = "";
//   int currentIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     futurePosts = ApiService.fetchPosts();
//     futureCategories = ApiService.fetchCategories();
//   }

//   void loadPosts() {
//     if (selectedCategoryId == null) {
//       futurePosts = ApiService.fetchPosts();
//     } else {
//       futurePosts = ApiService.fetchPostsByCategory(selectedCategoryId!);
//     }
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: primaryColor,
//         title: const Text("Balti Qasida"),
//       ),

//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: currentIndex,
//         selectedItemColor: primaryColor,
//         onTap: (index) {
//           setState(() {
//             currentIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.category),
//             label: "Categories",
//           ),
//         ],
//       ),

//       body: currentIndex == 0 ? buildHome() : buildCategories(),
//     );
//   }

//   // ================= HOME SCREEN =================
//   Widget buildHome() {
//     return Column(
//       children: [
//         // 🔍 Search Bar
//         Padding(
//           padding: const EdgeInsets.all(10),
//           child: TextField(
//             decoration: InputDecoration(
//               hintText: "Search post...",
//               prefixIcon: const Icon(Icons.search),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             onChanged: (value) {
//               setState(() {
//                 searchQuery = value.toLowerCase();
//               });
//             },
//           ),
//         ),

//         // 📚 Category Horizontal List
//         FutureBuilder<List<CategoryModel>>(
//           future: futureCategories,
//           builder: (context, snapshot) {
//             if (!snapshot.hasData) return const SizedBox();

//             final categories = snapshot.data!;

//             return SizedBox(
//               height: 50,
//               child: ListView(
//                 scrollDirection: Axis.horizontal,
//                 children: [
//                   buildCategoryChip("All", null),
//                   ...categories
//                       .map((cat) => buildCategoryChip(cat.name, cat.id))
//                       .toList(),
//                 ],
//               ),
//             );
//           },
//         ),

//         const SizedBox(height: 10),

//         // 📜 Posts List
//         Expanded(
//           child: FutureBuilder<List<IslamicPost>>(
//             future: futurePosts,
//             builder: (context, snapshot) {
//               if (!snapshot.hasData)
//                 return const Center(child: CircularProgressIndicator());

//               List<IslamicPost> posts = snapshot.data!;

//               // 🔎 Search Filter
//               if (searchQuery.isNotEmpty) {
//                 posts = posts.where((post) {
//                   return post.title.toLowerCase().contains(searchQuery) ||
//                       post.description.toLowerCase().contains(searchQuery);
//                 }).toList();
//               }

//               if (posts.isEmpty)
//                 return const Center(child: Text("No posts found"));

//               return ListView.builder(
//                 itemCount: posts.length,
//                 itemBuilder: (context, index) {
//                   final post = posts[index];

//                   return Card(
//                     margin: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 6,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     elevation: 4,
//                     child: ListTile(
//                       title: Text(
//                         post.title,
//                         style: const TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                       subtitle: Text(post.description),
//                       trailing: post.pdf != null
//                           ? const Icon(Icons.picture_as_pdf, color: Colors.red)
//                           : null,
//                       // onTap: () {
//                       //   Navigator.push(
//                       //     context,
//                       //     MaterialPageRoute(
//                       //       builder: (_) => PostDetailScreen(post: post),
//                       //     ),
//                       //   );

//                       // },
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => PostDetailScreen(post: post),
//                           ),
//                         );
//                       },
//                     ),
//                   );
//                 },
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   // ================= CATEGORY SCREEN =================
//   Widget buildCategories() {
//     return FutureBuilder<List<CategoryModel>>(
//       future: futureCategories,
//       builder: (context, snapshot) {
//         if (!snapshot.hasData)
//           return const Center(child: CircularProgressIndicator());

//         final categories = snapshot.data!;

//         return ListView.builder(
//           itemCount: categories.length,
//           itemBuilder: (context, index) {
//             final cat = categories[index];
//             return ListTile(
//               leading: const Icon(Icons.folder, color: primaryColor),
//               title: Text(cat.name),
//               onTap: () {
//                 setState(() {
//                   selectedCategoryId = cat.id;
//                   futurePosts = ApiService.fetchPostsByCategory(
//                     selectedCategoryId!,
//                   );
//                   currentIndex = 0; // go back to home to see filtered posts
//                 });
//               },
//             );
//           },
//         );
//       },
//     );
//   }

//   // ================= CATEGORY CHIP =================
//   Widget buildCategoryChip(String name, int? id) {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           selectedCategoryId = id;
//           loadPosts();
//         });
//       },
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         decoration: BoxDecoration(
//           color: selectedCategoryId == id ? primaryColor : Colors.grey[300],
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Center(
//           child: Text(
//             name,
//             style: TextStyle(
//               color: selectedCategoryId == id ? Colors.white : Colors.black,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saut_ul_baltistan/core/color.dart';
import 'package:saut_ul_baltistan/model/model.dart';
import 'package:saut_ul_baltistan/providers/f_p.dart';

import 'package:saut_ul_baltistan/providers/post_provider.dart';
import 'package:saut_ul_baltistan/screen/favourite_screen.dart';
import 'package:saut_ul_baltistan/screen/pdf.dart';

class IslamicPostScreen extends StatefulWidget {
  const IslamicPostScreen({super.key});

  @override
  State<IslamicPostScreen> createState() => _IslamicPostScreenState();
}

class _IslamicPostScreenState extends State<IslamicPostScreen> {
  int currentIndex = 0;
  String searchQuery = "";
  int? selectedCategoryId;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<PostProvider>(context, listen: false).fetchPosts();
      Provider.of<PostProvider>(context, listen: false).fetchCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkGreen,

      appBar: AppBar(
        title: const Text(
          "Balti Qasida",
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.darkGreen, AppColors.primaryGreen],
            ),
          ),
        ),
      ),

      body: currentIndex == 0 ? buildHome() : const FavoriteScreen(),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.primaryGreen,
        selectedItemColor: AppColors.gold,
        unselectedItemColor: Colors.white,
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Fav"),
        ],
      ),
    );
  }

  Widget buildHome() {
    return Consumer<PostProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        List<IslamicPost> posts = provider.posts;

        // 🔥 CATEGORY FILTER
        if (selectedCategoryId != null) {
          posts = posts
              .where((post) => post.categoryId == selectedCategoryId)
              .toList();
        }

        // 🔍 SEARCH FILTER
        if (searchQuery.isNotEmpty) {
          posts = posts.where((post) {
            return post.title.toLowerCase().contains(searchQuery) ||
                post.description.toLowerCase().contains(searchQuery);
          }).toList();
        }

        return Column(
          children: [
            // 🔍 SEARCH BAR
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Search...",
                  hintStyle: const TextStyle(color: Colors.white70),
                  prefixIcon: const Icon(Icons.search, color: Colors.white),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value.toLowerCase();
                  });
                },
              ),
            ),

            // 📚 CATEGORY LIST
            SizedBox(
              height: 50,
              child: provider.categories.isEmpty
                  ? const Center(
                      child: Text(
                        "No Categories",
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  : ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        buildCategoryChip("All", null),
                        ...provider.categories.map((cat) {
                          return buildCategoryChip(cat.name, cat.id);
                        }).toList(),
                      ],
                    ),
            ),
            const SizedBox(height: 10),

            // 📜 POSTS
            Expanded(
              child: posts.isEmpty
                  ? const Center(
                      child: Text(
                        "No posts found",
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  : ListView.builder(
                      itemCount: posts.length,
                      itemBuilder: (_, i) {
                        final post = posts[i];

                        return Card(
                          child: ListTile(
                            title: Text(post.title),
                            subtitle: Text(post.description),

                            trailing: Consumer<FavoriteProvider>(
                              builder: (_, fav, __) {
                                final isFav = fav.isFavorite(post);
                                return IconButton(
                                  icon: Icon(
                                    isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: Colors.red,
                                  ),
                                  onPressed: () => fav.toggleFavorite(post),
                                );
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
                    ),
            ),
          ],
        );
      },
    );
  }

  // ✅ CATEGORY CHIP (Same UI + Gold Highlight)
  Widget buildCategoryChip(String name, int? id) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategoryId = id;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selectedCategoryId == id ? AppColors.gold : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            name,
            style: TextStyle(
              color: selectedCategoryId == id ? Colors.black : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
