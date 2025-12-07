import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/src/models/explore_post.dart';
import 'package:frontend/src/services/api_service.dart';

part 'explore_event.dart';
part 'explore_state.dart';

class ExploreBloc extends Bloc<ExploreEvent, ExploreState> {
  final ApiService apiService;
  StreamSubscription? _postsSubscription;

  ExploreBloc({required this.apiService}) : super(ExploreInitial()) {
    on<StartExtraction>((event, emit) async {
      try {
        await apiService.startScraping(event.config);
      } catch (e) {
        emit(ExploreError('Failed to start extraction: ${e.toString()}'));
      }
    });

    on<StopExtraction>((event, emit) async {
      try {
        await apiService.stopScraping();
      } catch (e) {
        emit(ExploreError('Failed to stop extraction: ${e.toString()}'));
      }
    });

    on<SubscribeToPosts>((event, emit) {
      emit(ExploreLoading());
      _postsSubscription?.cancel();
      _postsSubscription = apiService.getPostsStream().listen(
        (posts) => add(_PostsUpdated(posts)),
        onError: (error) => emit(ExploreError('Failed to subscribe to posts: ${error.toString()}')),
      );
    });

    on<_PostsUpdated>((event, emit) {
      final currentSelectedSources =
          state is ExploreLoaded ? (state as ExploreLoaded).selectedSources : <String>{};
      emit(ExploreLoaded(event.posts, selectedSources: currentSelectedSources));
    });

    on<ToggleSourceFilter>((event, emit) {
      if (state is ExploreLoaded) {
        final currentState = state as ExploreLoaded;
        final newSelectedSources = Set<String>.from(currentState.selectedSources);
        final source = event.source.toLowerCase();

        if (newSelectedSources.contains(source)) {
          newSelectedSources.remove(source);
        } else {
          newSelectedSources.add(source);
        }

        emit(currentState.copyWith(selectedSources: newSelectedSources));
      }
    });
  }

  @override
  Future<void> close() {
    _postsSubscription?.cancel();
    return super.close();
  }
}
