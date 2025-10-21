import 'package:flutter/material.dart';
import 'package:saut_ul_baltistan/model/model.dart';
import 'package:saut_ul_baltistan/service/api_service.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

const List<String> categories = ['Noha', 'Manqabat', 'Marsiya', 'Qasida'];

const Color primaryColor = Color.fromRGBO(187, 142, 26, 1);
const Color accentColor = Color(0xFF8B6F1B);

class IslamicPostScreen extends StatefulWidget {
  const IslamicPostScreen({super.key});

  @override
  State<IslamicPostScreen> createState() => _IslamicPostScreenState();
}

class _IslamicPostScreenState extends State<IslamicPostScreen> {
  late Future<List<IslamicPost>> futurePosts;
  int _selectedBottomIndex = 0;
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    futurePosts = ApiService.fetchIslamicPosts(); // API call
  }

  String? get selectedCategory {
    if (_selectedBottomIndex == 0) return null;
    return categories[_selectedBottomIndex - 1];
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<IslamicPost>>(
      future: futurePosts,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text("Error: ${snapshot.error}")),
          );
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Scaffold(body: Center(child: Text("No posts found")));
        }

        final posts = snapshot.data!;

        return DefaultTabController(
          length: 2,
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: primaryColor,
              title: const Text(
                "Islamic Posts",
                style: TextStyle(color: Colors.white),
              ),
              iconTheme: const IconThemeData(color: Colors.white),
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(kToolbarHeight * 2.8),
                child: Container(
                  color: primaryColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 48,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Search post...",
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            prefixIcon: Icon(Icons.search, color: accentColor),
                            contentPadding: EdgeInsets.zero,
                          ),
                          onChanged: (v) =>
                              setState(() => searchQuery = v.toLowerCase()),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "All Balti Qasidas, Nohas & Manqabats",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const TabBar(
                        indicatorColor: Colors.white,
                        labelColor: Colors.white,
                        tabs: [
                          Tab(text: 'Recent'),
                          Tab(text: 'Earlier'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            body: TabBarView(
              children: [
                buildListView(posts, sortDesc: true),
                buildListView(posts, sortDesc: false),
              ],
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: _selectedBottomIndex,
              onTap: (i) => setState(() => _selectedBottomIndex = i),
              selectedItemColor: primaryColor,
              unselectedItemColor: Colors.grey[700],
              type: BottomNavigationBarType.fixed,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(icon: Icon(Icons.mic), label: 'Noha'),
                BottomNavigationBarItem(
                  icon: Icon(Icons.music_note),
                  label: 'Manqabat',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.book),
                  label: 'Marsiya',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.star),
                  label: 'Qasida',
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildListView(List<IslamicPost> allPosts, {required bool sortDesc}) {
    // 🔍 Filter
    final filtered = allPosts.where((post) {
      if (selectedCategory != null &&
          getCategoryName(post.category) != selectedCategory)
        return false;

      if (searchQuery.isNotEmpty) {
        return post.name.toLowerCase().contains(searchQuery) ||
            post.description.toLowerCase().contains(searchQuery) ||
            post.author.join(", ").toLowerCase().contains(searchQuery);
      }
      return true;
    }).toList();

    // 📌 Sorting
    filtered.sort(
      (a, b) => sortDesc
          ? b.createdAt.compareTo(a.createdAt)
          : a.createdAt.compareTo(b.createdAt),
    );

    if (filtered.isEmpty) {
      return const Center(child: Text('No matching posts'));
    }

    return ListView.builder(
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final post = filtered[index];
        return Card(
          child: ListTile(
            title: Text(post.name),
            subtitle: Text(
              "${post.author.join(", ")}\n${post.description}\nCategory: ${getCategoryName(post.category)}",
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: IconButton(
              icon: const Icon(Icons.picture_as_pdf, color: Colors.red),

              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PDFViewerScreen(url: post.file),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class PDFViewerScreen extends StatelessWidget {
  final String url;
  const PDFViewerScreen({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Read PDF", style: TextStyle(color: Colors.white)),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SfPdfViewer.network(
        url,
        onDocumentLoadFailed: (details) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Failed to load PDF: ${details.error}")),
          );
        },
      ),
    );
  }
}

// class PDFViewerScreen extends StatelessWidget {
//   final String url;
//   const PDFViewerScreen({super.key, required this.url});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Read PDF", style: TextStyle(color: Colors.white)),
//         backgroundColor: primaryColor,
//         iconTheme: const IconThemeData(color: Colors.white),
//       ),
//       body: SfPdfViewer.network(url),
//     );
//   }
// }
