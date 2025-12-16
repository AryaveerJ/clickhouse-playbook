mkdir cluster_2S_1R
cd cluster_2S_1R

# Create clickhouse-keeper directories
for i in {01..03}; do
  mkdir -p fs/volumes/clickhouse-keeper-${i}/etc/clickhouse-keeper
done


# Create clickhouse-server directories
for i in {01..02}; do
  mkdir -p fs/volumes/clickhouse-${i}/etc/clickhouse-server
  mkdir -p fs/volumes/clickhouse-${i}/data
done

# Set full permissions (777) for entire cluster_2S_1R directory structure
# Works on both macOS and Ubuntu/Linux
# This handles both new and existing directories
echo "Setting full permissions for entire cluster_2S_1R directory..."

# Go back to parent directory to set permissions on cluster_2S_1R
cd ..

# Set full permissions on entire directory (including existing ClickHouse data)
if [ -d "cluster_2S_1R" ]; then
    # On macOS: use regular chmod
    if [[ "$OSTYPE" == "darwin"* ]]; then
        chmod -R 777 cluster_2S_1R 2>/dev/null || {
            echo "Warning: Could not set permissions"
        }
        echo "✓ Set full permissions (777) on entire cluster_2S_1R directory (macOS)"
    else
        # On Ubuntu/Linux: use sudo to set permissions at directory level
        echo "Detected Ubuntu/Linux - setting permissions with sudo..."
        if command -v sudo >/dev/null 2>&1; then
            sudo chmod -R 777 cluster_2S_1R 2>/dev/null && \
            echo "✓ Set full permissions (777) on entire cluster_2S_1R directory (Ubuntu)" || {
                echo "Warning: Could not set permissions with sudo"
                echo "You may need to run: sudo chmod -R 777 cluster_2S_1R"
            }
        else
            chmod -R 777 cluster_2S_1R 2>/dev/null || {
                echo "Warning: Could not set permissions (sudo not available)"
            }
        fi

        # Also set proper ownership for data directories (optional but recommended)
        if command -v sudo >/dev/null 2>&1; then
            echo "Setting ownership to ClickHouse user (101:101) for data directories..."
            sudo chown -R 101:101 cluster_2S_1R/fs/volumes/clickhouse-*/data 2>/dev/null && \
            echo "✓ Set ownership to 101:101 for data directories" || \
            echo "  (Ownership change skipped - chmod 777 should be sufficient)"
        fi
    fi
else
    echo "Warning: cluster_2S_1R directory not found"
fi

# Return to cluster_2S_1R directory
cd cluster_2S_1R

echo "✓ Full permissions set for entire cluster_2S_1R directory (including existing ClickHouse data)"
