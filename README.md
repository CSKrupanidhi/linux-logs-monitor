# Linux Logs Monitor

A small Bash utility for checking Linux application log files. It counts lines containing `ERROR` and `WARNING`, reports each file's counts, and marks a file as `CRITICAL` when it contains more than five `ERROR` matches.

## Scripts

- **`monitor.sh <log-directory>`** scans `*.log` files directly inside the supplied directory. It reports counts and returns a nonzero status if any scanned file is critical. Critical results are also appended to `/home/sanju/linux-env/monitor.log`.
- **`summary.sh <file> [file ...]`** prints counts and a critical status for each supplied file. It reports an error when a file does not exist.

Matching is case-sensitive: only uppercase `ERROR` and `WARNING` are counted. Warnings are reported but do not affect the critical threshold. This is a one-time scan, not a background or continuous monitoring service.

## Requirements

- Bash
- `grep`
- `date` (used by `monitor.sh` when recording critical results)

## Usage

```bash
chmod +x monitor.sh summary.sh

# Scan all *.log files in a directory
./monitor.sh ./logs

# Summarize selected log files
./summary.sh ./logs/app.log ./logs/ok.log

# Summarize every .log file in a directory
./summary.sh ./logs/*.log
```

`monitor.sh` writes critical-event records to the absolute path `/home/sanju/linux-env/monitor.log`. Update the `MONITOR_LOG` value near the top of the script if that path is not appropriate for your system. The directory passed to `monitor.sh` must already exist.

## Example

```text
./logs/bad.log: 6 errors, 0 warnings -> CRITICAL
./logs/ok.log: 0 errors, 6 warnings
```
