import 'package:facebook_code/basic_them.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
   return DefaultTabController(
    length: 6,
     child: Scaffold(
      backgroundColor: AppColores.white,
      appBar: AppBar(
        backgroundColor: AppColores.white,
        title: Text('Facebook', style: TextStyle(
          color: AppColores.blue,
          fontSize: 28,
          fontWeight: FontWeight.bold
        ),),
          actions: [
            AppBarIcons(icon: Icons.add_circle),
            AppBarIcons(icon: Icons.search),
            AppBarIcons(icon: Icons.messenger_outline_rounded),
          ],
          bottom: const TabBar(
            indicatorColor: AppColores.blue,
            labelColor: AppColores.blue,
            unselectedLabelColor: AppColores.gray,
            tabs: [
              Tab(icon: Icon(Icons.home)),
              Tab(icon: Icon(Icons.ondemand_video)),
              Tab(icon: Icon(Icons.storefront)),
              Tab(icon: Icon(Icons.account_circle_outlined)),
              Tab(icon: Icon(Icons.notifications_none)),
              Tab( icon: CircleAvatar(radius: 14,
              backgroundImage: AssetImage('assets/images/user.jpg'),
              ), 
              ),
            ],
          ),
      ),
    
    body: 
        ListView(
      children: [
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage('assets/images/user.jpg'),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "What's in Your Mind?",
                    hintStyle: TextStyle(color: AppColores.gray, fontSize: 16),
                    border: InputBorder.none,
                   ),
                ),
              ),
              Icon(Icons.photo_library, color: Colors.green.shade600),
           ],
                ),
        ),
      const SizedBox(height: 12),
      SizedBox(
        height: 220,
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: [
            AddStoryCard(),
            StoryCard(storyImage: 'assets/images/story1.jpg',
             storyUser: 'assets/images/user1.jpg'),
              StoryCard(storyImage: 'assets/images/story2.png',
             storyUser: 'assets/images/user2.jpg'),
              StoryCard(storyImage: 'assets/images/story3.jpg',
             storyUser: 'assets/images/user3.png'),

          ],
        ),
      ),
      const SizedBox(height: 12,),
      PostCard(userImage: 'assets/images/user1.jpg', userName: 'Ahmed',postText: 'Photographed by me ...',postImage : 'assets/images/Post1.jpg'),
      PostCard(userImage: 'assets/images/user2.jpg', userName: 'Ali', postText: 'Pain and suffering are always inevitable for a large intelligence and a deep heart'
       '— Fyodor Dostoevsky Crime and Punishment (1866)',),
      PostCard(userImage: 'assets/images/user3.png', userName: 'Amira', postImage: 'assets/images/post3.jpg',)
      ],
    ),

    
      

     ),
   );

  }
}
