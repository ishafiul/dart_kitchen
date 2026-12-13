// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// RpcModuleGenerator
// **************************************************************************

// ignore_for_file: unnecessary_import

export 'package:dart_kitchen/modules/activity/activity_dtos.dart';
export 'package:dart_kitchen/modules/activity/activity_module.dart';

import 'package:dart_kitchen/modules/activity/activity_controller.dart';
import 'package:dart_kitchen/modules/activity/activity_dtos.dart';
import 'package:dart_kitchen/modules/activity/activity_module.dart';
import 'package:dart_kitchen/store/activity_hub.dart';
import 'package:dart_kitchen/store/kitchen_store.dart';
import 'package:dart_kitchen/store/store_module.orpc.dart';
import 'package:dart_orpc/dart_orpc.dart';

class _$ActivityModuleContainer {
  _$ActivityModuleContainer({
    required this.kitchenStore,
    required this.activityHub,
    required this.activityController,
  });

  final KitchenStore kitchenStore;

  final ActivityHub activityHub;

  final ActivityController activityController;

  Future<void> dispose() =>
      disposeRpcProviders([activityController, activityHub, kitchenStore]);
}

_$ActivityModuleContainer _$createActivityModuleContainer() {
  final kitchenStore = KitchenStore();
  final activityHub = ActivityHub();

  final activityController = ActivityController(activityHub, kitchenStore);

  return _$ActivityModuleContainer(
    kitchenStore: kitchenStore,
    activityHub: activityHub,
    activityController: activityController,
  );
}

RpcProcedureRegistry _$createActivityModuleProcedureRegistryFromContainer(
  _$ActivityModuleContainer container,
) {
  final metadataRegistry = _$activityModuleProcedureMetadata;
  return RpcProcedureRegistry([
    RpcStreamProcedure<Null, ActivityDto>(
      method: 'activity.live',
      decodeInput: (rawInput) =>
          expectNoRpcInput(rawInput, context: 'RPC method "activity.live"'),
      encodeOutput: (output) => encodeRpcOutputJsonWithLuthor<ActivityDto>(
        output: output,
        method: 'activity.live',
        toJson: (output) => output.toJson(),
        validateJson: $ActivityDtoSchema.validate,
      ),
      metadata: metadataRegistry['activity.live']!,

      handler: (context, input) => container.activityController.live(context),
    ),
    RpcUnaryProcedure<Null, KitchenStatsDto>(
      method: 'activity.stats',
      decodeInput: (rawInput) =>
          expectNoRpcInput(rawInput, context: 'RPC method "activity.stats"'),
      encodeOutput: (output) => encodeRpcOutputJsonWithLuthor<KitchenStatsDto>(
        output: output,
        method: 'activity.stats',
        toJson: (output) => output.toJson(),
        validateJson: $KitchenStatsDtoSchema.validate,
      ),
      metadata: metadataRegistry['activity.stats']!,

      handler: (context, input) => container.activityController.stats(context),
    ),
  ]);
}

RpcProcedureRegistry _$createActivityModuleProcedureRegistry() =>
    _$createActivityModuleProcedureRegistryFromContainer(
      _$createActivityModuleContainer(),
    );

RpcProcedureRegistry dartOrpcCreateActivityModuleProcedureRegistry() =>
    _$createActivityModuleProcedureRegistry();

({RpcProcedureRegistry procedures, RestRouteRegistry restRoutes})
_$createActivityModuleRuntime() {
  final container = _$createActivityModuleContainer();
  return (
    procedures: _$createActivityModuleProcedureRegistryFromContainer(container),
    restRoutes: _$createActivityModuleRestRouteRegistryFromContainer(container),
  );
}

({RpcProcedureRegistry procedures, RestRouteRegistry restRoutes})
dartOrpcCreateActivityModuleRuntime() => _$createActivityModuleRuntime();

RestRouteRegistry _$createActivityModuleRestRouteRegistryFromContainer(
  _$ActivityModuleContainer container,
) {
  final metadataRegistry = _$activityModuleProcedureMetadata;
  return RestRouteRegistry([
    RestStreamRoute(
      path: '/activity',
      handler: (context, request, pathParameters) {
        final output = container.activityController.live(context);
        return output.map(
          (output) => encodeRpcOutputJsonWithLuthor<ActivityDto>(
            output: output,
            method: 'activity.live',
            toJson: (output) => output.toJson(),
            validateJson: $ActivityDtoSchema.validate,
          ),
        );
      },
      metadata: metadataRegistry['activity.live']!,
    ),
    RestUnaryRoute(
      method: 'GET',
      path: '/stats',
      handler: (context, request, pathParameters) async {
        final output = await container.activityController.stats(context);
        return encodeRpcOutputJsonWithLuthor<KitchenStatsDto>(
          output: output,
          method: 'activity.stats',
          toJson: (output) => output.toJson(),
          validateJson: $KitchenStatsDtoSchema.validate,
        );
      },
      metadata: metadataRegistry['activity.stats']!,
    ),
  ]);
}

RestRouteRegistry _$createActivityModuleRestRouteRegistry() =>
    _$createActivityModuleRestRouteRegistryFromContainer(
      _$createActivityModuleContainer(),
    );

RestRouteRegistry dartOrpcCreateActivityModuleRestRouteRegistry() =>
    _$createActivityModuleRestRouteRegistry();

final ProcedureMetadataRegistry _$activityModuleProcedureMetadata =
    ProcedureMetadataRegistry([
      const ProcedureMetadata(
        rpcMethod: 'activity.live',
        controllerNamespace: 'activity',
        methodName: 'live',
        kind: RpcProcedureKind.serverStream,
        path: RestProcedureMetadata(
          method: 'GET',
          path: '/activity',
          responseKind: RestResponseKind.sse,
        ),
        outputTypeCode: 'ActivityDto',
        description:
            'The latest recipes and likes, then each one as it happens.',
        tags: ['activity'],
      ),
      const ProcedureMetadata(
        rpcMethod: 'activity.stats',
        controllerNamespace: 'activity',
        methodName: 'stats',
        path: RestProcedureMetadata(method: 'GET', path: '/stats'),
        outputTypeCode: 'KitchenStatsDto',
        description:
            'Recipes, chefs and likes in the kitchen, and who is watching.',
        tags: ['activity'],
      ),
    ]);

ProcedureMetadataRegistry _$createActivityModuleProcedureMetadataRegistry() =>
    _$activityModuleProcedureMetadata;

ProcedureMetadataRegistry
dartOrpcCreateActivityModuleProcedureMetadataRegistry() =>
    _$createActivityModuleProcedureMetadataRegistry();

JsonObject _$createActivityModuleOpenApiDocument({
  OpenApiDocumentOptions? options,
}) {
  final effectiveOptions = options ?? const OpenApiDocumentOptions();
  return createOpenApiDocument(
    title: effectiveOptions.title ?? 'Activity API',
    version: effectiveOptions.version,
    description: effectiveOptions.description,
    servers: effectiveOptions.servers,
    procedures: _$createActivityModuleProcedureMetadataRegistry(),
    schemas: _$createActivityModuleDtoSchemaRegistry(),
  );
}

JsonObject dartOrpcCreateActivityModuleOpenApiDocument({
  OpenApiDocumentOptions? options,
}) => _$createActivityModuleOpenApiDocument(options: options);

RpcHttpApp _$buildActivityModuleRpcApp({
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
  final effectiveOpenApiTitle = effectiveOpenApi.title ?? 'Activity API';
  final effectiveOpenApiPath = effectiveDocs.openApiPath;
  final container = _$createActivityModuleContainer();
  final procedures = _$createActivityModuleProcedureRegistryFromContainer(
    container,
  );
  final restRoutes = _$createActivityModuleRestRouteRegistryFromContainer(
    container,
  );
  return RpcHttpApp(
    procedures: procedures,
    restRoutes: restRoutes,
    onClose: container.dispose,
    openApiDocument: _$createActivityModuleOpenApiDocument(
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

RpcHttpApp dartOrpcBuildActivityModuleRpcApp({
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
}) => _$buildActivityModuleRpcApp(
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

DtoSchemaRegistry _$createActivityModuleLocalDtoSchemaRegistry() {
  return DtoSchemaRegistry(const [
    DtoSchemaMetadata(
      name: 'ActivityDto',
      fields: [
        DtoFieldMetadata(
          wireName: 'kind',
          type: DtoEnumType(['added', 'liked']),
        ),
        DtoFieldMetadata(wireName: 'recipeId', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'title', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'emoji', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'chef', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'likes', type: DtoIntegerType()),
        DtoFieldMetadata(
          wireName: 'at',
          type: DtoStringType(),
          constraints: DtoFieldConstraints(format: DtoStringFormat.dateTime),
        ),
      ],
    ),
    DtoSchemaMetadata(
      name: 'KitchenStatsDto',
      fields: [
        DtoFieldMetadata(wireName: 'recipes', type: DtoIntegerType()),
        DtoFieldMetadata(wireName: 'chefs', type: DtoIntegerType()),
        DtoFieldMetadata(wireName: 'likes', type: DtoIntegerType()),
        DtoFieldMetadata(wireName: 'watching', type: DtoIntegerType()),
      ],
    ),
  ]);
}

DtoSchemaRegistry dartOrpcCreateActivityModuleLocalDtoSchemaRegistry() =>
    _$createActivityModuleLocalDtoSchemaRegistry();

DtoSchemaRegistry _$createActivityModuleDtoSchemaRegistry() {
  return DtoSchemaRegistry([
    ...dartOrpcCreateStoreModuleLocalDtoSchemaRegistry().schemas,
    ..._$createActivityModuleLocalDtoSchemaRegistry().schemas,
  ]);
}

DtoSchemaRegistry dartOrpcCreateActivityModuleDtoSchemaRegistry() =>
    _$createActivityModuleDtoSchemaRegistry();

class ActivityClientRoot {
  ActivityClientRoot({required RpcClientTransports transports})
    : _transports = transports;

  final RpcClientTransports _transports;

  late final activity = ActivityClient(_transports);
}

class ActivityClient {
  ActivityClient(this._transports);

  final RpcClientTransports _transports;

  Stream<ActivityDto> live() {
    return RpcStreamCaller(
      _transports.requireStreaming('activity.live'),
    ).call<ActivityDto>(
      method: 'activity.live',
      options: null,
      decode: (json) => ActivityDto.fromJson(
        Map<String, dynamic>.from(
          expectJsonObject(json, context: 'RPC response for "activity.live"'),
        ),
      ),
    );
  }

  Future<KitchenStatsDto> stats() {
    return RpcCaller(
      _transports.requireUnary('activity.stats'),
    ).call<KitchenStatsDto>(
      method: 'activity.stats',
      options: null,
      decode: (json) => KitchenStatsDto.fromJson(
        Map<String, dynamic>.from(
          expectJsonObject(json, context: 'RPC response for "activity.stats"'),
        ),
      ),
    );
  }
}

extension DartOrpcActivityModuleGenerated on ActivityModule {
  RpcProcedureRegistry procedureRegistry() =>
      dartOrpcCreateActivityModuleProcedureRegistry();
  RestRouteRegistry restRouteRegistry() =>
      dartOrpcCreateActivityModuleRestRouteRegistry();
  ProcedureMetadataRegistry procedureMetadata() =>
      dartOrpcCreateActivityModuleProcedureMetadataRegistry();
  DtoSchemaRegistry dtoSchemaRegistry() =>
      dartOrpcCreateActivityModuleDtoSchemaRegistry();
  JsonObject openApiDocument({OpenApiDocumentOptions? options}) =>
      dartOrpcCreateActivityModuleOpenApiDocument(options: options);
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
  }) => dartOrpcBuildActivityModuleRpcApp(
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
  ActivityClientRoot createClient({required RpcClientTransports transports}) =>
      ActivityClientRoot(transports: transports);
}
