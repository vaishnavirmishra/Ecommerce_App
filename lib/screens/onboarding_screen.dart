import 'package:copy_ecommerce/login/loginScreen.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [

          /// PageView
          PageView(
            controller: controller,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            children: [
              buildPage("assets/images/1-light.jpg", "Welcome", "Best shopping experience"),
              buildPage("assets/images/2.jpg", "Shop Easily", "Find your products quickly"),
              buildPage("assets/images/3-light.jpg", "Fast Delivery", "Get items at your door"),
            ],
          ),

          /// Skip Button
          Positioned(
            top: 40,
            right: 20,
            child: TextButton(
              onPressed: () {
                controller.jumpToPage(2);
              },
              child: const Text("Skip"),
            ),
          ),

          /// Dots Indicator
          Positioned(
            bottom: 50,
            left: 20,
            child: Row(
              children: List.generate(3, (index) {
                bool isActive = currentPage == index;

                return Container(
                  margin: const EdgeInsets.only(right: 5),
                  width: isActive ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: isActive ? Colors.black : Colors.grey,
                    borderRadius: BorderRadius.circular(5),
                  ),
                );
              }),
            ),
          ),

          /// Next Button
          Positioned(
            bottom: 40,
            right: 20,
            child: ElevatedButton(
              onPressed: () {
                if (currentPage == 2) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Loginscreen(), // ✅ correct
                    ),
                  );
                } else {
                  controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.ease,
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(15),
              ),
              child: const Icon(Icons.arrow_forward),
            ),
          ),

        ],
      ),
    );
  }

  /// Page Widget
  Widget buildPage(String image, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          /// ✅ FIXED IMAGE
          Image.asset(
            image,
            height: 250,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 20),

          Text(
            title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Text(
            subtitle,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}