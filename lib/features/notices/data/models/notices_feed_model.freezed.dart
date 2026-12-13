// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_feed_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticesFeedModel {

@JsonKey(name: 'server_time') String get serverTime; List<NoticeModel> get notices;
/// Create a copy of NoticesFeedModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesFeedModelCopyWith<NoticesFeedModel> get copyWith => _$NoticesFeedModelCopyWithImpl<NoticesFeedModel>(this as NoticesFeedModel, _$identity);

  /// Serializes this NoticesFeedModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoticesFeedModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesFeedModel&&(identical(other.serverTime, _this.serverTime) || other.serverTime == _this.serverTime)&&const DeepCollectionEquality().equals(other.notices, _this.notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoticesFeedModel;
  return Object.hash(runtimeType,_this.serverTime,const DeepCollectionEquality().hash(_this.notices));
}

@override
String toString() {
  final _this = this as NoticesFeedModel;
  return 'NoticesFeedModel(serverTime: ${_this.serverTime}, notices: ${_this.notices})';
}


}

/// @nodoc
abstract mixin class $NoticesFeedModelCopyWith<$Res>  {
  factory $NoticesFeedModelCopyWith(NoticesFeedModel value, $Res Function(NoticesFeedModel) _then) = _$NoticesFeedModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'server_time') String serverTime, List<NoticeModel> notices
});




}
/// @nodoc
class _$NoticesFeedModelCopyWithImpl<$Res>
    implements $NoticesFeedModelCopyWith<$Res> {
  _$NoticesFeedModelCopyWithImpl(this._self, this._then);

  final NoticesFeedModel _self;
  final $Res Function(NoticesFeedModel) _then;

/// Create a copy of NoticesFeedModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(NoticesFeedModel(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticesFeedModel].
extension NoticesFeedModelPatterns on NoticesFeedModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesFeedModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesFeedModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesFeedModel value)  $default,){
final _that = this;
switch (_that) {
case _NoticesFeedModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesFeedModel value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesFeedModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_time')  String serverTime,  List<NoticeModel> notices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesFeedModel() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_time')  String serverTime,  List<NoticeModel> notices)  $default,) {final _that = this;
switch (_that) {
case _NoticesFeedModel():
return $default(_that.serverTime,_that.notices);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'server_time')  String serverTime,  List<NoticeModel> notices)?  $default,) {final _that = this;
switch (_that) {
case _NoticesFeedModel() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticesFeedModel implements NoticesFeedModel {
  const _NoticesFeedModel({@JsonKey(name: 'server_time') required this.serverTime, required  List<NoticeModel> notices}): _notices = notices;
  factory _NoticesFeedModel.fromJson(Map<String, dynamic> json) => _$NoticesFeedModelFromJson(json);

@override@JsonKey(name: 'server_time') final  String serverTime;
 final  List<NoticeModel> _notices;
@override List<NoticeModel> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}


/// Create a copy of NoticesFeedModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesFeedModelCopyWith<_NoticesFeedModel> get copyWith => __$NoticesFeedModelCopyWithImpl<_NoticesFeedModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticesFeedModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesFeedModel&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other.notices, _notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(_notices));
}

@override
String toString() {
    return 'NoticesFeedModel(serverTime: $serverTime, notices: $notices)';
}


}

/// @nodoc
abstract mixin class _$NoticesFeedModelCopyWith<$Res> implements $NoticesFeedModelCopyWith<$Res> {
  factory _$NoticesFeedModelCopyWith(_NoticesFeedModel value, $Res Function(_NoticesFeedModel) _then) = __$NoticesFeedModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'server_time') String serverTime, List<NoticeModel> notices
});




}
/// @nodoc
class __$NoticesFeedModelCopyWithImpl<$Res>
    implements _$NoticesFeedModelCopyWith<$Res> {
  __$NoticesFeedModelCopyWithImpl(this._self, this._then);

  final _NoticesFeedModel _self;
  final $Res Function(_NoticesFeedModel) _then;

/// Create a copy of NoticesFeedModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(_NoticesFeedModel(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeModel>,
  ));
}


}

// dart format on
