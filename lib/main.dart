import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

void main() => runApp(OneTVApp());

class OneTVApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ONE TV',
      theme: ThemeData.dark().copyWith(
        primaryColor: Color(0xFFFF6A00),
        scaffoldBackgroundColor: Color(0xFF0A0A0A),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF1A1A2E),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final Map<String, List<Map<String, String>>> channelGroups = {
    'رياضة': [
      {'name': 'beIN SPORTS 1', 'url': 'https://رابط_beIN_1_الحقيقي.m3u8'},
      {'name': 'beIN SPORTS 2', 'url': 'https://رابط_beIN_2_الحقيقي.m3u8'},
      {'name': 'TRT Spor', 'url': 'https://live.trt.com.tr/hls/trtspor.m3u8'},
    ],
    'أفلام': [
      {'name': 'MBC 2', 'url': 'https://live.mbc.net/hls/mbc2.m3u8'},
      {'name': 'MBC 4', 'url': 'https://live.mbc.net/hls/mbc4.m3u8'},
    ],
    'أخبار': [
      {'name': 'الجزيرة', 'url': 'https://live.aljazeera.com/hls/aje.m3u8'},
      {'name': 'العربية', 'url': 'https://live.alarabiya.net/hls/alarabiya.m3u8'},
    ],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: channelGroups.keys.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ONE TV ⚡'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: channelGroups.keys.map((key) => Tab(text: key)).toList(),
          labelColor: Color(0xFFFF6A00),
          unselectedLabelColor: Colors.grey,
          indicatorColor: Color(0xFFFF6A00),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: channelGroups.values.map((channels) {
          return ChannelList(channels: channels);
        }).toList(),
      ),
    );
  }
}

class ChannelList extends StatelessWidget {
  final List<Map<String, String>> channels;
  const ChannelList({Key? key, required this.channels}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: channels.length,
      itemBuilder: (context, index) {
        return ChannelCard(channel: channels[index]);
      },
    );
  }
}

class ChannelCard extends StatelessWidget {
  final Map<String, String> channel;
  const ChannelCard({Key? key, required this.channel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF1A1A2E),
      margin: EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(Icons.tv, color: Color(0xFFFF6A00)),
        title: Text(channel['name']!, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        trailing: Icon(Icons.play_circle_fill, color: Color(0xFFFF6A00)),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PlayerScreen(
                url: channel['url']!,
                name: channel['name']!,
              ),
            ),
          );
        },
      ),
    );
  }
}

class PlayerScreen extends StatefulWidget {
  final String url;
  final String name;
  const PlayerScreen({Key? key, required this.url, required this.name}) : super(key: key);

  @override
  _PlayerScreenState createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late VideoPlayerController _controller;
  late ChewieController _chewieController;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.url);
    _chewieController = ChewieController(
      videoPlayerController: _controller,
      autoPlay: true,
      looping: false,
      allowFullScreen: true,
      allowMuting: true,
      deviceOrientationsOnFullScreen: [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight],
      showControlsOnInitialize: true,
      materialProgressColors: ChewieProgressColors(
        playedColor: Color(0xFFFF6A00),
        handleColor: Color(0xFFFF6A00),
        backgroundColor: Colors.grey,
        bufferedColor: Colors.lightGreen,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _chewieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        backgroundColor: Colors.black,
      ),
      body: Container(
        color: Colors.black,
        child: Center(
          child: Chewie(
            controller: _chewieController,
          ),
        ),
      ),
    );
  }
}
