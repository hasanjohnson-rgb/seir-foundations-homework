# Week 11 — YAML and Pipeline Drills

| YAML drill | My prediction | Loud or silent? | Did actionlint catch it? | Error or observation | Why it happened |
|---|---|---|---|---|---|
| 1 | Loud | Loud | Yes | Actionlint flagged indentation; GitHub failed | Tab instead of spaces |
| 2 | Loud | Loud | Yes | Actionlint and GitHub rejected the command | Unquoted colon |
| 3 | Silent | Loud | Yes | Invalid dependency rejected | Display name instead of job ID |
| 4 | Silent | Loud | Yes | Invalid context rejected | Misspelled github.actor |
| 5 | Silent | Silent | No | Job succeeded but omitted #1 | Hash interpreted as a comment |
| 6 | Loud | Silent | No | Push succeeded but no workflow started | Wrong branch name |

## Reflection

Drills 5 and 6 were especially difficult to notice because neither
produced an error message. On a real team, I would compare the actual
job name with the intended name and verify that every intended push
triggered a workflow. With large amounts of code, checking the actual
outcome is just as important as checking for successful execution.

## Report Job

Tested successfully on yaml-test, integrated into practice.yml,
and merged into main. All three jobs succeeded in sequence.
