import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String title;
  final String image;
  final String heroTag;
  final List<String> relatedFilms;

  const DetailPage({
    super.key,
    required this.title,
    required this.image,
    required this.heroTag,
    required this.relatedFilms,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF5F2F7),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(title),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.center,
          children: [
            /// CENTERED CARD IMAGE
            Center(
              child: Card(
                elevation: 8,
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                          24),
                ),
                clipBehavior:
                    Clip.antiAlias,
                child: Hero(
                  tag: heroTag,
                  child: SizedBox(
                    height: 420,
                    width: 280,
                    child: Image.network(
                      image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// TITLE
            Text(
              title,
              textAlign:
                  TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight:
                    FontWeight.w900,
              ),
            ),

            const SizedBox(height: 24),

            /// RELATED FILMS
            Align(
              alignment: Alignment.centerLeft,
              child: const Text(
                "Related Films",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            ListView.builder(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              itemCount: relatedFilms.length,
              itemBuilder: (context, index) {
                return Card(
                  margin:
                      const EdgeInsets.only(
                    bottom: 10,
                  ),
                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                            16),
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.movie,
                    ),
                    title: Text(
                      relatedFilms[index],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}