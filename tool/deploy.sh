#!/usr/bin/env bash
# Builds Dart Kitchen and deploys it to Dart on Demand as one app: the
# dart_orpc server, with the Flutter web app in its public/ folder.
#
#   tool/deploy.sh                 # dod deploy server
#   tool/deploy.sh --team acme     # extra arguments go to dod deploy
#   DOD=/path/to/dod tool/deploy.sh
#   DART_SDK=/path/to/dart-sdk tool/deploy.sh
#
# dod only deploys a build made with the Dart version the server runs
# (DOD_DART, 3.14.1 now). Flutter's bundled Dart may be older, so without
# DART_SDK the script uses that version from asdf:
#   asdf plugin add dart && asdf install dart 3.14.1
set -euo pipefail
cd "$(dirname "$0")/.."

DOD_DART="${DOD_DART:-3.14.1}"
if [[ -z "${DART_SDK:-}" ]]; then
  if command -v asdf >/dev/null && DART_SDK="$(asdf where dart "$DOD_DART" 2>/dev/null)"; then
    export DART_SDK
  else
    echo "deploy: no Dart $DOD_DART SDK. Run \`asdf install dart $DOD_DART\`, or set DART_SDK." >&2
    exit 1
  fi
fi
echo "› deploying with the Dart SDK in $DART_SDK"

echo "› generating the server code and the contract package"
(cd server && dart run build_runner build)

echo "› building the Flutter web app"
(cd app && flutter pub get >/dev/null && flutter build web --release)

echo "› copying it into server/public"
rm -rf server/public
cp -R app/build/web server/public

echo "› deploying"
"${DOD:-dod}" deploy server "$@"
