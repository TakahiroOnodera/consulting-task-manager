// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$Task {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get projectId => throw _privateConstructorUsedError;
  String get ownerId => throw _privateConstructorUsedError;
  TaskStatus get status => throw _privateConstructorUsedError;
  TaskPriority get priority => throw _privateConstructorUsedError;
  DisclosureLevel get disclosureLevel => throw _privateConstructorUsedError;
  List<String> get visibleToManagerIds => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  DateTime? get dueDate => throw _privateConstructorUsedError;
  double? get estimatedHours => throw _privateConstructorUsedError;
  double? get actualHours => throw _privateConstructorUsedError;
  String? get sourceMinutesId => throw _privateConstructorUsedError;

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskCopyWith<Task> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskCopyWith<$Res> {
  factory $TaskCopyWith(Task value, $Res Function(Task) then) =
      _$TaskCopyWithImpl<$Res, Task>;
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    String projectId,
    String ownerId,
    TaskStatus status,
    TaskPriority priority,
    DisclosureLevel disclosureLevel,
    List<String> visibleToManagerIds,
    List<String> tags,
    DateTime createdAt,
    DateTime updatedAt,
    DateTime? dueDate,
    double? estimatedHours,
    double? actualHours,
    String? sourceMinutesId,
  });
}

/// @nodoc
class _$TaskCopyWithImpl<$Res, $Val extends Task>
    implements $TaskCopyWith<$Res> {
  _$TaskCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? projectId = null,
    Object? ownerId = null,
    Object? status = null,
    Object? priority = null,
    Object? disclosureLevel = null,
    Object? visibleToManagerIds = null,
    Object? tags = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? dueDate = freezed,
    Object? estimatedHours = freezed,
    Object? actualHours = freezed,
    Object? sourceMinutesId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            projectId: null == projectId
                ? _value.projectId
                : projectId // ignore: cast_nullable_to_non_nullable
                      as String,
            ownerId: null == ownerId
                ? _value.ownerId
                : ownerId // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as TaskStatus,
            priority: null == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as TaskPriority,
            disclosureLevel: null == disclosureLevel
                ? _value.disclosureLevel
                : disclosureLevel // ignore: cast_nullable_to_non_nullable
                      as DisclosureLevel,
            visibleToManagerIds: null == visibleToManagerIds
                ? _value.visibleToManagerIds
                : visibleToManagerIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            dueDate: freezed == dueDate
                ? _value.dueDate
                : dueDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            estimatedHours: freezed == estimatedHours
                ? _value.estimatedHours
                : estimatedHours // ignore: cast_nullable_to_non_nullable
                      as double?,
            actualHours: freezed == actualHours
                ? _value.actualHours
                : actualHours // ignore: cast_nullable_to_non_nullable
                      as double?,
            sourceMinutesId: freezed == sourceMinutesId
                ? _value.sourceMinutesId
                : sourceMinutesId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TaskImplCopyWith<$Res> implements $TaskCopyWith<$Res> {
  factory _$$TaskImplCopyWith(
    _$TaskImpl value,
    $Res Function(_$TaskImpl) then,
  ) = __$$TaskImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    String projectId,
    String ownerId,
    TaskStatus status,
    TaskPriority priority,
    DisclosureLevel disclosureLevel,
    List<String> visibleToManagerIds,
    List<String> tags,
    DateTime createdAt,
    DateTime updatedAt,
    DateTime? dueDate,
    double? estimatedHours,
    double? actualHours,
    String? sourceMinutesId,
  });
}

/// @nodoc
class __$$TaskImplCopyWithImpl<$Res>
    extends _$TaskCopyWithImpl<$Res, _$TaskImpl>
    implements _$$TaskImplCopyWith<$Res> {
  __$$TaskImplCopyWithImpl(_$TaskImpl _value, $Res Function(_$TaskImpl) _then)
    : super(_value, _then);

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? projectId = null,
    Object? ownerId = null,
    Object? status = null,
    Object? priority = null,
    Object? disclosureLevel = null,
    Object? visibleToManagerIds = null,
    Object? tags = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? dueDate = freezed,
    Object? estimatedHours = freezed,
    Object? actualHours = freezed,
    Object? sourceMinutesId = freezed,
  }) {
    return _then(
      _$TaskImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        projectId: null == projectId
            ? _value.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as String,
        ownerId: null == ownerId
            ? _value.ownerId
            : ownerId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TaskStatus,
        priority: null == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as TaskPriority,
        disclosureLevel: null == disclosureLevel
            ? _value.disclosureLevel
            : disclosureLevel // ignore: cast_nullable_to_non_nullable
                  as DisclosureLevel,
        visibleToManagerIds: null == visibleToManagerIds
            ? _value._visibleToManagerIds
            : visibleToManagerIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        estimatedHours: freezed == estimatedHours
            ? _value.estimatedHours
            : estimatedHours // ignore: cast_nullable_to_non_nullable
                  as double?,
        actualHours: freezed == actualHours
            ? _value.actualHours
            : actualHours // ignore: cast_nullable_to_non_nullable
                  as double?,
        sourceMinutesId: freezed == sourceMinutesId
            ? _value.sourceMinutesId
            : sourceMinutesId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$TaskImpl implements _Task {
  const _$TaskImpl({
    required this.id,
    required this.title,
    required this.description,
    required this.projectId,
    required this.ownerId,
    required this.status,
    required this.priority,
    required this.disclosureLevel,
    required final List<String> visibleToManagerIds,
    required final List<String> tags,
    required this.createdAt,
    required this.updatedAt,
    this.dueDate,
    this.estimatedHours,
    this.actualHours,
    this.sourceMinutesId,
  }) : _visibleToManagerIds = visibleToManagerIds,
       _tags = tags;

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String projectId;
  @override
  final String ownerId;
  @override
  final TaskStatus status;
  @override
  final TaskPriority priority;
  @override
  final DisclosureLevel disclosureLevel;
  final List<String> _visibleToManagerIds;
  @override
  List<String> get visibleToManagerIds {
    if (_visibleToManagerIds is EqualUnmodifiableListView)
      return _visibleToManagerIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_visibleToManagerIds);
  }

  final List<String> _tags;
  @override
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final DateTime? dueDate;
  @override
  final double? estimatedHours;
  @override
  final double? actualHours;
  @override
  final String? sourceMinutesId;

  @override
  String toString() {
    return 'Task(id: $id, title: $title, description: $description, projectId: $projectId, ownerId: $ownerId, status: $status, priority: $priority, disclosureLevel: $disclosureLevel, visibleToManagerIds: $visibleToManagerIds, tags: $tags, createdAt: $createdAt, updatedAt: $updatedAt, dueDate: $dueDate, estimatedHours: $estimatedHours, actualHours: $actualHours, sourceMinutesId: $sourceMinutesId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.disclosureLevel, disclosureLevel) ||
                other.disclosureLevel == disclosureLevel) &&
            const DeepCollectionEquality().equals(
              other._visibleToManagerIds,
              _visibleToManagerIds,
            ) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.estimatedHours, estimatedHours) ||
                other.estimatedHours == estimatedHours) &&
            (identical(other.actualHours, actualHours) ||
                other.actualHours == actualHours) &&
            (identical(other.sourceMinutesId, sourceMinutesId) ||
                other.sourceMinutesId == sourceMinutesId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    description,
    projectId,
    ownerId,
    status,
    priority,
    disclosureLevel,
    const DeepCollectionEquality().hash(_visibleToManagerIds),
    const DeepCollectionEquality().hash(_tags),
    createdAt,
    updatedAt,
    dueDate,
    estimatedHours,
    actualHours,
    sourceMinutesId,
  );

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskImplCopyWith<_$TaskImpl> get copyWith =>
      __$$TaskImplCopyWithImpl<_$TaskImpl>(this, _$identity);
}

abstract class _Task implements Task {
  const factory _Task({
    required final String id,
    required final String title,
    required final String description,
    required final String projectId,
    required final String ownerId,
    required final TaskStatus status,
    required final TaskPriority priority,
    required final DisclosureLevel disclosureLevel,
    required final List<String> visibleToManagerIds,
    required final List<String> tags,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final DateTime? dueDate,
    final double? estimatedHours,
    final double? actualHours,
    final String? sourceMinutesId,
  }) = _$TaskImpl;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get projectId;
  @override
  String get ownerId;
  @override
  TaskStatus get status;
  @override
  TaskPriority get priority;
  @override
  DisclosureLevel get disclosureLevel;
  @override
  List<String> get visibleToManagerIds;
  @override
  List<String> get tags;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  DateTime? get dueDate;
  @override
  double? get estimatedHours;
  @override
  double? get actualHours;
  @override
  String? get sourceMinutesId;

  /// Create a copy of Task
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskImplCopyWith<_$TaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
