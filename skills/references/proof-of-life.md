# Evidence check-ins

Append one timestamped line to the report path with `.progress` appended, separately from the report.
The launcher supplies `Check-in file:` (and `CR_PROGRESS_FILE` where available); use that path. A sandboxed
route may supply a staging file whose lines the launcher relays to the report's `.progress` file.
This file is an allowed output alongside the report, including for read-only reviews. Never put check-ins in the report.

Check in at these points:
1. Brief and inputs read.
2. Each deciding command completed: copy the exact command and its real final RESULT/exit line from output.
   If it has no result line, run it with an exit-code print and copy that real line. Never invent evidence.
3. Findings drafted: counts of HIGH, MEDIUM and LOW (zero counts for a build with no findings).
4. Report written (and after an update).

One line per check-in, with a UTC timestamp. No secrets, personal names or home paths beyond the assigned report path;
redact those parts of commands/results as `[redacted]`. Keep the report's required last line and verdict unchanged.
