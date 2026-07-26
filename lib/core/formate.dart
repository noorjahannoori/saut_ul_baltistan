// import 'package:flutter/material.dart';

// Widget buildFormattedPoetry(String text) {
//   List<String> lines = text
//       .split('\n')
//       .where((e) => e.trim().isNotEmpty)
//       .toList();

//   List<Widget> widgets = [];

//   for (int i = 0; i < lines.length; i += 2) {
//     int number = (i ~/ 2) + 1;

//     String line1 = lines[i];
//     String line2 = (i + 1 < lines.length) ? lines[i + 1] : "";

//     widgets.add(
//       Padding(
//         padding: const EdgeInsets.symmetric(vertical: 8),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 🔢 Number
//             Text(
//               "$number. ",
//               style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//             ),

//             // 📝 Text (RTL)
//             Expanded(
//               child: Text(
//                 "$line1\n$line2",
//                 textAlign: TextAlign.right,
//                 textDirection: TextDirection.rtl,
//                 style: const TextStyle(fontSize: 18, height: 1.6),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   return Column(children: widgets);
// }
import 'package:flutter/material.dart';

Widget buildFormattedPoetry(String text) {
  List<String> lines = text
      .split('\n')
      .where((e) => e.trim().isNotEmpty)
      .toList();

  List<Widget> widgets = [];

  for (int i = 0; i < lines.length; i += 2) {
    int number = (i ~/ 2) + 1;

    String line1 = lines[i];
    String line2 = (i + 1 < lines.length) ? lines[i + 1] : "";

    widgets.add(
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          textDirection: TextDirection.rtl, // 🔥 IMPORTANT
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔢 Number (ab RIGHT par ayega)
            Text(
              " $number.",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),

            const SizedBox(width: 8),

            // 📝 Text
            Expanded(
              child: Text(
                "$line1\n$line2",
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: const TextStyle(fontSize: 18, height: 1.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.end, // 🔥 right align
    children: widgets,
  );
}
