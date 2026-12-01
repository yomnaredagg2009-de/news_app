import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/screens/details_page.dart';
import 'package:provider/provider.dart';

//test
class CustomArticles extends StatelessWidget {
  final ArticleModel articles;
  CustomArticles({super.key, required this.articles});
<<<<<<< HEAD
  //push
=======
  //testt2
>>>>>>> 4f4f144c50a4e34ffe443637b20e65fc941901f7
  @override
  Widget build(BuildContext context) {
    var objProvider = context.read<ArticleProvider>();
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DetailsPage(article: articles)),
      ),
      child: Card(
        elevation: 6,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Column(
          children: [
            Center(
              child: Image.network(
                articles.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Container(child: Icon(Icons.newspaper_rounded)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    articles.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff172b3d),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    articles.description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      height: 1.45,
                      color: Colors.blueGrey.shade700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Icon(
                        Icons.arrow_forward,
                        size: 17,
                        color: Color(0xff123B63),
                      ),
                      SizedBox(width: 6),
                      Text(
                        "Read story",
                        style: TextStyle(
                          color: Color(0xff123B63),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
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
