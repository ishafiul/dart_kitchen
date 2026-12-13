#!/usr/bin/env bash
# Builds Dart Kitchen and deploys it to Dart on Demand as one app: the
# dart_orpc server, with the Flutter web app in its public/ folder.
#
#   tool/deploy.sh                 # dod deploy server
#   tool/deploy.sh --team acme     # extra arguments go to dod deploy
#   DOD=/path/to/dod tool/deploy.sh
set -euo pipefail
cd "$(dirname "$0")/.."

echo "› generating the server code and the contract package"
(cd server && dart run build_runner build)

echo "› building the Flutter web app"
(cd app && flutter pub get >/dev/null && flutter build web --release)

echo "› copying it into server/public"
rm -rf server/public
cp -R app/build/web server/public

echo "› deploying"
"${DOD:-dod}" deploy server "$@"
