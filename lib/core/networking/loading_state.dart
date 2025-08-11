import 'package:flutter/cupertino.dart';

import 'base/pagination.dart';

class LoadingState<T> {
  LoadingState();
  LoadingState.loading({
    this.loading = true,
    this.success = false,
    this.error = false,
    this.retry = false,
    this.retryCallback,
    this.data,
  });
  LoadingState.idle({
    this.loading = false,
    this.success = false,
    this.error = false,
    this.retry = false,
    this.retryCallback,
    this.data,
  });
  LoadingState.errorWithRetry({
    this.data,
    this.success = false,
    this.loading = false,
    this.error = true,
    this.retry = true,
    this.message = "Error please try again",
    this.retryCallback,
  });
  LoadingState.errorNoRetry({
    this.data,
    this.success = false,
    this.loading = false,
    this.error = true,
    this.retry = false,
    this.message = "Error please try again",
    this.retryCallback,
  });
  LoadingState.success(
    this.data, {
    this.success = true,
    this.loading = false,
    this.error = false,
    this.retry = false,
    this.message = "Success",
    this.pagination,
  });

  // Factory for the initial state
  factory LoadingState.initial() {
    return LoadingState<T>.idle(
      loading: false,
      success: false,
      error: false,
      retry: false,
      data: null,
      retryCallback: null,
    );
  }

  bool loading = false;
  bool error = false;
  bool success = false;
  bool retry = false;
  VoidCallback? retryCallback;
  String message = "";
  T? data;
  Pagination? pagination;
}
