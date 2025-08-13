import 'package:equatable/equatable.dart';

class ImageState extends Equatable {
  final bool isLoading;
  final List<Map<String, String>> images;
  final bool isError;

  const ImageState({
    required this.isLoading,
    required this.images,
    required this.isError,
  });

  factory ImageState.initial() {
    return ImageState(
      isLoading: false,
      images: [],
      isError: false,
    );
  }

  ImageState copyWith({
    bool? isLoading,
    List<Map<String, String>>? images,
    bool? isError,
  }) {
    return ImageState(
      isLoading: isLoading ?? this.isLoading,
      images: images ?? this.images,
      isError: isError ?? this.isError,
    );
  }

  @override
  List<Object?> get props => [isLoading, images, isError];
}
