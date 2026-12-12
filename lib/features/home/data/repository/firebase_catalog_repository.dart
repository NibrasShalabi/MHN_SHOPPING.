import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/error/exceptions.dart';
import '../../../suppliers/domain/entities/supplier.dart';
import '../../domain/entities/product_query.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_filter.dart';
import '../../domain/entities/product_page_result.dart';
import '../../domain/entities/product_variants.dart';
import '../../domain/entities/promo_banner.dart';
import '../../../deals/data/repositories/live_promotions.dart';
import 'catalog_cache.dart';
import 'catalog_repository.dart';

class FirebaseCatalogRepository implements CatalogRepository {
  static const int _whereInLimit = 30;

  static const int _pageSize = 24;

  /// How often the app asks whether the admin changed the catalog.
  static const Duration _versionCheckEvery = Duration(minutes: 1);
  DateTime? _versionCheckedAt;
  Object? _version;
  Future<void>? _checking;

  /// One small read at most once a minute: when the admin's stamp on
  /// config/catalog moved, the cached catalog is dropped and re-read.
  Future<void> _fresh() {
    final now = DateTime.now();
    if (_versionCheckedAt != null && now.difference(_versionCheckedAt!) < _versionCheckEvery) return Future.value();
    return _checking ??= () async {
      try {
        final version = (await _db.collection('config').doc('catalog').get()).data()?['version'];
        if (_version != null && version != _version) _cache.invalidateAll();
        _version = version;
        _versionCheckedAt = DateTime.now();
      } catch (_) {
        // Offline or denied: keep serving the cache.
      } finally {
        _checking = null;
      }
    }();
  }

  final FirebaseFirestore _db;
  final CatalogCache _cache;

  FirebaseCatalogRepository(this._db, this._cache, this._promotions, this._isFemale);

  /// Asked on every read, not when caching: the cache is shared, and the
  /// gender is known only after the first frame.
  final bool Function() _isFemale;

  bool _visible({required bool femaleOnly}) => !femaleOnly || _isFemale();

  List<Product> _visibleProducts(Iterable<Product> products) =>
      products.where((p) => _visible(femaleOnly: p.femaleOnly)).toList();

  /// Products are cached as stored; live deal prices are applied on the way
  /// out, so a deal starting or ending never waits for the cache to expire.
  final LivePromotions _promotions;

  @override
  Future<Product> getProduct(String productId, {bool forceRefresh = false}) async {
    await _fresh();
    final product = await _rawProduct(productId, forceRefresh: forceRefresh);
    await _promotions.ready;
    return _promotions.apply(product);
  }

  @override
  Future<List<Product>> getProductsByIds(List<String> productIds) async {
    await _fresh();
    final products = await _rawProductsByIds(productIds);
    await _promotions.ready;
    return _visibleProducts(products).map(_promotions.apply).toList();
  }

  @override
  Future<ProductPageResult> getProducts({
    required ProductQuery query,
    String? filterId,
    String? cursor,
    bool forceRefresh = false,
  }) async {
    await _fresh();
    final page = await _rawProducts(query: query, filterId: filterId, cursor: cursor, forceRefresh: forceRefresh);
    await _promotions.ready;
    return ProductPageResult(
        products: _visibleProducts(page.products).map(_promotions.apply).toList(), nextCursor: page.nextCursor);
  }

  @override
  Future<List<PromoBanner>> getPromoBanners({bool forceRefresh = false}) async {
    await _fresh();
    if (!forceRefresh) {
      final cached = _cache.read<CachedBanners>(CatalogCache.bannersKey, CatalogCache.structureTtl);
      if (cached != null) return _live(cached);
    }
    try {
      // No orderBy (no composite index needed) — sorted here, by the admin's order.
      final snap = await _db.collection('banners').where('isActive', isEqualTo: true).get();
      final banners = snap.docs.map(_bannerFromDoc).toList()..sort((a, b) => a.order.compareTo(b.order));
      _cache.write(CatalogCache.bannersKey, banners);
      return _live(banners);
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message ?? '', code: e.code);
    }
  }

  @override
  Future<List<Supplier>> getSuppliers({bool forceRefresh = false}) async {
    await _fresh();
    if (!forceRefresh) {
      final cached = _cache.read<CachedSuppliers>(CatalogCache.suppliersKey, CatalogCache.structureTtl);
      if (cached != null) return cached;
    }
    try {
      final snap = await _db.collection('suppliers').get();
      // A supplier the admin switched off disappears from the app.
      final suppliers = snap.docs.where((d) => d.data()['isActive'] != false).map(_supplierFromDoc).toList();
      _cache.write(CatalogCache.suppliersKey, suppliers);
      return suppliers;
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message ?? '', code: e.code);
    }
  }

  @override
  Future<Supplier> getSupplier(String supplierId, {bool forceRefresh = false}) async {
    await _fresh();
    if (!forceRefresh) {
      final cached = _cache.read<CachedSuppliers>(CatalogCache.suppliersKey, CatalogCache.structureTtl);
      final hit = cached?.where((s) => s.id == supplierId).firstOrNull;
      if (hit != null) return hit;
    }
    try {
      final doc = await _db.collection('suppliers').doc(supplierId).get();
      if (!doc.exists) throw const NotFoundException();
      return _supplierFromDoc(doc);
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message ?? '', code: e.code);
    }
  }

  /// قسم الرياضة واللياقة (fitness) لا يُعرض للذكور — يُفلتر هنا في الـ data layer
  @override
  Future<List<Category>> getCategories({
    CatalogScope scope = CatalogScope.store,
    String? supplierId,
    bool forceRefresh = false,
  }) async {
    await _fresh();
    final key = CatalogCache.categoriesKey(scope, supplierId: supplierId);
    if (!forceRefresh) {
      final cached = _cache.read<CachedCategories>(key, CatalogCache.structureTtl);
      if (cached != null) return _visibleCategories(cached);
    }
    try {
      // بدون orderBy — single field query ما تحتاج composite index
      var query = _db.collection('categories').where('scope', isEqualTo: scope.name);
      if (supplierId != null) query = query.where('supplierId', isEqualTo: supplierId);
      final snap = await query.get();
      final categories = snap.docs.map(_categoryFromDoc).toList();
      _cache.write(key, categories);
      return _visibleCategories(categories);
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message ?? '', code: e.code);
    }
  }

  @override
  Future<Category> getCategory(String categoryId, {bool forceRefresh = false}) async {
    await _fresh();
    if (!forceRefresh) {
      final cached = _cache.read<Category>(CatalogCache.categoryKey(categoryId), CatalogCache.structureTtl);
      if (cached != null) return _visibleCategory(cached);
    }
    try {
      final doc = await _db.collection('categories').doc(categoryId).get();
      if (!doc.exists) throw const NotFoundException();
      final category = _categoryFromDoc(doc);
      _cache.write(CatalogCache.categoryKey(categoryId), category);
      return _visibleCategory(category);
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message ?? '', code: e.code);
    }
  }

  Future<Product> _rawProduct(String productId, {bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cached = _cache.read<Product>(CatalogCache.productKey(productId), CatalogCache.productsTtl);
      if (cached != null) return cached;
    }
    try {
      final doc = await _db.collection('products').doc(productId).get();
      if (!doc.exists) throw const NotFoundException();
      final product = _productFromDoc(doc);
      _cache.write(CatalogCache.productKey(productId), product);
      return product;
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message ?? '', code: e.code);
    }
  }

  Future<List<Product>> _rawProductsByIds(List<String> productIds) async {
    final result = <Product>[];
    final missing = <String>[];
    for (final id in productIds.toSet()) {
      final cached = _cache.read<Product>(CatalogCache.productKey(id), CatalogCache.productsTtl);
      if (cached == null) {
        missing.add(id);
      } else {
        result.add(cached);
      }
    }
    try {
      for (var i = 0; i < missing.length; i += _whereInLimit) {
        final chunk = missing.sublist(i, (i + _whereInLimit).clamp(0, missing.length));
        final snap = await _db.collection('products').where(FieldPath.documentId, whereIn: chunk).get();
        for (final doc in snap.docs) {
          final product = _productFromDoc(doc);
          _cache.write(CatalogCache.productKey(doc.id), product);
          result.add(product);
        }
      }
      return result;
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message ?? '', code: e.code);
    }
  }

  final Map<String, DocumentSnapshot<Map<String, dynamic>>> _cursors = {};

  Future<ProductPageResult> _rawProducts({
    required ProductQuery query,
    String? filterId,
    String? cursor,
    bool forceRefresh = false,
  }) async {
    final key = CatalogCache.productsKey(query: query, filterId: filterId, cursor: cursor);
    if (!forceRefresh) {
      final cached = _cache.read<ProductPageResult>(key, CatalogCache.productsTtl);
      if (cached != null) return cached;
    }
    try {
      Query<Map<String, dynamic>> q = _db.collection('products');
      q = query.categoryId != null
          ? q.where('categoryId', isEqualTo: query.categoryId)
          : q.where('pricing', isEqualTo: query.pricing!.name);
      if (filterId != null) q = q.where('filterId', isEqualTo: filterId);
      q = q.orderBy('createdAt', descending: true).limit(_pageSize);

      if (cursor != null) {
        // The previous page's last doc is kept, so continuing costs no read.
        final cursorDoc = _cursors[cursor] ?? await _db.collection('products').doc(cursor).get();
        q = q.startAfterDocument(cursorDoc);
      }

      final snap = await q.get();
      if (snap.docs.isNotEmpty) _cursors[snap.docs.last.id] = snap.docs.last;
      final products = snap.docs.map(_productFromDoc).toList();
      final result = ProductPageResult(
        products: products,
        nextCursor: products.length == _pageSize ? snap.docs.last.id : null,
      );
      _cache.write(key, result);
      return result;
    } on FirebaseException catch (e) {
      throw ServerException(message: e.message ?? '', code: e.code);
    }
  }

  /// Schedules are checked on every read, so a banner leaves on time even
  /// from the cache.
  static List<PromoBanner> _live(List<PromoBanner> banners) {
    final now = DateTime.now();
    return banners.where((b) => b.isLiveAt(now)).toList();
  }

  List<Category> _visibleCategories(List<Category> categories) =>
      categories.where((c) => _visible(femaleOnly: c.femaleOnly)).toList();

  /// A hidden category opened by link reads as missing.
  Category _visibleCategory(Category c) => _visible(femaleOnly: c.femaleOnly) ? c : throw const NotFoundException();

  // ===== Private Mappers =====

  PromoBanner _bannerFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data()!;
    return PromoBanner(
      id: doc.id,
      imageUrl: d['imageUrl'] as String?,
      title: d['title'] as String?,
      order: (d['order'] as num? ?? 0).toInt(),
      link: BannerLink.values.where((l) => l.name == d['link']).firstOrNull ?? BannerLink.none,
      linkId: d['linkId'] as String?,
      startsAt: (d['startsAt'] as Timestamp?)?.toDate(),
      endsAt: (d['endsAt'] as Timestamp?)?.toDate(),
    );
  }

  Supplier _supplierFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data()!;
    return Supplier(
      id: doc.id,
      name: d['name'] as String? ?? '',
      logoUrl: d['logoUrl'] as String?,
      coverUrl: d['coverUrl'] as String?,
      description: d['description'] as String? ?? '',
      phone: d['phone'] as String? ?? '',
      address: d['address'] as String? ?? '',
      mapsUrl: d['mapsUrl'] as String? ?? '',
    );
  }


  Category _categoryFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data()!;
    return Category(
      id: doc.id,
      name: d['name'] as String? ?? '',
      imageUrl: d['imageUrl'] as String?,
      scope: CatalogScope.values.firstWhere(
            (s) => s.name == (d['scope'] as String? ?? 'store'),
        orElse: () => CatalogScope.store,
      ),
      supplierId: d['supplierId'] as String?,
      femaleOnly: d['femaleOnly'] as bool? ?? false,
      showSpecialist: d['showSpecialist'] as bool? ?? false,
      filters: (d['filters'] as List<dynamic>? ?? [])
          .map((f) => ProductFilter(id: f['id'] as String, name: f['name'] as String))
          .toList(),
    );
  }

  Product _productFromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data()!;
    return Product(
      id: doc.id,
      categoryId: d['categoryId'] as String? ?? '',
      filterId: d['filterId'] as String?,
      name: d['name'] as String? ?? '',
      imageUrls: List<String>.from(d['imageUrls'] as List? ?? []),
      price: (d['price'] as num? ?? 0).toDouble(),
      pricing: PricingKind.values.firstWhere(
            (p) => p.name == (d['pricing'] as String? ?? 'money'),
        orElse: () => PricingKind.money,
      ),
      isOrderable: d['isOrderable'] as bool? ?? true,
      stock: (d['stock'] as num?)?.toInt(),
      description: d['description'] as String?,
      ingredients: d['ingredients'] as String?,
      benefits: d['benefits'] as String?,
      usage: d['usage'] as String?,
      warnings: d['warnings'] as String?,
      sizePrices: {
        for (final e in (d['sizePrices'] as Map? ?? const {}).entries) '${e.key}': (e.value as num).toDouble(),
      },
      isNew: d['isNew'] as bool? ?? false,
      // 'sizes' is the current format; older products split them by kind.
      sizes: d['sizes'] is List
          ? [for (final s in d['sizes'] as List) '$s']
          : [
              for (final s in d['clothingSizes'] as List? ?? const []) '$s'.toUpperCase(),
              for (final s in d['shoeSizes'] as List? ?? const []) '$s',
            ],
      colors: (d['colors'] as List<dynamic>? ?? [])
          .map((c) => ProductColor(name: c['name'] as String, value: c['value'] as int))
          .toList(),
      sizeGuide: (d['sizeGuide'] as List<dynamic>? ?? [])
          .map((r) => SizeGuideRow(size: r['size'] as String, measurements: Map<String, String>.from(r['measurements'] as Map)))
          .toList(),
      discountPercentage: (d['discountPercentage'] as num?)?.toDouble(),
      discountEndTime: d['discountEndTime'] != null ? (d['discountEndTime'] as Timestamp).toDate() : null,
      shippingPrice: (d['shippingPrice'] as num? ?? 0).toDouble(),
      supplierId: d['supplierId'] as String?,
      femaleOnly: d['femaleOnly'] as bool? ?? false,
    );
  }
}