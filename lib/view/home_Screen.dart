import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:global_village/Models/newsChannelsHeadlines.dart';
import 'package:global_village/View_Model/news_view_model.dart';
import 'package:global_village/view/categories.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:global_village/Models/categoriesModel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

enum MenuList { bbc, aryNews, alJazeera }

class _HomeScreenState extends State<HomeScreen> {
  MenuList? selectedMenu;
  NewsViewModel newsViewModel = NewsViewModel();
  String name = "bbc-news";
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width * 1;
    final height = MediaQuery.sizeOf(context).height * 1;

    return Scaffold(
      appBar: AppBar(
        actions: [
          PopupMenuButton<MenuList>(
            onSelected: (MenuList item) {
              setState(() {
                selectedMenu = item;
                if (MenuList.bbc.name == item.name) {
                  name = "bbc-news";
                }
                if (MenuList.aryNews.name == item.name) {
                  name = "ary-news";
                }
                if (MenuList.alJazeera.name == item.name) {
                  name = "al-jazeera-english";
                }
              });
            },
            initialValue: selectedMenu,
            itemBuilder: (BuildContext context) => <PopupMenuEntry<MenuList>>[
              PopupMenuItem<MenuList>(
                value: MenuList.bbc,
                child: Text('BBC News'),
              ),
              PopupMenuItem<MenuList>(
                value: MenuList.aryNews,
                child: Text('Ary News'),
              ),
              PopupMenuItem<MenuList>(
                value: MenuList.alJazeera,
                child: Text('Al Jazeera'),
              ),
            ],
          ),
        ],
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CategoriesScreen()),
            );
          },
          icon: Image.asset('images/category_icon.png', height: 20, width: 20),
        ),
        title: Text.rich(
          TextSpan(
            text: 'Global',
            style: GoogleFonts.anton(fontSize: 30, color: Colors.black),
            children: [
              TextSpan(
                text: ' News',
                style: GoogleFonts.poppins(
                  fontSize: 30,
                  color: Colors.blue,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),

        centerTitle: true,
      ),

      body: ListView(
        children: [
          SizedBox(
            height: height * 0.55,
            width: width,
            child: FutureBuilder<ChannelsHeadlinesModel>(
              future: newsViewModel.fetchNewsApi(name),
              builder: (BuildContext context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: SpinKitCircle(size: 50, color: Colors.blue),
                  );
                } else {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: snapshot.data!.articles!.length,
                    itemBuilder: (context, index) {
                      return SizedBox(
                        width: width * 0.6,
                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            SizedBox(
                              height: height * 0.6,
                              width: width * 0.55,
                              child: ClipRRect(
                                borderRadius: BorderRadiusGeometry.circular(10),
                                child: CachedNetworkImage(
                                  imageUrl: snapshot
                                      .data!
                                      .articles![index]
                                      .urlToImage
                                      .toString(),
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) =>
                                      Container(child: spinkit2),
                                  errorWidget: (context, url, error) =>
                                      Icon(Icons.error_sharp),
                                ),
                              ),
                            ),

                            Positioned(
                              bottom:
                                  20, // Distance from the bottom of the stack
                              child: Container(
                                height: height * 0.2,
                                width: width * 0.5,
                                // Slightly smaller than the image width
                                child: Card(
                                  elevation: 5,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      snapshot.data!.articles![index].title
                                          .toString(),
                                      maxLines: 4,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.poppins(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(0),
            child: SizedBox(
              height: height * 0.45,
              width: double.infinity,
              child: FutureBuilder<Categoriesmodel>(
                future: newsViewModel.fetchcategoriesApi('General'),
                builder: (BuildContext context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: SpinKitCircle(size: 50, color: Colors.blue),
                    );
                  } else {
                    return Padding(
                      padding: EdgeInsets.zero,
                      child: ListView.builder(
                        scrollDirection: Axis.vertical,
                        itemCount: snapshot.data!.articles!.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            child: SizedBox(
                              width: double.infinity,
                              height: height * 0.2,

                              child: Stack(
                                alignment: Alignment.bottomCenter,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      10,
                                    ),
                                    child: CachedNetworkImage(
                                      imageUrl: snapshot
                                          .data!
                                          .articles![index]
                                          .urlToImage
                                          .toString(),
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      placeholder: (context, url) =>
                                          Container(child: spinkit2),
                                      errorWidget: (context, url, error) =>
                                          Icon(Icons.error_sharp),
                                    ),
                                  ),

                                  Positioned(
                                    bottom:
                                        5, // Distance from the bottom of the stack
                                    child: Container(
                                      height: height * 0.1,
                                      width: width * 0.8,
                                      // Slightly smaller than the image width
                                      child: Card(
                                        elevation: 5,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                            12,
                                            20,
                                            12,
                                            5,
                                          ),
                                          child: Text(
                                            snapshot
                                                .data!
                                                .articles![index]
                                                .title
                                                .toString(),
                                            maxLines: 4,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

const spinkit2 = SpinKitFadingCircle(size: 25, color: Colors.amber);
