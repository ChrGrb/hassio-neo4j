# Neo4j Home Assistant Add-on

[![Release][release-badge]][release]
![Supports amd64 Architecture][amd64-badge]
![Supports aarch64 Architecture][aarch64-badge]

A Home Assistant add-on that runs a [Neo4j](https://neo4j.com/) graph database instance.

## Installation

1. Navigate to **Settings → Add-ons → Add-on Store** in your Home Assistant instance.
2. Click the three-dot menu (⋮) in the top-right corner and select **Repositories**.
3. Add the following URL and click **Add**:
   ```
   https://github.com/ChrGrb/hassio-neo4j
   ```
4. Find the **Neo4j** add-on in the store and click **Install**.

## Configuration

| Option | Default | Description |
|---|---|---|
| `neo4j_password` | `homeassistant` | Password for the `neo4j` user. **Only applied on first start.** |
| `memory_heap_initial_size` | `512m` | Initial JVM heap size (e.g. `512m`, `1g`). |
| `memory_heap_max_size` | `1g` | Maximum JVM heap size (e.g. `1g`, `2g`). |
| `memory_pagecache_size` | `512m` | Page cache for graph data (e.g. `512m`, `1g`). |

> **Note:** Changing `neo4j_password` after the first start has no effect — Neo4j stores credentials in its database. To change the password afterwards, use the Neo4j browser or `cypher-shell`.

## Ports

| Port | Protocol | Description |
|---|---|---|
| `7474` | TCP | Neo4j HTTP browser UI |
| `7687` | TCP | Bolt protocol (for drivers and clients) |

Once the add-on is running, the Neo4j browser is available at:
```
http://<your-home-assistant-ip>:7474
```

Connect using the username `neo4j` and the password you configured.

## Data persistence

All Neo4j data (database files, logs, import directory, plugins) is stored in the add-on's persistent data directory and survives restarts and updates.

## Connecting from Home Assistant

Use the Bolt URI to connect from integrations or scripts:
```
bolt://<your-home-assistant-ip>:7687
```

## Support

Open an issue at [github.com/ChrGrb/hassio-neo4j/issues](https://github.com/ChrGrb/hassio-neo4j/issues).

[release-badge]: https://img.shields.io/github/release/ChrGrb/hassio-neo4j.svg
[release]: https://github.com/ChrGrb/hassio-neo4j/releases
[amd64-badge]: https://img.shields.io/badge/amd64-yes-green.svg
[aarch64-badge]: https://img.shields.io/badge/aarch64-yes-green.svg
