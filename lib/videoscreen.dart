import 'package:flutter/material.dart';
import 'package:watch__it/ids.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideosScreen extends StatefulWidget {
  const VideosScreen({super.key});

  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        actions: const [
          Icon(Icons.search,
          color: Colors.red,
          ),
          Padding(
            padding: EdgeInsets.only(right:10,left: 10),
            child: Icon(Icons.notifications,
            color: Colors.red,
            ),
          )
        ],
        leading: const Icon(Icons.play_arrow_rounded,
        color: Colors.red,
        size: 30,
        ),
        title: const Text("أحمد الأشقم",
        style: TextStyle(
          color: Colors.red,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: ids.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                YoutubePlayer(
                  controller: YoutubePlayerController(
                    initialVideoId: ids[index]['id'],
                    flags: const YoutubePlayerFlags(
                      autoPlay: false,
                      mute: false,
                    ),
                    )
                  ),
                  Text(ids[index]['title'],
                  style: const TextStyle(
                    color: Colors.redAccent,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  )
                  )
              ],
            ),
          );
        },
      ),
    );
  }
}