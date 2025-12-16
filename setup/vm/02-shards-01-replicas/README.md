# ClickHouse Cluster Setup

This directory contains scripts to set up a ClickHouse cluster with 2 shards and 1 replica, using ClickHouse Keeper for coordination.

## Reference

This setup is based on the [ClickHouse Horizontal Scaling documentation](https://clickhouse.com/docs/architecture/horizontal-scaling). We tried to set up that configuration in this directory (`setup/vm/02-shards-01-replicas`).

## Files

- `setup_all.sh` - Main setup script that runs all steps
- `docker-compose.yaml` - Docker Compose configuration for the cluster
- `steps/` - Directory containing individual setup steps:
  - `1.sh` - Create directory structure
  - `2.sh` - Create config directories
  - `3.sh` - Configure ClickHouse servers
  - `4.sh` - Configure users
  - `5.sh` - Create keeper config files
  - `6.sh` - Configure ClickHouse Keepers

## Quick Start

### Step 1: Run Setup
```bash
./setup_all.sh
```

### Step 2: Start Cluster
```bash
docker-compose up -d
```

### Step 3: Connect
```bash
# Connect to clickhouse-01 (Shard 1)
clickhouse-client --host 127.0.0.1 --port 9000

# Connect to clickhouse-02 (Shard 2)
clickhouse-client --host 127.0.0.1 --port 9001
```

## Ports

- **clickhouse-01**: HTTP `8123`, Native `9000`
- **clickhouse-02**: HTTP `8124`, Native `9001`
- **clickhouse-keeper-01**: `9181`
- **clickhouse-keeper-02**: `9182`
- **clickhouse-keeper-03**: `9183`

## Cluster Configuration

- **Cluster Name**: `cluster_2S_1R`
- **Shards**: 2
- **Replicas**: 1 per shard
- **Coordination**: ClickHouse Keeper (3 nodes)

## Data Location

Data is stored in:
- `cluster_2S_1R/fs/volumes/clickhouse-01/data/`
- `cluster_2S_1R/fs/volumes/clickhouse-02/data/`

## Troubleshooting

### Check Container Status
```bash
docker-compose ps
docker-compose logs -f
```
