// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drawing_progress.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetDrawingProgressCollection on Isar {
  IsarCollection<DrawingProgress> get drawingProgress => this.collection();
}

const DrawingProgressSchema = CollectionSchema(
  name: r'DrawingProgress',
  id: 3528309910494628043,
  properties: {
    r'catalogItemId': PropertySchema(
      id: 0,
      name: r'catalogItemId',
      type: IsarType.string,
    ),
    r'commandHistoryJson': PropertySchema(
      id: 1,
      name: r'commandHistoryJson',
      type: IsarType.string,
    ),
    r'commandIndex': PropertySchema(
      id: 2,
      name: r'commandIndex',
      type: IsarType.long,
    ),
    r'completionPercentage': PropertySchema(
      id: 3,
      name: r'completionPercentage',
      type: IsarType.double,
    ),
    r'lastModifiedLocal': PropertySchema(
      id: 4,
      name: r'lastModifiedLocal',
      type: IsarType.dateTime,
    ),
    r'overlayStrokesJson': PropertySchema(
      id: 5,
      name: r'overlayStrokesJson',
      type: IsarType.string,
    ),
    r'pathColorsJson': PropertySchema(
      id: 6,
      name: r'pathColorsJson',
      type: IsarType.string,
    )
  },
  estimateSize: _drawingProgressEstimateSize,
  serialize: _drawingProgressSerialize,
  deserialize: _drawingProgressDeserialize,
  deserializeProp: _drawingProgressDeserializeProp,
  idName: r'id',
  indexes: {
    r'catalogItemId': IndexSchema(
      id: 2094992598828618447,
      name: r'catalogItemId',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'catalogItemId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _drawingProgressGetId,
  getLinks: _drawingProgressGetLinks,
  attach: _drawingProgressAttach,
  version: '3.1.0+1',
);

int _drawingProgressEstimateSize(
  DrawingProgress object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catalogItemId.length * 3;
  bytesCount += 3 + object.commandHistoryJson.length * 3;
  bytesCount += 3 + object.overlayStrokesJson.length * 3;
  bytesCount += 3 + object.pathColorsJson.length * 3;
  return bytesCount;
}

void _drawingProgressSerialize(
  DrawingProgress object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.catalogItemId);
  writer.writeString(offsets[1], object.commandHistoryJson);
  writer.writeLong(offsets[2], object.commandIndex);
  writer.writeDouble(offsets[3], object.completionPercentage);
  writer.writeDateTime(offsets[4], object.lastModifiedLocal);
  writer.writeString(offsets[5], object.overlayStrokesJson);
  writer.writeString(offsets[6], object.pathColorsJson);
}

DrawingProgress _drawingProgressDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DrawingProgress();
  object.catalogItemId = reader.readString(offsets[0]);
  object.commandHistoryJson = reader.readString(offsets[1]);
  object.commandIndex = reader.readLong(offsets[2]);
  object.completionPercentage = reader.readDouble(offsets[3]);
  object.id = id;
  object.lastModifiedLocal = reader.readDateTime(offsets[4]);
  object.overlayStrokesJson = reader.readString(offsets[5]);
  object.pathColorsJson = reader.readString(offsets[6]);
  return object;
}

P _drawingProgressDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _drawingProgressGetId(DrawingProgress object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _drawingProgressGetLinks(DrawingProgress object) {
  return [];
}

void _drawingProgressAttach(
    IsarCollection<dynamic> col, Id id, DrawingProgress object) {
  object.id = id;
}

extension DrawingProgressByIndex on IsarCollection<DrawingProgress> {
  Future<DrawingProgress?> getByCatalogItemId(String catalogItemId) {
    return getByIndex(r'catalogItemId', [catalogItemId]);
  }

  DrawingProgress? getByCatalogItemIdSync(String catalogItemId) {
    return getByIndexSync(r'catalogItemId', [catalogItemId]);
  }

  Future<bool> deleteByCatalogItemId(String catalogItemId) {
    return deleteByIndex(r'catalogItemId', [catalogItemId]);
  }

  bool deleteByCatalogItemIdSync(String catalogItemId) {
    return deleteByIndexSync(r'catalogItemId', [catalogItemId]);
  }

  Future<List<DrawingProgress?>> getAllByCatalogItemId(
      List<String> catalogItemIdValues) {
    final values = catalogItemIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'catalogItemId', values);
  }

  List<DrawingProgress?> getAllByCatalogItemIdSync(
      List<String> catalogItemIdValues) {
    final values = catalogItemIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'catalogItemId', values);
  }

  Future<int> deleteAllByCatalogItemId(List<String> catalogItemIdValues) {
    final values = catalogItemIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'catalogItemId', values);
  }

  int deleteAllByCatalogItemIdSync(List<String> catalogItemIdValues) {
    final values = catalogItemIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'catalogItemId', values);
  }

  Future<Id> putByCatalogItemId(DrawingProgress object) {
    return putByIndex(r'catalogItemId', object);
  }

  Id putByCatalogItemIdSync(DrawingProgress object, {bool saveLinks = true}) {
    return putByIndexSync(r'catalogItemId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByCatalogItemId(List<DrawingProgress> objects) {
    return putAllByIndex(r'catalogItemId', objects);
  }

  List<Id> putAllByCatalogItemIdSync(List<DrawingProgress> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'catalogItemId', objects, saveLinks: saveLinks);
  }
}

extension DrawingProgressQueryWhereSort
    on QueryBuilder<DrawingProgress, DrawingProgress, QWhere> {
  QueryBuilder<DrawingProgress, DrawingProgress, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension DrawingProgressQueryWhere
    on QueryBuilder<DrawingProgress, DrawingProgress, QWhereClause> {
  QueryBuilder<DrawingProgress, DrawingProgress, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterWhereClause>
      catalogItemIdEqualTo(String catalogItemId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'catalogItemId',
        value: [catalogItemId],
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterWhereClause>
      catalogItemIdNotEqualTo(String catalogItemId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'catalogItemId',
              lower: [],
              upper: [catalogItemId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'catalogItemId',
              lower: [catalogItemId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'catalogItemId',
              lower: [catalogItemId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'catalogItemId',
              lower: [],
              upper: [catalogItemId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension DrawingProgressQueryFilter
    on QueryBuilder<DrawingProgress, DrawingProgress, QFilterCondition> {
  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      catalogItemIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      catalogItemIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      catalogItemIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      catalogItemIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'catalogItemId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      catalogItemIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      catalogItemIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      catalogItemIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      catalogItemIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'catalogItemId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      catalogItemIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'catalogItemId',
        value: '',
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      catalogItemIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'catalogItemId',
        value: '',
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandHistoryJsonEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'commandHistoryJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandHistoryJsonGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'commandHistoryJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandHistoryJsonLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'commandHistoryJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandHistoryJsonBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'commandHistoryJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandHistoryJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'commandHistoryJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandHistoryJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'commandHistoryJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandHistoryJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'commandHistoryJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandHistoryJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'commandHistoryJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandHistoryJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'commandHistoryJson',
        value: '',
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandHistoryJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'commandHistoryJson',
        value: '',
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandIndexEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'commandIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandIndexGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'commandIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandIndexLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'commandIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      commandIndexBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'commandIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      completionPercentageEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'completionPercentage',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      completionPercentageGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'completionPercentage',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      completionPercentageLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'completionPercentage',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      completionPercentageBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'completionPercentage',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      lastModifiedLocalEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastModifiedLocal',
        value: value,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      lastModifiedLocalGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastModifiedLocal',
        value: value,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      lastModifiedLocalLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastModifiedLocal',
        value: value,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      lastModifiedLocalBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastModifiedLocal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      overlayStrokesJsonEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'overlayStrokesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      overlayStrokesJsonGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'overlayStrokesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      overlayStrokesJsonLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'overlayStrokesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      overlayStrokesJsonBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'overlayStrokesJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      overlayStrokesJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'overlayStrokesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      overlayStrokesJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'overlayStrokesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      overlayStrokesJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'overlayStrokesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      overlayStrokesJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'overlayStrokesJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      overlayStrokesJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'overlayStrokesJson',
        value: '',
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      overlayStrokesJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'overlayStrokesJson',
        value: '',
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      pathColorsJsonEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pathColorsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      pathColorsJsonGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pathColorsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      pathColorsJsonLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pathColorsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      pathColorsJsonBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pathColorsJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      pathColorsJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'pathColorsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      pathColorsJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'pathColorsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      pathColorsJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'pathColorsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      pathColorsJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'pathColorsJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      pathColorsJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pathColorsJson',
        value: '',
      ));
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterFilterCondition>
      pathColorsJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'pathColorsJson',
        value: '',
      ));
    });
  }
}

extension DrawingProgressQueryObject
    on QueryBuilder<DrawingProgress, DrawingProgress, QFilterCondition> {}

extension DrawingProgressQueryLinks
    on QueryBuilder<DrawingProgress, DrawingProgress, QFilterCondition> {}

extension DrawingProgressQuerySortBy
    on QueryBuilder<DrawingProgress, DrawingProgress, QSortBy> {
  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByCatalogItemId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByCatalogItemIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByCommandHistoryJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'commandHistoryJson', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByCommandHistoryJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'commandHistoryJson', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByCommandIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'commandIndex', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByCommandIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'commandIndex', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByCompletionPercentage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionPercentage', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByCompletionPercentageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionPercentage', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByLastModifiedLocal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastModifiedLocal', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByLastModifiedLocalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastModifiedLocal', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByOverlayStrokesJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'overlayStrokesJson', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByOverlayStrokesJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'overlayStrokesJson', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByPathColorsJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pathColorsJson', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      sortByPathColorsJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pathColorsJson', Sort.desc);
    });
  }
}

extension DrawingProgressQuerySortThenBy
    on QueryBuilder<DrawingProgress, DrawingProgress, QSortThenBy> {
  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByCatalogItemId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByCatalogItemIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByCommandHistoryJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'commandHistoryJson', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByCommandHistoryJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'commandHistoryJson', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByCommandIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'commandIndex', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByCommandIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'commandIndex', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByCompletionPercentage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionPercentage', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByCompletionPercentageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'completionPercentage', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByLastModifiedLocal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastModifiedLocal', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByLastModifiedLocalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastModifiedLocal', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByOverlayStrokesJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'overlayStrokesJson', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByOverlayStrokesJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'overlayStrokesJson', Sort.desc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByPathColorsJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pathColorsJson', Sort.asc);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QAfterSortBy>
      thenByPathColorsJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pathColorsJson', Sort.desc);
    });
  }
}

extension DrawingProgressQueryWhereDistinct
    on QueryBuilder<DrawingProgress, DrawingProgress, QDistinct> {
  QueryBuilder<DrawingProgress, DrawingProgress, QDistinct>
      distinctByCatalogItemId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catalogItemId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QDistinct>
      distinctByCommandHistoryJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'commandHistoryJson',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QDistinct>
      distinctByCommandIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'commandIndex');
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QDistinct>
      distinctByCompletionPercentage() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'completionPercentage');
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QDistinct>
      distinctByLastModifiedLocal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastModifiedLocal');
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QDistinct>
      distinctByOverlayStrokesJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'overlayStrokesJson',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DrawingProgress, DrawingProgress, QDistinct>
      distinctByPathColorsJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pathColorsJson',
          caseSensitive: caseSensitive);
    });
  }
}

extension DrawingProgressQueryProperty
    on QueryBuilder<DrawingProgress, DrawingProgress, QQueryProperty> {
  QueryBuilder<DrawingProgress, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<DrawingProgress, String, QQueryOperations>
      catalogItemIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catalogItemId');
    });
  }

  QueryBuilder<DrawingProgress, String, QQueryOperations>
      commandHistoryJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'commandHistoryJson');
    });
  }

  QueryBuilder<DrawingProgress, int, QQueryOperations> commandIndexProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'commandIndex');
    });
  }

  QueryBuilder<DrawingProgress, double, QQueryOperations>
      completionPercentageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'completionPercentage');
    });
  }

  QueryBuilder<DrawingProgress, DateTime, QQueryOperations>
      lastModifiedLocalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastModifiedLocal');
    });
  }

  QueryBuilder<DrawingProgress, String, QQueryOperations>
      overlayStrokesJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'overlayStrokesJson');
    });
  }

  QueryBuilder<DrawingProgress, String, QQueryOperations>
      pathColorsJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pathColorsJson');
    });
  }
}
