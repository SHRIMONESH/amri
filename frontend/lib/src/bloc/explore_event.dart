part of 'explore_bloc.dart';

abstract class ExploreEvent {}

class StartExtraction extends ExploreEvent {
  final Map<String, dynamic> config;
  StartExtraction(this.config);
}

class StopExtraction extends ExploreEvent {}

class SubscribeToPosts extends ExploreEvent {}

class _PostsUpdated extends ExploreEvent {
  final List<ExplorePost> posts;
  _PostsUpdated(this.posts);
}

class ToggleSourceFilter extends ExploreEvent {
  final String source;
  ToggleSourceFilter(this.source);
}
