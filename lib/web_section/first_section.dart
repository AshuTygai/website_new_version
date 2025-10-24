import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shimmer/shimmer.dart';
import 'package:website_new_version/web_section/show_bottom_sheet.dart';

class AssetImageLoader extends StatefulWidget {
  const AssetImageLoader({super.key});

  @override
  State<AssetImageLoader> createState() => _AssetImageLoaderState();
}

class _AssetImageLoaderState extends State<AssetImageLoader> {
  bool isLoaded = false;

  @override
  void initState() {
    super.initState();

    loadImage(); // Load default image; orientation will be handled in build
  }

  void loadImage() {
    final ImageStream stream = const AssetImage(
      "assests/images/mobile_image_wide.webp",
    ).resolve(const ImageConfiguration());
    stream.addListener(
      ImageStreamListener((ImageInfo image, bool synchronousCall) {
        setState(() {
          isLoaded = true;
        });
      }, onError: (dynamic exception, StackTrace? stackTrace) {}),
    );
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return isLoaded
        ? orientation == Orientation.landscape
            ? landscapeWidget(height)
            : portraitWidget()
        : orientation == Orientation.landscape
        ? landscapeShimmerEffect(width)
        : portraitShimmarWidget();
  }

  Widget landscapeWidget(double height) {
    return SizedBox(
      height: 650,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // LEFT SIDE: 75% - IMAGE
          Expanded(
            flex: 3,
            child: SizedBox(
              height: height,
              child: FittedBox(
                fit: BoxFit.contain,
                alignment: Alignment.center,
                child: Image.asset("assests/images/mobile_image_wide.webp"),
              ),
            ),
          ),

          // RIGHT SIDE: 25% - TEXT
          Expanded(
            flex: 1,
            child: Container(
              height: height,
              color: Colors.white,
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AutoSizeText(
                    "Learn Flutter",
                    maxFontSize: 35,
                    maxLines: 1,
                    minFontSize: 18,
                    stepGranularity: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Build beautiful native apps in record time",
                    style: TextStyle(fontSize: 25, color: Colors.black),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      // yah krna h yhe work hume okay h baat yhe done h kr dete h fir
                      showModalBottomSheet(
                        isScrollControlled: true,
                        context: context,
                        builder: (context) {
                          return Container(
                            height: MediaQuery.of(context).size.height * 0.87,
                            width: MediaQuery.of(context).size.width,

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: BottomSheetChild(index: 0),
                          );
                        },
                      );

                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(200, 45),
                    ),
                    child: const FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        "Join Now",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget portraitWidget() {
    return Column(
      children: [
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: FittedBox(
            fit: BoxFit.contain,
            alignment: Alignment.center,
            child: Image.asset("assests/images/phone_image.webp"),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: AutoSizeText(
                "Learn Flutter",
                maxFontSize: 35,
                maxLines: 1,
                minFontSize: 18,
                stepGranularity: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text(
                "Build beautiful native apps in record time",
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    isScrollControlled: true,
                    context: context,
                    builder: (context) {
                      return Container(
                        height: MediaQuery.of(context).size.height * 0.87,
                        width: MediaQuery.of(context).size.width,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: BottomSheetChild(index: 0),
                      );
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 45),
                ),
                child: const Text(
                  "Join Now",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ],
    );
  }

  // 1st well done

  Widget landscapeShimmerEffect(double height) {
    return SizedBox(
      height: 500,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          // LEFT SIDE: 75% - IMAGE
          Expanded(
            flex: 3,
            child: Center(
              child: Shimmer.fromColors(
                baseColor: Colors.grey,
                highlightColor: Colors.orange.shade100,
                child: SizedBox(child: Icon(FontAwesomeIcons.image, size: 200)),
              ),
            ),
          ),

          // RIGHT SIDE: 25% - TEXT
          Expanded(
            flex: 1,
            child: Container(
              height: height,
              color: Colors.white,
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AutoSizeText(
                    "Learn Flutter",
                    maxFontSize: 35,
                    maxLines: 1,
                    minFontSize: 18,
                    stepGranularity: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Build beautiful native apps in record time",
                    style: TextStyle(fontSize: 25, color: Colors.black),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      BottomSheetChild(index: 0);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(200, 45),
                    ),
                    child: const FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        "Join Now",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget portraitShimmarWidget() {
    return Column(
      children: [
        const SizedBox(height: 20),
        SizedBox(
          height: 400,
          child: Center(
            child: Shimmer.fromColors(
              baseColor: Colors.grey,
              highlightColor: Colors.orange.shade100,
              child: SizedBox(child: Icon(FontAwesomeIcons.image, size: 200)),
            ),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: AutoSizeText(
                "Learn Flutter",
                maxFontSize: 35,
                maxLines: 1,
                minFontSize: 18,
                stepGranularity: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text(
                "Build beautiful native apps in record time",
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(200, 45),
                ),
                child: const Text(
                  "Join Now",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ],
    );
  }
}

