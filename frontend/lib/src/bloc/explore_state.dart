part of 'explore_bloc.dart';

abstract class ExploreState {}

class ExploreInitial extends ExploreState {}

class ExploreLoading extends ExploreState {}

class ExploreLoaded extends ExploreState {
  final List<ExplorePost> allPosts;
  final Set<String> selectedSources;

  ExploreLoaded(this.allPosts, {this.selectedSources = const {}});

  List<ExplorePost> get filteredPosts {
    if (selectedSources.isEmpty) {
      return allPosts;
    }
    return allPosts.where((post) => selectedSources.contains(post.source.toLowerCase())).toList();
  }

  ExploreLoaded copyWith({
    List<ExplorePost>? allPosts,
    Set<String>? selectedSources,
  }) {
    return ExploreLoaded(
      allPosts ?? this.allPosts,
      selectedSources: selectedSources ?? this.selectedSources,
    );
  }
}

class ExploreError extends ExploreState {
  final String message;
  ExploreError(this.message);
}
