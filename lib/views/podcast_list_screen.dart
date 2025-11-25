import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jolly_podcast/constants/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../models/podcast.dart';
import '../providers/auth_provider.dart';
import '../providers/podcast_provider.dart';
import '../constants/app_images.dart';
import 'podcast_details_screen.dart';
import 'profile_screen.dart';

class PodcastListScreen extends StatefulWidget {
  @override
  _PodcastListScreenState createState() => _PodcastListScreenState();
}

class _PodcastListScreenState extends State<PodcastListScreen> {
  final TextEditingController _searchController = TextEditingController(text: 'arts');
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = Provider.of<AuthProvider>(context, listen: false);
      final podcast = Provider.of<PodcastProvider>(context, listen: false);
      podcast.searchPodcasts(auth.user!.token);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0E1A),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            _buildHeader(),
            _buildSearchBar(),
            _buildSortFilter(),
            Expanded(child: _buildPodcastGrid()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Image.asset(AppImages.logo, height: 40),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.overlayBannerDark,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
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
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            'Top Jolly',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            'Top 15 jolly podcasts',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildSortFilter() {
    return Consumer<PodcastProvider>(
      builder: (context, podcastProvider, child) {
        return Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => podcastProvider.toggleSortOrder(),
                child: Row(
                  children: [
                    Icon(Icons.sort, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Sort by: ${podcastProvider.sortOrder == SortOrder.ascending ? 'Ascending' : 'Descending'}',
                      style: TextStyle(color: Colors.white),
                    ),
                    Icon(Icons.keyboard_arrow_down, color: Colors.white),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPodcastGrid() {
    return Consumer<PodcastProvider>(
      builder: (context, podcastProvider, child) {
        if (podcastProvider.isLoading && podcastProvider.podcasts.isEmpty) {
          return _buildShimmerGrid();
        }

        return Column(
          children: [
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: podcastProvider.podcasts.length,
                itemBuilder: (context, index) {
                  final podcast = podcastProvider.podcasts[index];
                  return _buildPodcastCard(podcast);
                },
              ),
            ),
            if (podcastProvider.hasMore)
              Padding(
                padding: EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: podcastProvider.isLoading ? null : _loadMore,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[700],
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: podcastProvider.isLoading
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

  Widget _buildPodcastCard(Podcast podcast) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PodcastDetailsScreen(podcast: podcast),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: podcast.pictureUrl != null
                      ? Image.network(
                          podcast.pictureUrl!,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return _buildImagePlaceholder();
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return _buildImagePlaceholder();
                          },
                        )
                      : _buildImagePlaceholder(),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      podcast.title!,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4),
                    Text(
                      'By: ${podcast.author}',maxLines: 1,overflow: TextOverflow.fade,
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    Spacer(),
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.grey[700],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Follow',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.share, color: Colors.grey, size: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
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
            width: 50,
            height: 50,
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerGrid() {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[800]!,
          highlightColor: Colors.grey[600]!,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      },
    );
  }

  void _performSearch() {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final podcast = Provider.of<PodcastProvider>(context, listen: false);
    podcast.searchPodcasts(auth.user!.token, query: _searchController.text);
  }

  void _loadMore() {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final podcast = Provider.of<PodcastProvider>(context, listen: false);
    podcast.searchPodcasts(auth.user!.token, loadMore: true);
  }
}
