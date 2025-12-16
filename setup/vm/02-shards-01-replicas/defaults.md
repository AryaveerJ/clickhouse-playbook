# ClickHouse Default Configuration Values

This document lists the default values for ClickHouse performance settings that were considered for optimization.

## Server Settings (config.xml)

These are **server-wide** settings that apply to all queries:

| Setting | Default Value | Description |
|---------|---------------|-------------|
| `max_concurrent_queries` | **1000** | Maximum number of concurrent queries |
| `max_insert_threads` | **0** (auto) | Maximum number of threads for INSERT operations (0 = auto-detect) |
| `background_pool_size` | **16** | Number of threads for background merges and mutations |
| `background_merges_mutations_concurrency_ratio` | **2** | Ratio for background operations |
| `max_thread_pool_size` | **10000** | Maximum thread pool size |
| `max_thread_pool_free_size` | **1000** | Maximum free threads in pool |
| `max_server_memory_usage` | **~1.7GB** (auto) | Maximum server memory usage (0 = unlimited, auto-calculated) |
| `max_server_memory_usage_to_ram_ratio` | **0.9** | Maximum server memory as ratio of RAM |

## User/Profile Settings (users.xml)

These are **per-user/per-query** settings:

| Setting | Default Value | Description |
|---------|---------------|-------------|
| `max_memory_usage` | **10000000000** (10GB) | Maximum memory per query |
| `max_memory_usage_for_user` | **0** (unlimited) | Maximum memory per user |
| `max_threads` | **'auto(2)'** | Maximum threads per query (auto = CPU cores) |
| `async_insert` | **0** (disabled) | Enable async inserts (batches inserts) |
| `async_insert_max_data_size` | **10485760** (10MB) | Max data size for async insert batch |
| `async_insert_busy_timeout_ms` | **200** | Timeout for async insert |
| `async_insert_stale_timeout_ms` | **0** (disabled) | Stale timeout for async insert |
| `max_insert_block_size` | **1048576** (1MB) | Maximum block size for INSERT |
| `use_uncompressed_cache` | **0** (disabled) | Use uncompressed cache |
| `insert_quorum` | **1** | Number of replicas for quorum insert |
| `insert_quorum_timeout` | **60000** (60s) | Timeout for quorum insert |

## Current Configuration

### config.xml
Your current `config.xml` does **NOT** override any of these defaults - it uses ClickHouse defaults.

### users.xml
Your current `users.xml` has:
- `max_memory_usage`: **10000000000** (10GB) - matches default
- `use_uncompressed_cache`: **0** (disabled) - matches default
- `load_balancing`: **in_order** - custom setting
- `log_queries`: **1** (enabled) - custom setting

## Why Low Resource Usage?

The low CPU (1 core) and RAM (250MB) usage you're seeing is likely because:

1. **Single-threaded INSERT**: `max_insert_threads` defaults to 0 (auto), but may not be utilizing multiple cores effectively
2. **Synchronous inserts**: `async_insert` is disabled by default, so inserts happen one at a time
3. **Small block sizes**: Default `max_insert_block_size` is 1MB, which may be limiting throughput
4. **No Docker limits**: Without Docker resource limits, containers may not be utilizing available resources

## Recommendations for Better Performance

If you want to improve insert performance without changing defaults, you can:

1. **Enable async inserts per query**:
   ```sql
   SET async_insert = 1;
   INSERT INTO vpc_1.flow_logs ...
   ```

2. **Increase block size per query**:
   ```sql
   SET max_insert_block_size = 10485760;  -- 10MB
   INSERT INTO vpc_1.flow_logs ...
   ```

3. **Use more threads per query**:
   ```sql
   SET max_threads = 8;
   INSERT INTO vpc_1.flow_logs ...
   ```

4. **Add Docker resource limits** (in docker-compose.yaml):
   ```yaml
   cpus: '4'
   mem_limit: 8g
   ```

## Checking Current Values

To check current values in your ClickHouse instance:

```sql
-- User settings
SELECT name, value FROM system.settings
WHERE name IN ('max_threads', 'async_insert', 'max_memory_usage');

-- Server settings
SELECT name, value FROM system.server_settings
WHERE name IN ('max_concurrent_queries', 'max_insert_threads', 'background_pool_size');
```
