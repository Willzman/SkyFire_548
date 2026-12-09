#!/bin/sh
# full path pipeline: audit -> sources -> fixes -> patrols -> SQL -> apply twice to a copy -> audit the copy
set -e
B=$1   # backup .sql.gz of world_dev to test on
python3 audit.py world_dev path-audit.csv 2>/dev/null
python3 pathsrc.py 2>&1 | grep -v "^map "
python3 pathfix.py 2>&1 | grep -v "^map "
python3 patrolgen.py 2>&1 | grep -v "^map "
rm -f sql/*.sql; python3 mksql.py sql 2>/dev/null >/dev/null
sudo mysql -e "drop database if exists world_pathtest; create database world_pathtest"
zcat $B | sudo mysql world_pathtest
for r in 1 2; do for f in sql/paths_*.sql; do sudo mysql world_pathtest < $f || echo "FAIL $f"; done; done
python3 audit.py world_pathtest path-audit-after.csv 2>/dev/null
python3 compare.py path-audit.csv path-audit-after.csv
