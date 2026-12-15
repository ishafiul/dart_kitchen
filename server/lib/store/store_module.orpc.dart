// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// RpcModuleGenerator
// **************************************************************************

// ignore_for_file: unnecessary_import

export 'package:dart_kitchen/store/store_module.dart';

import 'package:dart_kitchen/store/activity_hub.dart';
import 'package:dart_kitchen/store/kitchen_store.dart';
import 'package:dart_kitchen/store/store_module.dart';
import 'package:dart_orpc/dart_orpc.dart';

/// Replacements for the providers of an app built from
/// [StoreModule], for tests.
///
/// Each field that is set replaces that provider for everything
/// that depends on it. The app does not build, initialize or
/// dispose a replacement: whoever passes it owns it.
final class StoreModuleOverrides {
  const StoreModuleOverrides({this.kitchenStore, this.activityHub});

  final KitchenStore? kitchenStore;
  final ActivityHub? activityHub;
}

class _$StoreModuleContainer {
  _$StoreModuleContainer(
    this._scope, {
    required this.kitchenStore,
    required this.activityHub,
  });

  final RpcProviderScope _scope;

  final KitchenStore kitchenStore;

  final ActivityHub activityHub;

  /// Disposes what the container built, in reverse build order.
  Future<void> dispose() => _scope.dispose();
}

Future<_$StoreModuleContainer> _$createStoreModuleContainer({
  StoreModuleOverrides overrides = const StoreModuleOverrides(),
}) => RpcProviderScope.build((scope) async {
  final kitchenStore =
      overrides.kitchenStore ?? await scope.own(KitchenStore());
  final activityHub = overrides.activityHub ?? await scope.own(ActivityHub());
  return _$StoreModuleContainer(
    scope,
    kitchenStore: kitchenStore,
    activityHub: activityHub,
  );
});

RpcProcedureRegistry _$createStoreModuleProcedureRegistryFromContainer(
  _$StoreModuleContainer container,
) {
  return RpcProcedureRegistry([]);
}

/// Builds the providers and returns the procedures; nothing disposes
/// the providers. Use `buildRpcApp`, whose `close` does, to manage them.
Future<RpcProcedureRegistry> _$createStoreModuleProcedureRegistry({
  StoreModuleOverrides overrides = const StoreModuleOverrides(),
}) async => _$createStoreModuleProcedureRegistryFromContainer(
  await _$createStoreModuleContainer(overrides: overrides),
);

Future<RpcProcedureRegistry> dartOrpcCreateStoreModuleProcedureRegistry({
  StoreModuleOverrides overrides = const StoreModuleOverrides(),
}) => _$createStoreModuleProcedureRegistry(overrides: overrides);

Future<
  ({
    RpcProcedureRegistry procedures,
    RestRouteRegistry restRoutes,
    Future<void> Function() dispose,
  })
>
_$createStoreModuleRuntime({
  StoreModuleOverrides overrides = const StoreModuleOverrides(),
}) async {
  final container = await _$createStoreModuleContainer(overrides: overrides);
  return (
    procedures: _$createStoreModuleProcedureRegistryFromContainer(container),
    restRoutes: _$createStoreModuleRestRouteRegistryFromContainer(container),
    dispose: container.dispose,
  );
}

Future<
  ({
    RpcProcedureRegistry procedures,
    RestRouteRegistry restRoutes,
    Future<void> Function() dispose,
  })
>
dartOrpcCreateStoreModuleRuntime({
  StoreModuleOverrides overrides = const StoreModuleOverrides(),
}) => _$createStoreModuleRuntime(overrides: overrides);

RestRouteRegistry _$createStoreModuleRestRouteRegistryFromContainer(
  _$StoreModuleContainer container,
) {
  return RestRouteRegistry([]);
}

/// Builds the providers and returns the REST routes; nothing disposes
/// the providers. Use `buildRpcApp`, whose `close` does, to manage them.
Future<RestRouteRegistry> _$createStoreModuleRestRouteRegistry({
  StoreModuleOverrides overrides = const StoreModuleOverrides(),
}) async => _$createStoreModuleRestRouteRegistryFromContainer(
  await _$createStoreModuleContainer(overrides: overrides),
);

Future<RestRouteRegistry> dartOrpcCreateStoreModuleRestRouteRegistry({
  StoreModuleOverrides overrides = const StoreModuleOverrides(),
}) => _$createStoreModuleRestRouteRegistry(overrides: overrides);

final ProcedureMetadataRegistry _$storeModuleProcedureMetadata =
    ProcedureMetadataRegistry([]);

ProcedureMetadataRegistry _$createStoreModuleProcedureMetadataRegistry() =>
    _$storeModuleProcedureMetadata;

ProcedureMetadataRegistry
dartOrpcCreateStoreModuleProcedureMetadataRegistry() =>
    _$createStoreModuleProcedureMetadataRegistry();

JsonObject _$createStoreModuleOpenApiDocument({
  OpenApiDocumentOptions? options,
}) {
  final effectiveOptions = options ?? const OpenApiDocumentOptions();
  return createOpenApiDocument(
    title: effectiveOptions.title ?? 'Store API',
    version: effectiveOptions.version,
    description: effectiveOptions.description,
    servers: effectiveOptions.servers,
    procedures: _$createStoreModuleProcedureMetadataRegistry(),
    schemas: _$createStoreModuleDtoSchemaRegistry(),
  );
}

JsonObject dartOrpcCreateStoreModuleOpenApiDocument({
  OpenApiDocumentOptions? options,
}) => _$createStoreModuleOpenApiDocument(options: options);

Future<RpcHttpApp> _$buildStoreModuleRpcApp({
  StoreModuleOverrides overrides = const StoreModuleOverrides(),
  OpenApiDocumentOptions? openApi,
  RpcHttpDocsOptions? docs,
  RpcHttpStaticOptions? staticAssets,
  RpcHttpHealthOptions? health,
  RpcHttpMetricsOptions? metrics,
  RpcWebSocketServerOptions? webSocket,
  RpcContextBindings bindings = const RpcContextBindings.empty(),
  RpcContextFactory? contextFactory,
  Duration sseHeartbeatInterval = const Duration(seconds: 15),
  bool sseFlushEachChunk = true,
  bool encodeJsonToBytes = true,
  int? maxConcurrentRequests,
  Duration? requestBodyIdleTimeout,
  RpcHttpServerOptions serverOptions = const RpcHttpServerOptions(),
  Iterable<RpcHttpMiddleware> middleware = const [],
  Iterable<RpcHttpRoute> routes = const [],
  RpcObserver? observer,
}) async {
  final effectiveOpenApi = openApi ?? const OpenApiDocumentOptions();
  final effectiveDocs = docs ?? const RpcHttpDocsOptions();
  final effectiveOpenApiTitle = effectiveOpenApi.title ?? 'Store API';
  final effectiveOpenApiPath = effectiveDocs.openApiPath;
  final container = await _$createStoreModuleContainer(overrides: overrides);
  final procedures = _$createStoreModuleProcedureRegistryFromContainer(
    container,
  );
  final restRoutes = _$createStoreModuleRestRouteRegistryFromContainer(
    container,
  );
  return RpcHttpApp(
    procedures: procedures,
    restRoutes: restRoutes,
    onClose: container.dispose,
    openApiDocument: _$createStoreModuleOpenApiDocument(
      options: effectiveOpenApi,
    ),
    openApiPath: effectiveOpenApiPath,
    docsHtml:
        effectiveDocs.html ??
        createScalarHtml(
          title: effectiveDocs.title ?? effectiveOpenApiTitle,
          openApiPath: effectiveOpenApiPath,
        ),
    docsPath: effectiveDocs.docsPath,
    docsBasicAuth: effectiveDocs.basicAuth,
    staticAssets: staticAssets,
    health: health,
    metrics: metrics,
    bindings: bindings,
    contextFactory: contextFactory,
    sseHeartbeatInterval: sseHeartbeatInterval,
    sseFlushEachChunk: sseFlushEachChunk,
    encodeJsonToBytes: encodeJsonToBytes,
    maxConcurrentRequests: maxConcurrentRequests,
    requestBodyIdleTimeout: requestBodyIdleTimeout,
    serverOptions: serverOptions,
    middleware: middleware,
    routes: routes,
    observer: observer,
    upgradeHandlers: [
      if (webSocket != null)
        RpcWebSocketUpgradeHandler(
          procedures: procedures,
          options: webSocket,
          observer: observer,
        ),
    ],
  );
}

Future<RpcHttpApp> dartOrpcBuildStoreModuleRpcApp({
  StoreModuleOverrides overrides = const StoreModuleOverrides(),
  OpenApiDocumentOptions? openApi,
  RpcHttpDocsOptions? docs,
  RpcHttpStaticOptions? staticAssets,
  RpcHttpHealthOptions? health,
  RpcHttpMetricsOptions? metrics,
  RpcWebSocketServerOptions? webSocket,
  RpcContextBindings bindings = const RpcContextBindings.empty(),
  RpcContextFactory? contextFactory,
  Duration sseHeartbeatInterval = const Duration(seconds: 15),
  bool sseFlushEachChunk = true,
  bool encodeJsonToBytes = true,
  int? maxConcurrentRequests,
  Duration? requestBodyIdleTimeout,
  RpcHttpServerOptions serverOptions = const RpcHttpServerOptions(),
  Iterable<RpcHttpMiddleware> middleware = const [],
  Iterable<RpcHttpRoute> routes = const [],
  RpcObserver? observer,
}) => _$buildStoreModuleRpcApp(
  overrides: overrides,
  openApi: openApi,
  docs: docs,
  staticAssets: staticAssets,
  health: health,
  metrics: metrics,
  webSocket: webSocket,
  bindings: bindings,
  contextFactory: contextFactory,
  sseHeartbeatInterval: sseHeartbeatInterval,
  sseFlushEachChunk: sseFlushEachChunk,
  encodeJsonToBytes: encodeJsonToBytes,
  maxConcurrentRequests: maxConcurrentRequests,
  requestBodyIdleTimeout: requestBodyIdleTimeout,
  serverOptions: serverOptions,
  middleware: middleware,
  routes: routes,
  observer: observer,
);

DtoSchemaRegistry _$createStoreModuleLocalDtoSchemaRegistry() {
  return DtoSchemaRegistry(const []);
}

DtoSchemaRegistry dartOrpcCreateStoreModuleLocalDtoSchemaRegistry() =>
    _$createStoreModuleLocalDtoSchemaRegistry();

DtoSchemaRegistry _$createStoreModuleDtoSchemaRegistry() {
  return DtoSchemaRegistry([
    ..._$createStoreModuleLocalDtoSchemaRegistry().schemas,
  ]);
}

DtoSchemaRegistry dartOrpcCreateStoreModuleDtoSchemaRegistry() =>
    _$createStoreModuleDtoSchemaRegistry();

class StoreClient {
  StoreClient({required RpcClientTransports transports});
}

extension DartOrpcStoreModuleGenerated on StoreModule {
  Future<RpcProcedureRegistry> procedureRegistry({
    StoreModuleOverrides overrides = const StoreModuleOverrides(),
  }) => dartOrpcCreateStoreModuleProcedureRegistry(overrides: overrides);
  Future<RestRouteRegistry> restRouteRegistry({
    StoreModuleOverrides overrides = const StoreModuleOverrides(),
  }) => dartOrpcCreateStoreModuleRestRouteRegistry(overrides: overrides);
  ProcedureMetadataRegistry procedureMetadata() =>
      dartOrpcCreateStoreModuleProcedureMetadataRegistry();
  DtoSchemaRegistry dtoSchemaRegistry() =>
      dartOrpcCreateStoreModuleDtoSchemaRegistry();
  JsonObject openApiDocument({OpenApiDocumentOptions? options}) =>
      dartOrpcCreateStoreModuleOpenApiDocument(options: options);
  Future<RpcHttpApp> buildRpcApp({
    StoreModuleOverrides overrides = const StoreModuleOverrides(),
    OpenApiDocumentOptions? openApi,
    RpcHttpDocsOptions? docs,
    RpcHttpStaticOptions? staticAssets,
    RpcHttpHealthOptions? health,
    RpcHttpMetricsOptions? metrics,
    RpcWebSocketServerOptions? webSocket,
    RpcContextBindings bindings = const RpcContextBindings.empty(),
    RpcContextFactory? contextFactory,
    Duration sseHeartbeatInterval = const Duration(seconds: 15),
    bool sseFlushEachChunk = true,
    bool encodeJsonToBytes = true,
    int? maxConcurrentRequests,
    Duration? requestBodyIdleTimeout,
    RpcHttpServerOptions serverOptions = const RpcHttpServerOptions(),
    Iterable<RpcHttpMiddleware> middleware = const [],
    Iterable<RpcHttpRoute> routes = const [],
    RpcObserver? observer,
  }) => dartOrpcBuildStoreModuleRpcApp(
    overrides: overrides,
    openApi: openApi,
    docs: docs,
    staticAssets: staticAssets,
    health: health,
    metrics: metrics,
    webSocket: webSocket,
    bindings: bindings,
    contextFactory: contextFactory,
    sseHeartbeatInterval: sseHeartbeatInterval,
    sseFlushEachChunk: sseFlushEachChunk,
    encodeJsonToBytes: encodeJsonToBytes,
    maxConcurrentRequests: maxConcurrentRequests,
    requestBodyIdleTimeout: requestBodyIdleTimeout,
    serverOptions: serverOptions,
    middleware: middleware,
    routes: routes,
    observer: observer,
  );
  StoreClient createClient({required RpcClientTransports transports}) =>
      StoreClient(transports: transports);
}
