part of 'dataconnect_generated.dart';


// example.dart
import 'dart:convert';

/// ---- Minimal helpers (replace with real ones from your SDK) ----
T nativeFromJson<T>(dynamic value) => value as T;
dynamic nativeToJson<T>(T value) => value;

class OperationResult<TData, TVars> {
  final TData? data;
  final TVars vars;
  final Object? error;

  OperationResult({required this.vars, this.data, this.error});
}

class MutationRef<TData, TVars> {
  final String name;
  final TData Function(dynamic) dataDeserializer;
  final String Function(TVars) varsSerializer;
  final TVars vars;

  MutationRef(this.name, this.dataDeserializer, this.varsSerializer, this.vars);

  Future<OperationResult<TData, TVars>> execute() async {
    // TODO: Replace with actual call
    return OperationResult<TData, TVars>(vars: vars, data: null);
  }
}

class FirebaseDataConnect {
  MutationRef<TData, TVars> mutation<TData, TVars>(
    String name,
    TData Function(dynamic) dataDeserializer,
    String Function(TVars) varsSerializer,
    TVars vars,
  ) {
    return MutationRef<TData, TVars>(name, dataDeserializer, varsSerializer, vars);
  }
}

/// ---- Domain classes ----

class CreateMovieVariablesBuilder {
  String title;
  String genre;
  String imageUrl;

  final FirebaseDataConnect _dataConnect;

  CreateMovieVariablesBuilder(
    this._dataConnect, {
    required this.title,
    required this.genre,
    required this.imageUrl,
  });

  final CreateMovieData Function(dynamic) dataDeserializer =
      (dynamic json) => CreateMovieData.fromJson(
            json is String ? jsonDecode(json) : json,
          );

  final String Function(CreateMovieVariables) varsSerializer =
      (CreateMovieVariables vars) => jsonEncode(vars.toJson());

  Future<OperationResult<CreateMovieData, CreateMovieVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreateMovieData, CreateMovieVariables> ref() {
    final vars = CreateMovieVariables(
      title: title,
      genre: genre,
      imageUrl: imageUrl,
    );
    return _dataConnect.mutation<CreateMovieData, CreateMovieVariables>(
      "CreateMovie",
      dataDeserializer,
      varsSerializer,
      vars,
    );
  }
}

class CreateMovieMovieInsert {
  final String id;

  CreateMovieMovieInsert({required this.id});

  factory CreateMovieMovieInsert.fromJson(dynamic json) {
    final map = json is String ? jsonDecode(json) : (json as Map<String, dynamic>);
    return CreateMovieMovieInsert(
      id: nativeFromJson<String>(map['id']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': nativeToJson<String>(id),
    };
  }
}

class CreateMovieData {
  final CreateMovieMovieInsert movie_insert;

  CreateMovieData({required this.movie_insert});

  factory CreateMovieData.fromJson(dynamic json) {
    final map = json is String ? jsonDecode(json) : (json as Map<String, dynamic>);
    return CreateMovieData(
      movie_insert: CreateMovieMovieInsert.fromJson(map['movie_insert']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'movie_insert': movie_insert.toJson(),
    };
  }
}

class CreateMovieVariables {
  final String title;
  final String genre;
  final String imageUrl;

  @Deprecated(
    'fromJson is deprecated for Variable classes; not needed for deserialization.',
  )
  factory CreateMovieVariables.fromJson(Map<String, dynamic> json) {
    return CreateMovieVariables(
      title: nativeFromJson<String>(json['title']),
      genre: nativeFromJson<String>(json['genre']),
      imageUrl: nativeFromJson<String>(json['imageUrl']),
    );
  }

  CreateMovieVariables({
    required this.title,
    required this.genre,
    required this.imageUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': nativeToJson<String>(title),
      'genre': nativeToJson<String>(genre),
      'imageUrl': nativeToJson<String>(imageUrl),
    };
  }
}
