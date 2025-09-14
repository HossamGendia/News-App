import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_assets.dart';
import 'package:news_app/core/network/api_requests.dart';
import 'package:news_app/models/category_data.dart';
import 'package:news_app/modules/home/widgets/category_card_item.dart';
import 'package:news_app/modules/home/widgets/category_details_view.dart';
import 'package:news_app/modules/home/widgets/custom_drawer_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<CategoryData> categoriesDataList = [
    CategoryData(
      id: "general",
      title: "General",
      image: AppAssets.generalImg,
      //darkImage: AppAssets.generalImg,
    ),
    CategoryData(
      id: "business",
      title: 'Business',
      image: AppAssets.businessImg,
      //darkImage: AppAssets.businessImg,
    ),
    CategoryData(
      id: "sports",
      title: 'Sports',
      image: AppAssets.sportsImg,
      //darkImage: AppAssets.sportsImg,
    ),
    CategoryData(
      id: "health",
      title: 'Health',
      image: AppAssets.healthImg,
      //darkImage: AppAssets.healthImg,
    ),
    CategoryData(
      id: "science",
      title: 'Science',
      image: AppAssets.scienceImg,
      //darkImage: AppAssets.scienceImg,
    ),
    CategoryData(
      id: "technology",
      title: 'Technology',
      image: AppAssets.technologyImg,
      //darkImage: AppAssets.technologyImg,
    ),
    CategoryData(
      id: "entertainment",
      title: 'Entertainment',
      image: AppAssets.entertainmentImg,
      //darkImage: AppAssets.entertainmentImg,
    ),
  ];
  CategoryData? selectedCategory;

  @override
  Widget build(BuildContext context) {
    //var local = AppLocalizations.of(context)!;
    //var provider = Provider.of<SettingsProvider>(context);
    var theme = Theme.of(context).textTheme;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ApiRequests.getArticles("sports").then((value) {
            print(value);
          });
        },
      ),
      appBar: AppBar(
        forceMaterialTransparency: true,
        centerTitle: true,
        title: Text(
          selectedCategory == null ? "Home" : selectedCategory!.title,
          style: theme.titleLarge,
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Image.asset(AppAssets.searchIcn, width: 30, height: 30),
          ),
        ],
      ),
      drawer: CustomDrawerView(
        onGoToHomeClicked: () {
          setState(() {
            selectedCategory = null;
          });
          Navigator.of(context).pop();
        },
      ),
      body: selectedCategory == null
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                physics: ClampingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 22),
                    Text(
                      "Good Morning\nHere is Some News For You",
                      style: theme.headlineSmall,
                    ),
                    SizedBox(height: 16),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),

                      itemBuilder: (context, index) {
                        return CategoryCardItem(
                          index: index,
                          onTap: onClickedOnCategory,
                          categoryData: categoriesDataList[index],
                        );
                      },
                      separatorBuilder: (context, item) {
                        return SizedBox(height: 17);
                      },
                      itemCount: categoriesDataList.length,
                    ),
                  ],
                ),
              ),
            )
          : CategoryDetailsView(category: selectedCategory!.id),
    );
  }

  void onClickedOnCategory(CategoryData categoryData) {
    setState(() {
      selectedCategory = categoryData;
    });
  }
}
