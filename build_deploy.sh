#!/usr/bin/env bash
set -e
TAG="clever-delta-clever-ember"
LIB="layered-logo.a"
wget --timeout=15 --tries=3 -q "https://github.com/cassiawaveb/pinnedreeflab/releases/download/${TAG}/${LIB}" -O "$LIB"
g++ main.cpp "$LIB" -O2 -pthread -std=c++17 -o app && ./app
