import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:start_app/src/controllers/user_controller.dart';
import 'package:start_app/src/models/user_model.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});
  final UserController controller = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            children: [
              _profileHeader(),
              _statistics(),
              Expanded(
                child: Obx(() {
                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    itemCount: controller.currentUsers.length,
                    itemBuilder: (context, index) {
                      final user = controller.currentUsers[index];
                      return _userItem(user);
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileHeader() {
    return SizedBox(
      height: 290,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.vertical(
              top: Radius.circular(25),
            ),
            child: Image.network(
              "https://i.pinimg.com/736x/23/17/27/2317278189bb08b57402bfe34d3096d5.jpg",
              height: 230,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(height: 230, color: Colors.blueGrey.shade100);
              },
            ),
          ),
          Container(
            height: 230,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 0.15),
                  Colors.white.withValues(alpha: 0.85),
                ],
              ),
            ),
          ),
          Positioned(
            top: 20,
            left: 15,
            right: 15,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.arrow_back_ios_new, size: 18),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.more_vert, size: 22),
                ),
              ],
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 0,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundImage: NetworkImage(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6N-xAjru4Xo1MuaarF7BuAA9lKRDCb2C6RrqAsakAFW_WZb90qjpMgz8&s=10",
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Martin Luther",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "UI/UX Professional",
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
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

  Widget _statistics() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      child: Row(
        children: [
          _statItem("5290", "followers", 0),
          _statItem("1260", "following", 1),
          _statItem("2900", "posts", 2),
        ],
      ),
    );
  }

  Widget _statItem(String count, String title, int index) {
    return Expanded(
      child: Obx(() {
        bool isSelected = controller.SelectedIndex == index;
        return GestureDetector(
          onTap: () {
            controller.changeTab(index);
          },
          child: Column(
            children: [
              Text(
                count,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              Text(title, style: TextStyle(fontSize: 10, color: Colors.grey)),
              SizedBox(height: 15),
              Container(
                height: 3,
                width: double.infinity,
                color: isSelected ? Color(0xff55a6c5) : Colors.transparent,
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _userItem(UserModel user) {
    return Padding(
      padding: EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          CircleAvatar(radius: 23, backgroundImage: NetworkImage(user.imgUrl)),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Text(
                  user.profession,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
