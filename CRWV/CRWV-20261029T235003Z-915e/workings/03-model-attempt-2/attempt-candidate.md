Completed and validated the full model:

- [model.md](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CRWV-20261029T235003Z-915e/model.md>)
- [model_calc.ps1](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CRWV-20261029T235003Z-915e/model_calc.ps1>)

The memo includes all ten-period schedules, owner-cash bridges, operating balance sheets, partition tests, assumption register, Period-1 comparisons, terminal economics, sensitivities, sources and limitations. The calculation script exits successfully and reproduces the values.

Key finding: only Platform scale produces positive common-equity value. It still requires approximately $55.8 billion of cumulative owner funding before becoming self-funding. Terminal returns were constrained to the 9.18% hurdle because Research established no structural moat.

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform scale | 0.30 | **$75.34** |
| O2 | Contract runoff | 0.27 | **$0.00** |
| O3 | Capital treadmill | 0.24 | **$0.00** |
| O4 | Delivery reset | 0.12 | **$0.00** |
| O5 | Restructuring | 0.07 | **$0.00** |

Probability-weighted scenario value: **$22.60 per share**.

Change log:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| First model-stage DCF | O1 | 0.30 → 0.30 | Not modeled → $75.34 |
| Common-equity floor binds | O2 | 0.27 → 0.27 | Not modeled → $0.00 |
| Common-equity floor binds | O3 | 0.24 → 0.24 | Not modeled → $0.00 |
| Common-equity floor binds | O4 | 0.12 → 0.12 | Not modeled → $0.00 |
| Zero current-common recovery judgment | O5 | 0.07 → 0.07 | Not modeled → $0.00 |