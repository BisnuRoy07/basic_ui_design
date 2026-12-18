import 'package:get/get.dart';
import 'package:start_app/src/models/user_model.dart';

class UserController extends GetxController {
  RxInt SelectedIndex = 0.obs;
  List<String> Tabs = ["followers", "following", "posts"];
  List<UserModel> followers = [
    UserModel(
      name: "Liam Noah",
      profession: "Software Engineer",
      imgUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRTi2jMc4Rwacdf6FH6wZdCnWnjyWvSuRI_1esfOuAOgVXoBjYkZwtlHjs&s=10",
    ),
    UserModel(
      name: "William James",

      profession: "Business Manager",
      imgUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT3sUmgTP_umdKfiTk_iAARMlc5YQmnqYDLgiRZYRz3VA&s=10",
    ),
    UserModel(
      name: "Lagan Benjamin",
      profession: "Architecture Designer",
      imgUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNXakjUlvUm76pKN_f0KZmWm6skyaqUEbGD2tLe3xFu_rNeE5NOhd3OPEh&s=10",
    ),
    UserModel(
      name: "Moason Elijah",
      profession: "Product Designer",
      imgUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5GYEJbtH2W0q7F84LGX-4DE8WeVTVR4WS_2k8XIfZ0A&s=10",
    ),
  ];
  final List<UserModel> following = [
    UserModel(
      name: "Oliver Smith",
      profession: "Flutter Developer",
      imgUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQoAOb3O5YODf9cNiGGwg_wdYdA9CFxEKPK6Lj5Bfz-WGKQ2OHPl_dgCQA&s=10",
    ),
    UserModel(
      name: "James Brown",
      profession: "UI Designer",
      imgUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8rG4pmmbBWXUHE6UDOtLGkP47SJMRsG9XgblSA9KPxY0RftdOfchBF9s&s=10",
    ),
  ];
  List<UserModel> posts = [
    UserModel(
      name: "Martin Luther",
      profession: "Recent posts",
      imgUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQixvfIA_R9p0MiNh9yxbyTuqNfwBfLvcqLTJYhhZCujweSN0GxnaeHfnaQ&s=10",
    ),
  ];
  void changeTab(int index) {
    SelectedIndex.value = index;
  }

  List<UserModel> get currentUsers {
    switch (SelectedIndex.value) {
      case 0:
        return followers;
      case 1:
        return following;
      case 2:
        return posts;
      default:
        return followers;
    }
  }
}
