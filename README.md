# Dart Kitchen

Recipes from everyone, live. A Flutter web app on a [dart_orpc](https://github.com/ishafiul/dart_orpc) server, deployed as one app on [Dart on Demand](https://github.com/ishafiul/dart_on_demand).

**Live:** [dart-kitchen-n2ukzw.craftiq.studio](https://dart-kitchen-n2ukzw.craftiq.studio) · API docs at [/docs](https://dart-kitchen-n2ukzw.craftiq.studio/docs/)

No account needed: browse and search the recipes, scale servings, like a recipe, and add your own. Everyone with the page open sees new recipes and likes as they happen.

## What it shows

- **One contract, a typed client in the browser.** Procedures are declared once, on the server's controllers. The build generates RPC, REST, OpenAPI and a browser-safe **contract package** (`server/contract`, `dart_kitchen_contract`) with the DTOs and a typed `AppClient`. The Flutter app depends only on that package, never on the server.
- **Calls over HTTP, a live stream over WebSocket.** `api.recipe.list(...)` is a `POST /rpc`; `activity.live()` is a typed `Stream<ActivityDto>` on `/rpc/ws`. It's the same stream that REST clients get as Server-Sent Events on `/activity`.
- **Validation errors field by field.** Luthor rules on `CreateRecipeDto`, plus the server's own checks on list items, come back as issues with a path (`ingredients.2.name`, `steps.0`). The form shows each issue under its field and checks nothing itself.
- **Typed errors.** `NOT_FOUND` gets its own page; `RESOURCE_EXHAUSTED` and `UNAVAILABLE` get their own messages.
- **One app on Dart on Demand.** The node serves the Flutter build (`public/`) and the docs page itself, without waking the server. Deep links like `/r/shakshuka` get `index.html` (`spa = true`). The server starts on the first API call and stops when idle. Recipes people add and every recipe's likes live in the node's key-value store.

## Layout

```text
server/                 dart_orpc server (package dart_kitchen)
  lib/modules/recipe/   recipe.list, get, create, like
  lib/modules/activity/ activity.live (stream), activity.stats
  lib/store/            KitchenStore (house recipes + KV), ActivityHub
  contract/             GENERATED: dart_kitchen_contract, the Flutter app's client
                        (only its pubspec.yaml is committed; lib/ is git-ignored)
  app.toml              Dart on Demand settings: assets, spa, the KV store
app/                    Flutter web app (package kitchen_app)
  lib/kitchen.dart      the typed client: HTTP for calls, WebSocket for the feed
  web/docs/index.html   Scalar API docs, served as a static file
tool/deploy.sh          generate, build the web app into server/public, dod deploy
```

| Procedure | REST | What it does |
|---|---|---|
| `recipe.list` | `GET /recipes?q=&tag=&sort=newest\|popular\|quickest` | Search and filter, with every tag and its count |
| `recipe.get` | `GET /recipes/:id` | One recipe, or `NOT_FOUND` |
| `recipe.create` | `POST /recipes` | Add a recipe; it stays for a week |
| `recipe.like` | `POST /recipes/:id/like` | Like it; returns the new count |
| `activity.live` | `GET /activity` (SSE) | The latest events, then each one live |
| `activity.stats` | `GET /stats` | Recipes, chefs, likes, people watching |

## Run it locally

The contract package's code isn't committed, so generate it first (`tool/deploy.sh` does this too):

```sh
cd server && dart run build_runner build              # writes contract/lib
cd server && dart run bin/server.dart                 # API on http://127.0.0.1:8080
cd app && flutter run -d chrome --dart-define=API_URL=http://127.0.0.1:8080
```

Run alone, the server keeps everything in memory and allows cross-origin calls from `flutter run`.

## Change the API

Edit a controller or a `*_dtos.dart` file, then regenerate the server code and the contract package:

```sh
cd server && dart run build_runner build
```

The Flutter app sees the change at once: a renamed field or procedure is a compile error in the app, not a broken request in production.

## Deploy

```sh
tool/deploy.sh            # needs dod, logged in to your server
```

dod only deploys a build made with the Dart version the server runs (3.14.1). The script takes that SDK from asdf (`asdf plugin add dart && asdf install dart 3.14.1`), or from `DART_SDK` if you set it.

It regenerates the code, builds the web app with `flutter build web` into `server/public`, and runs `dod deploy server`. The first deploy prints the app's address.

## Tests

```sh
cd server && dart test     # search, sorting, validation issues, likes, the feed
cd app && flutter test     # the home page, the live feed, the not-found page
```

## Limits

- Recipes people add are kept for a week, and at most 300 at a time. The 12 house recipes are in the code, so the kitchen is never empty.
- Likes are saved at most every 10 seconds per recipe and when the server stops, so a busy recipe doesn't use up the store's monthly writes. When the app runs as several copies, a like can occasionally be lost.
- The live feed covers what the copy of the server you're connected to has seen.
