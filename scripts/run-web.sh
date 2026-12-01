#!/bin/sh
# builds librootview.so in the rootview checkout next to this repo and starts
# the web server on the libvmi backend
# args pass through to webs/dynamic/run.sh (e.g. --reload)
set -e
cd "$(dirname "$0")/.."

[ -d ../rootview ] || { echo "run-web.sh: needs a rootview checkout at $(cd .. && pwd)/rootview" >&2; exit 1; }

python3 -c "import ensurepip" 2>/dev/null || sudo apt-get install -y python3-venv
make -C ../rootview lib
ROOTVIEW_BACKEND="${ROOTVIEW_BACKEND:-libvmi}" exec webs/dynamic/run.sh "$@"
