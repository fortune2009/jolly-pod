import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:jolly_podcast/constants/app_colors.dart';
import 'package:provider/provider.dart';
import '../providers/audio_provider.dart';
import '../models/podcast.dart';
import '../models/episode.dart';
import '../constants/app_images.dart';

class PodcastPlayerScreen extends StatefulWidget {
  final Podcast podcast;
  final Episode? episode;

  const PodcastPlayerScreen({Key? key, required this.podcast, this.episode}) : super(key: key);

  @override
  _PodcastPlayerScreenState createState() => _PodcastPlayerScreenState();
}

class _PodcastPlayerScreenState extends State<PodcastPlayerScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final audioProvider = Provider.of<AudioProvider>(context, listen: false);
      final audioUrl = widget.episode?.audioUrl;
      if (audioUrl != null) {
        audioProvider.playPause(audioUrl);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
          children: [
      Container(
      decoration: BoxDecoration(
      image: DecorationImage(
          image: AssetImage(AppImages.loginBackground),
      fit: BoxFit.cover,
    ),
    ),
    ),
    Container(
    decoration: BoxDecoration(
    image: DecorationImage(
    image: AssetImage(AppImages.sprinkleOverlay),
    fit: BoxFit.cover,
    ),
    ),
    ),
    SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(child: _buildPlayerContent()),
              _buildActionButtons(),
            ],
          ),
        ),
    ]
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Image.asset(AppImages.dropPlay, width: 43, height: 43),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerContent() {
    return Padding(
      padding: EdgeInsets.all(18),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: widget.episode?.pictureUrl != null
                    ? Image.network(
                        widget.episode!.pictureUrl!,
                        fit: BoxFit.cover,
                  width: 221, height: 321,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[800],
                            child: Center(
                              child: Image.asset(AppImages.logo, width: 321, height: 221,),
                            ),
                          );
                        },
                      )
                    : Container(
                  width: 221, height: 321,
                        color: AppColors.whiteGray,
                        child: Center(
                          child: Image.asset(AppImages.logo, width: 100,),
                        ),
                      ),
              ),
            ),
          ),
         32.verticalSpace,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.episode?.title ?? widget.podcast.title ?? 'Unknown Title',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                  ),
                  // textAlign: TextAlign.left,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
               8.verticalSpace,
                Text(
                  widget.episode?.description ?? widget.podcast.description ?? 'No description available',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.left,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          8.verticalSpace,
          _buildProgressBar(),
          14.verticalSpace,
          _buildPlaybackControls(),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Consumer<AudioProvider>(
      builder: (context, audioProvider, child) {
        return Column(
          children: [
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: Colors.white,
                inactiveTrackColor: Colors.black.withOpacity(.3),
                thumbColor: Colors.white,
                overlayColor: Colors.white.withOpacity(0.2),
                trackHeight: 8,
                thumbShape: RoundSliderThumbShape(enabledThumbRadius: 4),
              ),
              child: Slider(
                value: audioProvider.position.inSeconds.toDouble(),
                max: audioProvider.duration.inSeconds.toDouble(),
                onChanged: (value) {
                  audioProvider.seek(Duration(seconds: value.toInt()));
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatDuration(audioProvider.position),
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  Text(
                    _formatDuration(audioProvider.duration),
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPlaybackControls() {
    return Consumer<AudioProvider>(
      builder: (context, audioProvider, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () => audioProvider.seekBackward(),
                icon: Image.asset(AppImages.backward, color: Colors.white, width: 32),
              ),
              IconButton(
                onPressed: () => audioProvider.seekBackward(),
                icon: Image.asset(AppImages.rotateLeft, color: Colors.white, width: 32),
              ),
              GestureDetector(
                onTap: () {
                  final audioUrl = widget.episode?.audioUrl;
                  if (audioUrl != null) {
                    audioProvider.playPause(audioUrl);
                  }
                },
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: Icon(
                    audioProvider.isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => audioProvider.seekForward(),
                icon: Image.asset(AppImages.rotateRight, color: Colors.white, width: 32),
              ),
              IconButton(
                onPressed: () => audioProvider.seekForward(),
                icon: Image.asset(AppImages.forward, color: Colors.white, width: 32),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () {},
                icon: Image.asset(AppImages.circlePlus, color: Colors.white, width: 18),
                label: Text('Add to queue', style: TextStyle(color: Colors.white, fontSize: 15)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),
              ),
              SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.favorite, color: Colors.white),
                label: Text('Save', style: TextStyle(color: Colors.white)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
              SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon:  Image.asset(AppImages.nodeShare, color: Colors.white, width: 18),
                label: Text('Share episode', style: TextStyle(color: Colors.white)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 9),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () {},
                icon: Image.asset(AppImages.add, color: Colors.white, width: 18),
                label: Text('Add to playlist', style: TextStyle(color: Colors.white)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 9),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
              SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: Text('Go to episode page', style: TextStyle(color: Colors.white)),
                label: Icon(Icons.arrow_forward_ios_outlined, color: Colors.white),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 9),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    String seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}
