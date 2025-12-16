# ClickHouse Playbook

A collection of ClickHouse setup configurations, deployment scripts, and benchmarks for various cluster topologies.

## Overview

This repository contains practical examples and scripts for setting up ClickHouse clusters in different configurations, following official ClickHouse documentation patterns.

## Repository Structure

```
clickhouse-playbook/
├── .workflows/          # Workflow configurations (pre-commit hooks)
├── setup/
│   ├── vm/              # Virtual machine/local deployment configurations
│   │   └── 02-shards-01-replicas/  # 2 shards, 1 replica cluster setup
│   └── cloud/           # Cloud deployment configurations (coming soon)
└── benchmarks/          # Performance benchmarks and testing scripts (coming soon)
```

## Available Setups

### 2 Shards, 1 Replica (`setup/vm/02-shards-01-replicas/`)

A horizontal scaling configuration with:
- **2 shards** for data distribution
- **1 replica** per shard
- **3 ClickHouse Keeper nodes** for coordination

This setup is based on the [ClickHouse Horizontal Scaling documentation](https://clickhouse.com/docs/architecture/horizontal-scaling).

**Quick Start:**
```bash
cd setup/vm/02-shards-01-replicas
./setup_all.sh
docker-compose up -d
```

See the [detailed README](setup/vm/02-shards-01-replicas/README.md) for more information.

## Prerequisites

- Docker and Docker Compose installed
- ClickHouse client (`clickhouse-client`) for connecting to clusters
- Basic familiarity with ClickHouse configuration concepts

## Getting Started

1. Navigate to the desired setup directory:
   ```bash
   cd setup/vm/02-shards-01-replicas
   ```

2. Review the setup-specific README for detailed instructions

3. Run the setup scripts and start the cluster

## Security

This repository uses **pre-commit hooks** to automatically scan for secrets, API keys, and sensitive information before each commit. The hooks will:

- Detect potential secrets using `detect-secrets`
- Check for trailing whitespace and fix end-of-file issues
- Validate YAML files
- Check for large files

The hooks run automatically on `git commit`. The configuration file is located at `.workflows/pre-commit-config.yaml`.

To run them manually:

```bash
python3 -m pre_commit run --config .workflows/pre-commit-config.yaml --all-files
```

## Contributing

This playbook is designed to be extended with additional cluster configurations and benchmarks. Feel free to add new setups following the existing patterns.

## References

- [ClickHouse Documentation](https://clickhouse.com/docs)
- [ClickHouse Horizontal Scaling](https://clickhouse.com/docs/architecture/horizontal-scaling)
- [ClickHouse Deployment Guide](https://clickhouse.com/docs/en/guides/deployment/)
