// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cached_catalog_item.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCachedCatalogItemCollection on Isar {
  IsarCollection<CachedCatalogItem> get cachedCatalogItems => this.collection();
}

const CachedCatalogItemSchema = CollectionSchema(
  name: r'CachedCatalogItem',
  id: 8719820129511323375,
  properties: {
    r'cachedAt': PropertySchema(
      id: 0,
      name: r'cachedAt',
      type: IsarType.dateTime,
    ),
    r'catalogItemId': PropertySchema(
      id: 1,
      name: r'catalogItemId',
      type: IsarType.string,
    ),
    r'categoryId': PropertySchema(
      id: 2,
      name: r'categoryId',
      type: IsarType.string,
    ),
    r'difficulty': PropertySchema(
      id: 3,
      name: r'difficulty',
      type: IsarType.long,
    ),
    r'pathCount': PropertySchema(
      id: 4,
      name: r'pathCount',
      type: IsarType.long,
    ),
    r'svgData': PropertySchema(
      id: 5,
      name: r'svgData',
      type: IsarType.string,
    ),
    r'thumbnailPath': PropertySchema(
      id: 6,
      name: r'thumbnailPath',
      type: IsarType.string,
    ),
    r'title': PropertySchema(
      id: 7,
      name: r'title',
      type: IsarType.string,
    ),
    r'viewBoxHeight': PropertySchema(
      id: 8,
      name: r'viewBoxHeight',
      type: IsarType.double,
    ),
    r'viewBoxWidth': PropertySchema(
      id: 9,
      name: r'viewBoxWidth',
      type: IsarType.double,
    )
  },
  estimateSize: _cachedCatalogItemEstimateSize,
  serialize: _cachedCatalogItemSerialize,
  deserialize: _cachedCatalogItemDeserialize,
  deserializeProp: _cachedCatalogItemDeserializeProp,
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
  getId: _cachedCatalogItemGetId,
  getLinks: _cachedCatalogItemGetLinks,
  attach: _cachedCatalogItemAttach,
  version: '3.1.0+1',
);

int _cachedCatalogItemEstimateSize(
  CachedCatalogItem object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.catalogItemId.length * 3;
  bytesCount += 3 + object.categoryId.length * 3;
  bytesCount += 3 + object.svgData.length * 3;
  bytesCount += 3 + object.thumbnailPath.length * 3;
  bytesCount += 3 + object.title.length * 3;
  return bytesCount;
}

void _cachedCatalogItemSerialize(
  CachedCatalogItem object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.cachedAt);
  writer.writeString(offsets[1], object.catalogItemId);
  writer.writeString(offsets[2], object.categoryId);
  writer.writeLong(offsets[3], object.difficulty);
  writer.writeLong(offsets[4], object.pathCount);
  writer.writeString(offsets[5], object.svgData);
  writer.writeString(offsets[6], object.thumbnailPath);
  writer.writeString(offsets[7], object.title);
  writer.writeDouble(offsets[8], object.viewBoxHeight);
  writer.writeDouble(offsets[9], object.viewBoxWidth);
}

CachedCatalogItem _cachedCatalogItemDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CachedCatalogItem();
  object.cachedAt = reader.readDateTime(offsets[0]);
  object.catalogItemId = reader.readString(offsets[1]);
  object.categoryId = reader.readString(offsets[2]);
  object.difficulty = reader.readLong(offsets[3]);
  object.id = id;
  object.pathCount = reader.readLong(offsets[4]);
  object.svgData = reader.readString(offsets[5]);
  object.thumbnailPath = reader.readString(offsets[6]);
  object.title = reader.readString(offsets[7]);
  object.viewBoxHeight = reader.readDouble(offsets[8]);
  object.viewBoxWidth = reader.readDouble(offsets[9]);
  return object;
}

P _cachedCatalogItemDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readDouble(offset)) as P;
    case 9:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _cachedCatalogItemGetId(CachedCatalogItem object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _cachedCatalogItemGetLinks(
    CachedCatalogItem object) {
  return [];
}

void _cachedCatalogItemAttach(
    IsarCollection<dynamic> col, Id id, CachedCatalogItem object) {
  object.id = id;
}

extension CachedCatalogItemByIndex on IsarCollection<CachedCatalogItem> {
  Future<CachedCatalogItem?> getByCatalogItemId(String catalogItemId) {
    return getByIndex(r'catalogItemId', [catalogItemId]);
  }

  CachedCatalogItem? getByCatalogItemIdSync(String catalogItemId) {
    return getByIndexSync(r'catalogItemId', [catalogItemId]);
  }

  Future<bool> deleteByCatalogItemId(String catalogItemId) {
    return deleteByIndex(r'catalogItemId', [catalogItemId]);
  }

  bool deleteByCatalogItemIdSync(String catalogItemId) {
    return deleteByIndexSync(r'catalogItemId', [catalogItemId]);
  }

  Future<List<CachedCatalogItem?>> getAllByCatalogItemId(
      List<String> catalogItemIdValues) {
    final values = catalogItemIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'catalogItemId', values);
  }

  List<CachedCatalogItem?> getAllByCatalogItemIdSync(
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

  Future<Id> putByCatalogItemId(CachedCatalogItem object) {
    return putByIndex(r'catalogItemId', object);
  }

  Id putByCatalogItemIdSync(CachedCatalogItem object, {bool saveLinks = true}) {
    return putByIndexSync(r'catalogItemId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByCatalogItemId(List<CachedCatalogItem> objects) {
    return putAllByIndex(r'catalogItemId', objects);
  }

  List<Id> putAllByCatalogItemIdSync(List<CachedCatalogItem> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'catalogItemId', objects, saveLinks: saveLinks);
  }
}

extension CachedCatalogItemQueryWhereSort
    on QueryBuilder<CachedCatalogItem, CachedCatalogItem, QWhere> {
  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CachedCatalogItemQueryWhere
    on QueryBuilder<CachedCatalogItem, CachedCatalogItem, QWhereClause> {
  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterWhereClause>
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

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterWhereClause>
      idBetween(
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

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterWhereClause>
      catalogItemIdEqualTo(String catalogItemId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'catalogItemId',
        value: [catalogItemId],
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterWhereClause>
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

extension CachedCatalogItemQueryFilter
    on QueryBuilder<CachedCatalogItem, CachedCatalogItem, QFilterCondition> {
  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      cachedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cachedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      cachedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cachedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      cachedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cachedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      cachedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cachedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      catalogItemIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'catalogItemId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      catalogItemIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'catalogItemId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      catalogItemIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'catalogItemId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      catalogItemIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'catalogItemId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      categoryIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'categoryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      categoryIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'categoryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      categoryIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'categoryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      categoryIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'categoryId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      categoryIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'categoryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      categoryIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'categoryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      categoryIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'categoryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      categoryIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'categoryId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      categoryIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'categoryId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      categoryIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'categoryId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      difficultyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'difficulty',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      difficultyGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'difficulty',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      difficultyLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'difficulty',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      difficultyBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'difficulty',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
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

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      pathCountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pathCount',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      pathCountGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pathCount',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      pathCountLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pathCount',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      pathCountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pathCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      svgDataEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'svgData',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      svgDataGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'svgData',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      svgDataLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'svgData',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      svgDataBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'svgData',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      svgDataStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'svgData',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      svgDataEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'svgData',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      svgDataContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'svgData',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      svgDataMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'svgData',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      svgDataIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'svgData',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      svgDataIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'svgData',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      thumbnailPathEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'thumbnailPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      thumbnailPathGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'thumbnailPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      thumbnailPathLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'thumbnailPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      thumbnailPathBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'thumbnailPath',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      thumbnailPathStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'thumbnailPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      thumbnailPathEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'thumbnailPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      thumbnailPathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'thumbnailPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      thumbnailPathMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'thumbnailPath',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      thumbnailPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'thumbnailPath',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      thumbnailPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'thumbnailPath',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      titleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'title',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      titleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      titleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      titleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      titleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'title',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      viewBoxHeightEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'viewBoxHeight',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      viewBoxHeightGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'viewBoxHeight',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      viewBoxHeightLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'viewBoxHeight',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      viewBoxHeightBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'viewBoxHeight',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      viewBoxWidthEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'viewBoxWidth',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      viewBoxWidthGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'viewBoxWidth',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      viewBoxWidthLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'viewBoxWidth',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterFilterCondition>
      viewBoxWidthBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'viewBoxWidth',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension CachedCatalogItemQueryObject
    on QueryBuilder<CachedCatalogItem, CachedCatalogItem, QFilterCondition> {}

extension CachedCatalogItemQueryLinks
    on QueryBuilder<CachedCatalogItem, CachedCatalogItem, QFilterCondition> {}

extension CachedCatalogItemQuerySortBy
    on QueryBuilder<CachedCatalogItem, CachedCatalogItem, QSortBy> {
  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByCachedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedAt', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByCachedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedAt', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByCatalogItemId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByCatalogItemIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByCategoryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByCategoryIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByDifficulty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByDifficultyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByPathCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pathCount', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByPathCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pathCount', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortBySvgData() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'svgData', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortBySvgDataDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'svgData', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByThumbnailPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'thumbnailPath', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByThumbnailPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'thumbnailPath', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByViewBoxHeight() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewBoxHeight', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByViewBoxHeightDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewBoxHeight', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByViewBoxWidth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewBoxWidth', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      sortByViewBoxWidthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewBoxWidth', Sort.desc);
    });
  }
}

extension CachedCatalogItemQuerySortThenBy
    on QueryBuilder<CachedCatalogItem, CachedCatalogItem, QSortThenBy> {
  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByCachedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedAt', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByCachedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedAt', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByCatalogItemId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByCatalogItemIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'catalogItemId', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByCategoryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByCategoryIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'categoryId', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByDifficulty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByDifficultyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByPathCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pathCount', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByPathCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pathCount', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenBySvgData() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'svgData', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenBySvgDataDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'svgData', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByThumbnailPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'thumbnailPath', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByThumbnailPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'thumbnailPath', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByViewBoxHeight() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewBoxHeight', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByViewBoxHeightDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewBoxHeight', Sort.desc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByViewBoxWidth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewBoxWidth', Sort.asc);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QAfterSortBy>
      thenByViewBoxWidthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewBoxWidth', Sort.desc);
    });
  }
}

extension CachedCatalogItemQueryWhereDistinct
    on QueryBuilder<CachedCatalogItem, CachedCatalogItem, QDistinct> {
  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QDistinct>
      distinctByCachedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cachedAt');
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QDistinct>
      distinctByCatalogItemId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'catalogItemId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QDistinct>
      distinctByCategoryId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'categoryId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QDistinct>
      distinctByDifficulty() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'difficulty');
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QDistinct>
      distinctByPathCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pathCount');
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QDistinct>
      distinctBySvgData({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'svgData', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QDistinct>
      distinctByThumbnailPath({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'thumbnailPath',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QDistinct> distinctByTitle(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QDistinct>
      distinctByViewBoxHeight() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'viewBoxHeight');
    });
  }

  QueryBuilder<CachedCatalogItem, CachedCatalogItem, QDistinct>
      distinctByViewBoxWidth() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'viewBoxWidth');
    });
  }
}

extension CachedCatalogItemQueryProperty
    on QueryBuilder<CachedCatalogItem, CachedCatalogItem, QQueryProperty> {
  QueryBuilder<CachedCatalogItem, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CachedCatalogItem, DateTime, QQueryOperations>
      cachedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cachedAt');
    });
  }

  QueryBuilder<CachedCatalogItem, String, QQueryOperations>
      catalogItemIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'catalogItemId');
    });
  }

  QueryBuilder<CachedCatalogItem, String, QQueryOperations>
      categoryIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'categoryId');
    });
  }

  QueryBuilder<CachedCatalogItem, int, QQueryOperations> difficultyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'difficulty');
    });
  }

  QueryBuilder<CachedCatalogItem, int, QQueryOperations> pathCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pathCount');
    });
  }

  QueryBuilder<CachedCatalogItem, String, QQueryOperations> svgDataProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'svgData');
    });
  }

  QueryBuilder<CachedCatalogItem, String, QQueryOperations>
      thumbnailPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'thumbnailPath');
    });
  }

  QueryBuilder<CachedCatalogItem, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<CachedCatalogItem, double, QQueryOperations>
      viewBoxHeightProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'viewBoxHeight');
    });
  }

  QueryBuilder<CachedCatalogItem, double, QQueryOperations>
      viewBoxWidthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'viewBoxWidth');
    });
  }
}
