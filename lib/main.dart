import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}



class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pink,
          primary: Colors.pink,
        ),
      ),
      home: FlowerHome(),
    );
  }
}

class FlowerHome extends StatefulWidget {
  @override
  _FlowerHomeState createState() => _FlowerHomeState();
}

class _FlowerHomeState extends State<FlowerHome> {
  int _selectedIndex = 0;

  final List<Map<String, String>> posts = [
    {
      "username": "Hosnyah",
      "profilePic": "https://images.unsplash.com/photo-1579546929662-711aa81148cf?w=150&h=150&fit=crop",
      "postImage":  "https://images.unsplash.com/photo-1563241527-3004b7be0ffd?w=150&h=150&fit=crop",
      "likes": "389",
      "caption": "باقة ورد زرقاء نادرة وجميلة 💙🌷"
    },
    {
      "username": "Maisoon",
      "profilePic": "https://images.unsplash.com/photo-1519378058457-4c29a0a2efac?w=150&h=150&fit=crop",
      "postImage": "https://images.unsplash.com/photo-1519378058457-4c29a0a2efac?w=800&h=800&fit=crop",
      "likes": "428",
      "caption": "باقة ورد بنفسجية ساحرة الجمال 💜🌸"
    },
    {
      "username": "Leena",
      "profilePic": "https://images.unsplash.com/photo-1490750967868-88aa4486c946?w=150&h=150&fit=crop",
      "postImage": "https://images.unsplash.com/photo-1490750967868-88aa4486c946?w=800&h=800&fit=crop",
      "likes": "289",
      "caption": "باقة ورد صفراء تشرق كالشمس 💛🌻"
    },
    {
      "username": "Joory",
      "profilePic": "https://images.unsplash.com/photo-1457089328109-e5d9bd499191?w=150&h=150&fit=crop",
      "postImage": "https://images.unsplash.com/photo-1457089328109-e5d9bd499191?w=800&h=800&fit=crop",
      "likes": "467",
      "caption": "باقة ورد وردية ناعمة كالحلم 💖🌷"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.3,
        leadingWidth: 100,
        leading: Row(
          children: [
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
        title: Align(
          alignment: Alignment.centerRight,
          child: Text(
            "Instagram",
            style: TextStyle(
              color: Colors.pink,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: ListView(
        children: [
          Container(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 7,
              itemBuilder: (context, index) {
                final storyImages = [
                  "https://images.unsplash.com/photo-1563241527-3004b7be0ffd?w=150&h=150&fit=crop",
                  "https://images.unsplash.com/photo-1519378058457-4c29a0a2efac?w=150&h=150&fit=crop",
                  "https://images.unsplash.com/photo-1490750967868-88aa4486c946?w=150&h=150&fit=crop",
                  "https://images.unsplash.com/photo-1457089328109-e5d9bd499191?w=150&h=150&fit=crop",
                ];

                final usernames = [
                  "Hosnyah",
                  "Maisoon",
                  "Leena",
                  "Joory",
                  "Mansoor",
                  "Joory",
                  "Jalal",
                ];

                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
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
                          radius: 32,
                          backgroundImage: NetworkImage(storyImages[index % storyImages.length]),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(usernames[index], style: TextStyle(fontSize: 12)),
                    ],
                  ),
                );
              },
            ),
          ),
          Divider(),
          for (var post in posts) buildPost(post),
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
            icon: Icon(Icons.home_filled, size: 28),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search, size: 28),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined, size: 28),
            label: "Add",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library_outlined, size: 28),
            label: "Reels",
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 14,
              backgroundImage: NetworkImage(
                  "https://images.unsplash.com/photo-1563241527-3004b7be0ffd?w=150&h=150&fit=crop"),
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  Widget buildPost(Map<String, String> post) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(post["profilePic"]!),
          ),
          title: Text(post["username"]!, style: TextStyle(fontWeight: FontWeight.bold)),
          trailing: Icon(Icons.more_vert),
        ),
        Image.network(
          post["postImage"]!,
          width: double.infinity,
          height: 300,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 300,
              color: Colors.grey[200],
              child: Center(
                child: Icon(Icons.error, color: Colors.pink),
              ),
            );
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              height: 300,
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
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text("${post["likes"]!} إعجابات", style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
        SizedBox(height: 12),
      ],
    );
  }
}

