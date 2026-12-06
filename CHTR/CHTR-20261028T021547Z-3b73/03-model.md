Completed and saved the full model, including annual segment schedules, financial statements, owner-cash bridges, balance sheets, partition tests, assumptions and citations:

- [model.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CHTR-20261028T021547Z-3b73/model.md)
- [model_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CHTR-20261028T021547Z-3b73/model_calc.ps1)

The probability-weighted scenario value is **$309.09 per CHTR share**. No market quote, consensus estimate, price target or reverse DCF entered the model.

| ID | P1 / P5 / P10 revenue | P1 / P5 / P10 owner cash | P10 margin | Per share |
|---|---|---|---:|---:|
| O1 | $66.616 / $72.607 / $80.735bn | $2.658 / $8.504 / $6.815bn | 8.4% | **$655.10** |
| O2 | 66.270 / 67.503 / 71.010 | 2.084 / 6.014 / 4.331 | 6.1% | **455.92** |
| O3 | 64.917 / 58.727 / 54.474 | 0.547 / 0.763 / 0.135 | 0.2% | **4.79** |
| O4 | 64.565 / 58.252 / 60.657 | (1.545) / 1.792 / 2.848 | 4.7% | **162.99** |
| O5 | $64.382bn P1; $56.961bn P3 | $(0.552)bn P1; $(7.372)bn P3 | P3 event | **$0 floor**; $(79.81) unfloored |

The filed preliminary combined balance sheet replaced Research’s derived $110.497bn debt estimate with **$110.828bn** of filed pro forma debt and equipment financing. It also supplied opening PP&E of $64.455bn, customer relationships of $3.838bn and derived operating NWC of $(9.203)bn. [SEC pro forma combined financial statements, balance-sheet lines 68–109](https://www.sec.gov/Archives/edgar/data/1271833/000110465926089522/tm2621789d1_ex99-2.htm).

Partition results:

- O1 passes its P5 recovery and P10 maintenance tests.
- O2 fails both complete operating tests and receives the residual assignment.
- O3 passes the P8–P10 displacement test.
- O4 passes both integration-failure limbs by P2 and retains priority.
- O5 triggers creditor impairment in P3 and overrides every operating outcome.

Terminal RONIC is 9.19% for O1, 8.0% for O2, 6.0% for O3 and 7.0% for O4. None exceeds the 9.19% hurdle, consistent with Research finding no structural moat. At rates of 8.19%/9.19%/10.19%, values are respectively $748.62/$655.10/$581.70 for O1, $517.10/$455.92/$407.65 for O2, $5.41/$4.79/$4.34 for O3 and $197.20/$162.99/$136.43 for O4.

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Converged Recovery | 18% | **$655.10** |
| O2 | Managed Harvest | 37% | **$455.92** |
| O3 | Access Displacement | 27% | **$4.79** |
| O4 | Integration Breakdown | 13% | **$162.99** |
| O5 | Capital Restructuring | 5% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$309.09** |

Change log: probabilities remain unchanged; each outcome moved from unvalued in Weigh to the per-share value above.