import 'package:flutter_bloc/flutter_bloc.dart';

class BlocStorage {
  BlocStorage._();

  static final Map<Type, dynamic> _storage = {};

  /// Store a Bloc/Cubit instance
  static void store<T extends StateStreamableSource<Object?>>(T bloc) {
    _storage[T] = bloc;
  }

  /// Retrieve a Bloc/Cubit instance
  static T retrieve<T extends StateStreamableSource<Object?>>() {
    final bloc = _storage[T];
    if (bloc == null) {
      throw Exception(
        "No instance of $T found in BlocStorage. Did you call store<T>()?",
      );
    }
    return bloc as T;
  }

  /// Clear a specific Bloc/Cubit instance
  static void clear<T extends StateStreamableSource<Object?>>() {
    _storage.remove(T);
  }

  /// Clear everything
  static void clearAll() => _storage.clear();
}
