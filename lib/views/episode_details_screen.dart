import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:jolly_podcast/views/podcast_player_screen.dart';
import '../constants/app_images.dart';
import '../models/episode.dart';
import '../models/podcast.dart';
import '../widgets/header.dart';

class EpisodeDetailsScreen extends StatefulWidget {
  final Episode episode;
  final Podcast podcast;

  const EpisodeDetailsScreen({
    super.key,
    required this.episode,
    required this.podcast,
  });

  @override
  State<EpisodeDetailsScreen> createState() => _EpisodeDetailsScreenState();
}

class _EpisodeDetailsScreenState extends State<EpisodeDetailsScreen> {
  bool _isExpanded = false;
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return '';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('d MMMM, yy').format(date);
    } catch (e) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1A1A),
      body: SafeArea(
        child: Column(
          children: [
            buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildPodcastTitle(),
                    _buildCoverImage(),
                    _buildActionButtons(),
                    _buildEpisodeDetails(),
                    _buildComments(),
                    Divider(
                      endIndent: 12,
                      indent: 12,
                      thickness: 0.4,
                    ),
                    _buildSeeOtherEpisodes(),
                  ],
                ),
              ),
            ),
            // _buildBottomNav(),
          ],
        ),
      ),
    );
  }

  Widget _buildPodcastTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          24.verticalSpace,
          GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Image.asset(AppImages.back, width: 94, height: 32)),
          const SizedBox(height: 16),
          Text(
            widget.podcast.title ?? 'Podcast',
            style: TextStyle(
                color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }

  Widget _buildCoverImage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          widget.episode.coverPictureUrl ?? widget.episode.pictureUrl ?? '',
          height: 321,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            height: 321,
            color: Colors.grey[800],
            child: Icon(Icons.image, size: 80, color: Colors.grey[600]),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PodcastPlayerScreen(
                        podcast: widget.podcast,
                        episode: widget.episode,
                      ),
                    ),
                  );
                },
                icon: Image.asset(AppImages.playIt,
                    color: Colors.white, width: 18),
                label: Text('Play',
                    style: TextStyle(color: Colors.white, fontSize: 15)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),
              ),
              12.horizontalSpace,
              OutlinedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.favorite, color: Colors.white),
                label: Text('Save', style: TextStyle(color: Colors.white)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
              12.horizontalSpace,
              OutlinedButton.icon(
                onPressed: () {},
                icon: Image.asset(AppImages.circlePlus,
                    color: Colors.white, width: 18),
                label: Text('Add to queue',
                    style: TextStyle(color: Colors.white, fontSize: 15)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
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
                icon: Image.asset(AppImages.nodeShare,
                    color: Colors.white, width: 18),
                label: Text('Share episode',
                    style: TextStyle(color: Colors.white)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
              SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon:
                    Image.asset(AppImages.add, color: Colors.white, width: 18),
                label: Text('Add to playlist',
                    style: TextStyle(color: Colors.white)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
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

  Widget _buildEpisodeDetails() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(
            endIndent: 1,
            indent: 1,
            thickness: 0.4,
          ),
          12.verticalSpace,
          Text(
            'EPISODE DETAILS',
            style: TextStyle(
                color: Colors.grey[500],
                fontSize: 14,
                fontWeight: FontWeight.bold),
          ),
          12.verticalSpace,
          Text(
            '${_formatDate(widget.episode.publishedAt)} - ${widget.episode.formattedDuration}',
            style: TextStyle(color: Colors.grey[400], fontSize: 14),
          ),
          const SizedBox(height: 8),
          Text(
            widget.episode.title ?? 'Episode Title',
            style: TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          RichText(
            text: TextSpan(
              text: widget.podcast.description ?? 'No description available',
              style: TextStyle(
                color: Colors.grey[300],
                fontSize: 14,
                height: 1.5,
              ),
            ),
            maxLines: _isExpanded ? null : 3,
            overflow:
            _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Text(
              _isExpanded ? 'Show less' : 'Show more',
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComments() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(
            endIndent: 1,
            indent: 1,
            thickness: 0.4,
          ),
          14.verticalSpace,
          Text(
            'Comments',
            style: TextStyle(
                color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            '0 comment. Be the first person to post a comment.',
            style: TextStyle(color: Colors.grey[400], fontSize: 14),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _commentController,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Type your comment...',
              hintStyle: TextStyle(color: Colors.grey[600]),
              filled: true,
              fillColor: Colors.grey[900],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide(color: Colors.grey[700]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide(color: Colors.grey[700]!),
              ),
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeeOtherEpisodes() {
    return Center(
      child: TextButton(
        onPressed: () {},
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'See other episodes',
              style: TextStyle(color: Color(0xFF4CAF50), fontSize: 16),
            ),
            Icon(Icons.chevron_right, color: Color(0xFF4CAF50)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF1A1A1A),
        border: Border(top: BorderSide(color: Colors.grey[800]!)),
      ),
      padding: EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.explore, 'Discover'),
          _buildNavItem(Icons.grid_view, 'Categories'),
          _buildNavItem(Icons.library_music, 'Your Library'),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.grey[400], size: 24),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.grey[400], fontSize: 12)),
      ],
    );
  }
}
