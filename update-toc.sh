#!/usr/bin/env bash
set -ex

cd "$(dirname "$0")"
git pull --rebase
doctoc --title '## Recipes' Cookbook.md
git add Cookbook.md
git commit -m 'Update TOC' || true
git push
