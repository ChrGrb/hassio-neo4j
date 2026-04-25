#!/bin/bash
set -e

OPTIONS=/data/options.json

NEO4J_PASSWORD=$(jq --raw-output '.neo4j_password' "${OPTIONS}")
HEAP_INITIAL=$(jq --raw-output '.memory_heap_initial_size' "${OPTIONS}")
HEAP_MAX=$(jq --raw-output '.memory_heap_max_size' "${OPTIONS}")
PAGECACHE=$(jq --raw-output '.memory_pagecache_size' "${OPTIONS}")
PLUGINS=$(jq --compact-output '.neo4j_plugins' "${OPTIONS}")

DATA_DIR=/data/neo4j

mkdir -p \
    "${DATA_DIR}/data" \
    "${DATA_DIR}/logs" \
    "${DATA_DIR}/import" \
    "${DATA_DIR}/plugins"

# Auth — only applied on first start; changing this after first run requires
# using the Neo4j browser or cypher-shell to update the stored password.
export NEO4J_AUTH="neo4j/${NEO4J_PASSWORD}"

export NEO4J_server_memory_heap_initial__size="${HEAP_INITIAL}"
export NEO4J_server_memory_heap_max__size="${HEAP_MAX}"
export NEO4J_server_memory_pagecache_size="${PAGECACHE}"

export NEO4J_server_default__listen__address="0.0.0.0"
export NEO4J_server_bolt_listen__address="0.0.0.0:7687"
export NEO4J_server_http_listen__address="0.0.0.0:7474"

export NEO4J_server_directories_data="${DATA_DIR}/data"
export NEO4J_server_directories_logs="${DATA_DIR}/logs"
export NEO4J_server_directories_import="${DATA_DIR}/import"
export NEO4J_server_directories_plugins="${DATA_DIR}/plugins"

export NEO4J_PLUGINS="${PLUGINS}"

echo "[INFO] Starting Neo4j..."
exec /startup/docker-entrypoint.sh neo4j
