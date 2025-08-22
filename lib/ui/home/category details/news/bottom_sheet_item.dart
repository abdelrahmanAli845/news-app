import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../model/NewsResponse.dart';
import '../../../../utiles/app_colors.dart';

class BottomSheetItem extends StatelessWidget {
  News news;

  BottomSheetItem({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Container(
      color: Theme.of(context).indicatorColor,
      padding: EdgeInsets.all(16),
      height: height * 0.5,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: news.urlToImage ?? '',
                placeholder:
                    (context, url) => Center(
                      child: CircularProgressIndicator(
                        color: AppColors.greyColor,
                      ),
                    ),
                errorWidget:
                    (context, url, error) => Icon(Icons.error, size: 40),
              ),
            ),
            SizedBox(height: height * 0.02),

            Text(
              news.description ?? news.content ?? "",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: height * 0.05),

            ElevatedButton(
              onPressed: () {
                if (news.url != null) {
                  openNews(news.url!);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("No article URL available")),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
              ),
              child: Text(
                'View Full Article',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> openNews(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $uri');
    }
  }
}
