import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/src/bloc/explore_bloc.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ExploreBloc>().add(SubscribeToPosts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Grievances'),
      ),
      body: Column(
        children: [
          // Control Panel
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    final config = {
                      "lat": 12.9716,
                      "lng": 77.5946,
                      "radius_km": 20,
                      "keywords": ["pothole", "garbage", "stray dogs"]
                    };
                    context.read<ExploreBloc>().add(StartExtraction(config));
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Start'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    context.read<ExploreBloc>().add(StopExtraction());
                  },
                  icon: const Icon(Icons.stop),
                  label: const Text('Stop'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          // Posts Feed
          Expanded(
            child: BlocBuilder<ExploreBloc, ExploreState>(
              builder: (context, state) {
                if (state is ExploreLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ExploreLoaded) {
                  final filteredPosts = state.filteredPosts;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildFilterChips(context, state),
                      const Divider(),
                      if (filteredPosts.isEmpty)
                        const Expanded(
                          child: Center(
                            child: Text('No posts match the current filter.'),
                          ),
                        )
                      else
                        Expanded(
                          child: ListView.builder(
                            itemCount: filteredPosts.length,
                            itemBuilder: (context, index) {
                              final post = filteredPosts[index];
                              return Card(
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                elevation: 2,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (post.imageUrl != null)
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          child: Image.network(
                                            post.imageUrl!,
                                            width: double.infinity,
                                            height: 150,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error,
                                                    stackTrace) =>
                                                const SizedBox.shrink(),
                                          ),
                                        ),
                                      if (post.imageUrl != null)
                                        const SizedBox(height: 8),
                                      Text(post.content,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          CircleAvatar(
                                              radius: 12,
                                              child: Text(post.source[0]
                                                  .toUpperCase())),
                                          const SizedBox(width: 8),
                                          if (post.address != null)
                                            Expanded(
                                              child: Text(
                                                post.address!,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          const Spacer(),
                                          Text(
                                            '${post.createdAt.toLocal().hour}:${post.createdAt.toLocal().minute}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  );
                } else if (state is ExploreError) {
                  return Center(child: Text(state.message));
                } else {
                  return const Center(child: Text('Initializing...'));
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context, ExploreLoaded state) {
    const sources = ['twitter', 'facebook', 'koo'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Wrap(
        spacing: 8.0,
        children: sources.map((source) {
          final isSelected = state.selectedSources.contains(source);
          return FilterChip(
            label: Text(source[0].toUpperCase() + source.substring(1)),
            selected: isSelected,
            onSelected: (_) {
              context.read<ExploreBloc>().add(ToggleSourceFilter(source));
            },
            selectedColor: Theme.of(context).colorScheme.primaryContainer,
            checkmarkColor: Theme.of(context).colorScheme.onPrimaryContainer,
          );
        }).toList(),
      ),
    );
  }
}
