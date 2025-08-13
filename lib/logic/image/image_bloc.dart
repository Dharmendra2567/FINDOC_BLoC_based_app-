import 'package:flutter_bloc/flutter_bloc.dart';
import 'image_event.dart';
import 'image_state.dart';
import '../../data/repositories/image_repo.dart';

class ImageBloc extends Bloc<ImageEvent, ImageState> {
  final ImageRepository imageRepository;

  ImageBloc({required this.imageRepository}) : super(ImageState.initial()) {
    on<FetchImages>((event, emit) async {
      emit(state.copyWith(isLoading: true, isError: false));
      try {
        final images = await imageRepository.fetchImages();
        emit(state.copyWith(isLoading: false, images: images));
      } catch (_) {
        emit(state.copyWith(isLoading: false, isError: true));
      }
    });
  }
}
