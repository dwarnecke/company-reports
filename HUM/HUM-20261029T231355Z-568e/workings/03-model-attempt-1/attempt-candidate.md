Completed the full model stage and saved it to [model.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/HUM-20261029T231355Z-568e/model.md). The reproducible decimal-arithmetic model is [model.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/HUM-20261029T231355Z-568e/model.ps1).

The probability-weighted scenario value is **$306.43 per share**.

| ID | P1 revenue / OCF margin | P5 revenue / OCF margin | P10 revenue / OCF margin | Value |
|---|---:|---:|---:|---:|
| O1 | $168,461 / 1.33% | $206,450 / 2.53% | $253,919 / 1.85% | $479.41 |
| O2 | $166,355 / 1.22% | $187,905 / 1.93% | $219,257 / 1.47% | $331.55 |
| O3 | $160,552 / 0.29% | $151,376 / 0.14% | $163,231 / 0.62% | $71.14 |
| O4 | $155,126 / -1.66% | Restructuring path | No terminal | $0.00 |

Key findings:

- O1 passes its integrated-care tests and also passes O2’s raw recovery tests; the ordered partition assigns it to O1 first.
- O2 fails the integrated comparative-advantage test but meets the bid-recovery margin and cash conditions.
- O3 remains solvent but fails both recovery predicates.
- O4 triggers restructuring in P3. Its unfloored value is negative $63.14 per share, so the common-equity floor binds.
- Humana’s 2027 exits affect about 600,000 members, while management targets at least a 3% individual-MA pretax margin in 2028. [Q2 2026 call transcript](https://humana.gcs-web.com/static-files/d10ba81b-24f4-4855-bc93-1f1a104daac2)
- The improved Star ratings affect 2028 payments, but Humana expects some outperformance to be one-time. [CMS](https://www.cms.gov/newsroom/fact-sheets/2027-medicare-advantage-part-d-star-ratings), [Humana 8-K](https://www.sec.gov/Archives/edgar/data/49071/000004907126000057/hum-20261009.htm)
- Because research found no broad structural moat, terminal reinvestment was raised until implied returns on new capital fell to the 9.18% hurdle. This materially reduces O1’s terminal cash margin.
- Rate sensitivities at 8.18%/9.18%/10.18% are: O1 $562.97/$479.41/$417.30; O2 $385.84/$331.55/$290.74; O3 $84.52/$71.14/$61.01.
- Debt is refinanced without net borrowing and is not deducted again because owner cash is already after interest. SBC remains expensed, shares stay constant, and $40 million of excess assets is added once.

Change log: detailed segment modeling refined P5 owner-cash margins and corrected terminal reinvestment; probabilities and outcome definitions remain unchanged. Values moved from unset to those below.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Flywheel | 0.28 | $479.41 |
| O2 | Bid Recovery | 0.47 | $331.55 |
| O3 | Repricing Loop | 0.23 | $71.14 |
| O4 | Capital Break | 0.02 | $0.00 |