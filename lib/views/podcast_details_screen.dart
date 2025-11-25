import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../providers/auth_provider.dart';
import '../providers/episode_provider.dart';
import '../models/podcast.dart';
import '../models/episode.dart';
import '../constants/app_images.dart';
import 'podcast_player_screen.dart';
import 'profile_screen.dart';

class PodcastDetailsScreen extends StatefulWidget {
  final Podcast podcast;

  const PodcastDetailsScreen({Key? key, required this.podcast}) : super(key: key);

  @override
  _PodcastDetailsScreenState createState() => _PodcastDetailsScreenState();
}

class _PodcastDetailsScreenState extends State<PodcastDetailsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = Provider.of<AuthProvider>(context, listen: false);
      final episode = Provider.of<EpisodeProvider>(context, listen: false);
      if (widget.podcast.id != null) {
        episode.fetchEpisodes(auth.user!.token, widget.podcast.id!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0E1A),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildPodcastInfo(),
              _buildActionButtons(),
              _buildAboutSection(),
              _buildSortFilter(),
              _buildEpisodesList(),
              _buildSeeRelatedPodcasts(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Image.asset(AppImages.logo, height: 40),
          Spacer(),
          CircleAvatar(
            backgroundColor: Colors.grey[800],
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()),
                );
              },
              icon: ClipOval(
                child: Image.asset(
                  AppImages.profilePlaceholder,
                  width: 24,
                  height: 24,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SizedBox(width: 8),
          Icon(Icons.notifications, color: Colors.white),
          SizedBox(width: 8),
          Icon(Icons.search, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildPodcastInfo() {
    return Consumer<EpisodeProvider>(
      builder: (context, episodeProvider, child) {
        if (episodeProvider.isLoading && episodeProvider.episodes.isEmpty) {
          return _buildPodcastInfoShimmer();
        }
        
        return Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  Text('Go back', style: TextStyle(color: Colors.white)),
                ],
              ),
              SizedBox(height: 16),
              Text(
                widget.podcast.title ?? 'Unknown Podcast',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[700],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Entertainment',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[700],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      widget.podcast.categoryName ?? 'Art & Culture',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[800],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: (widget.podcast.coverPictureUrl?.isNotEmpty == true)
                      ? Image.network(
                          widget.podcast.coverPictureUrl!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return _buildImageShimmer();
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return _buildImagePlaceholder();
                          },
                        )
                      : (widget.podcast.pictureUrl?.isNotEmpty == true)
                          ? Image.network(
                              widget.podcast.pictureUrl!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return _buildImageShimmer();
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return _buildImagePlaceholder();
                              },
                            )
                          : _buildImagePlaceholder(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check, color: Colors.white, size: 16),
                SizedBox(width: 4),
                Text('Following', style: TextStyle(color: Colors.white, fontSize: 12)),
              ],
            ),
          ),
          SizedBox(width: 12),
          Icon(Icons.share, color: Colors.white),
          SizedBox(width: 12),
          Icon(Icons.person_add, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ABOUT PODCAST',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: 8),
          Consumer<EpisodeProvider>(
            builder: (context, episodeProvider, child) {
              return Text(
                '${episodeProvider.episodes.length} Episodes • 5 Subscribers',
                style: TextStyle(color: Colors.white, fontSize: 14),
              );
            },
          ),
          SizedBox(height: 8),
          Text(
            widget.podcast.description ?? 'No description available',
            style: TextStyle(
              color: Colors.grey[300],
              fontSize: 14,
              height: 1.5,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              'Show more',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSortFilter() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Icon(Icons.sort, color: Colors.white, size: 20),
          SizedBox(width: 8),
          Text('Sort by: Newest', style: TextStyle(color: Colors.white)),
          Icon(Icons.keyboard_arrow_down, color: Colors.white),
          Spacer(),
          Icon(Icons.filter_list, color: Colors.white, size: 20),
          SizedBox(width: 8),
          Text('Filter: All episodes', style: TextStyle(color: Colors.white)),
          Icon(Icons.keyboard_arrow_down, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildEpisodesList() {
    return Consumer<EpisodeProvider>(
      builder: (context, episodeProvider, child) {
        if (episodeProvider.isLoading && episodeProvider.episodes.isEmpty) {
          return _buildShimmerList();
        }

        return Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.all(16),
              itemCount: episodeProvider.episodes.length,
              itemBuilder: (context, index) {
                final episode = episodeProvider.episodes[index];
                return _buildEpisodeCard(episode);
              },
            ),
            if (episodeProvider.hasMore)
              Padding(
                padding: EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: episodeProvider.isLoading ? null : _loadMore,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[700],
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: episodeProvider.isLoading
                        ? CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                        : Text('Show more'),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildEpisodeCard(Episode episode) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(episode.thumbnail),
                fit: BoxFit.cover,
                onError: (error, stackTrace) {},
              ),
            ),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PodcastPlayerScreen(
                        podcast: widget.podcast,
                        episode: episode,
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.play_arrow, color: Colors.white, size: 20),
                ),
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '20 June, 23 • ${episode.formattedDuration}',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                SizedBox(height: 4),
                Text(
                  episode.title ?? 'Unknown Episode',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text(
                  episode.description ?? 'No description',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Icon(Icons.more_vert, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildShimmerList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[800]!,
          highlightColor: Colors.grey[600]!,
          child: Container(
            margin: EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 12,
                        width: 100,
                        color: Colors.grey[800],
                      ),
                      SizedBox(height: 8),
                      Container(
                        height: 16,
                        color: Colors.grey[800],
                      ),
                      SizedBox(height: 4),
                      Container(
                        height: 12,
                        width: 200,
                        color: Colors.grey[800],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSeeRelatedPodcasts() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Center(
        child: TextButton(
          onPressed: () {},
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'See related podcasts',
                style: TextStyle(color: Colors.green, fontSize: 16),
              ),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward, color: Colors.green),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[800]!,
      highlightColor: Colors.grey[600]!,
      child: Container(
        width: double.infinity,
        height: 200,
        color: Colors.grey[800],
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: Colors.grey[800],
      child: Center(
        child: ColorFiltered(
          colorFilter: ColorFilter.mode(
            Colors.grey.withOpacity(0.3),
            BlendMode.srcATop,
          ),
          child: Image.asset(
            AppImages.logo,
            width: 80,
            height: 80,
          ),
        ),
      ),
    );
  }

  Widget _buildPodcastInfoShimmer() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back, color: Colors.white),
              ),
              Text('Go back', style: TextStyle(color: Colors.white)),
            ],
          ),
          SizedBox(height: 16),
          Shimmer.fromColors(
            baseColor: Colors.grey[800]!,
            highlightColor: Colors.grey[600]!,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 28,
                  width: 250,
                  color: Colors.grey[800],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      height: 24,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 24,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _loadMore() {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final episode = Provider.of<EpisodeProvider>(context, listen: false);
    if (widget.podcast.id != null) {
      episode.fetchEpisodes(auth.user!.token, widget.podcast.id!, loadMore: true);
    }
  }
}
