// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'users_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UsersQuery {
  UsersFilter? get filter;
  List<UsersSort>? get sort;
  int? get limit;
  int? get offset;
  bool? get includeDeactivatedUsers;
  String? get idGt;
  String? get idGte;
  String? get idLt;
  String? get idLte;

  /// Create a copy of UsersQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UsersQueryCopyWith<UsersQuery> get copyWith => _$UsersQueryCopyWithImpl<UsersQuery>(this as UsersQuery, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UsersQuery &&
            (identical(other.filter, filter) || other.filter == filter) &&
            const DeepCollectionEquality().equals(other.sort, sort) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(
                  other.includeDeactivatedUsers,
                  includeDeactivatedUsers,
                ) ||
                other.includeDeactivatedUsers == includeDeactivatedUsers) &&
            (identical(other.idGt, idGt) || other.idGt == idGt) &&
            (identical(other.idGte, idGte) || other.idGte == idGte) &&
            (identical(other.idLt, idLt) || other.idLt == idLt) &&
            (identical(other.idLte, idLte) || other.idLte == idLte));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    filter,
    const DeepCollectionEquality().hash(sort),
    limit,
    offset,
    includeDeactivatedUsers,
    idGt,
    idGte,
    idLt,
    idLte,
  );

  @override
  String toString() {
    return 'UsersQuery(filter: $filter, sort: $sort, limit: $limit, offset: $offset, includeDeactivatedUsers: $includeDeactivatedUsers, idGt: $idGt, idGte: $idGte, idLt: $idLt, idLte: $idLte)';
  }
}

/// @nodoc
abstract mixin class $UsersQueryCopyWith<$Res> {
  factory $UsersQueryCopyWith(
    UsersQuery value,
    $Res Function(UsersQuery) _then,
  ) = _$UsersQueryCopyWithImpl;
  @useResult
  $Res call({
    Filter<UserData>? filter,
    List<UsersSort>? sort,
    int? limit,
    int? offset,
    bool? includeDeactivatedUsers,
    String? idGt,
    String? idGte,
    String? idLt,
    String? idLte,
  });
}

/// @nodoc
class _$UsersQueryCopyWithImpl<$Res> implements $UsersQueryCopyWith<$Res> {
  _$UsersQueryCopyWithImpl(this._self, this._then);

  final UsersQuery _self;
  final $Res Function(UsersQuery) _then;

  /// Create a copy of UsersQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filter = freezed,
    Object? sort = freezed,
    Object? limit = freezed,
    Object? offset = freezed,
    Object? includeDeactivatedUsers = freezed,
    Object? idGt = freezed,
    Object? idGte = freezed,
    Object? idLt = freezed,
    Object? idLte = freezed,
  }) {
    return _then(
      UsersQuery(
        filter: freezed == filter
            ? _self.filter
            : filter // ignore: cast_nullable_to_non_nullable
                  as Filter<UserData>?,
        sort: freezed == sort
            ? _self.sort
            : sort // ignore: cast_nullable_to_non_nullable
                  as List<UsersSort>?,
        limit: freezed == limit
            ? _self.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
        offset: freezed == offset
            ? _self.offset
            : offset // ignore: cast_nullable_to_non_nullable
                  as int?,
        includeDeactivatedUsers: freezed == includeDeactivatedUsers
            ? _self.includeDeactivatedUsers
            : includeDeactivatedUsers // ignore: cast_nullable_to_non_nullable
                  as bool?,
        idGt: freezed == idGt
            ? _self.idGt
            : idGt // ignore: cast_nullable_to_non_nullable
                  as String?,
        idGte: freezed == idGte
            ? _self.idGte
            : idGte // ignore: cast_nullable_to_non_nullable
                  as String?,
        idLt: freezed == idLt
            ? _self.idLt
            : idLt // ignore: cast_nullable_to_non_nullable
                  as String?,
        idLte: freezed == idLte
            ? _self.idLte
            : idLte // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
