// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activities_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivitiesQuery {
  ActivitiesFilter? get filter;
  List<ActivitiesSort>? get sort;
  int? get limit;
  String? get next;
  String? get previous;
  bool? get enrichOwnFields;

  /// Create a copy of ActivitiesQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivitiesQueryCopyWith<ActivitiesQuery> get copyWith => _$ActivitiesQueryCopyWithImpl<ActivitiesQuery>(
    this as ActivitiesQuery,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivitiesQuery &&
            (identical(other.filter, filter) || other.filter == filter) &&
            const DeepCollectionEquality().equals(other.sort, sort) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.previous, previous) || other.previous == previous) &&
            (identical(other.enrichOwnFields, enrichOwnFields) || other.enrichOwnFields == enrichOwnFields));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    filter,
    const DeepCollectionEquality().hash(sort),
    limit,
    next,
    previous,
    enrichOwnFields,
  );

  @override
  String toString() {
    return 'ActivitiesQuery(filter: $filter, sort: $sort, limit: $limit, next: $next, previous: $previous, enrichOwnFields: $enrichOwnFields)';
  }
}

/// @nodoc
abstract mixin class $ActivitiesQueryCopyWith<$Res> {
  factory $ActivitiesQueryCopyWith(
    ActivitiesQuery value,
    $Res Function(ActivitiesQuery) _then,
  ) = _$ActivitiesQueryCopyWithImpl;
  @useResult
  $Res call({
    Filter<ActivityData>? filter,
    List<ActivitiesSort>? sort,
    int? limit,
    String? next,
    String? previous,
    bool? enrichOwnFields,
  });
}

/// @nodoc
class _$ActivitiesQueryCopyWithImpl<$Res> implements $ActivitiesQueryCopyWith<$Res> {
  _$ActivitiesQueryCopyWithImpl(this._self, this._then);

  final ActivitiesQuery _self;
  final $Res Function(ActivitiesQuery) _then;

  /// Create a copy of ActivitiesQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filter = freezed,
    Object? sort = freezed,
    Object? limit = freezed,
    Object? next = freezed,
    Object? previous = freezed,
    Object? enrichOwnFields = freezed,
  }) {
    return _then(
      ActivitiesQuery(
        filter: freezed == filter
            ? _self.filter
            : filter // ignore: cast_nullable_to_non_nullable
                  as Filter<ActivityData>?,
        sort: freezed == sort
            ? _self.sort
            : sort // ignore: cast_nullable_to_non_nullable
                  as List<ActivitiesSort>?,
        limit: freezed == limit
            ? _self.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
        previous: freezed == previous
            ? _self.previous
            : previous // ignore: cast_nullable_to_non_nullable
                  as String?,
        enrichOwnFields: freezed == enrichOwnFields
            ? _self.enrichOwnFields
            : enrichOwnFields // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}
