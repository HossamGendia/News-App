import 'package:flutter/material.dart';
import 'package:news_app/core/network/api_requests.dart';
import 'package:news_app/models/source_data_model.dart';

class CategoryDetailsView extends StatefulWidget {
  final String category;
  const CategoryDetailsView({super.key, required this.category});

  @override
  State<CategoryDetailsView> createState() => _CategoryDetailsViewState();
}

class _CategoryDetailsViewState extends State<CategoryDetailsView> {
  @override
  void initState() {
    ApiRequests.getSources("sports");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FutureBuilder(
          future: ApiRequests.getSources(widget.category),
          builder: (context, snapshot) {
            List<SourceDetailsModel> sources = snapshot.data ?? [];
            return DefaultTabController(
              length: sources.length,
              child: TabBar(
                isScrollable: true,
                tabs: sources.map((data) {
                  return Text(data.name);
                }).toList(),
              ),
            );
          },
        ),
      ],
    );
  }
}
