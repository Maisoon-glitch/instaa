import 'package:flutter/material.dart';
import 'responsive.dart';

class FlowerHome extends StatefulWidget {
  @override
  _FlowerHomeState createState() => _FlowerHomeState();
}

class _FlowerHomeState extends State<FlowerHome> {
  int _selectedIndex = 4; // نبدأ من صفحة Home

  final List<Map<String, String>> posts = [
    {
      "username": "Hosnyah",
      "profilePic":
      "https://images.unsplash.com/photo-1563241527-3004b7be0ffd?w=150&h=150&fit=crop",
      "postImage":
      "https://images.unsplash.com/photo-1563241527-3004b7be0ffd?w=800&h=800&fit=crop",
      "likes": "256",
      "caption": "باقة ورد رائعة تزين صباحي 🌹"
    },
    {
      "username": "Maisoon",
      "profilePic":
      "https://images.unsplash.com/photo-1542587227-880264c9f4d9?w=150&h=150&fit=crop",
      "postImage":
      "https://images.unsplash.com/photo-1542587227-880264c9f4d9?w=800&h=800&fit=crop",
      "likes": "342",
      "caption": "الورود هي لغة الطبيعة الجميلة 🌸"
    },
    {
      "username": "Leena",
      "profilePic":
      "https://images.unsplash.com/photo-1581260572198-2c67ef42f0e5?w=150&h=150&fit=crop",
      "postImage":
      "https://images.unsplash.com/photo-1581260572198-2c67ef42f0e5?w=800&h=800&fit=crop",
      "likes": "178",
      "caption": "حديقتي مليئة بالورود والأمل 💐"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.3,
        title: Text(
          "Instagram",
          style: TextStyle(
            color: Colors.pink,
            fontSize: responsive.sp(13),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border, color: Colors.pink),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.send_outlined, color: Colors.pink),
            onPressed: () {},
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          Center(
              child: Text("صفحة الملف الشخصي", style: TextStyle(fontSize: 18))),
          Center(child: Text("صفحة الريلز", style: TextStyle(fontSize: 18))),
          Center(child: Text("صفحة الإضافة", style: TextStyle(fontSize: 18))),
          Center(child: Text("صفحة البحث", style: TextStyle(fontSize: 18))),
          buildHomePage(responsive),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.pink,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 14,
              backgroundImage: NetworkImage(
                  "https://images.unsplash.com/photo-1563241527-3004b7be0ffd?w=150&h=150&fit=crop"),
            ),
            label: "Profile",
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.video_library_outlined, size: 28),
              label: "Reels"),
          BottomNavigationBarItem(
              icon: Icon(Icons.add_box_outlined, size: 28), label: "Add"),
          BottomNavigationBarItem(
              icon: Icon(Icons.search, size: 28), label: "Search"),
          BottomNavigationBarItem(
              icon: Icon(Icons.home_filled, size: 28), label: "Home"),
        ],
      ),
    );
  }

  Widget buildHomePage(Responsive responsive) {
    return ListView(
      children: [
        Container(
          height: responsive.hp(15),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 10,
            itemBuilder: (context, index) {
              final storyImages = [
                "https://images.unsplash.com/photo-1563241527-3004b7be0ffd?w=150&h=150&fit=crop",
                "https://images.unsplash.com/photo-1498804103079-a6351b050096?w=150&h=150&fit=crop",
                "https://images.unsplash.com/photo-1519378058457-4c29a0a2efac?w=150&h=150&fit=crop",
                "https://images.unsplash.com/photo-1490750967868-88aa4486c946?w=150&h=150&fit=crop",
                "https://images.unsplash.com/photo-1457089328109-e5d9bd499191?w=150&h=150&fit=crop",
                "https://images.unsplash.com/photo-1518895949257-7621c3c786d7?w=150&h=150&fit=crop",
                "https://images.unsplash.com/photo-1520949043194-6c5a5cbb67c9?w=150&h=150&fit=crop",
              ];

              final usernames = [
                "rose_lover",
                "bouquet_queen",
                "white_flowers",
                "orange_bloom",
                "pink_petals",
                "purple_garden",
                "sunshine_flowers",
                "red_roses",
                "white_blossom",
                "mixed_bouquet"
              ];

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: responsive.wp(2)),
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.pink,
                          width: 2,
                        ),
                      ),
                      child: CircleAvatar(
                        radius: responsive.wp(8),
                        backgroundImage: NetworkImage(storyImages[index]),
                      ),
                    ),
                    SizedBox(height: responsive.hp(1)),
                    Text(usernames[index],
                        style: TextStyle(fontSize: responsive.sp(4))),
                  ],
                ),
              );
            },
          ),
        ),
        Divider(),
        for (var post in posts) buildPost(responsive, post),
      ],
    );
  }

  Widget buildPost(Responsive responsive, Map<String, String> post) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(post["profilePic"]!),
          ),
          title: Text(post["username"]!,
              style: TextStyle(fontWeight: FontWeight.bold)),
          trailing: Icon(Icons.more_vert),
        ),
        Image.network(
          post["postImage"]!,
          width: double.infinity,
          height: responsive.hp(40),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: responsive.hp(40),
              color: Colors.grey[200],
              child: Center(
                child: Icon(Icons.error, color: Colors.pink),
              ),
            );
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              height: responsive.hp(40),
              color: Colors.grey[200],
              child: Center(
                child: CircularProgressIndicator(color: Colors.pink),
              ),
            );
          },
        ),
        Row(
          children: [
            IconButton(
              icon: Icon(Icons.favorite_border, color: Colors.pink),
              onPressed: () {},
            ),
            IconButton(
              icon: Icon(Icons.comment_outlined, color: Colors.pink),
              onPressed: () {},
            ),
            IconButton(
              icon: Icon(Icons.send, color: Colors.pink),
              onPressed: () {},
            ),
            Spacer(),
            IconButton(
              icon: Icon(Icons.bookmark_border, color: Colors.pink),
              onPressed: () {},
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: responsive.wp(3)),
          child: Text("${post["likes"]!} إعجابات",
              style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: responsive.wp(3),
            vertical: responsive.hp(1),
          ),
          child: RichText(
            text: TextSpan(
              style: TextStyle(color: Colors.black),
              children: [
                TextSpan(
                  text: "${post["username"]!} ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(
                  text: post["caption"]!,
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: responsive.wp(3)),
          child: Text(
            "عرض كل التعليقات (25)",
            style: TextStyle(color: Colors.grey),
          ),
        ),
        SizedBox(height: responsive.hp(2)),
      ],
    );
  }
}
