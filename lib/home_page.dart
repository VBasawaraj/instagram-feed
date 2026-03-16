import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int _selectedIndex = 0;
  bool isLoading = true;

  List<List<String>> feedPosts = [];
  List<bool> liked = [];
  List<bool> saved = [];

  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    /// simulate loading
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        feedPosts = List.from(posts);
        liked = List.generate(feedPosts.length, (_) => false);
        saved = List.generate(feedPosts.length, (_) => false);
        isLoading = false;
      });
    });

    /// infinite scroll listener
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        loadMorePosts();
      }
    });
  }

  void loadMorePosts() {

  List<List<String>> newPosts = List.generate(4, (index) {

    return [
      "https://picsum.photos/500/500?random=${DateTime.now().millisecondsSinceEpoch + index}",
      "https://picsum.photos/500/500?random=${DateTime.now().millisecondsSinceEpoch + index + 10}"
    ];

  });

  setState(() {

    feedPosts.addAll(newPosts);

    liked.addAll(List.generate(newPosts.length, (_) => false));
    saved.addAll(List.generate(newPosts.length, (_) => false));

  });

}

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Instagram",
        style: TextStyle(
        fontFamily: "Billabong",
        fontSize: 40,
        color: Colors.black,
         ),
     ),
        actions: const [
          Icon(Icons.favorite_border, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.chat_bubble_outline, color: Colors.black),
          SizedBox(width: 10)
        ],
      ),

      body: ListView(
        controller: scrollController,
        children: [

          /// STORIES
          SizedBox(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: story.length,
              itemBuilder: (context, index) {

                return Padding(
                  padding: const EdgeInsets.all(8),

                  child: Column(
                    children: [

                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              Colors.purple,
                              Colors.red,
                              Colors.orange,
                              Colors.yellow
                            ],
                          ),
                        ),

                        child: CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(story[index].dp),
                          ),
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        story[index].name,
                        style: const TextStyle(fontSize: 11),
                      )

                    ],
                  ),
                );
              },
            ),
          ),

          const Divider(),

          isLoading ? shimmerFeed() : postFeed()

        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        items: const [

          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.video_collection_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: ''),

        ],
      ),
    );
  }

  /// SHIMMER
  Widget shimmerFeed() {

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      itemBuilder: (context, index) {

        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,

          child: Column(
            children: [

              Container(
                width: double.infinity,
                height: 400,
                color: Colors.white,
              ),

              const SizedBox(height: 20),

            ],
          ),
        );
      },
    );
  }

  /// POSTS
  Widget postFeed() {

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: feedPosts.length,

      itemBuilder: (context, index) {

        int pageIndex = 0;
        PageController controller = PageController();

        return StatefulBuilder(
          builder: (context, setState) {

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                /// HEADER
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),

                  child: Row(
                    children: [

                      CircleAvatar(
                        radius: 18,
                        backgroundImage: NetworkImage(story[index % story.length].dp),
                      ),

                      const SizedBox(width: 10),

                      Text(
                        story[index % story.length].name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),

                      const Spacer(),

                      const Icon(Icons.more_vert)

                    ],
                  ),
                ),

                /// CAROUSEL
                SizedBox(
                  height: 450,

                  child: PageView.builder(
                    controller: controller,
                    itemCount: feedPosts[index].length,

                    onPageChanged: (i) {
                      setState(() {
                        pageIndex = i;
                      });
                    },

                    itemBuilder: (context, imgIndex) {

                      return InteractiveViewer(
                        minScale: 1,
                        maxScale: 4,

                        child: Image.network(
                          feedPosts[index][imgIndex],
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      );
                    },
                  ),
                ),

                /// DOTS
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: List.generate(
                    feedPosts[index].length,

                    (dotIndex) {

                      return Container(
                        margin: const EdgeInsets.all(4),
                        width: pageIndex == dotIndex ? 8 : 6,
                        height: pageIndex == dotIndex ? 8 : 6,

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: pageIndex == dotIndex
                              ? Colors.blue
                              : Colors.grey,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 10),

                /// ACTIONS
                Row(
                  children: [

                    const SizedBox(width: 10),

                    IconButton(
                      icon: Icon(
                        liked[index]
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: liked[index] ? Colors.red : Colors.black,
                      ),

                      onPressed: () {
                        setState(() {
                          liked[index] = !liked[index];
                        });
                      },
                    ),

                    const Icon(Icons.chat_bubble_outline),

                    const SizedBox(width: 15),

                    const Icon(Icons.send),

                    const Spacer(),

                    IconButton(
                      icon: Icon(
                        saved[index]
                            ? Icons.bookmark
                            : Icons.bookmark_border,
                      ),

                      onPressed: () {
                        setState(() {
                          saved[index] = !saved[index];
                        });
                      },
                    ),

                  ],
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),

                  child: RichText(
                    text: TextSpan(
                      text: story[index % story.length].name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),

                      children: [

                        TextSpan(
                          text: " ${story[index % story.length].caption}",
                          style: const TextStyle(
                            fontWeight: FontWeight.normal,
                          ),
                        ),

                      ],
                    ),
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Text(
                    "3 hours ago",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),

                const SizedBox(height: 20),

              ],
            );
          },
        );
      },
    );
  }
}