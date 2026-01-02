import 'package:domain/src/models/receipts_count_model.dart';

sealed class UIResult<T> {
  const UIResult();


  bool get isLoading => this is Loading<T>;
  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

}

class Success<T> extends UIResult<T> {
  final T data;

  const Success(this.data);
}

class Failure<T> extends UIResult<T> {
  final String message;

  const Failure(this.message);
}

class Loading<T> extends UIResult<T> {
  const Loading();
}
