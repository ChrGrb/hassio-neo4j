# Neo4j

[Neo4j](https://neo4j.com/) is a graph database that stores data as nodes and relationships rather than tables. It is well suited for use cases like knowledge graphs, recommendation engines, and network analysis.

## Browser UI

Once the add-on is running, open the Neo4j browser at:

```
http://<your-home-assistant-ip>:7474
```

Log in with username `neo4j` and the password you set in the configuration.

## Bolt connection

Connect from scripts or integrations using the Bolt protocol:

```
bolt://<your-home-assistant-ip>:7687
```

Example using the official Python driver:

```python
from neo4j import GraphDatabase

driver = GraphDatabase.driver(
    "bolt://<your-home-assistant-ip>:7687",
    auth=("neo4j", "<your-password>"),
)
```

## Configuration

### `neo4j_password`

Password for the built-in `neo4j` user. This is only applied on the **first start** — after that, credentials are stored inside the database. To change the password after the first run, use the Neo4j browser (`ALTER CURRENT USER SET PASSWORD FROM '<old>' TO '<new>'`) or `cypher-shell`.

### `memory_heap_initial_size` / `memory_heap_max_size`

JVM heap memory for Neo4j. For small home-assistant setups the defaults (`512m` / `1g`) are fine. Increase `memory_heap_max_size` if you are storing large graphs or running complex queries.

### `memory_pagecache_size`

Controls how much RAM Neo4j uses to cache graph data. A larger page cache reduces disk reads and speeds up queries. Set this to roughly the size of your graph's store files if you have enough RAM.

### `neo4j_plugins`

A list of plugins to download and install automatically on startup. Plugins are fetched from Neo4j's official distribution. Leave empty to install no plugins.

Supported plugin names:

| Name | Description |
|---|---|
| `apoc` | APOC Core — utility functions and procedures |
| `bloom` | Neo4j Bloom — graph visualisation |
| `graph-data-science` | Graph Data Science library |

Example — enable APOC:

```yaml
neo4j_plugins:
  - apoc
```

## Data persistence

All data is stored in the add-on's persistent storage and survives restarts and updates:

| Path | Contents |
|---|---|
| `/data/neo4j/data` | Graph database files |
| `/data/neo4j/logs` | Neo4j logs |
| `/data/neo4j/import` | Files accessible via `LOAD CSV` |
| `/data/neo4j/plugins` | Additional Neo4j plugins |
