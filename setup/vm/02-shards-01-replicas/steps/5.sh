cd cluster_2S_1R
for i in {01..03}; do
  # Remove if it exists as directory or file, then create empty file
  rm -rf fs/volumes/clickhouse-keeper-${i}/etc/clickhouse-keeper/keeper_config.xml
  touch fs/volumes/clickhouse-keeper-${i}/etc/clickhouse-keeper/keeper_config.xml
done
