// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// RpcModuleGenerator
// **************************************************************************

// ignore_for_file: unnecessary_import

export 'package:dart_kitchen/modules/recipe/recipe_dtos.dart';
export 'package:dart_kitchen/modules/recipe/recipe_module.dart';

import 'package:dart_kitchen/modules/recipe/recipe_controller.dart';
import 'package:dart_kitchen/modules/recipe/recipe_dtos.dart';
import 'package:dart_kitchen/modules/recipe/recipe_module.dart';
import 'package:dart_kitchen/modules/recipe/recipe_service.dart';
import 'package:dart_kitchen/store/activity_hub.dart';
import 'package:dart_kitchen/store/kitchen_store.dart';
import 'package:dart_kitchen/store/store_module.orpc.dart';
import 'package:dart_orpc/dart_orpc.dart';

class _$RecipeModuleContainer {
  _$RecipeModuleContainer({
    required this.kitchenStore,
    required this.activityHub,
    required this.recipeService,
    required this.recipeController,
  });

  final KitchenStore kitchenStore;

  final ActivityHub activityHub;

  final RecipeService recipeService;

  final RecipeController recipeController;

  Future<void> dispose() => disposeRpcProviders([
    recipeController,
    recipeService,
    activityHub,
    kitchenStore,
  ]);
}

_$RecipeModuleContainer _$createRecipeModuleContainer() {
  final kitchenStore = KitchenStore();
  final activityHub = ActivityHub();

  final recipeService = RecipeService(kitchenStore, activityHub);

  final recipeController = RecipeController(recipeService);

  return _$RecipeModuleContainer(
    kitchenStore: kitchenStore,
    activityHub: activityHub,
    recipeService: recipeService,
    recipeController: recipeController,
  );
}

RpcProcedureRegistry _$createRecipeModuleProcedureRegistryFromContainer(
  _$RecipeModuleContainer container,
) {
  final metadataRegistry = _$recipeModuleProcedureMetadata;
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
  ]);
}

RpcProcedureRegistry _$createRecipeModuleProcedureRegistry() =>
    _$createRecipeModuleProcedureRegistryFromContainer(
      _$createRecipeModuleContainer(),
    );

RpcProcedureRegistry dartOrpcCreateRecipeModuleProcedureRegistry() =>
    _$createRecipeModuleProcedureRegistry();

({RpcProcedureRegistry procedures, RestRouteRegistry restRoutes})
_$createRecipeModuleRuntime() {
  final container = _$createRecipeModuleContainer();
  return (
    procedures: _$createRecipeModuleProcedureRegistryFromContainer(container),
    restRoutes: _$createRecipeModuleRestRouteRegistryFromContainer(container),
  );
}

({RpcProcedureRegistry procedures, RestRouteRegistry restRoutes})
dartOrpcCreateRecipeModuleRuntime() => _$createRecipeModuleRuntime();

RestRouteRegistry _$createRecipeModuleRestRouteRegistryFromContainer(
  _$RecipeModuleContainer container,
) {
  final metadataRegistry = _$recipeModuleProcedureMetadata;
  return RestRouteRegistry([
    RestUnaryRoute(
      method: 'GET',
      path: '/recipes',
      handler: (context, request, pathParameters) async {
        final rawInput = <String, Object?>{};
        rawInput['q'] = decodeRestScalarParameter<String?>(
          rawValue: request.queryParameters['q'],
          source: 'query parameter',
          name: 'q',
          route: 'GET /recipes',
        );
        rawInput['tag'] = decodeRestScalarParameter<String?>(
          rawValue: request.queryParameters['tag'],
          source: 'query parameter',
          name: 'tag',
          route: 'GET /recipes',
        );
        rawInput['sort'] = decodeRestScalarParameter<String>(
          rawValue: request.queryParameters['sort'],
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
        rawInput['id'] = decodeRestScalarParameter<String>(
          rawValue: pathParameters['id'],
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
        rawInput['id'] = decodeRestScalarParameter<String>(
          rawValue: pathParameters['id'],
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
  ]);
}

RestRouteRegistry _$createRecipeModuleRestRouteRegistry() =>
    _$createRecipeModuleRestRouteRegistryFromContainer(
      _$createRecipeModuleContainer(),
    );

RestRouteRegistry dartOrpcCreateRecipeModuleRestRouteRegistry() =>
    _$createRecipeModuleRestRouteRegistry();

final ProcedureMetadataRegistry _$recipeModuleProcedureMetadata =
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
    ]);

ProcedureMetadataRegistry _$createRecipeModuleProcedureMetadataRegistry() =>
    _$recipeModuleProcedureMetadata;

ProcedureMetadataRegistry
dartOrpcCreateRecipeModuleProcedureMetadataRegistry() =>
    _$createRecipeModuleProcedureMetadataRegistry();

JsonObject _$createRecipeModuleOpenApiDocument({
  OpenApiDocumentOptions? options,
}) {
  final effectiveOptions = options ?? const OpenApiDocumentOptions();
  return createOpenApiDocument(
    title: effectiveOptions.title ?? 'Recipe API',
    version: effectiveOptions.version,
    description: effectiveOptions.description,
    servers: effectiveOptions.servers,
    procedures: _$createRecipeModuleProcedureMetadataRegistry(),
    schemas: _$createRecipeModuleDtoSchemaRegistry(),
  );
}

JsonObject dartOrpcCreateRecipeModuleOpenApiDocument({
  OpenApiDocumentOptions? options,
}) => _$createRecipeModuleOpenApiDocument(options: options);

RpcHttpApp _$buildRecipeModuleRpcApp({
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
  final effectiveOpenApiTitle = effectiveOpenApi.title ?? 'Recipe API';
  final effectiveOpenApiPath = effectiveDocs.openApiPath;
  final container = _$createRecipeModuleContainer();
  final procedures = _$createRecipeModuleProcedureRegistryFromContainer(
    container,
  );
  final restRoutes = _$createRecipeModuleRestRouteRegistryFromContainer(
    container,
  );
  return RpcHttpApp(
    procedures: procedures,
    restRoutes: restRoutes,
    onClose: container.dispose,
    openApiDocument: _$createRecipeModuleOpenApiDocument(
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

RpcHttpApp dartOrpcBuildRecipeModuleRpcApp({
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
}) => _$buildRecipeModuleRpcApp(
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

DtoSchemaRegistry _$createRecipeModuleLocalDtoSchemaRegistry() {
  return DtoSchemaRegistry(const [
    DtoSchemaMetadata(
      name: 'CreateRecipeDto',
      fields: [
        DtoFieldMetadata(
          wireName: 'title',
          type: DtoStringType(),
          constraints: DtoFieldConstraints(min: 3, max: 80),
        ),
        DtoFieldMetadata(
          wireName: 'summary',
          type: DtoStringType(),
          required: false,
          constraints: DtoFieldConstraints(max: 200),
        ),
        DtoFieldMetadata(
          wireName: 'chef',
          type: DtoStringType(),
          constraints: DtoFieldConstraints(min: 2, max: 40),
        ),
        DtoFieldMetadata(
          wireName: 'emoji',
          type: DtoStringType(),
          constraints: DtoFieldConstraints(min: 1, max: 16),
        ),
        DtoFieldMetadata(
          wireName: 'minutes',
          type: DtoIntegerType(),
          constraints: DtoFieldConstraints(min: 1, max: 600),
        ),
        DtoFieldMetadata(
          wireName: 'servings',
          type: DtoIntegerType(),
          constraints: DtoFieldConstraints(min: 1, max: 24),
        ),
        DtoFieldMetadata(
          wireName: 'tags',
          type: DtoListType(DtoStringType()),
          required: false,
        ),
        DtoFieldMetadata(
          wireName: 'ingredients',
          type: DtoListType(DtoObjectType('IngredientDto')),
        ),
        DtoFieldMetadata(wireName: 'steps', type: DtoListType(DtoStringType())),
      ],
      unknownKeys: DtoUnknownKeys.strict,
    ),
    DtoSchemaMetadata(
      name: 'IngredientDto',
      fields: [
        DtoFieldMetadata(
          wireName: 'amount',
          type: DtoNumberType(),
          nullable: true,
          required: false,
          constraints: DtoFieldConstraints(min: 0, max: 10000),
        ),
        DtoFieldMetadata(
          wireName: 'unit',
          type: DtoStringType(),
          required: false,
          constraints: DtoFieldConstraints(max: 16),
        ),
        DtoFieldMetadata(
          wireName: 'name',
          type: DtoStringType(),
          constraints: DtoFieldConstraints(min: 1, max: 60),
        ),
      ],
    ),
    DtoSchemaMetadata(
      name: 'LikeResultDto',
      fields: [
        DtoFieldMetadata(wireName: 'id', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'likes', type: DtoIntegerType()),
      ],
    ),
    DtoSchemaMetadata(
      name: 'ListRecipesDto',
      fields: [
        DtoFieldMetadata(
          wireName: 'q',
          type: DtoStringType(),
          nullable: true,
          required: false,
          constraints: DtoFieldConstraints(max: 80),
        ),
        DtoFieldMetadata(
          wireName: 'tag',
          type: DtoStringType(),
          nullable: true,
          required: false,
          constraints: DtoFieldConstraints(max: 24),
        ),
        DtoFieldMetadata(
          wireName: 'sort',
          type: DtoStringType(),
          required: false,
        ),
      ],
      unknownKeys: DtoUnknownKeys.strict,
    ),
    DtoSchemaMetadata(
      name: 'RecipeCardDto',
      fields: [
        DtoFieldMetadata(wireName: 'id', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'title', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'summary', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'chef', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'emoji', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'minutes', type: DtoIntegerType()),
        DtoFieldMetadata(wireName: 'tags', type: DtoListType(DtoStringType())),
        DtoFieldMetadata(wireName: 'likes', type: DtoIntegerType()),
        DtoFieldMetadata(
          wireName: 'createdAt',
          type: DtoStringType(),
          constraints: DtoFieldConstraints(format: DtoStringFormat.dateTime),
        ),
        DtoFieldMetadata(wireName: 'house', type: DtoBooleanType()),
      ],
    ),
    DtoSchemaMetadata(
      name: 'RecipeDto',
      fields: [
        DtoFieldMetadata(wireName: 'id', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'title', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'summary', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'chef', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'emoji', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'minutes', type: DtoIntegerType()),
        DtoFieldMetadata(wireName: 'servings', type: DtoIntegerType()),
        DtoFieldMetadata(wireName: 'tags', type: DtoListType(DtoStringType())),
        DtoFieldMetadata(
          wireName: 'ingredients',
          type: DtoListType(DtoObjectType('IngredientDto')),
        ),
        DtoFieldMetadata(wireName: 'steps', type: DtoListType(DtoStringType())),
        DtoFieldMetadata(wireName: 'likes', type: DtoIntegerType()),
        DtoFieldMetadata(
          wireName: 'createdAt',
          type: DtoStringType(),
          constraints: DtoFieldConstraints(format: DtoStringFormat.dateTime),
        ),
        DtoFieldMetadata(wireName: 'house', type: DtoBooleanType()),
      ],
    ),
    DtoSchemaMetadata(
      name: 'RecipeIdDto',
      fields: [
        DtoFieldMetadata(
          wireName: 'id',
          type: DtoStringType(),
          constraints: DtoFieldConstraints(min: 1, max: 40),
        ),
      ],
      unknownKeys: DtoUnknownKeys.strict,
    ),
    DtoSchemaMetadata(
      name: 'RecipeListDto',
      fields: [
        DtoFieldMetadata(
          wireName: 'items',
          type: DtoListType(DtoObjectType('RecipeCardDto')),
        ),
        DtoFieldMetadata(
          wireName: 'tags',
          type: DtoListType(DtoObjectType('TagCountDto')),
        ),
        DtoFieldMetadata(wireName: 'total', type: DtoIntegerType()),
      ],
    ),
    DtoSchemaMetadata(
      name: 'TagCountDto',
      fields: [
        DtoFieldMetadata(wireName: 'tag', type: DtoStringType()),
        DtoFieldMetadata(wireName: 'count', type: DtoIntegerType()),
      ],
    ),
  ]);
}

DtoSchemaRegistry dartOrpcCreateRecipeModuleLocalDtoSchemaRegistry() =>
    _$createRecipeModuleLocalDtoSchemaRegistry();

DtoSchemaRegistry _$createRecipeModuleDtoSchemaRegistry() {
  return DtoSchemaRegistry([
    ...dartOrpcCreateStoreModuleLocalDtoSchemaRegistry().schemas,
    ..._$createRecipeModuleLocalDtoSchemaRegistry().schemas,
  ]);
}

DtoSchemaRegistry dartOrpcCreateRecipeModuleDtoSchemaRegistry() =>
    _$createRecipeModuleDtoSchemaRegistry();

class RecipeClientRoot {
  RecipeClientRoot({required RpcClientTransports transports})
    : _transports = transports;

  final RpcClientTransports _transports;

  late final recipe = RecipeClient(_transports);
}

class RecipeClient {
  RecipeClient(this._transports);

  final RpcClientTransports _transports;

  Future<RecipeListDto> list(ListRecipesDto input) {
    return RpcCaller(_transports.requireUnary('recipe.list'))
        .call<RecipeListDto>(
          method: 'recipe.list',
          input: input.toJson(),
          options: null,
          decode: (json) => RecipeListDto.fromJson(
            Map<String, dynamic>.from(
              expectJsonObject(json, context: 'RPC response for "recipe.list"'),
            ),
          ),
        );
  }

  Future<RecipeDto> get(RecipeIdDto input) {
    return RpcCaller(_transports.requireUnary('recipe.get')).call<RecipeDto>(
      method: 'recipe.get',
      input: input.toJson(),
      options: null,
      decode: (json) => RecipeDto.fromJson(
        Map<String, dynamic>.from(
          expectJsonObject(json, context: 'RPC response for "recipe.get"'),
        ),
      ),
    );
  }

  Future<RecipeDto> create(CreateRecipeDto input) {
    return RpcCaller(_transports.requireUnary('recipe.create')).call<RecipeDto>(
      method: 'recipe.create',
      input: input.toJson(),
      options: null,
      decode: (json) => RecipeDto.fromJson(
        Map<String, dynamic>.from(
          expectJsonObject(json, context: 'RPC response for "recipe.create"'),
        ),
      ),
    );
  }

  Future<LikeResultDto> like(RecipeIdDto input) {
    return RpcCaller(_transports.requireUnary('recipe.like'))
        .call<LikeResultDto>(
          method: 'recipe.like',
          input: input.toJson(),
          options: null,
          decode: (json) => LikeResultDto.fromJson(
            Map<String, dynamic>.from(
              expectJsonObject(json, context: 'RPC response for "recipe.like"'),
            ),
          ),
        );
  }
}

extension DartOrpcRecipeModuleGenerated on RecipeModule {
  RpcProcedureRegistry procedureRegistry() =>
      dartOrpcCreateRecipeModuleProcedureRegistry();
  RestRouteRegistry restRouteRegistry() =>
      dartOrpcCreateRecipeModuleRestRouteRegistry();
  ProcedureMetadataRegistry procedureMetadata() =>
      dartOrpcCreateRecipeModuleProcedureMetadataRegistry();
  DtoSchemaRegistry dtoSchemaRegistry() =>
      dartOrpcCreateRecipeModuleDtoSchemaRegistry();
  JsonObject openApiDocument({OpenApiDocumentOptions? options}) =>
      dartOrpcCreateRecipeModuleOpenApiDocument(options: options);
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
  }) => dartOrpcBuildRecipeModuleRpcApp(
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
  RecipeClientRoot createClient({required RpcClientTransports transports}) =>
      RecipeClientRoot(transports: transports);
}
