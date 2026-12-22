import 'package:material_ui/material_ui.dart';

class AppColores {
  static const Color blue = Color(0xFF1877F2);
  static const Color gray = Color(0xFF898F9C);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF242527);
  static const Color error = Color.fromARGB(255, 220, 24, 24);
}

class AppBarIcons extends StatelessWidget {
  final IconData icon ;
  const AppBarIcons ({super.key,required this.icon});

  @override
  Widget build(BuildContext context) {
    
    return  Container(
      margin: const EdgeInsets.only(left: 6),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColores.white,
        
      ),

      child: Icon(icon, size: 25, color: AppColores.black),
    );
  }

}

class StoryCard extends StatelessWidget {
  final String storyImage;
  final String storyUser;

const StoryCard ({super.key,required this.storyImage,required this.storyUser});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(storyImage),
          fit: BoxFit.cover,

          ),

      ),
      child: Align(
        alignment: Alignment.topLeft,
        child: Container(
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.all(2),
          decoration: const BoxDecoration(
            color: AppColores.blue,
            shape: BoxShape.circle, 
          ),
          child: CircleAvatar(
            radius: 16,
            backgroundImage: AssetImage(storyUser),
          ),


        ),
        ),
    );
  }

}

class AddStoryCard extends StatelessWidget {
  const AddStoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: AppColores.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColores.gray),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: SizedBox(
                width: double.infinity,
                child: Image.asset(
                  'assets/images/user.jpg',
                  fit: BoxFit.cover,
                ),
              ),
           
            ),

            Expanded(
              flex : 1,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top : 12),
                    child: Text('Create a Story' ,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColores.black,

                    ),
                    
                    ),

                  ),
                  Positioned(
                    top: -16,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColores.blue,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColores.white, width : 2),

                      ),
                      child: const Icon(Icons.add, color : AppColores.white, size: 20,),

                    ),
                  )
                ],

              ),
            ),
  
          ],
        ),
        ),

    );
  }

}

class PostCard extends StatelessWidget{
  final String userImage;
  final String userName;
  final String? postText;
  final String? postImage;

  const PostCard({super.key,
   required this.userImage,
    required this.userName,
     this.postText,
     this.postImage,}) : assert (postText != null || postImage != null);

  @override
  Widget build(BuildContext context) {
    return Container(margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      color: AppColores.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColores.gray),

    ),
    child : Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(userImage),
            ),
            const SizedBox(width: 10,),
            Text(userName, style: const TextStyle(fontWeight: FontWeight.bold),)
          ],
        ),
        const SizedBox(height: 8,),
        if (postText != null) ...[
          Text(postText!),
          const SizedBox(height: 8),
        ],
        if (postImage != null)
          Image.asset(postImage!, width: double.infinity, fit: BoxFit.cover),
          SizedBox(height: 8,),
          const Row(
          children: [
            Icon(Icons.favorite_border, color: AppColores.gray),
            SizedBox(width: 16),
            Icon(Icons.mode_comment_outlined, color: AppColores.gray),
            SizedBox(width: 16),
            Icon(Icons.share_outlined, color: AppColores.gray),
            Spacer(),
            Icon(Icons.bookmark_border, color: AppColores.gray),
          ],
        ),


        ],

      
    ),
    );
  }

}





