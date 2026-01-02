import 'package:domain/library.dart';

extension UIResultX<T> on UIResult<T> {
  void when({
    required void Function(T data) success,
    required void Function(String message) failure,
    required void Function() loading,
  }) {
    if (this is Success<T>) {
      success((this as Success<T>).data);
    } else if (this is Failure<T>) {
      failure((this as Failure<T>).message);
    } else if (this is Loading) {
      loading();
    }
  }
}
