import 'package:audioplayers/audioplayers.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:saut_ul_baltistan/core/color.dart';
import 'package:saut_ul_baltistan/core/formate.dart';
import 'package:saut_ul_baltistan/screen/show.dart';
import '../model/model.dart';

class PostDetailScreen extends StatefulWidget {
  final IslamicPost post;

  const PostDetailScreen({super.key, required this.post});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final AudioPlayer player = AudioPlayer();

  Duration duration = Duration.zero;
  Duration position = Duration.zero;
  bool isPlaying = false;

  bool isValid(String? value) {
    return value != null && value.isNotEmpty && value != "null";
  }

  @override
  void initState() {
    super.initState();

    player.onDurationChanged.listen((d) {
      setState(() => duration = d);
    });

    player.onPositionChanged.listen((p) {
      setState(() => position = p);
    });

    player.onPlayerComplete.listen((event) {
      setState(() => isPlaying = false);
    });
  }

  Future<void> playAudio() async {
    if (!isValid(widget.post.audio)) return;

    await player.play(UrlSource(widget.post.audio!));
    setState(() => isPlaying = true);
  }

  Future<void> pauseAudio() async {
    await player.pause();
    setState(() => isPlaying = false);
  }

  Future<void> openPdf() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = "${dir.path}/${DateTime.now().millisecondsSinceEpoch}.pdf";

    await Dio().download(widget.post.pdf!, path);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PdfScreen(path: path)),
    );
  }

  void openImage(String url) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(backgroundColor: Colors.black),
          body: Center(child: InteractiveViewer(child: Image.network(url))),
        ),
      ),
    );
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,

        appBar: AppBar(
          foregroundColor: Colors.white,
          title: Text(post.title, style: const TextStyle(color: Colors.white)),
          backgroundColor: AppColors.darkGreen,

          bottom: TabBar(
            indicatorColor: AppColors.gold,
            labelColor: AppColors.gold,
            unselectedLabelColor: Colors.white,
            tabs: const [
              Tab(text: "Details"),
              Tab(text: "Media"),
            ],
          ),
        ),

        body: TabBarView(
          children: [
            /// 🔹 TAB 1 → DETAILS (TEXT + IMAGE)
            SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: 15),

                  Text(
                    post.description,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                  ),

                  const SizedBox(height: 15),

                  // 🔥 Poetry formatted
                  buildFormattedPoetry(post.details),
                  const SizedBox(height: 15),
                  Text(
                    " ${post.author}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            /// 🔹 TAB 2 → MEDIA (AUDIO + PDF)
            SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 15),

                  if (isValid(post.image))
                    GestureDetector(
                      onTap: () => openImage(post.image!),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          post.image!,
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  SizedBox(height: 15),

                  /// 🎧 AUDIO
                  if (isValid(post.audio))
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Slider(
                            min: 0,
                            max: duration.inSeconds.toDouble(),
                            value: position.inSeconds.toDouble().clamp(
                              0,
                              duration.inSeconds.toDouble(),
                            ),
                            onChanged: (value) async {
                              final newPos = Duration(seconds: value.toInt());
                              await player.seek(newPos);
                            },
                            activeColor: AppColors.darkGreen,
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("${position.inSeconds}s"),
                              Text("${duration.inSeconds}s"),
                            ],
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.replay_10,
                                  color: AppColors.darkGreen,
                                ),
                                onPressed: () async {
                                  final newPos =
                                      position - const Duration(seconds: 10);
                                  player.seek(newPos);
                                },
                              ),

                              IconButton(
                                icon: Icon(
                                  isPlaying
                                      ? Icons.pause_circle
                                      : Icons.play_circle,
                                  size: 40,
                                  color: AppColors.darkGreen,
                                ),
                                onPressed: () {
                                  isPlaying ? pauseAudio() : playAudio();
                                },
                              ),

                              IconButton(
                                icon: const Icon(
                                  Icons.forward_10,
                                  color: AppColors.darkGreen,
                                ),
                                onPressed: () async {
                                  final newPos =
                                      position + const Duration(seconds: 10);
                                  player.seek(newPos);
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 20),

                  /// 📄 PDF
                  if (isValid(post.pdf))
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.darkGreen,
                          padding: const EdgeInsets.all(14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: openPdf,
                        icon: const Icon(
                          Icons.picture_as_pdf,
                          color: Colors.white,
                        ),
                        label: const Text(
                          "Open PDF",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
