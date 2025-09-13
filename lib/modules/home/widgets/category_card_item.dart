import 'package:flutter/material.dart';
import 'package:news_app/core/theme_manager/color_pallete.dart';
import 'package:news_app/models/category_data.dart';

class CategoryCardItem extends StatelessWidget {
  const CategoryCardItem({
    super.key,
    required this.categoryData,
    required this.index,
    required this.onTap,
  });
  final CategoryData categoryData;
  final int index;
  final Function onTap;
  @override
  Widget build(BuildContext context) {
    //var local = AppLocalizations.of(context)!;
    var theme = Theme.of(context);
    return GestureDetector(
      onTap: () => onTap(categoryData),
      child: Container(
        alignment: index % 2 == 0 ? Alignment.bottomRight : Alignment.bottomLeft,
        height: 220,
        width: double.infinity,
        padding: EdgeInsets.only(bottom: 20, right: 20, left: 20),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(categoryData.image),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Container(
          height: 55,
          //width: 170,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            //color: Colors.white54,
          ),
          child: Directionality(
            textDirection: index % 2 == 0 ? TextDirection.ltr : TextDirection.rtl,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(85),
              child: Container(
                width: 170,
                // height: ,
                color: Colors.white54,
                child: Row(
                  //spacing: 10,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15.0),
                        child: Text(
                          "View All",
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineSmall?.copyWith(
                              color: ColorPallete.scaffoldDarkBackground,
                          ),
                        ),
                      ),
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 25,
                      child: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
