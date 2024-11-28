
import 'package:inovact/core/constants/enums.dart';

extension LoaderStatusExtension on LoaderStatus {
  bool get isInitial => this == LoaderStatus.initial;
  bool get isLoading => this == LoaderStatus.loading;
  bool get isLoaded => this == LoaderStatus.loaded;
  bool get isError => this == LoaderStatus.error;
}