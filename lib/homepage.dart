import 'dart:typed_data';
import 'dart:io' show File;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

// ✅ Web ke liye
import 'dart:html' as html;

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

const List<String> categories = ['Noha', 'Manqabat', 'Marsiya', 'Qasida'];

// 🎨 Primary App Color
const Color primaryColor = Color.fromRGBO(
  187,
  142,
  26,
  1,
); // rgba(187,142,26,255)
const Color accentColor = Color(0xFF8B6F1B); // Slightly darker match

class _MainPageState extends State<MainPage> {
  List<Map<String, dynamic>> pdfList = [];
  int _selectedBottomIndex = 0;

  String? get selectedCategory {
    if (_selectedBottomIndex == 0) return null;
    return categories[_selectedBottomIndex - 1];
  }

  Future<void> pickAndAddPdf() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      withData: true,
    );

    if (result == null) return;

    String fileName = result.files.single.name;
    Uint8List? bytes = result.files.single.bytes;

    if (bytes == null && result.files.single.path != null) {
      final f = File(result.files.single.path!);
      bytes = await f.readAsBytes();
    }

    if (bytes == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not read selected file.')));
      return;
    }

    String chosen = await _chooseCategoryDialog();
    setState(() {
      pdfList.add({
        'name': fileName,
        'bytes': bytes,
        'category': chosen,
        'uploadedAt': DateTime.now(),
      });
      _selectedBottomIndex = 0;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Uploaded "$fileName" as $chosen')));
  }

  Future<String> _chooseCategoryDialog() async {
    String chosen = categories[0];
    await showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text('Select Category'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: categories
                .map(
                  (c) => RadioListTile<String>(
                    value: c,
                    groupValue: chosen,
                    title: Text(c),
                    onChanged: (v) {
                      if (v != null) {
                        chosen = v;
                        (ctx as Element).markNeedsBuild();
                      }
                    },
                  ),
                )
                .toList(),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
    return chosen;
  }

  // ✅ Web → Blob approach
  void openPdfInNewTab(Uint8List bytes) {
    final blob = html.Blob([bytes], 'application/pdf');
    final url = html.Url.createObjectUrlFromBlob(blob);
    html.window.open(url, '_blank');
    html.Url.revokeObjectUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomeScreen(
        pdfList: pdfList,
        onOpenPdf: (name, bytes) {
          if (kIsWeb) {
            openPdfInNewTab(bytes);
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PDFViewerPage(pdfName: name, pdfBytes: bytes),
              ),
            );
          }
        },
        selectedCategory: selectedCategory,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: pickAndAddPdf,
        icon: Icon(Icons.upload_file, color: Colors.white),
        label: Text('Upload (Test)', style: TextStyle(color: Colors.white)),
        backgroundColor: primaryColor,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedBottomIndex,
        onTap: (i) => setState(() => _selectedBottomIndex = i),
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey[700],
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.mic), label: 'Noha'),
          BottomNavigationBarItem(
            icon: Icon(Icons.music_note),
            label: 'Manqabat',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Marsiya'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Qasida'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final List<Map<String, dynamic>> pdfList;
  final void Function(String name, Uint8List bytes) onOpenPdf;
  final String? selectedCategory;
  HomeScreen({
    required this.pdfList,
    required this.onOpenPdf,
    this.selectedCategory,
  });

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = '';

  List<Map<String, dynamic>> get filteredAll {
    final q = searchQuery.toLowerCase();
    final list = widget.pdfList.where((p) {
      if (widget.selectedCategory != null &&
          p['category'] != widget.selectedCategory)
        return false;
      if (q.isEmpty) return true;
      return (p['name'] as String).toLowerCase().contains(q) ||
          (p['category'] as String).toLowerCase().contains(q);
    }).toList();
    return list;
  }

  List<Map<String, dynamic>> get sortedDesc {
    final l = [...filteredAll];
    l.sort(
      (a, b) =>
          (b['uploadedAt'] as DateTime).compareTo(a['uploadedAt'] as DateTime),
    );
    return l;
  }

  List<Map<String, dynamic>> get sortedAsc {
    final l = [...filteredAll];
    l.sort(
      (a, b) =>
          (a['uploadedAt'] as DateTime).compareTo(b['uploadedAt'] as DateTime),
    );
    return l;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: primaryColor,
          title: Text('Islamic PDFs', style: TextStyle(color: Colors.white)),
          iconTheme: IconThemeData(color: Colors.white),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(kToolbarHeight * 2.8),
            child: Container(
              color: primaryColor,
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 48,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search PDF...",
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          prefixIcon: Icon(Icons.search, color: accentColor),
                          contentPadding: EdgeInsets.zero,
                        ),
                        onChanged: (v) => setState(() => searchQuery = v),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "All Balti Qasidas and Nohas are available",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8),
                    TabBar(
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
        ),
        body: TabBarView(
          children: [buildListView(sortedDesc), buildListView(sortedAsc)],
        ),
      ),
    );
  }

  Widget buildListView(List<Map<String, dynamic>> list) {
    if (list.isEmpty) {
      return Center(child: Text('No PDF uploaded'));
    }
    return ListView.separated(
      padding: EdgeInsets.all(8),
      itemCount: list.length,
      separatorBuilder: (_, __) => SizedBox(height: 6),
      itemBuilder: (context, index) {
        final item = list[index];
        final uploadedAt = item['uploadedAt'] as DateTime;
        return Card(
          child: ListTile(
            leading: Icon(Icons.picture_as_pdf, color: Colors.red),
            title: Text(item['name']),
            subtitle: Text(
              '${item['category']} • ${uploadedAt.toLocal().toString().split('.').first}',
            ),
            trailing: Icon(Icons.arrow_forward_ios, color: accentColor),
            onTap: () => widget.onOpenPdf(
              item['name'] as String,
              item['bytes'] as Uint8List,
            ),
          ),
        );
      },
    );
  }
}

class PDFViewerPage extends StatelessWidget {
  final String pdfName;
  final Uint8List pdfBytes;

  PDFViewerPage({required this.pdfName, required this.pdfBytes});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pdfName, style: TextStyle(color: Colors.white)),
        backgroundColor: primaryColor,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: SfPdfViewer.memory(pdfBytes),
    );
  }
}
