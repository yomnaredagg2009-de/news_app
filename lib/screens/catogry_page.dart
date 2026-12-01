import 'package:flutter/material.dart';
import 'package:news_app/widgets/customcatogry.dart';

class CatogryPage extends StatelessWidget {
  const CatogryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Categories")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Row(
              children: [
                Expanded(
                  child: CategoryWidget(
                    text: "Sports",
                    color: const Color(0xff123B63),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CategoryWidget(
                    text: "Politics",
                    color: const Color(0xff3f6689),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: CategoryWidget(
                    text: "Science",
                    color: const Color(0xff567d72),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CategoryWidget(
                    text: "Business",
                    color: const Color(0xff8b704e),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
