// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $RideSessionsTable extends RideSessions
    with TableInfo<$RideSessionsTable, RideSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RideSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
      'started_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endedAtMeta =
      const VerificationMeta('endedAt');
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
      'ended_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _distanceMetersMeta =
      const VerificationMeta('distanceMeters');
  @override
  late final GeneratedColumn<double> distanceMeters = GeneratedColumn<double>(
      'distance_meters', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _movingTimeSecondsMeta =
      const VerificationMeta('movingTimeSeconds');
  @override
  late final GeneratedColumn<int> movingTimeSeconds = GeneratedColumn<int>(
      'moving_time_seconds', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _totalTimeSecondsMeta =
      const VerificationMeta('totalTimeSeconds');
  @override
  late final GeneratedColumn<int> totalTimeSeconds = GeneratedColumn<int>(
      'total_time_seconds', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _maxSpeedKmhMeta =
      const VerificationMeta('maxSpeedKmh');
  @override
  late final GeneratedColumn<double> maxSpeedKmh = GeneratedColumn<double>(
      'max_speed_kmh', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _avgSpeedKmhMeta =
      const VerificationMeta('avgSpeedKmh');
  @override
  late final GeneratedColumn<double> avgSpeedKmh = GeneratedColumn<double>(
      'avg_speed_kmh', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _maxLeanAngleDegMeta =
      const VerificationMeta('maxLeanAngleDeg');
  @override
  late final GeneratedColumn<double> maxLeanAngleDeg = GeneratedColumn<double>(
      'max_lean_angle_deg', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _maxGForceMeta =
      const VerificationMeta('maxGForce');
  @override
  late final GeneratedColumn<double> maxGForce = GeneratedColumn<double>(
      'max_g_force', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _totalAscentMMeta =
      const VerificationMeta('totalAscentM');
  @override
  late final GeneratedColumn<double> totalAscentM = GeneratedColumn<double>(
      'total_ascent_m', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _totalDescentMMeta =
      const VerificationMeta('totalDescentM');
  @override
  late final GeneratedColumn<double> totalDescentM = GeneratedColumn<double>(
      'total_descent_m', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _startLatMeta =
      const VerificationMeta('startLat');
  @override
  late final GeneratedColumn<double> startLat = GeneratedColumn<double>(
      'start_lat', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _startLngMeta =
      const VerificationMeta('startLng');
  @override
  late final GeneratedColumn<double> startLng = GeneratedColumn<double>(
      'start_lng', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _endLatMeta = const VerificationMeta('endLat');
  @override
  late final GeneratedColumn<double> endLat = GeneratedColumn<double>(
      'end_lat', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _endLngMeta = const VerificationMeta('endLng');
  @override
  late final GeneratedColumn<double> endLng = GeneratedColumn<double>(
      'end_lng', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
      'tag', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        startedAt,
        endedAt,
        distanceMeters,
        movingTimeSeconds,
        totalTimeSeconds,
        maxSpeedKmh,
        avgSpeedKmh,
        maxLeanAngleDeg,
        maxGForce,
        totalAscentM,
        totalDescentM,
        startLat,
        startLng,
        endLat,
        endLng,
        notes,
        tag
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ride_sessions';
  @override
  VerificationContext validateIntegrity(Insertable<RideSessionRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(_endedAtMeta,
          endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta));
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
          _distanceMetersMeta,
          distanceMeters.isAcceptableOrUnknown(
              data['distance_meters']!, _distanceMetersMeta));
    }
    if (data.containsKey('moving_time_seconds')) {
      context.handle(
          _movingTimeSecondsMeta,
          movingTimeSeconds.isAcceptableOrUnknown(
              data['moving_time_seconds']!, _movingTimeSecondsMeta));
    }
    if (data.containsKey('total_time_seconds')) {
      context.handle(
          _totalTimeSecondsMeta,
          totalTimeSeconds.isAcceptableOrUnknown(
              data['total_time_seconds']!, _totalTimeSecondsMeta));
    }
    if (data.containsKey('max_speed_kmh')) {
      context.handle(
          _maxSpeedKmhMeta,
          maxSpeedKmh.isAcceptableOrUnknown(
              data['max_speed_kmh']!, _maxSpeedKmhMeta));
    }
    if (data.containsKey('avg_speed_kmh')) {
      context.handle(
          _avgSpeedKmhMeta,
          avgSpeedKmh.isAcceptableOrUnknown(
              data['avg_speed_kmh']!, _avgSpeedKmhMeta));
    }
    if (data.containsKey('max_lean_angle_deg')) {
      context.handle(
          _maxLeanAngleDegMeta,
          maxLeanAngleDeg.isAcceptableOrUnknown(
              data['max_lean_angle_deg']!, _maxLeanAngleDegMeta));
    }
    if (data.containsKey('max_g_force')) {
      context.handle(
          _maxGForceMeta,
          maxGForce.isAcceptableOrUnknown(
              data['max_g_force']!, _maxGForceMeta));
    }
    if (data.containsKey('total_ascent_m')) {
      context.handle(
          _totalAscentMMeta,
          totalAscentM.isAcceptableOrUnknown(
              data['total_ascent_m']!, _totalAscentMMeta));
    }
    if (data.containsKey('total_descent_m')) {
      context.handle(
          _totalDescentMMeta,
          totalDescentM.isAcceptableOrUnknown(
              data['total_descent_m']!, _totalDescentMMeta));
    }
    if (data.containsKey('start_lat')) {
      context.handle(_startLatMeta,
          startLat.isAcceptableOrUnknown(data['start_lat']!, _startLatMeta));
    }
    if (data.containsKey('start_lng')) {
      context.handle(_startLngMeta,
          startLng.isAcceptableOrUnknown(data['start_lng']!, _startLngMeta));
    }
    if (data.containsKey('end_lat')) {
      context.handle(_endLatMeta,
          endLat.isAcceptableOrUnknown(data['end_lat']!, _endLatMeta));
    }
    if (data.containsKey('end_lng')) {
      context.handle(_endLngMeta,
          endLng.isAcceptableOrUnknown(data['end_lng']!, _endLngMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('tag')) {
      context.handle(
          _tagMeta, tag.isAcceptableOrUnknown(data['tag']!, _tagMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RideSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RideSessionRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}started_at'])!,
      endedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}ended_at']),
      distanceMeters: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}distance_meters'])!,
      movingTimeSeconds: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}moving_time_seconds'])!,
      totalTimeSeconds: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_time_seconds'])!,
      maxSpeedKmh: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}max_speed_kmh'])!,
      avgSpeedKmh: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}avg_speed_kmh'])!,
      maxLeanAngleDeg: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}max_lean_angle_deg'])!,
      maxGForce: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}max_g_force'])!,
      totalAscentM: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_ascent_m'])!,
      totalDescentM: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}total_descent_m'])!,
      startLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}start_lat']),
      startLng: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}start_lng']),
      endLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}end_lat']),
      endLng: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}end_lng']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      tag: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tag']),
    );
  }

  @override
  $RideSessionsTable createAlias(String alias) {
    return $RideSessionsTable(attachedDatabase, alias);
  }
}

class RideSessionRow extends DataClass implements Insertable<RideSessionRow> {
  /// UUID — generated by the app before insertion.
  final String id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final double distanceMeters;
  final int movingTimeSeconds;
  final int totalTimeSeconds;
  final double maxSpeedKmh;
  final double avgSpeedKmh;
  final double maxLeanAngleDeg;
  final double maxGForce;
  final double totalAscentM;
  final double totalDescentM;
  final double? startLat;
  final double? startLng;
  final double? endLat;
  final double? endLng;
  final String? notes;
  final String? tag;
  const RideSessionRow(
      {required this.id,
      required this.startedAt,
      this.endedAt,
      required this.distanceMeters,
      required this.movingTimeSeconds,
      required this.totalTimeSeconds,
      required this.maxSpeedKmh,
      required this.avgSpeedKmh,
      required this.maxLeanAngleDeg,
      required this.maxGForce,
      required this.totalAscentM,
      required this.totalDescentM,
      this.startLat,
      this.startLng,
      this.endLat,
      this.endLng,
      this.notes,
      this.tag});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['distance_meters'] = Variable<double>(distanceMeters);
    map['moving_time_seconds'] = Variable<int>(movingTimeSeconds);
    map['total_time_seconds'] = Variable<int>(totalTimeSeconds);
    map['max_speed_kmh'] = Variable<double>(maxSpeedKmh);
    map['avg_speed_kmh'] = Variable<double>(avgSpeedKmh);
    map['max_lean_angle_deg'] = Variable<double>(maxLeanAngleDeg);
    map['max_g_force'] = Variable<double>(maxGForce);
    map['total_ascent_m'] = Variable<double>(totalAscentM);
    map['total_descent_m'] = Variable<double>(totalDescentM);
    if (!nullToAbsent || startLat != null) {
      map['start_lat'] = Variable<double>(startLat);
    }
    if (!nullToAbsent || startLng != null) {
      map['start_lng'] = Variable<double>(startLng);
    }
    if (!nullToAbsent || endLat != null) {
      map['end_lat'] = Variable<double>(endLat);
    }
    if (!nullToAbsent || endLng != null) {
      map['end_lng'] = Variable<double>(endLng);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || tag != null) {
      map['tag'] = Variable<String>(tag);
    }
    return map;
  }

  RideSessionsCompanion toCompanion(bool nullToAbsent) {
    return RideSessionsCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      distanceMeters: Value(distanceMeters),
      movingTimeSeconds: Value(movingTimeSeconds),
      totalTimeSeconds: Value(totalTimeSeconds),
      maxSpeedKmh: Value(maxSpeedKmh),
      avgSpeedKmh: Value(avgSpeedKmh),
      maxLeanAngleDeg: Value(maxLeanAngleDeg),
      maxGForce: Value(maxGForce),
      totalAscentM: Value(totalAscentM),
      totalDescentM: Value(totalDescentM),
      startLat: startLat == null && nullToAbsent
          ? const Value.absent()
          : Value(startLat),
      startLng: startLng == null && nullToAbsent
          ? const Value.absent()
          : Value(startLng),
      endLat:
          endLat == null && nullToAbsent ? const Value.absent() : Value(endLat),
      endLng:
          endLng == null && nullToAbsent ? const Value.absent() : Value(endLng),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      tag: tag == null && nullToAbsent ? const Value.absent() : Value(tag),
    );
  }

  factory RideSessionRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RideSessionRow(
      id: serializer.fromJson<String>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      distanceMeters: serializer.fromJson<double>(json['distanceMeters']),
      movingTimeSeconds: serializer.fromJson<int>(json['movingTimeSeconds']),
      totalTimeSeconds: serializer.fromJson<int>(json['totalTimeSeconds']),
      maxSpeedKmh: serializer.fromJson<double>(json['maxSpeedKmh']),
      avgSpeedKmh: serializer.fromJson<double>(json['avgSpeedKmh']),
      maxLeanAngleDeg: serializer.fromJson<double>(json['maxLeanAngleDeg']),
      maxGForce: serializer.fromJson<double>(json['maxGForce']),
      totalAscentM: serializer.fromJson<double>(json['totalAscentM']),
      totalDescentM: serializer.fromJson<double>(json['totalDescentM']),
      startLat: serializer.fromJson<double?>(json['startLat']),
      startLng: serializer.fromJson<double?>(json['startLng']),
      endLat: serializer.fromJson<double?>(json['endLat']),
      endLng: serializer.fromJson<double?>(json['endLng']),
      notes: serializer.fromJson<String?>(json['notes']),
      tag: serializer.fromJson<String?>(json['tag']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'distanceMeters': serializer.toJson<double>(distanceMeters),
      'movingTimeSeconds': serializer.toJson<int>(movingTimeSeconds),
      'totalTimeSeconds': serializer.toJson<int>(totalTimeSeconds),
      'maxSpeedKmh': serializer.toJson<double>(maxSpeedKmh),
      'avgSpeedKmh': serializer.toJson<double>(avgSpeedKmh),
      'maxLeanAngleDeg': serializer.toJson<double>(maxLeanAngleDeg),
      'maxGForce': serializer.toJson<double>(maxGForce),
      'totalAscentM': serializer.toJson<double>(totalAscentM),
      'totalDescentM': serializer.toJson<double>(totalDescentM),
      'startLat': serializer.toJson<double?>(startLat),
      'startLng': serializer.toJson<double?>(startLng),
      'endLat': serializer.toJson<double?>(endLat),
      'endLng': serializer.toJson<double?>(endLng),
      'notes': serializer.toJson<String?>(notes),
      'tag': serializer.toJson<String?>(tag),
    };
  }

  RideSessionRow copyWith(
          {String? id,
          DateTime? startedAt,
          Value<DateTime?> endedAt = const Value.absent(),
          double? distanceMeters,
          int? movingTimeSeconds,
          int? totalTimeSeconds,
          double? maxSpeedKmh,
          double? avgSpeedKmh,
          double? maxLeanAngleDeg,
          double? maxGForce,
          double? totalAscentM,
          double? totalDescentM,
          Value<double?> startLat = const Value.absent(),
          Value<double?> startLng = const Value.absent(),
          Value<double?> endLat = const Value.absent(),
          Value<double?> endLng = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          Value<String?> tag = const Value.absent()}) =>
      RideSessionRow(
        id: id ?? this.id,
        startedAt: startedAt ?? this.startedAt,
        endedAt: endedAt.present ? endedAt.value : this.endedAt,
        distanceMeters: distanceMeters ?? this.distanceMeters,
        movingTimeSeconds: movingTimeSeconds ?? this.movingTimeSeconds,
        totalTimeSeconds: totalTimeSeconds ?? this.totalTimeSeconds,
        maxSpeedKmh: maxSpeedKmh ?? this.maxSpeedKmh,
        avgSpeedKmh: avgSpeedKmh ?? this.avgSpeedKmh,
        maxLeanAngleDeg: maxLeanAngleDeg ?? this.maxLeanAngleDeg,
        maxGForce: maxGForce ?? this.maxGForce,
        totalAscentM: totalAscentM ?? this.totalAscentM,
        totalDescentM: totalDescentM ?? this.totalDescentM,
        startLat: startLat.present ? startLat.value : this.startLat,
        startLng: startLng.present ? startLng.value : this.startLng,
        endLat: endLat.present ? endLat.value : this.endLat,
        endLng: endLng.present ? endLng.value : this.endLng,
        notes: notes.present ? notes.value : this.notes,
        tag: tag.present ? tag.value : this.tag,
      );
  RideSessionRow copyWithCompanion(RideSessionsCompanion data) {
    return RideSessionRow(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      movingTimeSeconds: data.movingTimeSeconds.present
          ? data.movingTimeSeconds.value
          : this.movingTimeSeconds,
      totalTimeSeconds: data.totalTimeSeconds.present
          ? data.totalTimeSeconds.value
          : this.totalTimeSeconds,
      maxSpeedKmh:
          data.maxSpeedKmh.present ? data.maxSpeedKmh.value : this.maxSpeedKmh,
      avgSpeedKmh:
          data.avgSpeedKmh.present ? data.avgSpeedKmh.value : this.avgSpeedKmh,
      maxLeanAngleDeg: data.maxLeanAngleDeg.present
          ? data.maxLeanAngleDeg.value
          : this.maxLeanAngleDeg,
      maxGForce: data.maxGForce.present ? data.maxGForce.value : this.maxGForce,
      totalAscentM: data.totalAscentM.present
          ? data.totalAscentM.value
          : this.totalAscentM,
      totalDescentM: data.totalDescentM.present
          ? data.totalDescentM.value
          : this.totalDescentM,
      startLat: data.startLat.present ? data.startLat.value : this.startLat,
      startLng: data.startLng.present ? data.startLng.value : this.startLng,
      endLat: data.endLat.present ? data.endLat.value : this.endLat,
      endLng: data.endLng.present ? data.endLng.value : this.endLng,
      notes: data.notes.present ? data.notes.value : this.notes,
      tag: data.tag.present ? data.tag.value : this.tag,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RideSessionRow(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('movingTimeSeconds: $movingTimeSeconds, ')
          ..write('totalTimeSeconds: $totalTimeSeconds, ')
          ..write('maxSpeedKmh: $maxSpeedKmh, ')
          ..write('avgSpeedKmh: $avgSpeedKmh, ')
          ..write('maxLeanAngleDeg: $maxLeanAngleDeg, ')
          ..write('maxGForce: $maxGForce, ')
          ..write('totalAscentM: $totalAscentM, ')
          ..write('totalDescentM: $totalDescentM, ')
          ..write('startLat: $startLat, ')
          ..write('startLng: $startLng, ')
          ..write('endLat: $endLat, ')
          ..write('endLng: $endLng, ')
          ..write('notes: $notes, ')
          ..write('tag: $tag')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      startedAt,
      endedAt,
      distanceMeters,
      movingTimeSeconds,
      totalTimeSeconds,
      maxSpeedKmh,
      avgSpeedKmh,
      maxLeanAngleDeg,
      maxGForce,
      totalAscentM,
      totalDescentM,
      startLat,
      startLng,
      endLat,
      endLng,
      notes,
      tag);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RideSessionRow &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.distanceMeters == this.distanceMeters &&
          other.movingTimeSeconds == this.movingTimeSeconds &&
          other.totalTimeSeconds == this.totalTimeSeconds &&
          other.maxSpeedKmh == this.maxSpeedKmh &&
          other.avgSpeedKmh == this.avgSpeedKmh &&
          other.maxLeanAngleDeg == this.maxLeanAngleDeg &&
          other.maxGForce == this.maxGForce &&
          other.totalAscentM == this.totalAscentM &&
          other.totalDescentM == this.totalDescentM &&
          other.startLat == this.startLat &&
          other.startLng == this.startLng &&
          other.endLat == this.endLat &&
          other.endLng == this.endLng &&
          other.notes == this.notes &&
          other.tag == this.tag);
}

class RideSessionsCompanion extends UpdateCompanion<RideSessionRow> {
  final Value<String> id;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<double> distanceMeters;
  final Value<int> movingTimeSeconds;
  final Value<int> totalTimeSeconds;
  final Value<double> maxSpeedKmh;
  final Value<double> avgSpeedKmh;
  final Value<double> maxLeanAngleDeg;
  final Value<double> maxGForce;
  final Value<double> totalAscentM;
  final Value<double> totalDescentM;
  final Value<double?> startLat;
  final Value<double?> startLng;
  final Value<double?> endLat;
  final Value<double?> endLng;
  final Value<String?> notes;
  final Value<String?> tag;
  final Value<int> rowid;
  const RideSessionsCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.movingTimeSeconds = const Value.absent(),
    this.totalTimeSeconds = const Value.absent(),
    this.maxSpeedKmh = const Value.absent(),
    this.avgSpeedKmh = const Value.absent(),
    this.maxLeanAngleDeg = const Value.absent(),
    this.maxGForce = const Value.absent(),
    this.totalAscentM = const Value.absent(),
    this.totalDescentM = const Value.absent(),
    this.startLat = const Value.absent(),
    this.startLng = const Value.absent(),
    this.endLat = const Value.absent(),
    this.endLng = const Value.absent(),
    this.notes = const Value.absent(),
    this.tag = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RideSessionsCompanion.insert({
    required String id,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.movingTimeSeconds = const Value.absent(),
    this.totalTimeSeconds = const Value.absent(),
    this.maxSpeedKmh = const Value.absent(),
    this.avgSpeedKmh = const Value.absent(),
    this.maxLeanAngleDeg = const Value.absent(),
    this.maxGForce = const Value.absent(),
    this.totalAscentM = const Value.absent(),
    this.totalDescentM = const Value.absent(),
    this.startLat = const Value.absent(),
    this.startLng = const Value.absent(),
    this.endLat = const Value.absent(),
    this.endLng = const Value.absent(),
    this.notes = const Value.absent(),
    this.tag = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        startedAt = Value(startedAt);
  static Insertable<RideSessionRow> custom({
    Expression<String>? id,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<double>? distanceMeters,
    Expression<int>? movingTimeSeconds,
    Expression<int>? totalTimeSeconds,
    Expression<double>? maxSpeedKmh,
    Expression<double>? avgSpeedKmh,
    Expression<double>? maxLeanAngleDeg,
    Expression<double>? maxGForce,
    Expression<double>? totalAscentM,
    Expression<double>? totalDescentM,
    Expression<double>? startLat,
    Expression<double>? startLng,
    Expression<double>? endLat,
    Expression<double>? endLng,
    Expression<String>? notes,
    Expression<String>? tag,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (movingTimeSeconds != null) 'moving_time_seconds': movingTimeSeconds,
      if (totalTimeSeconds != null) 'total_time_seconds': totalTimeSeconds,
      if (maxSpeedKmh != null) 'max_speed_kmh': maxSpeedKmh,
      if (avgSpeedKmh != null) 'avg_speed_kmh': avgSpeedKmh,
      if (maxLeanAngleDeg != null) 'max_lean_angle_deg': maxLeanAngleDeg,
      if (maxGForce != null) 'max_g_force': maxGForce,
      if (totalAscentM != null) 'total_ascent_m': totalAscentM,
      if (totalDescentM != null) 'total_descent_m': totalDescentM,
      if (startLat != null) 'start_lat': startLat,
      if (startLng != null) 'start_lng': startLng,
      if (endLat != null) 'end_lat': endLat,
      if (endLng != null) 'end_lng': endLng,
      if (notes != null) 'notes': notes,
      if (tag != null) 'tag': tag,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RideSessionsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? startedAt,
      Value<DateTime?>? endedAt,
      Value<double>? distanceMeters,
      Value<int>? movingTimeSeconds,
      Value<int>? totalTimeSeconds,
      Value<double>? maxSpeedKmh,
      Value<double>? avgSpeedKmh,
      Value<double>? maxLeanAngleDeg,
      Value<double>? maxGForce,
      Value<double>? totalAscentM,
      Value<double>? totalDescentM,
      Value<double?>? startLat,
      Value<double?>? startLng,
      Value<double?>? endLat,
      Value<double?>? endLng,
      Value<String?>? notes,
      Value<String?>? tag,
      Value<int>? rowid}) {
    return RideSessionsCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      movingTimeSeconds: movingTimeSeconds ?? this.movingTimeSeconds,
      totalTimeSeconds: totalTimeSeconds ?? this.totalTimeSeconds,
      maxSpeedKmh: maxSpeedKmh ?? this.maxSpeedKmh,
      avgSpeedKmh: avgSpeedKmh ?? this.avgSpeedKmh,
      maxLeanAngleDeg: maxLeanAngleDeg ?? this.maxLeanAngleDeg,
      maxGForce: maxGForce ?? this.maxGForce,
      totalAscentM: totalAscentM ?? this.totalAscentM,
      totalDescentM: totalDescentM ?? this.totalDescentM,
      startLat: startLat ?? this.startLat,
      startLng: startLng ?? this.startLng,
      endLat: endLat ?? this.endLat,
      endLng: endLng ?? this.endLng,
      notes: notes ?? this.notes,
      tag: tag ?? this.tag,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<double>(distanceMeters.value);
    }
    if (movingTimeSeconds.present) {
      map['moving_time_seconds'] = Variable<int>(movingTimeSeconds.value);
    }
    if (totalTimeSeconds.present) {
      map['total_time_seconds'] = Variable<int>(totalTimeSeconds.value);
    }
    if (maxSpeedKmh.present) {
      map['max_speed_kmh'] = Variable<double>(maxSpeedKmh.value);
    }
    if (avgSpeedKmh.present) {
      map['avg_speed_kmh'] = Variable<double>(avgSpeedKmh.value);
    }
    if (maxLeanAngleDeg.present) {
      map['max_lean_angle_deg'] = Variable<double>(maxLeanAngleDeg.value);
    }
    if (maxGForce.present) {
      map['max_g_force'] = Variable<double>(maxGForce.value);
    }
    if (totalAscentM.present) {
      map['total_ascent_m'] = Variable<double>(totalAscentM.value);
    }
    if (totalDescentM.present) {
      map['total_descent_m'] = Variable<double>(totalDescentM.value);
    }
    if (startLat.present) {
      map['start_lat'] = Variable<double>(startLat.value);
    }
    if (startLng.present) {
      map['start_lng'] = Variable<double>(startLng.value);
    }
    if (endLat.present) {
      map['end_lat'] = Variable<double>(endLat.value);
    }
    if (endLng.present) {
      map['end_lng'] = Variable<double>(endLng.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RideSessionsCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('movingTimeSeconds: $movingTimeSeconds, ')
          ..write('totalTimeSeconds: $totalTimeSeconds, ')
          ..write('maxSpeedKmh: $maxSpeedKmh, ')
          ..write('avgSpeedKmh: $avgSpeedKmh, ')
          ..write('maxLeanAngleDeg: $maxLeanAngleDeg, ')
          ..write('maxGForce: $maxGForce, ')
          ..write('totalAscentM: $totalAscentM, ')
          ..write('totalDescentM: $totalDescentM, ')
          ..write('startLat: $startLat, ')
          ..write('startLng: $startLng, ')
          ..write('endLat: $endLat, ')
          ..write('endLng: $endLng, ')
          ..write('notes: $notes, ')
          ..write('tag: $tag, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TelemetryPointsTable extends TelemetryPoints
    with TableInfo<$TelemetryPointsTable, TelemetryPointRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TelemetryPointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _sessionIdMeta =
      const VerificationMeta('sessionId');
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
      'session_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES ride_sessions (id)'));
  static const VerificationMeta _timestampMsMeta =
      const VerificationMeta('timestampMs');
  @override
  late final GeneratedColumn<int> timestampMs = GeneratedColumn<int>(
      'timestamp_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _altitudeMMeta =
      const VerificationMeta('altitudeM');
  @override
  late final GeneratedColumn<double> altitudeM = GeneratedColumn<double>(
      'altitude_m', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _speedKmhMeta =
      const VerificationMeta('speedKmh');
  @override
  late final GeneratedColumn<double> speedKmh = GeneratedColumn<double>(
      'speed_kmh', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _headingDegMeta =
      const VerificationMeta('headingDeg');
  @override
  late final GeneratedColumn<double> headingDeg = GeneratedColumn<double>(
      'heading_deg', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _leanAngleDegMeta =
      const VerificationMeta('leanAngleDeg');
  @override
  late final GeneratedColumn<double> leanAngleDeg = GeneratedColumn<double>(
      'lean_angle_deg', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _pitchAngleDegMeta =
      const VerificationMeta('pitchAngleDeg');
  @override
  late final GeneratedColumn<double> pitchAngleDeg = GeneratedColumn<double>(
      'pitch_angle_deg', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _accelLongGMeta =
      const VerificationMeta('accelLongG');
  @override
  late final GeneratedColumn<double> accelLongG = GeneratedColumn<double>(
      'accel_long_g', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _accelLatGMeta =
      const VerificationMeta('accelLatG');
  @override
  late final GeneratedColumn<double> accelLatG = GeneratedColumn<double>(
      'accel_lat_g', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _gpsAccuracyMMeta =
      const VerificationMeta('gpsAccuracyM');
  @override
  late final GeneratedColumn<double> gpsAccuracyM = GeneratedColumn<double>(
      'gps_accuracy_m', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        sessionId,
        timestampMs,
        latitude,
        longitude,
        altitudeM,
        speedKmh,
        headingDeg,
        leanAngleDeg,
        pitchAngleDeg,
        accelLongG,
        accelLatG,
        gpsAccuracyM
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'telemetry_points';
  @override
  VerificationContext validateIntegrity(Insertable<TelemetryPointRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(_sessionIdMeta,
          sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta));
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('timestamp_ms')) {
      context.handle(
          _timestampMsMeta,
          timestampMs.isAcceptableOrUnknown(
              data['timestamp_ms']!, _timestampMsMeta));
    } else if (isInserting) {
      context.missing(_timestampMsMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('altitude_m')) {
      context.handle(_altitudeMMeta,
          altitudeM.isAcceptableOrUnknown(data['altitude_m']!, _altitudeMMeta));
    } else if (isInserting) {
      context.missing(_altitudeMMeta);
    }
    if (data.containsKey('speed_kmh')) {
      context.handle(_speedKmhMeta,
          speedKmh.isAcceptableOrUnknown(data['speed_kmh']!, _speedKmhMeta));
    } else if (isInserting) {
      context.missing(_speedKmhMeta);
    }
    if (data.containsKey('heading_deg')) {
      context.handle(
          _headingDegMeta,
          headingDeg.isAcceptableOrUnknown(
              data['heading_deg']!, _headingDegMeta));
    } else if (isInserting) {
      context.missing(_headingDegMeta);
    }
    if (data.containsKey('lean_angle_deg')) {
      context.handle(
          _leanAngleDegMeta,
          leanAngleDeg.isAcceptableOrUnknown(
              data['lean_angle_deg']!, _leanAngleDegMeta));
    } else if (isInserting) {
      context.missing(_leanAngleDegMeta);
    }
    if (data.containsKey('pitch_angle_deg')) {
      context.handle(
          _pitchAngleDegMeta,
          pitchAngleDeg.isAcceptableOrUnknown(
              data['pitch_angle_deg']!, _pitchAngleDegMeta));
    } else if (isInserting) {
      context.missing(_pitchAngleDegMeta);
    }
    if (data.containsKey('accel_long_g')) {
      context.handle(
          _accelLongGMeta,
          accelLongG.isAcceptableOrUnknown(
              data['accel_long_g']!, _accelLongGMeta));
    } else if (isInserting) {
      context.missing(_accelLongGMeta);
    }
    if (data.containsKey('accel_lat_g')) {
      context.handle(
          _accelLatGMeta,
          accelLatG.isAcceptableOrUnknown(
              data['accel_lat_g']!, _accelLatGMeta));
    } else if (isInserting) {
      context.missing(_accelLatGMeta);
    }
    if (data.containsKey('gps_accuracy_m')) {
      context.handle(
          _gpsAccuracyMMeta,
          gpsAccuracyM.isAcceptableOrUnknown(
              data['gps_accuracy_m']!, _gpsAccuracyMMeta));
    } else if (isInserting) {
      context.missing(_gpsAccuracyMMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TelemetryPointRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TelemetryPointRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      sessionId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}session_id'])!,
      timestampMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}timestamp_ms'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude'])!,
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude'])!,
      altitudeM: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}altitude_m'])!,
      speedKmh: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}speed_kmh'])!,
      headingDeg: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}heading_deg'])!,
      leanAngleDeg: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}lean_angle_deg'])!,
      pitchAngleDeg: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}pitch_angle_deg'])!,
      accelLongG: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}accel_long_g'])!,
      accelLatG: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}accel_lat_g'])!,
      gpsAccuracyM: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}gps_accuracy_m'])!,
    );
  }

  @override
  $TelemetryPointsTable createAlias(String alias) {
    return $TelemetryPointsTable(attachedDatabase, alias);
  }
}

class TelemetryPointRow extends DataClass
    implements Insertable<TelemetryPointRow> {
  final int id;

  /// Foreign key → ride_sessions.id.
  final String sessionId;

  /// Unix epoch in milliseconds.
  final int timestampMs;
  final double latitude;
  final double longitude;
  final double altitudeM;
  final double speedKmh;
  final double headingDeg;
  final double leanAngleDeg;
  final double pitchAngleDeg;
  final double accelLongG;
  final double accelLatG;
  final double gpsAccuracyM;
  const TelemetryPointRow(
      {required this.id,
      required this.sessionId,
      required this.timestampMs,
      required this.latitude,
      required this.longitude,
      required this.altitudeM,
      required this.speedKmh,
      required this.headingDeg,
      required this.leanAngleDeg,
      required this.pitchAngleDeg,
      required this.accelLongG,
      required this.accelLatG,
      required this.gpsAccuracyM});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['timestamp_ms'] = Variable<int>(timestampMs);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['altitude_m'] = Variable<double>(altitudeM);
    map['speed_kmh'] = Variable<double>(speedKmh);
    map['heading_deg'] = Variable<double>(headingDeg);
    map['lean_angle_deg'] = Variable<double>(leanAngleDeg);
    map['pitch_angle_deg'] = Variable<double>(pitchAngleDeg);
    map['accel_long_g'] = Variable<double>(accelLongG);
    map['accel_lat_g'] = Variable<double>(accelLatG);
    map['gps_accuracy_m'] = Variable<double>(gpsAccuracyM);
    return map;
  }

  TelemetryPointsCompanion toCompanion(bool nullToAbsent) {
    return TelemetryPointsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      timestampMs: Value(timestampMs),
      latitude: Value(latitude),
      longitude: Value(longitude),
      altitudeM: Value(altitudeM),
      speedKmh: Value(speedKmh),
      headingDeg: Value(headingDeg),
      leanAngleDeg: Value(leanAngleDeg),
      pitchAngleDeg: Value(pitchAngleDeg),
      accelLongG: Value(accelLongG),
      accelLatG: Value(accelLatG),
      gpsAccuracyM: Value(gpsAccuracyM),
    );
  }

  factory TelemetryPointRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TelemetryPointRow(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      timestampMs: serializer.fromJson<int>(json['timestampMs']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      altitudeM: serializer.fromJson<double>(json['altitudeM']),
      speedKmh: serializer.fromJson<double>(json['speedKmh']),
      headingDeg: serializer.fromJson<double>(json['headingDeg']),
      leanAngleDeg: serializer.fromJson<double>(json['leanAngleDeg']),
      pitchAngleDeg: serializer.fromJson<double>(json['pitchAngleDeg']),
      accelLongG: serializer.fromJson<double>(json['accelLongG']),
      accelLatG: serializer.fromJson<double>(json['accelLatG']),
      gpsAccuracyM: serializer.fromJson<double>(json['gpsAccuracyM']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'timestampMs': serializer.toJson<int>(timestampMs),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'altitudeM': serializer.toJson<double>(altitudeM),
      'speedKmh': serializer.toJson<double>(speedKmh),
      'headingDeg': serializer.toJson<double>(headingDeg),
      'leanAngleDeg': serializer.toJson<double>(leanAngleDeg),
      'pitchAngleDeg': serializer.toJson<double>(pitchAngleDeg),
      'accelLongG': serializer.toJson<double>(accelLongG),
      'accelLatG': serializer.toJson<double>(accelLatG),
      'gpsAccuracyM': serializer.toJson<double>(gpsAccuracyM),
    };
  }

  TelemetryPointRow copyWith(
          {int? id,
          String? sessionId,
          int? timestampMs,
          double? latitude,
          double? longitude,
          double? altitudeM,
          double? speedKmh,
          double? headingDeg,
          double? leanAngleDeg,
          double? pitchAngleDeg,
          double? accelLongG,
          double? accelLatG,
          double? gpsAccuracyM}) =>
      TelemetryPointRow(
        id: id ?? this.id,
        sessionId: sessionId ?? this.sessionId,
        timestampMs: timestampMs ?? this.timestampMs,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        altitudeM: altitudeM ?? this.altitudeM,
        speedKmh: speedKmh ?? this.speedKmh,
        headingDeg: headingDeg ?? this.headingDeg,
        leanAngleDeg: leanAngleDeg ?? this.leanAngleDeg,
        pitchAngleDeg: pitchAngleDeg ?? this.pitchAngleDeg,
        accelLongG: accelLongG ?? this.accelLongG,
        accelLatG: accelLatG ?? this.accelLatG,
        gpsAccuracyM: gpsAccuracyM ?? this.gpsAccuracyM,
      );
  TelemetryPointRow copyWithCompanion(TelemetryPointsCompanion data) {
    return TelemetryPointRow(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      timestampMs:
          data.timestampMs.present ? data.timestampMs.value : this.timestampMs,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      altitudeM: data.altitudeM.present ? data.altitudeM.value : this.altitudeM,
      speedKmh: data.speedKmh.present ? data.speedKmh.value : this.speedKmh,
      headingDeg:
          data.headingDeg.present ? data.headingDeg.value : this.headingDeg,
      leanAngleDeg: data.leanAngleDeg.present
          ? data.leanAngleDeg.value
          : this.leanAngleDeg,
      pitchAngleDeg: data.pitchAngleDeg.present
          ? data.pitchAngleDeg.value
          : this.pitchAngleDeg,
      accelLongG:
          data.accelLongG.present ? data.accelLongG.value : this.accelLongG,
      accelLatG: data.accelLatG.present ? data.accelLatG.value : this.accelLatG,
      gpsAccuracyM: data.gpsAccuracyM.present
          ? data.gpsAccuracyM.value
          : this.gpsAccuracyM,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TelemetryPointRow(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitudeM: $altitudeM, ')
          ..write('speedKmh: $speedKmh, ')
          ..write('headingDeg: $headingDeg, ')
          ..write('leanAngleDeg: $leanAngleDeg, ')
          ..write('pitchAngleDeg: $pitchAngleDeg, ')
          ..write('accelLongG: $accelLongG, ')
          ..write('accelLatG: $accelLatG, ')
          ..write('gpsAccuracyM: $gpsAccuracyM')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      sessionId,
      timestampMs,
      latitude,
      longitude,
      altitudeM,
      speedKmh,
      headingDeg,
      leanAngleDeg,
      pitchAngleDeg,
      accelLongG,
      accelLatG,
      gpsAccuracyM);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TelemetryPointRow &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.timestampMs == this.timestampMs &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.altitudeM == this.altitudeM &&
          other.speedKmh == this.speedKmh &&
          other.headingDeg == this.headingDeg &&
          other.leanAngleDeg == this.leanAngleDeg &&
          other.pitchAngleDeg == this.pitchAngleDeg &&
          other.accelLongG == this.accelLongG &&
          other.accelLatG == this.accelLatG &&
          other.gpsAccuracyM == this.gpsAccuracyM);
}

class TelemetryPointsCompanion extends UpdateCompanion<TelemetryPointRow> {
  final Value<int> id;
  final Value<String> sessionId;
  final Value<int> timestampMs;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double> altitudeM;
  final Value<double> speedKmh;
  final Value<double> headingDeg;
  final Value<double> leanAngleDeg;
  final Value<double> pitchAngleDeg;
  final Value<double> accelLongG;
  final Value<double> accelLatG;
  final Value<double> gpsAccuracyM;
  const TelemetryPointsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.timestampMs = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.altitudeM = const Value.absent(),
    this.speedKmh = const Value.absent(),
    this.headingDeg = const Value.absent(),
    this.leanAngleDeg = const Value.absent(),
    this.pitchAngleDeg = const Value.absent(),
    this.accelLongG = const Value.absent(),
    this.accelLatG = const Value.absent(),
    this.gpsAccuracyM = const Value.absent(),
  });
  TelemetryPointsCompanion.insert({
    this.id = const Value.absent(),
    required String sessionId,
    required int timestampMs,
    required double latitude,
    required double longitude,
    required double altitudeM,
    required double speedKmh,
    required double headingDeg,
    required double leanAngleDeg,
    required double pitchAngleDeg,
    required double accelLongG,
    required double accelLatG,
    required double gpsAccuracyM,
  })  : sessionId = Value(sessionId),
        timestampMs = Value(timestampMs),
        latitude = Value(latitude),
        longitude = Value(longitude),
        altitudeM = Value(altitudeM),
        speedKmh = Value(speedKmh),
        headingDeg = Value(headingDeg),
        leanAngleDeg = Value(leanAngleDeg),
        pitchAngleDeg = Value(pitchAngleDeg),
        accelLongG = Value(accelLongG),
        accelLatG = Value(accelLatG),
        gpsAccuracyM = Value(gpsAccuracyM);
  static Insertable<TelemetryPointRow> custom({
    Expression<int>? id,
    Expression<String>? sessionId,
    Expression<int>? timestampMs,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? altitudeM,
    Expression<double>? speedKmh,
    Expression<double>? headingDeg,
    Expression<double>? leanAngleDeg,
    Expression<double>? pitchAngleDeg,
    Expression<double>? accelLongG,
    Expression<double>? accelLatG,
    Expression<double>? gpsAccuracyM,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (timestampMs != null) 'timestamp_ms': timestampMs,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (altitudeM != null) 'altitude_m': altitudeM,
      if (speedKmh != null) 'speed_kmh': speedKmh,
      if (headingDeg != null) 'heading_deg': headingDeg,
      if (leanAngleDeg != null) 'lean_angle_deg': leanAngleDeg,
      if (pitchAngleDeg != null) 'pitch_angle_deg': pitchAngleDeg,
      if (accelLongG != null) 'accel_long_g': accelLongG,
      if (accelLatG != null) 'accel_lat_g': accelLatG,
      if (gpsAccuracyM != null) 'gps_accuracy_m': gpsAccuracyM,
    });
  }

  TelemetryPointsCompanion copyWith(
      {Value<int>? id,
      Value<String>? sessionId,
      Value<int>? timestampMs,
      Value<double>? latitude,
      Value<double>? longitude,
      Value<double>? altitudeM,
      Value<double>? speedKmh,
      Value<double>? headingDeg,
      Value<double>? leanAngleDeg,
      Value<double>? pitchAngleDeg,
      Value<double>? accelLongG,
      Value<double>? accelLatG,
      Value<double>? gpsAccuracyM}) {
    return TelemetryPointsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      timestampMs: timestampMs ?? this.timestampMs,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitudeM: altitudeM ?? this.altitudeM,
      speedKmh: speedKmh ?? this.speedKmh,
      headingDeg: headingDeg ?? this.headingDeg,
      leanAngleDeg: leanAngleDeg ?? this.leanAngleDeg,
      pitchAngleDeg: pitchAngleDeg ?? this.pitchAngleDeg,
      accelLongG: accelLongG ?? this.accelLongG,
      accelLatG: accelLatG ?? this.accelLatG,
      gpsAccuracyM: gpsAccuracyM ?? this.gpsAccuracyM,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (timestampMs.present) {
      map['timestamp_ms'] = Variable<int>(timestampMs.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (altitudeM.present) {
      map['altitude_m'] = Variable<double>(altitudeM.value);
    }
    if (speedKmh.present) {
      map['speed_kmh'] = Variable<double>(speedKmh.value);
    }
    if (headingDeg.present) {
      map['heading_deg'] = Variable<double>(headingDeg.value);
    }
    if (leanAngleDeg.present) {
      map['lean_angle_deg'] = Variable<double>(leanAngleDeg.value);
    }
    if (pitchAngleDeg.present) {
      map['pitch_angle_deg'] = Variable<double>(pitchAngleDeg.value);
    }
    if (accelLongG.present) {
      map['accel_long_g'] = Variable<double>(accelLongG.value);
    }
    if (accelLatG.present) {
      map['accel_lat_g'] = Variable<double>(accelLatG.value);
    }
    if (gpsAccuracyM.present) {
      map['gps_accuracy_m'] = Variable<double>(gpsAccuracyM.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TelemetryPointsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('timestampMs: $timestampMs, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitudeM: $altitudeM, ')
          ..write('speedKmh: $speedKmh, ')
          ..write('headingDeg: $headingDeg, ')
          ..write('leanAngleDeg: $leanAngleDeg, ')
          ..write('pitchAngleDeg: $pitchAngleDeg, ')
          ..write('accelLongG: $accelLongG, ')
          ..write('accelLatG: $accelLatG, ')
          ..write('gpsAccuracyM: $gpsAccuracyM')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RideSessionsTable rideSessions = $RideSessionsTable(this);
  late final $TelemetryPointsTable telemetryPoints =
      $TelemetryPointsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [rideSessions, telemetryPoints];
}

typedef $$RideSessionsTableCreateCompanionBuilder = RideSessionsCompanion
    Function({
  required String id,
  required DateTime startedAt,
  Value<DateTime?> endedAt,
  Value<double> distanceMeters,
  Value<int> movingTimeSeconds,
  Value<int> totalTimeSeconds,
  Value<double> maxSpeedKmh,
  Value<double> avgSpeedKmh,
  Value<double> maxLeanAngleDeg,
  Value<double> maxGForce,
  Value<double> totalAscentM,
  Value<double> totalDescentM,
  Value<double?> startLat,
  Value<double?> startLng,
  Value<double?> endLat,
  Value<double?> endLng,
  Value<String?> notes,
  Value<String?> tag,
  Value<int> rowid,
});
typedef $$RideSessionsTableUpdateCompanionBuilder = RideSessionsCompanion
    Function({
  Value<String> id,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<double> distanceMeters,
  Value<int> movingTimeSeconds,
  Value<int> totalTimeSeconds,
  Value<double> maxSpeedKmh,
  Value<double> avgSpeedKmh,
  Value<double> maxLeanAngleDeg,
  Value<double> maxGForce,
  Value<double> totalAscentM,
  Value<double> totalDescentM,
  Value<double?> startLat,
  Value<double?> startLng,
  Value<double?> endLat,
  Value<double?> endLng,
  Value<String?> notes,
  Value<String?> tag,
  Value<int> rowid,
});

final class $$RideSessionsTableReferences
    extends BaseReferences<_$AppDatabase, $RideSessionsTable, RideSessionRow> {
  $$RideSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TelemetryPointsTable, List<TelemetryPointRow>>
      _telemetryPointsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.telemetryPoints,
              aliasName: $_aliasNameGenerator(
                  db.rideSessions.id, db.telemetryPoints.sessionId));

  $$TelemetryPointsTableProcessedTableManager get telemetryPointsRefs {
    final manager = $$TelemetryPointsTableTableManager(
            $_db, $_db.telemetryPoints)
        .filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_telemetryPointsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$RideSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $RideSessionsTable> {
  $$RideSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get movingTimeSeconds => $composableBuilder(
      column: $table.movingTimeSeconds,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalTimeSeconds => $composableBuilder(
      column: $table.totalTimeSeconds,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get maxSpeedKmh => $composableBuilder(
      column: $table.maxSpeedKmh, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get avgSpeedKmh => $composableBuilder(
      column: $table.avgSpeedKmh, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get maxLeanAngleDeg => $composableBuilder(
      column: $table.maxLeanAngleDeg,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get maxGForce => $composableBuilder(
      column: $table.maxGForce, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalAscentM => $composableBuilder(
      column: $table.totalAscentM, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalDescentM => $composableBuilder(
      column: $table.totalDescentM, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get startLat => $composableBuilder(
      column: $table.startLat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get startLng => $composableBuilder(
      column: $table.startLng, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get endLat => $composableBuilder(
      column: $table.endLat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get endLng => $composableBuilder(
      column: $table.endLng, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tag => $composableBuilder(
      column: $table.tag, builder: (column) => ColumnFilters(column));

  Expression<bool> telemetryPointsRefs(
      Expression<bool> Function($$TelemetryPointsTableFilterComposer f) f) {
    final $$TelemetryPointsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.telemetryPoints,
        getReferencedColumn: (t) => t.sessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TelemetryPointsTableFilterComposer(
              $db: $db,
              $table: $db.telemetryPoints,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RideSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $RideSessionsTable> {
  $$RideSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
      column: $table.endedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get movingTimeSeconds => $composableBuilder(
      column: $table.movingTimeSeconds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalTimeSeconds => $composableBuilder(
      column: $table.totalTimeSeconds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get maxSpeedKmh => $composableBuilder(
      column: $table.maxSpeedKmh, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get avgSpeedKmh => $composableBuilder(
      column: $table.avgSpeedKmh, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get maxLeanAngleDeg => $composableBuilder(
      column: $table.maxLeanAngleDeg,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get maxGForce => $composableBuilder(
      column: $table.maxGForce, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalAscentM => $composableBuilder(
      column: $table.totalAscentM,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalDescentM => $composableBuilder(
      column: $table.totalDescentM,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get startLat => $composableBuilder(
      column: $table.startLat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get startLng => $composableBuilder(
      column: $table.startLng, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get endLat => $composableBuilder(
      column: $table.endLat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get endLng => $composableBuilder(
      column: $table.endLng, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tag => $composableBuilder(
      column: $table.tag, builder: (column) => ColumnOrderings(column));
}

class $$RideSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RideSessionsTable> {
  $$RideSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<double> get distanceMeters => $composableBuilder(
      column: $table.distanceMeters, builder: (column) => column);

  GeneratedColumn<int> get movingTimeSeconds => $composableBuilder(
      column: $table.movingTimeSeconds, builder: (column) => column);

  GeneratedColumn<int> get totalTimeSeconds => $composableBuilder(
      column: $table.totalTimeSeconds, builder: (column) => column);

  GeneratedColumn<double> get maxSpeedKmh => $composableBuilder(
      column: $table.maxSpeedKmh, builder: (column) => column);

  GeneratedColumn<double> get avgSpeedKmh => $composableBuilder(
      column: $table.avgSpeedKmh, builder: (column) => column);

  GeneratedColumn<double> get maxLeanAngleDeg => $composableBuilder(
      column: $table.maxLeanAngleDeg, builder: (column) => column);

  GeneratedColumn<double> get maxGForce =>
      $composableBuilder(column: $table.maxGForce, builder: (column) => column);

  GeneratedColumn<double> get totalAscentM => $composableBuilder(
      column: $table.totalAscentM, builder: (column) => column);

  GeneratedColumn<double> get totalDescentM => $composableBuilder(
      column: $table.totalDescentM, builder: (column) => column);

  GeneratedColumn<double> get startLat =>
      $composableBuilder(column: $table.startLat, builder: (column) => column);

  GeneratedColumn<double> get startLng =>
      $composableBuilder(column: $table.startLng, builder: (column) => column);

  GeneratedColumn<double> get endLat =>
      $composableBuilder(column: $table.endLat, builder: (column) => column);

  GeneratedColumn<double> get endLng =>
      $composableBuilder(column: $table.endLng, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  Expression<T> telemetryPointsRefs<T extends Object>(
      Expression<T> Function($$TelemetryPointsTableAnnotationComposer a) f) {
    final $$TelemetryPointsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.telemetryPoints,
        getReferencedColumn: (t) => t.sessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TelemetryPointsTableAnnotationComposer(
              $db: $db,
              $table: $db.telemetryPoints,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RideSessionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RideSessionsTable,
    RideSessionRow,
    $$RideSessionsTableFilterComposer,
    $$RideSessionsTableOrderingComposer,
    $$RideSessionsTableAnnotationComposer,
    $$RideSessionsTableCreateCompanionBuilder,
    $$RideSessionsTableUpdateCompanionBuilder,
    (RideSessionRow, $$RideSessionsTableReferences),
    RideSessionRow,
    PrefetchHooks Function({bool telemetryPointsRefs})> {
  $$RideSessionsTableTableManager(_$AppDatabase db, $RideSessionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RideSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RideSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RideSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> startedAt = const Value.absent(),
            Value<DateTime?> endedAt = const Value.absent(),
            Value<double> distanceMeters = const Value.absent(),
            Value<int> movingTimeSeconds = const Value.absent(),
            Value<int> totalTimeSeconds = const Value.absent(),
            Value<double> maxSpeedKmh = const Value.absent(),
            Value<double> avgSpeedKmh = const Value.absent(),
            Value<double> maxLeanAngleDeg = const Value.absent(),
            Value<double> maxGForce = const Value.absent(),
            Value<double> totalAscentM = const Value.absent(),
            Value<double> totalDescentM = const Value.absent(),
            Value<double?> startLat = const Value.absent(),
            Value<double?> startLng = const Value.absent(),
            Value<double?> endLat = const Value.absent(),
            Value<double?> endLng = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> tag = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RideSessionsCompanion(
            id: id,
            startedAt: startedAt,
            endedAt: endedAt,
            distanceMeters: distanceMeters,
            movingTimeSeconds: movingTimeSeconds,
            totalTimeSeconds: totalTimeSeconds,
            maxSpeedKmh: maxSpeedKmh,
            avgSpeedKmh: avgSpeedKmh,
            maxLeanAngleDeg: maxLeanAngleDeg,
            maxGForce: maxGForce,
            totalAscentM: totalAscentM,
            totalDescentM: totalDescentM,
            startLat: startLat,
            startLng: startLng,
            endLat: endLat,
            endLng: endLng,
            notes: notes,
            tag: tag,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime startedAt,
            Value<DateTime?> endedAt = const Value.absent(),
            Value<double> distanceMeters = const Value.absent(),
            Value<int> movingTimeSeconds = const Value.absent(),
            Value<int> totalTimeSeconds = const Value.absent(),
            Value<double> maxSpeedKmh = const Value.absent(),
            Value<double> avgSpeedKmh = const Value.absent(),
            Value<double> maxLeanAngleDeg = const Value.absent(),
            Value<double> maxGForce = const Value.absent(),
            Value<double> totalAscentM = const Value.absent(),
            Value<double> totalDescentM = const Value.absent(),
            Value<double?> startLat = const Value.absent(),
            Value<double?> startLng = const Value.absent(),
            Value<double?> endLat = const Value.absent(),
            Value<double?> endLng = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> tag = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RideSessionsCompanion.insert(
            id: id,
            startedAt: startedAt,
            endedAt: endedAt,
            distanceMeters: distanceMeters,
            movingTimeSeconds: movingTimeSeconds,
            totalTimeSeconds: totalTimeSeconds,
            maxSpeedKmh: maxSpeedKmh,
            avgSpeedKmh: avgSpeedKmh,
            maxLeanAngleDeg: maxLeanAngleDeg,
            maxGForce: maxGForce,
            totalAscentM: totalAscentM,
            totalDescentM: totalDescentM,
            startLat: startLat,
            startLng: startLng,
            endLat: endLat,
            endLng: endLng,
            notes: notes,
            tag: tag,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$RideSessionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({telemetryPointsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (telemetryPointsRefs) db.telemetryPoints
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (telemetryPointsRefs)
                    await $_getPrefetchedData<RideSessionRow,
                            $RideSessionsTable, TelemetryPointRow>(
                        currentTable: table,
                        referencedTable: $$RideSessionsTableReferences
                            ._telemetryPointsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RideSessionsTableReferences(db, table, p0)
                                .telemetryPointsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.sessionId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$RideSessionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RideSessionsTable,
    RideSessionRow,
    $$RideSessionsTableFilterComposer,
    $$RideSessionsTableOrderingComposer,
    $$RideSessionsTableAnnotationComposer,
    $$RideSessionsTableCreateCompanionBuilder,
    $$RideSessionsTableUpdateCompanionBuilder,
    (RideSessionRow, $$RideSessionsTableReferences),
    RideSessionRow,
    PrefetchHooks Function({bool telemetryPointsRefs})>;
typedef $$TelemetryPointsTableCreateCompanionBuilder = TelemetryPointsCompanion
    Function({
  Value<int> id,
  required String sessionId,
  required int timestampMs,
  required double latitude,
  required double longitude,
  required double altitudeM,
  required double speedKmh,
  required double headingDeg,
  required double leanAngleDeg,
  required double pitchAngleDeg,
  required double accelLongG,
  required double accelLatG,
  required double gpsAccuracyM,
});
typedef $$TelemetryPointsTableUpdateCompanionBuilder = TelemetryPointsCompanion
    Function({
  Value<int> id,
  Value<String> sessionId,
  Value<int> timestampMs,
  Value<double> latitude,
  Value<double> longitude,
  Value<double> altitudeM,
  Value<double> speedKmh,
  Value<double> headingDeg,
  Value<double> leanAngleDeg,
  Value<double> pitchAngleDeg,
  Value<double> accelLongG,
  Value<double> accelLatG,
  Value<double> gpsAccuracyM,
});

final class $$TelemetryPointsTableReferences extends BaseReferences<
    _$AppDatabase, $TelemetryPointsTable, TelemetryPointRow> {
  $$TelemetryPointsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $RideSessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.rideSessions.createAlias($_aliasNameGenerator(
          db.telemetryPoints.sessionId, db.rideSessions.id));

  $$RideSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$RideSessionsTableTableManager($_db, $_db.rideSessions)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TelemetryPointsTableFilterComposer
    extends Composer<_$AppDatabase, $TelemetryPointsTable> {
  $$TelemetryPointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get timestampMs => $composableBuilder(
      column: $table.timestampMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get altitudeM => $composableBuilder(
      column: $table.altitudeM, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get speedKmh => $composableBuilder(
      column: $table.speedKmh, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get headingDeg => $composableBuilder(
      column: $table.headingDeg, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get leanAngleDeg => $composableBuilder(
      column: $table.leanAngleDeg, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get pitchAngleDeg => $composableBuilder(
      column: $table.pitchAngleDeg, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get accelLongG => $composableBuilder(
      column: $table.accelLongG, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get accelLatG => $composableBuilder(
      column: $table.accelLatG, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get gpsAccuracyM => $composableBuilder(
      column: $table.gpsAccuracyM, builder: (column) => ColumnFilters(column));

  $$RideSessionsTableFilterComposer get sessionId {
    final $$RideSessionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.rideSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RideSessionsTableFilterComposer(
              $db: $db,
              $table: $db.rideSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TelemetryPointsTableOrderingComposer
    extends Composer<_$AppDatabase, $TelemetryPointsTable> {
  $$TelemetryPointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get timestampMs => $composableBuilder(
      column: $table.timestampMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get altitudeM => $composableBuilder(
      column: $table.altitudeM, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get speedKmh => $composableBuilder(
      column: $table.speedKmh, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get headingDeg => $composableBuilder(
      column: $table.headingDeg, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get leanAngleDeg => $composableBuilder(
      column: $table.leanAngleDeg,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get pitchAngleDeg => $composableBuilder(
      column: $table.pitchAngleDeg,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get accelLongG => $composableBuilder(
      column: $table.accelLongG, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get accelLatG => $composableBuilder(
      column: $table.accelLatG, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get gpsAccuracyM => $composableBuilder(
      column: $table.gpsAccuracyM,
      builder: (column) => ColumnOrderings(column));

  $$RideSessionsTableOrderingComposer get sessionId {
    final $$RideSessionsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.rideSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RideSessionsTableOrderingComposer(
              $db: $db,
              $table: $db.rideSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TelemetryPointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TelemetryPointsTable> {
  $$TelemetryPointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get timestampMs => $composableBuilder(
      column: $table.timestampMs, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get altitudeM =>
      $composableBuilder(column: $table.altitudeM, builder: (column) => column);

  GeneratedColumn<double> get speedKmh =>
      $composableBuilder(column: $table.speedKmh, builder: (column) => column);

  GeneratedColumn<double> get headingDeg => $composableBuilder(
      column: $table.headingDeg, builder: (column) => column);

  GeneratedColumn<double> get leanAngleDeg => $composableBuilder(
      column: $table.leanAngleDeg, builder: (column) => column);

  GeneratedColumn<double> get pitchAngleDeg => $composableBuilder(
      column: $table.pitchAngleDeg, builder: (column) => column);

  GeneratedColumn<double> get accelLongG => $composableBuilder(
      column: $table.accelLongG, builder: (column) => column);

  GeneratedColumn<double> get accelLatG =>
      $composableBuilder(column: $table.accelLatG, builder: (column) => column);

  GeneratedColumn<double> get gpsAccuracyM => $composableBuilder(
      column: $table.gpsAccuracyM, builder: (column) => column);

  $$RideSessionsTableAnnotationComposer get sessionId {
    final $$RideSessionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.rideSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RideSessionsTableAnnotationComposer(
              $db: $db,
              $table: $db.rideSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TelemetryPointsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TelemetryPointsTable,
    TelemetryPointRow,
    $$TelemetryPointsTableFilterComposer,
    $$TelemetryPointsTableOrderingComposer,
    $$TelemetryPointsTableAnnotationComposer,
    $$TelemetryPointsTableCreateCompanionBuilder,
    $$TelemetryPointsTableUpdateCompanionBuilder,
    (TelemetryPointRow, $$TelemetryPointsTableReferences),
    TelemetryPointRow,
    PrefetchHooks Function({bool sessionId})> {
  $$TelemetryPointsTableTableManager(
      _$AppDatabase db, $TelemetryPointsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TelemetryPointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TelemetryPointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TelemetryPointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> sessionId = const Value.absent(),
            Value<int> timestampMs = const Value.absent(),
            Value<double> latitude = const Value.absent(),
            Value<double> longitude = const Value.absent(),
            Value<double> altitudeM = const Value.absent(),
            Value<double> speedKmh = const Value.absent(),
            Value<double> headingDeg = const Value.absent(),
            Value<double> leanAngleDeg = const Value.absent(),
            Value<double> pitchAngleDeg = const Value.absent(),
            Value<double> accelLongG = const Value.absent(),
            Value<double> accelLatG = const Value.absent(),
            Value<double> gpsAccuracyM = const Value.absent(),
          }) =>
              TelemetryPointsCompanion(
            id: id,
            sessionId: sessionId,
            timestampMs: timestampMs,
            latitude: latitude,
            longitude: longitude,
            altitudeM: altitudeM,
            speedKmh: speedKmh,
            headingDeg: headingDeg,
            leanAngleDeg: leanAngleDeg,
            pitchAngleDeg: pitchAngleDeg,
            accelLongG: accelLongG,
            accelLatG: accelLatG,
            gpsAccuracyM: gpsAccuracyM,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String sessionId,
            required int timestampMs,
            required double latitude,
            required double longitude,
            required double altitudeM,
            required double speedKmh,
            required double headingDeg,
            required double leanAngleDeg,
            required double pitchAngleDeg,
            required double accelLongG,
            required double accelLatG,
            required double gpsAccuracyM,
          }) =>
              TelemetryPointsCompanion.insert(
            id: id,
            sessionId: sessionId,
            timestampMs: timestampMs,
            latitude: latitude,
            longitude: longitude,
            altitudeM: altitudeM,
            speedKmh: speedKmh,
            headingDeg: headingDeg,
            leanAngleDeg: leanAngleDeg,
            pitchAngleDeg: pitchAngleDeg,
            accelLongG: accelLongG,
            accelLatG: accelLatG,
            gpsAccuracyM: gpsAccuracyM,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$TelemetryPointsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (sessionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sessionId,
                    referencedTable:
                        $$TelemetryPointsTableReferences._sessionIdTable(db),
                    referencedColumn:
                        $$TelemetryPointsTableReferences._sessionIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TelemetryPointsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TelemetryPointsTable,
    TelemetryPointRow,
    $$TelemetryPointsTableFilterComposer,
    $$TelemetryPointsTableOrderingComposer,
    $$TelemetryPointsTableAnnotationComposer,
    $$TelemetryPointsTableCreateCompanionBuilder,
    $$TelemetryPointsTableUpdateCompanionBuilder,
    (TelemetryPointRow, $$TelemetryPointsTableReferences),
    TelemetryPointRow,
    PrefetchHooks Function({bool sessionId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RideSessionsTableTableManager get rideSessions =>
      $$RideSessionsTableTableManager(_db, _db.rideSessions);
  $$TelemetryPointsTableTableManager get telemetryPoints =>
      $$TelemetryPointsTableTableManager(_db, _db.telemetryPoints);
}
