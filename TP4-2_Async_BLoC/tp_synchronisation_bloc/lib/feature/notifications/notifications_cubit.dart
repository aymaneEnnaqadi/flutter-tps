import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/sync_repository.dart';

class NotificationsState extends Equatable {
  const NotificationsState({
    this.listening = false,
    this.items = const [],
    this.error,
    this.completed = false,
  });

  final bool listening;
  final List<String> items;
  final String? error;
  final bool completed;

  // error n'est pas conservée : elle vaut null si elle n'est pas fournie
  NotificationsState copyWith({
    bool? listening,
    List<String>? items,
    String? error,
    bool? completed,
  }) {
    return NotificationsState(
      listening: listening ?? this.listening,
      items: items ?? this.items,
      error: error,
      completed: completed ?? this.completed,
    );
  }

  @override
  List<Object?> get props => [listening, items, error, completed];
}

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this.repo) : super(const NotificationsState());

  final SyncRepository repo;
  StreamSubscription<String>? _sub;

  void start() {
    if (state.listening) return;
    emit(state.copyWith(listening: true, items: [], completed: false));
    _sub = repo.notifications().listen(
      (msg) => emit(state.copyWith(items: [...state.items, msg])),
      onError: (Object e) =>
          emit(state.copyWith(error: e.toString(), listening: false)),
      onDone: () => emit(state.copyWith(listening: false, completed: true)),
      cancelOnError: true,
    );
  }

  Future<void> stop() async {
    // L'état change d'abord : cancel() peut attendre la fin du délai en cours
    emit(state.copyWith(listening: false));
    await _sub?.cancel();
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}
