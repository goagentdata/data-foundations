#!/usr/bin/env bash
# Run every check on its sample and compare with the expected output.
# Needs: python3, and psql connected to an EMPTY TEST database (set PGDATABASE, PGUSER and so on).
# The PostgreSQL samples create and drop tables, and one creates and removes two roles
# (df_sample_reader, df_sample_owner). Never point this at real data.
set -u
cd "$(dirname "$0")/.."
pass=0; fail=0
if python3 tests/check_structure.py; then pass=1; else fail=1; fi
ok()  { echo "ok    $1"; pass=$((pass+1)); }
bad() { echo "FAIL  $1"; fail=$((fail+1)); }
cmp_out() { # name, expected file, actual output
  local want; want="$(cat "$2")"   # $(...) drops trailing blank lines on both sides
  if [ "$3" = "$want" ]; then ok "$1"; else bad "$1"; diff <(echo "$3") <(echo "$want") | head -10; fi
}
pg() { psql -q "$@" 2>&1 | grep -v NOTICE | sed 's#psql:[^ ]*/##'; }

# Python and SQLite: no database server needed.
while IFS= read -r line; do
  echo "$line"; case "$line" in ok*) pass=$((pass+1));; FAIL*) fail=$((fail+1));; esac
done < <(python3 tests/py_checks.py)
cmp_out data-agent agents/data-agent/sample/expected-output.txt "$(cd agents/data-agent && python3 coverage.py sample/startup-repo)"
cmp_out lookup-order rules/lookup-order/sample/expected-output.txt "$(python3 rules/lookup-order/sample/check.py)"
d=rules/metric-file
cmp_out metric-file $d/sample/expected-output.txt "$(cd $d && python3 check_metric_files.py active_customers.yaml sample/incomplete.yaml; echo "exit code $?")"
d=rules/eval-cases
cmp_out eval-cases $d/sample/expected-output.txt "$(cd $d && python3 compare_queries.py sample/shop.sql sample/trusted.sql sample/candidate_right.sql; python3 compare_queries.py sample/shop.sql sample/trusted.sql sample/candidate_wrong.sql; echo "exit code $?")"

# PostgreSQL: only when psql can connect.
if psql -q -c 'select 1' >/dev/null 2>&1; then
  d=checks/customer-table
  cmp_out customer-table $d/sample/expected-output.txt "$(pg -f $d/sample/load_sample.sql -f $d/customer_table.postgres.sql -f $d/checks.postgres.sql)"
  d=checks/facts-of-record
  cmp_out facts-of-record $d/sample/expected-output.txt "$(pg -f $d/sample/load_sample.sql -f $d/disagreement.postgres.sql)"
  d=checks/read-only-access
  cmp_out read-only-access $d/sample/expected-output.txt "$(pg -f $d/sample/load_sample.sql -f $d/setup.postgres.sql -f $d/verify.postgres.sql -f $d/sample/later_table.sql)"
  d=checks/keep-history
  cmp_out keep-history $d/sample/expected-output.txt "$(pg -f $d/sample/load_sample.sql -f $d/keep_history.postgres.sql -f $d/sample/run_sample.sql)"
  d=checks/frame-card
  cmp_out frame-card $d/sample/expected-output.txt "$(pg -f $d/sample/load_sample.sql -f $d/orders_frame.postgres.sql)"
else
  echo "skip  PostgreSQL samples (psql cannot connect; set PGDATABASE to an empty test database)"
fi
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
