# AWK Call Log Processor

Processes 911-style dispatch CSV logs to produce per-day summaries, first/last call tracking, and totals by problem type and division.

## Usage
```bash
bash assign3.bash input.csv
# or multiple files:
bash assign3.bash file1.csv file2.csv
```

## Output Format
```
Total calls = 42

Date: 2025-03-19
First call: 1001,2025-03-19 06:12:00,FIRE,123 Main St,North
Last call:  1099,2025-03-19 23:58:00,EMS,456 Oak Ave,South

Per-problem totals:
  FIRE: 12
  EMS: 18
  ...

Per-division totals:
  North: 20
  South: 22
```

## Design
- Fields are stripped of surrounding quotes and whitespace via `gsub`
- Date extracted from timestamp using `substr(timestamp, 1, 10)`
- First/last calls tracked by lexicographic timestamp comparison (works for `YYYY-MM-DD HH:MM:SS`)
- Dates bubble-sorted for chronological output (awk array iteration is unordered)
- Associative arrays for per-problem and per-division totals

## Files
| File | Description |
|------|-------------|
| `assign3.awk` | Main AWK script |
| `assign3.bash` | Thin shell wrapper (`awk -f assign3.awk "$@"`) |
