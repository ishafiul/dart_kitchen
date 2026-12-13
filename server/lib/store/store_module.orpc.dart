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

class _$StoreModuleContainer {
  _$StoreModuleContainer({
    required this.kitchenStore,
    required this.activityHub,
  });

  final KitchenStore kitchenStore;

  final ActivityHub activityHub;

  Future<void> dispose() => disposeRpcProviders([activityHub, kitchenStore]);
}

_$StoreModuleContainer _$createStoreModuleContainer() {
  final kitchenStore = KitchenStore();
  final activityHub = ActivityHub();

  return _$StoreModuleContainer(
    kitchenStore: kitchenStore,
    activityHub: activityHub,
  );
}

RpcProcedureRegistry _$createStoreModuleProcedureRegistryFromContainer(
  _$StoreModuleContainer container,
) {
  return RpcProcedureRegistry([]);
}

RpcProcedureRegistry _$createStoreModuleProcedureRegistry() =>
    _$createStoreModuleProcedureRegistryFromContainer(
      _$createStoreModuleContainer(),
    );

RpcProcedureRegistry dartOrpcCreateStoreModuleProcedureRegistry() =>
    _$createStoreModuleProcedureRegistry();

({RpcProcedureRegistry procedures, RestRouteRegistry restRoutes})
_$createStoreModuleRuntime() {
  final container = _$createStoreModuleContainer();
  return (
    procedures: _$createStoreModuleProcedureRegistryFromContainer(container),
    restRoutes: _$createStoreModuleRestRouteRegistryFromContainer(container),
  );
}

({RpcProcedureRegistry procedures, RestRouteRegistry restRoutes})
dartOrpcCreateStoreModuleRuntime() => _$createStoreModuleRuntime();

RestRouteRegistry _$createStoreModuleRestRouteRegistryFromContainer(
  _$StoreModuleContainer container,
) {
  return RestRouteRegistry([]);
}

RestRouteRegistry _$createStoreModuleRestRouteRegistry() =>
    _$createStoreModuleRestRouteRegistryFromContainer(
      _$createStoreModuleContainer(),
    );

RestRouteRegistry dartOrpcCreateStoreModuleRestRouteRegistry() =>
    _$createStoreModuleRestRouteRegistry();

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

RpcHttpApp _$buildStoreModuleRpcApp({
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
  RpcObserver? observer,
}) {
  final effectiveOpenApi = openApi ?? const OpenApiDocumentOptions();
  final effectiveDocs = docs ?? const RpcHttpDocsOptions();
  final effectiveOpenApiTitle = effectiveOpenApi.title ?? 'Store API';
  final effectiveOpenApiPath = effectiveDocs.openApiPath;
  final container = _$createStoreModuleContainer();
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

RpcHttpApp dartOrpcBuildStoreModuleRpcApp({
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
  RpcObserver? observer,
}) => _$buildStoreModuleRpcApp(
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
  RpcProcedureRegistry procedureRegistry() =>
      dartOrpcCreateStoreModuleProcedureRegistry();
  RestRouteRegistry restRouteRegistry() =>
      dartOrpcCreateStoreModuleRestRouteRegistry();
  ProcedureMetadataRegistry procedureMetadata() =>
      dartOrpcCreateStoreModuleProcedureMetadataRegistry();
  DtoSchemaRegistry dtoSchemaRegistry() =>
      dartOrpcCreateStoreModuleDtoSchemaRegistry();
  JsonObject openApiDocument({OpenApiDocumentOptions? options}) =>
      dartOrpcCreateStoreModuleOpenApiDocument(options: options);
  RpcHttpApp buildRpcApp({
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
    RpcObserver? observer,
  }) => dartOrpcBuildStoreModuleRpcApp(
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
    observer: observer,
  );
  StoreClient createClient({required RpcClientTransports transports}) =>
      StoreClient(transports: transports);
}
