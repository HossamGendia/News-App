import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_assets.dart';
import 'package:news_app/core/theme_manager/color_pallete.dart';

class CustomDrawerView extends StatefulWidget {
  const CustomDrawerView({super.key,required this.onGoToHomeClicked});
  final Function onGoToHomeClicked;

  @override
  State<CustomDrawerView> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawerView> {
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context).textTheme;
    //var local = AppLocalizations.of(context)!;

    final List<String> languages = ["English", "العربية"];
    //final List<String> themes = [local.light, local.dark];

    return Container(
      width: MediaQuery.of(context).size.width * 0.7,
      color: ColorPallete.scaffoldDarkBackground,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.2,
            color:  ColorPallete.scaffoldBackground,
            child: Center(
              child: Text(
                "News App",
                style: theme.headlineSmall!.copyWith(
                  color:  ColorPallete.scaffoldDarkBackground,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: (){
              widget.onGoToHomeClicked();
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                spacing: 20,
                children: [
                  Image.asset(AppAssets.goToHomeIcn, width: 24, height: 24,),
                  Text(
                    "Go Home",
                    style: theme.titleLarge!.copyWith(
                      color: ColorPallete.scaffoldBackground,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Divider(
            color: ColorPallete.scaffoldBackground,
            indent: 16,
            endIndent: 16,
            thickness: 3,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              spacing: 10,
              children: [
                Image.asset(AppAssets.themeIcn, width: 24, height: 24),
                Text(
                  "Theme",
                  style: theme.titleLarge!.copyWith(
                    color: ColorPallete.scaffoldBackground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          // Padding(
          //   padding: EdgeInsets.symmetric(horizontal: 16),
          //   child: CustomDropdown<String>(
          //     items: themes,
          //     // initialItem: provider.isDark() ? "Dark" : "Light",
          //     // initialItem: provider.isDark() ? local.dark : local.light,
          //     initialItem: local.light,
          //     hideSelectedFieldWhenExpanded: false,
          //     onChanged: (value) async {
          //       // provider.changeThemeMode(
          //       //   // value! == "Light" ? ThemeMode.light : ThemeMode.dark,
          //       //   value == local.light ? ThemeMode.light : ThemeMode.dark,
          //       // );
          //       // await LocalStorageServices.setBool(
          //       //   LocalStorageKeys.darkThemeKey,
          //       //   value == local.dark,
          //       // );
          //     },
          //
          //     decoration: CustomDropdownDecoration(
          //       closedFillColor: ColorPalette.dark,
          //       closedBorder: BoxBorder.all(
          //         width: 1.5,
          //         color: ColorPalette.light,
          //       ),
          //       closedSuffixIcon: Icon(
          //         Icons.keyboard_arrow_down_rounded,
          //         color: ColorPalette.light,
          //         size: 30,
          //       ),
          //       expandedFillColor: ColorPalette.dark,
          //       expandedBorder: BoxBorder.all(
          //         width: 1.5,
          //         color: ColorPalette.light,
          //       ),
          //       expandedSuffixIcon: Icon(
          //         Icons.keyboard_arrow_up_rounded,
          //         color: ColorPalette.light,
          //         size: 30,
          //       ),
          //
          //       listItemStyle: theme.titleLarge!.copyWith(
          //         color: ColorPalette.light,
          //         fontWeight: FontWeight.w500,
          //       ),
          //       headerStyle: theme.titleLarge!.copyWith(
          //         color: ColorPalette.light,
          //         fontWeight: FontWeight.w500,
          //       ),
          //     ),
          //   ),
          // ),
          // Divider(
          //   color: ColorPalette.gray,
          //   indent: 16,
          //   endIndent: 16,
          //   thickness: 3,
          // ),
          // Padding(
          //   padding: const EdgeInsets.all(16.0),
          //   child: Row(
          //     spacing: 10,
          //     children: [
          //       Image.asset(ImageNames.langIcon, width: 24, height: 24),
          //       Text(
          //         local.language,
          //         style: theme.titleLarge!.copyWith(
          //           color: ColorPalette.light,
          //           fontWeight: FontWeight.w700,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          // Padding(
          //   padding: EdgeInsets.symmetric(horizontal: 16),
          //   child:  CustomDropdown<String>(
          //     items: languages,
          //     // initialItem: provider.isDark() ? "Dark" : "Light",
          //     // initialItem: provider.isDark() ? local.dark : local.light,
          //     initialItem: "English",
          //     hideSelectedFieldWhenExpanded: false,
          //
          //     onChanged: (value) async {
          //       // provider.changeThemeMode(
          //       //   // value! == "Light" ? ThemeMode.light : ThemeMode.dark,
          //       //   value == local.light ? ThemeMode.light : ThemeMode.dark,
          //       // );
          //       // await LocalStorageServices.setBool(
          //       //   LocalStorageKeys.darkThemeKey,
          //       //   value == local.dark,
          //       // );
          //     },
          //     decoration: CustomDropdownDecoration(
          //       closedFillColor: ColorPalette.dark,
          //       closedBorder: BoxBorder.all(
          //         width: 1.5,
          //         color: ColorPalette.light,
          //       ),
          //       closedSuffixIcon: Icon(
          //         Icons.keyboard_arrow_down_rounded,
          //         color: ColorPalette.light,
          //         size: 30,
          //       ),
          //       expandedFillColor: ColorPalette.dark,
          //       expandedBorder: BoxBorder.all(
          //         width: 1.5,
          //         color: ColorPalette.light,
          //       ),
          //
          //       listItemStyle: theme.titleLarge!.copyWith(
          //         color: ColorPalette.light,
          //         fontWeight: FontWeight.w500,
          //       ),
          //       headerStyle: theme.titleLarge!.copyWith(
          //         color: ColorPalette.light,
          //         fontWeight: FontWeight.w500,
          //       ),
          //       expandedSuffixIcon: Icon(
          //         Icons.keyboard_arrow_up_rounded,
          //         color: ColorPalette.light,
          //         size: 30,
          //       ),
          //       // ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
