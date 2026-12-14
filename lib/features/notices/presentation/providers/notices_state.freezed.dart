// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticesState {

 List<Notice> get notices; NoticeFilter get filter; NoticeCategory? get category; Set<String> get expandedIds; Set<String> get pendingIds; bool get isMarkingAll; PendingFailure? get failure;
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesStateCopyWith<NoticesState> get copyWith => _$NoticesStateCopyWithImpl<NoticesState>(this as NoticesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesState&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.category, _this.category) || other.category == _this.category)&&const DeepCollectionEquality().equals(other.expandedIds, _this.expandedIds)&&const DeepCollectionEquality().equals(other.pendingIds, _this.pendingIds)&&(identical(other.isMarkingAll, _this.isMarkingAll) || other.isMarkingAll == _this.isMarkingAll)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as NoticesState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),_this.filter,_this.category,const DeepCollectionEquality().hash(_this.expandedIds),const DeepCollectionEquality().hash(_this.pendingIds),_this.isMarkingAll,_this.failure);
}

@override
String toString() {
  final _this = this as NoticesState;
  return 'NoticesState(notices: ${_this.notices}, filter: ${_this.filter}, category: ${_this.category}, expandedIds: ${_this.expandedIds}, pendingIds: ${_this.pendingIds}, isMarkingAll: ${_this.isMarkingAll}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $NoticesStateCopyWith<$Res>  {
  factory $NoticesStateCopyWith(NoticesState value, $Res Function(NoticesState) _then) = _$NoticesStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeFilter filter, NoticeCategory? category, Set<String> expandedIds, Set<String> pendingIds, bool isMarkingAll, PendingFailure? failure
});


$PendingFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$NoticesStateCopyWithImpl<$Res>
    implements $NoticesStateCopyWith<$Res> {
  _$NoticesStateCopyWithImpl(this._self, this._then);

  final NoticesState _self;
  final $Res Function(NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? filter = null,Object? category = freezed,Object? expandedIds = null,Object? pendingIds = null,Object? isMarkingAll = null,Object? failure = freezed,}) {
  return _then(NoticesState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingIds: null == pendingIds ? _self.pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as PendingFailure?,
  ));
}
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $PendingFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesState].
extension NoticesStatePatterns on NoticesState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? category,  Set<String> expandedIds,  Set<String> pendingIds,  bool isMarkingAll,  PendingFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.filter,_that.category,_that.expandedIds,_that.pendingIds,_that.isMarkingAll,_that.failure);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? category,  Set<String> expandedIds,  Set<String> pendingIds,  bool isMarkingAll,  PendingFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that.notices,_that.filter,_that.category,_that.expandedIds,_that.pendingIds,_that.isMarkingAll,_that.failure);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? category,  Set<String> expandedIds,  Set<String> pendingIds,  bool isMarkingAll,  PendingFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.notices,_that.filter,_that.category,_that.expandedIds,_that.pendingIds,_that.isMarkingAll,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesState implements NoticesState {
  const _NoticesState({required  List<Notice> notices, this.filter = NoticeFilter.all, this.category,  Set<String> expandedIds = const <String>{},  Set<String> pendingIds = const <String>{}, this.isMarkingAll = false, this.failure}): _notices = notices,_expandedIds = expandedIds,_pendingIds = pendingIds;
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter filter;
@override final  NoticeCategory? category;
 final  Set<String> _expandedIds;
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

 final  Set<String> _pendingIds;
@override@JsonKey() Set<String> get pendingIds {
  if (_pendingIds is EqualUnmodifiableSetView) return _pendingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingIds);
}

@override@JsonKey() final  bool isMarkingAll;
@override final  PendingFailure? failure;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesStateCopyWith<_NoticesState> get copyWith => __$NoticesStateCopyWithImpl<_NoticesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesState&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.category, category) || other.category == category)&&const DeepCollectionEquality().equals(other.expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other.pendingIds, _pendingIds)&&(identical(other.isMarkingAll, isMarkingAll) || other.isMarkingAll == isMarkingAll)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),filter,category,const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_pendingIds),isMarkingAll,failure);
}

@override
String toString() {
    return 'NoticesState(notices: $notices, filter: $filter, category: $category, expandedIds: $expandedIds, pendingIds: $pendingIds, isMarkingAll: $isMarkingAll, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$NoticesStateCopyWith<$Res> implements $NoticesStateCopyWith<$Res> {
  factory _$NoticesStateCopyWith(_NoticesState value, $Res Function(_NoticesState) _then) = __$NoticesStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeFilter filter, NoticeCategory? category, Set<String> expandedIds, Set<String> pendingIds, bool isMarkingAll, PendingFailure? failure
});


@override $PendingFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$NoticesStateCopyWithImpl<$Res>
    implements _$NoticesStateCopyWith<$Res> {
  __$NoticesStateCopyWithImpl(this._self, this._then);

  final _NoticesState _self;
  final $Res Function(_NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? filter = null,Object? category = freezed,Object? expandedIds = null,Object? pendingIds = null,Object? isMarkingAll = null,Object? failure = freezed,}) {
  return _then(_NoticesState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,pendingIds: null == pendingIds ? _self._pendingIds : pendingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as PendingFailure?,
  ));
}

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $PendingFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc
mixin _$PendingFailure {

 SaveOperation get operation; String? get noticeId; int get sequence;
/// Create a copy of PendingFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingFailureCopyWith<PendingFailure> get copyWith => _$PendingFailureCopyWithImpl<PendingFailure>(this as PendingFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PendingFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingFailure&&(identical(other.operation, _this.operation) || other.operation == _this.operation)&&(identical(other.noticeId, _this.noticeId) || other.noticeId == _this.noticeId)&&(identical(other.sequence, _this.sequence) || other.sequence == _this.sequence));
}


@override
int get hashCode {
  final _this = this as PendingFailure;
  return Object.hash(runtimeType,_this.operation,_this.noticeId,_this.sequence);
}

@override
String toString() {
  final _this = this as PendingFailure;
  return 'PendingFailure(operation: ${_this.operation}, noticeId: ${_this.noticeId}, sequence: ${_this.sequence})';
}


}

/// @nodoc
abstract mixin class $PendingFailureCopyWith<$Res>  {
  factory $PendingFailureCopyWith(PendingFailure value, $Res Function(PendingFailure) _then) = _$PendingFailureCopyWithImpl;
@useResult
$Res call({
 SaveOperation operation, String? noticeId, int sequence
});




}
/// @nodoc
class _$PendingFailureCopyWithImpl<$Res>
    implements $PendingFailureCopyWith<$Res> {
  _$PendingFailureCopyWithImpl(this._self, this._then);

  final PendingFailure _self;
  final $Res Function(PendingFailure) _then;

/// Create a copy of PendingFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operation = null,Object? noticeId = freezed,Object? sequence = null,}) {
  return _then(PendingFailure(
operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as SaveOperation,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingFailure].
extension PendingFailurePatterns on PendingFailure {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingFailure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingFailure() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingFailure value)  $default,){
final _that = this;
switch (_that) {
case _PendingFailure():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingFailure value)?  $default,){
final _that = this;
switch (_that) {
case _PendingFailure() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SaveOperation operation,  String? noticeId,  int sequence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingFailure() when $default != null:
return $default(_that.operation,_that.noticeId,_that.sequence);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SaveOperation operation,  String? noticeId,  int sequence)  $default,) {final _that = this;
switch (_that) {
case _PendingFailure():
return $default(_that.operation,_that.noticeId,_that.sequence);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SaveOperation operation,  String? noticeId,  int sequence)?  $default,) {final _that = this;
switch (_that) {
case _PendingFailure() when $default != null:
return $default(_that.operation,_that.noticeId,_that.sequence);case _:
  return null;

}
}

}

/// @nodoc


class _PendingFailure implements PendingFailure {
  const _PendingFailure({required this.operation, this.noticeId, required this.sequence});
  

@override final  SaveOperation operation;
@override final  String? noticeId;
@override final  int sequence;

/// Create a copy of PendingFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingFailureCopyWith<_PendingFailure> get copyWith => __$PendingFailureCopyWithImpl<_PendingFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingFailure&&(identical(other.operation, operation) || other.operation == operation)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.sequence, sequence) || other.sequence == sequence));
}


@override
int get hashCode {
    return Object.hash(runtimeType,operation,noticeId,sequence);
}

@override
String toString() {
    return 'PendingFailure(operation: $operation, noticeId: $noticeId, sequence: $sequence)';
}


}

/// @nodoc
abstract mixin class _$PendingFailureCopyWith<$Res> implements $PendingFailureCopyWith<$Res> {
  factory _$PendingFailureCopyWith(_PendingFailure value, $Res Function(_PendingFailure) _then) = __$PendingFailureCopyWithImpl;
@override @useResult
$Res call({
 SaveOperation operation, String? noticeId, int sequence
});




}
/// @nodoc
class __$PendingFailureCopyWithImpl<$Res>
    implements _$PendingFailureCopyWith<$Res> {
  __$PendingFailureCopyWithImpl(this._self, this._then);

  final _PendingFailure _self;
  final $Res Function(_PendingFailure) _then;

/// Create a copy of PendingFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operation = null,Object? noticeId = freezed,Object? sequence = null,}) {
  return _then(_PendingFailure(
operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as SaveOperation,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
