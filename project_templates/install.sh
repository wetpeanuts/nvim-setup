#!/usr/bin/env bash

if [[ ! -d project_templates ]]; then
    echo "Error: run this script from the repo root (project_templates dir not found in CWD)" >&2
    exit 1
fi

LOCAL_BIN_DIR=$HOME/.local/bin
INITPROJ_CONFIG_DIR=$HOME/.config/initproj
PROJECT_TEMPLATES_ROOT_FILE=$INITPROJ_CONFIG_DIR/project_templates_root
PROJECT_TEMPLATES_ROOT=$PWD/project_templates
INITPROJ_EXE=$LOCAL_BIN_DIR/initproj

mkdir -p "$LOCAL_BIN_DIR"
mkdir -p "$INITPROJ_CONFIG_DIR"

echo "[1/2] Initializing '$PROJECT_TEMPLATES_ROOT_FILE'..."
echo "$PROJECT_TEMPLATES_ROOT" > "$PROJECT_TEMPLATES_ROOT_FILE"
echo "[1/2] Done"

echo "[2/2] Initializing '$INITPROJ_EXE'"
ln -sf "$PROJECT_TEMPLATES_ROOT/initproj.sh" "$INITPROJ_EXE"
echo "[2/2] Done"
echo "Setup complete"
