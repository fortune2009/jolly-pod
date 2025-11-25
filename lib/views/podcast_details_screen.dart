import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../constants/app_colors.dart';
import '../providers/auth_provider.dart';
import '../providers/episode_provider.dart';
import '../models/podcast.dart';
import '../models/episode.dart';
import '../constants/app_images.dart';
import '../widgets/header.dart';
import 'episode_details_screen.dart';
import 'podcast_player_screen.dart';
import 'profile_screen.dart';

class PodcastDetailsScreen extends StatefulWidget {
  final Podcast podcast;

  const PodcastDetailsScreen({Key? key, required this.podcast})
      : super(key: key);

  @override
  _PodcastDetailsScreenState createState() => _PodcastDetailsScreenState();
}

class _PodcastDetailsScreenState extends State<PodcastDetailsScreen> {
  bool _isExpanded = false;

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
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildHeader(context),
              _buildPodcastInfo(),
              _buildActionButtons(),
              const Divider(
                endIndent: 20,
                indent: 20,
                thickness: 0.4,
              ),
              _buildAboutSection(),
              const Divider(
                endIndent: 20,
                indent: 20,
                thickness: 0.4,
              ),
              _buildSortFilter(),
              _buildEpisodesList(),
              const Divider(endIndent: 20, indent: 20, thickness: 0.4,),

              _buildSeeRelatedPodcasts(),
            ],
          ),
        ),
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
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Image.asset(AppImages.back, width: 94, height: 32)),
              const SizedBox(height: 16),
              Text(
                widget.podcast.title ?? 'Unknown Podcast',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              8.verticalSpace,
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[700],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Entertainment',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[700],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      widget.podcast.categoryName ?? 'Art & Culture',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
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
                              loadingBuilder:
                                  (context, child, loadingProgress) {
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
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(AppImages.followingStar, width: 14, height: 14),
                const SizedBox(width: 4),
                const Text('Following',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          12.horizontalSpace,
          Image.asset(AppImages.share, width: 30, height: 40),
          12.horizontalSpace,
          Image.asset(AppImages.roundAlarm, width: 30, height: 40),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ABOUT PODCAST',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Consumer<EpisodeProvider>(
            builder: (context, episodeProvider, child) {
              return Text(
                '${episodeProvider.episodes.length} Episodes • ${widget.podcast.subscriberCount} Subscribers',
                style: const TextStyle(color: Colors.white, fontSize: 14),
              );
            },
          ),
          const SizedBox(height: 8),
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

  Widget _buildSortFilter() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Image.asset(AppImages.filter, color: Colors.white, width: 20, height: 20,),
          const SizedBox(width: 8),
          const Text('Sort by: Newest', style: TextStyle(color: Colors.white)),
          const Icon(Icons.keyboard_arrow_down, color: Colors.white),
          const Spacer(),
          Image.asset(AppImages.filter, color: Colors.white, width: 20, height: 20,),

          const SizedBox(width: 8),
          const Text('Filter: All episodes', style: TextStyle(color: Colors.white)),
          const Icon(Icons.keyboard_arrow_down, color: Colors.white),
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
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: episodeProvider.episodes.length,
              itemBuilder: (context, index) {
                final episode = episodeProvider.episodes[index];
                return _buildEpisodeCard(episode);
              },
            ),
            if (episodeProvider.hasMore)
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: 200,
                  child: ElevatedButton(
                    onPressed: episodeProvider.isLoading ? null : _loadMore,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[700],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: episodeProvider.isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2)
                        : const Text('Show more'),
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
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(episode.coverPictureUrl ??episode.thumbnail),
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
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.5),
                    border: Border.all(color: Colors.white, width: 2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.play_arrow, color: Colors.white, size: 20),
                ),
              ),
            ),
          ),
         12.horizontalSpace,
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EpisodeDetailsScreen(
                      podcast: widget.podcast,
                      episode: episode,
                    ),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 4),
                  Text(
                    episode.title ?? 'Unknown Episode',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    episode.description ?? 'No description',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  4.verticalSpace,
                  Text(
                    '${DateFormat('d MMMM, yy').format(DateTime.parse(episode.updatedAt ?? DateTime.now.toString()))} • ${episode.formattedDuration}',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          const Icon(Icons.more_vert, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildShimmerList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[800]!,
          highlightColor: Colors.grey[600]!,
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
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
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 12,
                        width: 100,
                        color: Colors.grey[800],
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 16,
                        color: Colors.grey[800],
                      ),
                      const SizedBox(height: 4),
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
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: TextButton(
          onPressed: () {},
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'See related podcasts',
                style: TextStyle(color: AppColors.lightGreen, fontSize: 16),
              ),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward, color: AppColors.lightGreen),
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
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Image.asset(AppImages.back, width: 94, height: 32)),
          const SizedBox(height: 16),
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
                const SizedBox(height: 8),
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
                    const SizedBox(width: 8),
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
                const SizedBox(height: 16),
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
      episode.fetchEpisodes(auth.user!.token, widget.podcast.id!,
          loadMore: true);
    }
  }
}
