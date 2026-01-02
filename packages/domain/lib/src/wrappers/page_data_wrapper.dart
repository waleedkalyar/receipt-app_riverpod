import 'package:domain/library.dart';

class PageDataWrapper<T> {
  final T data;
  final PageModel? page;

  const PageDataWrapper({required this.data, required this.page});

  PageDataWrapper<T> copyWith({T? data, PageModel? page}) {
    return PageDataWrapper<T>(data: data ?? this.data, page: page ?? this.page);
  }
}
