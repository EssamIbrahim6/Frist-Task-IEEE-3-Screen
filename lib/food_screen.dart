import 'package:flutter/material.dart';



class FoodScreenApp extends StatelessWidget {
  const FoodScreenApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const FoodScreen(),
    );
  }
}








class FoodScreen extends StatelessWidget {
  const FoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(72.0),
        child: SafeArea(
          child: ListTile(
            title: Text(
              "Hello , Ahmed",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            trailing: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage("assets/images/image.png"),
            ),
            subtitle: Row(
              children: [
                Icon(Icons.location_on, size: 16, color: Colors.deepOrange),
                Text("Cairo, Egypt"),
              ],
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Text(
            "  Categories",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 10),
              children: [
                SizedBox(width: 16),
                FoodCategoriesBar(
                  emoji: "🍕",
                  title: "Pizza",
                  bgcolor: const Color.fromARGB(255, 243, 241, 141),
                ),
                FoodCategoriesBar(
                  emoji: "🍔",
                  title: "Burger",
                  bgcolor: const Color.fromARGB(255, 169, 234, 243),
                ),
                FoodCategoriesBar(
                  emoji: "🌭",
                  title: "Hot Dog",
                  bgcolor: const Color.fromARGB(255, 233, 168, 125),
                ),
                FoodCategoriesBar(
                  emoji: "🍣",
                  title: "Sushi",
                  bgcolor: const Color.fromARGB(255, 235, 156, 193),
                ),
                FoodCategoriesBar(
                  emoji: "🥙",
                  title: "Wrap",
                  bgcolor: const Color.fromARGB(255, 235, 145, 145),
                ),
                FoodCategoriesBar(
                  emoji: "🍜",
                  title: "Noodles",
                  bgcolor: const Color.fromARGB(255, 228, 225, 76),
                ),
                FoodCategoriesBar(
                  emoji: "🍤",
                  title: "Shrimp",
                  bgcolor: const Color.fromARGB(255, 139, 231, 243),
                ),
                FoodCategoriesBar(
                  emoji: "🍹",
                  title: "Drinks",
                  bgcolor: const Color.fromARGB(255, 233, 168, 125),
                ),
                FoodCategoriesBar(
                  emoji: "🍩",
                  title: "Donuts",
                  bgcolor: Color.fromARGB(255, 238, 147, 189),
                ),
                FoodCategoriesBar(
                  emoji: "🍦",
                  title: "Ice Cream",
                  bgcolor: const Color.fromARGB(255, 233, 231, 148),
                ),
                FoodCategoriesBar(
                  emoji: "🍰",
                  title: "Cake",
                  bgcolor: const Color.fromARGB(255, 224, 140, 140),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Text(
            "   Popular Deals 🔥",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.8,
            children: const [
              PopularDealCard(
                imageUrl: "assets/images/photo1.jpg",
                foodName: "Lunch Deal",
              ),
              PopularDealCard(
                imageUrl: "assets/images/photo2.jpg",
                foodName: "Family pack",
              ),
              PopularDealCard(
                imageUrl: "assets/images/photo5.jpg",
                foodName: "50% OFF",
              ),
              PopularDealCard(
                imageUrl: "assets/images/photo4.jpg",
                foodName: "Morning Breakfast",
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            " Nearby Restaurants",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          ListView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: const [
              NearbyRestaurantCard(
                imageUrl: "assets/images/photo3.jpg",
                restaurantName: "Happy Restaurant 1",
                cuisineType: "BBQ . Burger . Fast Food",
                evaluation: 4.5,
              ),
              Divider(color: Colors.grey),
              NearbyRestaurantCard(
                imageUrl: "assets/images/photo3.jpg",
                restaurantName: "Happy Restaurant 1",
                cuisineType: "BBQ . Burger . Fast Food",
                evaluation: 4.5,
              ),
              Divider(color: Colors.grey),
              NearbyRestaurantCard(
                imageUrl: "assets/images/photo3.jpg",
                restaurantName: "Happy Restaurant 1",
                cuisineType: "BBQ . Burger . Fast Food",
                evaluation: 4.5,
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            "Recent Orders",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 140,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 10),
              children: [
                Container(
                  margin: EdgeInsets.only(right: 12),
                  height: 120,
                  width: 220,
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: const Color.fromARGB(255, 252, 203, 230),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.refresh, size: 36, color: Colors.amber,),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Margherita",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "Pizza",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Delivered",
                              style: TextStyle(color: Colors.grey),
                            ),
                            Text(
                              "Yesterday",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 4),
                       Text("Re-order", style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),),
                    ],
                  ),
                ),
                
                 Container(
                  margin: EdgeInsets.only(right: 12),
                  height: 120,
                  width: 220,
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: const Color.fromARGB(255, 223, 238, 189),
                  ),
                  child: Row(
                    children: [
                     Icon(Icons.refresh, size: 36, color: Colors.amber,),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Chicken",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "shawarma",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Delivered",
                              style: TextStyle(color: Colors.grey),
                            ),
                            Text(
                              "Yesterday",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 4),
                    Text("Re-order", style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),),

                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FoodCategoriesBar extends StatelessWidget {
  final String emoji;
  final String title;
  final Color bgcolor;
  const FoodCategoriesBar({
    super.key,
    required this.emoji,
    required this.title,
    required this.bgcolor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          height: 50,
          width: 50,
          child: Center(
            child: Text(emoji, style: const TextStyle(fontSize: 20)),
          ),
          decoration: BoxDecoration(
            color: bgcolor,
            // borderRadius: BorderRadius.circular(20),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(
            color: const Color.fromARGB(255, 0, 0, 0),
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class PopularDealCard extends StatelessWidget {
  final String imageUrl;
  final String foodName;

  const PopularDealCard({
    super.key,
    required this.imageUrl,
    required this.foodName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        height: 180,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          image: DecorationImage(
            image: AssetImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(child: Image.asset(imageUrl, fit: BoxFit.cover)),
            Positioned(
              bottom: 8,
              left: 8,
              child: Text(
                foodName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(blurRadius: 4, color: Colors.black54)],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NearbyRestaurantCard extends StatelessWidget {
  final String imageUrl;
  final String restaurantName;
  final String cuisineType;
  final double evaluation;

  const NearbyRestaurantCard({
    super.key,
    required this.imageUrl,
    required this.restaurantName,
    required this.cuisineType,
    required this.evaluation,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(imageUrl, width: 100, height: 100, fit: BoxFit.cover),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  restaurantName,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  cuisineType,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '$evaluation',
                      style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 10, 10, 10)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
