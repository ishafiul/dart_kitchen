// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// RpcModuleGenerator
// **************************************************************************

// ignore_for_file: unnecessary_import

export 'package:dart_kitchen/app.dart';
export 'package:dart_kitchen/modules/activity/activity_module.orpc.dart';
export 'package:dart_kitchen/modules/recipe/recipe_module.orpc.dart';

import 'package:dart_kitchen/app.dart';
import 'package:dart_kitchen/modules/activity/activity_controller.dart';
import 'package:dart_kitchen/modules/activity/activity_module.orpc.dart';
import 'package:dart_kitchen/modules/recipe/recipe_controller.dart';
import 'package:dart_kitchen/modules/recipe/recipe_module.orpc.dart';
import 'package:dart_kitchen/modules/recipe/recipe_service.dart';
import 'package:dart_kitchen/store/activity_hub.dart';
import 'package:dart_kitchen/store/kitchen_store.dart';
import 'package:dart_kitchen/store/store_module.orpc.dart';
import 'package:dart_orpc/dart_orpc.dart';

/// Replacements for the providers of an app built from
/// [AppModule], for tests.
///
/// Each field that is set replaces that provider for everything
/// that depends on it. The app does not build, initialize or
/// dispose a replacement: whoever passes it owns it.
final class AppModuleOverrides {
  const AppModuleOverrides({
    this.kitchenStore,
    this.activityHub,
    this.recipeService,
  });

  final KitchenStore? kitchenStore;
  final ActivityHub? activityHub;
  final RecipeService? recipeService;
}

class _$AppModuleContainer {
  _$AppModuleContainer(
    this._scope, {
    required this.kitchenStore,
    required this.activityHub,
    required this.recipeService,
    required this.recipeController,
    required this.activityController,
  });

  final RpcProviderScope _scope;

  final KitchenStore kitchenStore;

  final ActivityHub activityHub;

  final RecipeService recipeService;

  final RecipeController recipeController;

  final ActivityController activityController;

  /// Disposes what the container built, in reverse build order.
  Future<void> dispose() => _scope.dispose();
}

Future<_$AppModuleContainer> _$createAppModuleContainer({
  AppModuleOverrides overrides = const AppModuleOverrides(),
}) => RpcProviderScope.build((scope) async {
  final kitchenStore =
      overrides.kitchenStore ?? await scope.own(KitchenStore());
  final activityHub = overrides.activityHub ?? await scope.own(ActivityHub());
  final recipeService =
      overrides.recipeService ??
      await scope.own(RecipeService(kitchenStore, activityHub));
  final recipeController = await scope.own(RecipeController(recipeService));
  final activityController = await scope.own(
    ActivityController(activityHub, kitchenStore),
  );
  return _$AppModuleContainer(
    scope,
    kitchenStore: kitchenStore,
    activityHub: activityHub,
    recipeService: recipeService,
    recipeController: recipeController,
    activityController: activityController,
  );
});

RpcProcedureRegistry _$createAppModuleProcedureRegistryFromContainer(
  _$AppModuleContainer container,
) {
  final metadataRegistry = _$appModuleProcedureMetadata;
  return RpcProcedureRegistry([
    RpcUnaryProcedure<ListRecipesDto, RecipeListDto>(
      method: 'recipe.list',
      decodeInput: (rawInput) => decodeRpcInputWithLuthor<ListRecipesDto>(
        rawInput: rawInput,
        method: 'recipe.list',
        validate: $ListRecipesDtoValidate,
      ),
      encodeOutput: (output) => encodeRpcOutputJsonWithLuthor<RecipeListDto>(
        output: output,
        method: 'recipe.list',
        toJson: (output) => output.toJson(),
        validateJson: $RecipeListDtoSchema.validate,
      ),
      metadata: metadataRegistry['recipe.list']!,

      handler: (context, input) =>
          container.recipeController.list(context, input),
    ),
    RpcUnaryProcedure<RecipeIdDto, RecipeDto>(
      method: 'recipe.get',
      decodeInput: (rawInput) => decodeRpcInputWithLuthor<RecipeIdDto>(
        rawInput: rawInput,
        method: 'recipe.get',
        validate: $RecipeIdDtoValidate,
      ),
      encodeOutput: (output) => encodeRpcOutputJsonWithLuthor<RecipeDto>(
        output: output,
        method: 'recipe.get',
        toJson: (output) => output.toJson(),
        validateJson: $RecipeDtoSchema.validate,
      ),
      metadata: metadataRegistry['recipe.get']!,

      handler: (context, input) =>
          container.recipeController.get(context, input),
    ),
    RpcUnaryProcedure<CreateRecipeDto, RecipeDto>(
      method: 'recipe.create',
      decodeInput: (rawInput) => decodeRpcInputWithLuthor<CreateRecipeDto>(
        rawInput: rawInput,
        method: 'recipe.create',
        validate: $CreateRecipeDtoValidate,
      ),
      encodeOutput: (output) => encodeRpcOutputJsonWithLuthor<RecipeDto>(
        output: output,
        method: 'recipe.create',
        toJson: (output) => output.toJson(),
        validateJson: $RecipeDtoSchema.validate,
      ),
      metadata: metadataRegistry['recipe.create']!,

      handler: (context, input) =>
          container.recipeController.create(context, input),
    ),
    RpcUnaryProcedure<RecipeIdDto, LikeResultDto>(
      method: 'recipe.like',
      decodeInput: (rawInput) => decodeRpcInputWithLuthor<RecipeIdDto>(
        rawInput: rawInput,
        method: 'recipe.like',
        validate: $RecipeIdDtoValidate,
      ),
      encodeOutput: (output) => encodeRpcOutputJsonWithLuthor<LikeResultDto>(
        output: output,
        method: 'recipe.like',
        toJson: (output) => output.toJson(),
        validateJson: $LikeResultDtoSchema.validate,
      ),
      metadata: metadataRegistry['recipe.like']!,

      handler: (context, input) =>
          container.recipeController.like(context, input),
    ),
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

/// Builds the providers and returns the procedures; nothing disposes
/// the providers. Use `buildRpcApp`, whose `close` does, to manage them.
Future<RpcProcedureRegistry> _$createAppModuleProcedureRegistry({
  AppModuleOverrides overrides = const AppModuleOverrides(),
}) async => _$createAppModuleProcedureRegistryFromContainer(
  await _$createAppModuleContainer(overrides: overrides),
);

Future<RpcProcedureRegistry> dartOrpcCreateAppModuleProcedureRegistry({
  AppModuleOverrides overrides = const AppModuleOverrides(),
}) => _$createAppModuleProcedureRegistry(overrides: overrides);

Future<
  ({
    RpcProcedureRegistry procedures,
    RestRouteRegistry restRoutes,
    Future<void> Function() dispose,
  })
>
_$createAppModuleRuntime({
  AppModuleOverrides overrides = const AppModuleOverrides(),
}) async {
  final container = await _$createAppModuleContainer(overrides: overrides);
  return (
    procedures: _$createAppModuleProcedureRegistryFromContainer(container),
    restRoutes: _$createAppModuleRestRouteRegistryFromContainer(container),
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
dartOrpcCreateAppModuleRuntime({
  AppModuleOverrides overrides = const AppModuleOverrides(),
}) => _$createAppModuleRuntime(overrides: overrides);

RestRouteRegistry _$createAppModuleRestRouteRegistryFromContainer(
  _$AppModuleContainer container,
) {
  final metadataRegistry = _$appModuleProcedureMetadata;
  return RestRouteRegistry([
    RestUnaryRoute(
      method: 'GET',
      path: '/recipes',
      handler: (context, request, pathParameters) async {
        final rawInput = <String, Object?>{};
        rawInput['q'] = decodeOptionalRestValue(
          rawValue: request.queryParameters['q'],
          codec: RestValueCodec.string,
          source: 'query parameter',
          name: 'q',
          route: 'GET /recipes',
        );
        rawInput['tag'] = decodeOptionalRestValue(
          rawValue: request.queryParameters['tag'],
          codec: RestValueCodec.string,
          source: 'query parameter',
          name: 'tag',
          route: 'GET /recipes',
        );
        rawInput['sort'] = decodeRestValue(
          rawValue: request.queryParameters['sort'],
          codec: RestValueCodec.string,
          source: 'query parameter',
          name: 'sort',
          route: 'GET /recipes',
        );
        final input = ((rawInput) => decodeRpcInputWithLuthor<ListRecipesDto>(
          rawInput: rawInput,
          method: 'recipe.list',
          validate: $ListRecipesDtoValidate,
        ))(rawInput);
        final output = await container.recipeController.list(context, input);
        return encodeRpcOutputJsonWithLuthor<RecipeListDto>(
          output: output,
          method: 'recipe.list',
          toJson: (output) => output.toJson(),
          validateJson: $RecipeListDtoSchema.validate,
        );
      },
      metadata: metadataRegistry['recipe.list']!,
    ),
    RestUnaryRoute(
      method: 'GET',
      path: '/recipes/:id',
      handler: (context, request, pathParameters) async {
        final rawInput = <String, Object?>{};
        rawInput['id'] = decodeRestValue(
          rawValue: pathParameters['id'],
          codec: RestValueCodec.string,
          source: 'path parameter',
          name: 'id',
          route: 'GET /recipes/:id',
        );
        final input = ((rawInput) => decodeRpcInputWithLuthor<RecipeIdDto>(
          rawInput: rawInput,
          method: 'recipe.get',
          validate: $RecipeIdDtoValidate,
        ))(rawInput);
        final output = await container.recipeController.get(context, input);
        return encodeRpcOutputJsonWithLuthor<RecipeDto>(
          output: output,
          method: 'recipe.get',
          toJson: (output) => output.toJson(),
          validateJson: $RecipeDtoSchema.validate,
        );
      },
      metadata: metadataRegistry['recipe.get']!,
    ),
    RestUnaryRoute(
      method: 'POST',
      path: '/recipes',
      handler: (context, request, pathParameters) async {
        final rawInput = decodeRestRpcInputBody(
          request,
          route: 'POST /recipes',
          parameterName: 'input',
        );
        final input = ((rawInput) => decodeRpcInputWithLuthor<CreateRecipeDto>(
          rawInput: rawInput,
          method: 'recipe.create',
          validate: $CreateRecipeDtoValidate,
        ))(rawInput);
        final output = await container.recipeController.create(context, input);
        return encodeRpcOutputJsonWithLuthor<RecipeDto>(
          output: output,
          method: 'recipe.create',
          toJson: (output) => output.toJson(),
          validateJson: $RecipeDtoSchema.validate,
        );
      },
      metadata: metadataRegistry['recipe.create']!,
    ),
    RestUnaryRoute(
      method: 'POST',
      path: '/recipes/:id/like',
      handler: (context, request, pathParameters) async {
        final rawInput = <String, Object?>{};
        rawInput['id'] = decodeRestValue(
          rawValue: pathParameters['id'],
          codec: RestValueCodec.string,
          source: 'path parameter',
          name: 'id',
          route: 'POST /recipes/:id/like',
        );
        final input = ((rawInput) => decodeRpcInputWithLuthor<RecipeIdDto>(
          rawInput: rawInput,
          method: 'recipe.like',
          validate: $RecipeIdDtoValidate,
        ))(rawInput);
        final output = await container.recipeController.like(context, input);
        return encodeRpcOutputJsonWithLuthor<LikeResultDto>(
          output: output,
          method: 'recipe.like',
          toJson: (output) => output.toJson(),
          validateJson: $LikeResultDtoSchema.validate,
        );
      },
      metadata: metadataRegistry['recipe.like']!,
    ),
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

/// Builds the providers and returns the REST routes; nothing disposes
/// the providers. Use `buildRpcApp`, whose `close` does, to manage them.
Future<RestRouteRegistry> _$createAppModuleRestRouteRegistry({
  AppModuleOverrides overrides = const AppModuleOverrides(),
}) async => _$createAppModuleRestRouteRegistryFromContainer(
  await _$createAppModuleContainer(overrides: overrides),
);

Future<RestRouteRegistry> dartOrpcCreateAppModuleRestRouteRegistry({
  AppModuleOverrides overrides = const AppModuleOverrides(),
}) => _$createAppModuleRestRouteRegistry(overrides: overrides);

final ProcedureMetadataRegistry _$appModuleProcedureMetadata =
    ProcedureMetadataRegistry([
      const ProcedureMetadata(
        rpcMethod: 'recipe.list',
        controllerNamespace: 'recipe',
        methodName: 'list',
        path: RestProcedureMetadata(method: 'GET', path: '/recipes'),
        inputTypeCode: 'ListRecipesDto',
        outputTypeCode: 'RecipeListDto',
        description: 'Search and filter recipes, with every tag and its count.',
        tags: ['recipes'],
        parameters: [
          ProcedureParameterMetadata(
            parameterName: 'q',
            wireName: 'q',
            source: ProcedureParameterSourceKind.query,
            typeCode: 'String?',
          ),
          ProcedureParameterMetadata(
            parameterName: 'tag',
            wireName: 'tag',
            source: ProcedureParameterSourceKind.query,
            typeCode: 'String?',
          ),
          ProcedureParameterMetadata(
            parameterName: 'sort',
            wireName: 'sort',
            source: ProcedureParameterSourceKind.query,
            typeCode: 'String',
          ),
        ],
      ),
      const ProcedureMetadata(
        rpcMethod: 'recipe.get',
        controllerNamespace: 'recipe',
        methodName: 'get',
        path: RestProcedureMetadata(method: 'GET', path: '/recipes/:id'),
        inputTypeCode: 'RecipeIdDto',
        outputTypeCode: 'RecipeDto',
        description: 'One recipe, or NOT_FOUND.',
        tags: ['recipes'],
        parameters: [
          ProcedureParameterMetadata(
            parameterName: 'id',
            wireName: 'id',
            source: ProcedureParameterSourceKind.path,
            typeCode: 'String',
          ),
        ],
      ),
      const ProcedureMetadata(
        rpcMethod: 'recipe.create',
        controllerNamespace: 'recipe',
        methodName: 'create',
        path: RestProcedureMetadata(
          method: 'POST',
          path: '/recipes',
          statusCode: 201,
        ),
        inputTypeCode: 'CreateRecipeDto',
        outputTypeCode: 'RecipeDto',
        description: 'Add a recipe. It stays for a week.',
        tags: ['recipes'],
        parameters: [
          ProcedureParameterMetadata(
            parameterName: 'input',
            wireName: 'input',
            source: ProcedureParameterSourceKind.body,
            typeCode: 'CreateRecipeDto',
          ),
        ],
      ),
      const ProcedureMetadata(
        rpcMethod: 'recipe.like',
        controllerNamespace: 'recipe',
        methodName: 'like',
        path: RestProcedureMetadata(method: 'POST', path: '/recipes/:id/like'),
        inputTypeCode: 'RecipeIdDto',
        outputTypeCode: 'LikeResultDto',
        description: 'Like a recipe and get its new number of likes.',
        tags: ['recipes'],
        parameters: [
          ProcedureParameterMetadata(
            parameterName: 'id',
            wireName: 'id',
            source: ProcedureParameterSourceKind.path,
            typeCode: 'String',
          ),
        ],
      ),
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

ProcedureMetadataRegistry _$createAppModuleProcedureMetadataRegistry() =>
    _$appModuleProcedureMetadata;

ProcedureMetadataRegistry dartOrpcCreateAppModuleProcedureMetadataRegistry() =>
    _$createAppModuleProcedureMetadataRegistry();

JsonObject _$createAppModuleOpenApiDocument({OpenApiDocumentOptions? options}) {
  final effectiveOptions = options ?? const OpenApiDocumentOptions();
  return createOpenApiDocument(
    title: effectiveOptions.title ?? 'App API',
    version: effectiveOptions.version,
    description: effectiveOptions.description,
    servers: effectiveOptions.servers,
    procedures: _$createAppModuleProcedureMetadataRegistry(),
    schemas: _$createAppModuleDtoSchemaRegistry(),
  );
}

JsonObject dartOrpcCreateAppModuleOpenApiDocument({
  OpenApiDocumentOptions? options,
}) => _$createAppModuleOpenApiDocument(options: options);

Future<RpcHttpApp> _$buildAppModuleRpcApp({
  AppModuleOverrides overrides = const AppModuleOverrides(),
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
  final effectiveOpenApiTitle = effectiveOpenApi.title ?? 'App API';
  final effectiveOpenApiPath = effectiveDocs.openApiPath;
  final container = await _$createAppModuleContainer(overrides: overrides);
  final procedures = _$createAppModuleProcedureRegistryFromContainer(container);
  final restRoutes = _$createAppModuleRestRouteRegistryFromContainer(container);
  return RpcHttpApp(
    procedures: procedures,
    restRoutes: restRoutes,
    onClose: container.dispose,
    openApiDocument: _$createAppModuleOpenApiDocument(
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

Future<RpcHttpApp> dartOrpcBuildAppModuleRpcApp({
  AppModuleOverrides overrides = const AppModuleOverrides(),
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
}) => _$buildAppModuleRpcApp(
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

DtoSchemaRegistry _$createAppModuleLocalDtoSchemaRegistry() {
  return DtoSchemaRegistry(const []);
}

DtoSchemaRegistry dartOrpcCreateAppModuleLocalDtoSchemaRegistry() =>
    _$createAppModuleLocalDtoSchemaRegistry();

DtoSchemaRegistry _$createAppModuleDtoSchemaRegistry() {
  return DtoSchemaRegistry([
    ...dartOrpcCreateStoreModuleLocalDtoSchemaRegistry().schemas,
    ...dartOrpcCreateRecipeModuleLocalDtoSchemaRegistry().schemas,
    ...dartOrpcCreateActivityModuleLocalDtoSchemaRegistry().schemas,
    ..._$createAppModuleLocalDtoSchemaRegistry().schemas,
  ]);
}

DtoSchemaRegistry dartOrpcCreateAppModuleDtoSchemaRegistry() =>
    _$createAppModuleDtoSchemaRegistry();

class AppClient {
  AppClient({required RpcClientTransports transports})
    : _transports = transports;

  final RpcClientTransports _transports;

  late final RecipeClientRoot _recipeModuleClient = RecipeClientRoot(
    transports: _transports,
  );
  late final ActivityClientRoot _activityModuleClient = ActivityClientRoot(
    transports: _transports,
  );
  late final recipe = _recipeModuleClient.recipe;
  late final activity = _activityModuleClient.activity;
}

extension DartOrpcAppModuleGenerated on AppModule {
  Future<RpcProcedureRegistry> procedureRegistry({
    AppModuleOverrides overrides = const AppModuleOverrides(),
  }) => dartOrpcCreateAppModuleProcedureRegistry(overrides: overrides);
  Future<RestRouteRegistry> restRouteRegistry({
    AppModuleOverrides overrides = const AppModuleOverrides(),
  }) => dartOrpcCreateAppModuleRestRouteRegistry(overrides: overrides);
  ProcedureMetadataRegistry procedureMetadata() =>
      dartOrpcCreateAppModuleProcedureMetadataRegistry();
  DtoSchemaRegistry dtoSchemaRegistry() =>
      dartOrpcCreateAppModuleDtoSchemaRegistry();
  JsonObject openApiDocument({OpenApiDocumentOptions? options}) =>
      dartOrpcCreateAppModuleOpenApiDocument(options: options);
  Future<RpcHttpApp> buildRpcApp({
    AppModuleOverrides overrides = const AppModuleOverrides(),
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
  }) => dartOrpcBuildAppModuleRpcApp(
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
  AppClient createClient({required RpcClientTransports transports}) =>
      AppClient(transports: transports);
}
