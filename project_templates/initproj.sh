#!/usr/bin/env bash

if [[ $# -ne 2 ]]; then
    echo "Usage: initproj <project_template> <project_name>"
    echo "Available project templates:"
    echo "  - c_default"
    exit 1
fi

TEMPLATE_NAME=$1
PROJECT_NAME=$2

for NAME in "$TEMPLATE_NAME" "$PROJECT_NAME"; do
    if [[ -z "$NAME" || "$NAME" == */* || "$NAME" == . || "$NAME" == .. ]]; then
        echo "Error: '$NAME' is not a valid name" >&2
        exit 1
    fi
done

INIT_PROJECT_CONFIG_DIR=$HOME/.config/initproj
PROJECT_TEMPLATES_ROOT_FILE=$INIT_PROJECT_CONFIG_DIR/project_templates_root

if [[ ! -f "$PROJECT_TEMPLATES_ROOT_FILE" ]]; then
    echo "Error: $PROJECT_TEMPLATES_ROOT_FILE not found, run install.sh first" >&2
    exit 1
fi

PROJECT_TEMPLATES_ROOT=$(cat "$PROJECT_TEMPLATES_ROOT_FILE")
PROJECT_TEMPLATE_DIR=$PROJECT_TEMPLATES_ROOT/$TEMPLATE_NAME

if [[ ! -d "$PROJECT_TEMPLATE_DIR" ]]; then
    echo "Error: template '$TEMPLATE_NAME' not found in $PROJECT_TEMPLATES_ROOT" >&2
    exit 1
fi

if [[ -e "$PROJECT_NAME" || -L "$PROJECT_NAME" ]]; then
    echo "Error: '$PROJECT_NAME' already exists in $PWD" >&2
    exit 1
fi

echo "Initializing '$TEMPLATE_NAME' template in '$PWD/$PROJECT_NAME'..."
mkdir "$PROJECT_NAME"
cp -RL "$PROJECT_TEMPLATE_DIR"/. "$PROJECT_NAME"
mv "$PROJECT_NAME/.gitignore.template" "$PROJECT_NAME/.gitignore"
echo "Done"

