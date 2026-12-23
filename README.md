# Linux Log Analyzer Toolkit

Bash utility for Cloud Technical Support to scan server logs for `ERROR`, `CRITICAL`, `404`, and `500`, count occurrences, separate output streams, and save a dated report.

## Problem Statement
During routine server troubleshooting and incident triage, engineers often need to quickly inspect text logs for high-severity failures and HTTP errors without manually running repetitive commands. This toolkit standardizes log scanning and generates a dated summary report for handoffs and post-incident review.

## Repository Structure
- `scripts/analyze_logs.sh`: Main Bash script that parses the target log file and builds the report.
- `sample.log`: Sample server log data for testing and verification.
- `REPORT_FILE`: Example or generated output report artifact.
- `.gitignore`: Ignores temporary or unwanted local files.

## How to Run
```bash
chmod +x scripts/analyze_logs.sh
./scripts/analyze_logs.sh sample.log
```
## Sample Output
![Terminal output on debiansrv1](docs/terminal-output.png)
