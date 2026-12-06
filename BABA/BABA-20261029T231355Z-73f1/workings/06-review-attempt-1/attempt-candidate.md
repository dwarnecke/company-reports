# BABA — Review stage

The final model requires no additional fixes. The independent decimal rebuild reproduces every outcome and the weighted value to the cent.

Full calculations are in [review.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BABA-20261029T231355Z-73f1/review.md), [review_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BABA-20261029T231355Z-73f1/review_calc.ps1), and [calculation output](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BABA-20261029T231355Z-73f1/review_calc_output.txt).

Valuation date: October 29, 2026. Values below are RMB millions except per-ADS amounts. Final fair values are US dollars per NYSE BABA ADS.

## Reconciliation

- Known calculation test: `7 / 4 = 1.75`.
- Probability sum: `1.000000000000`.
- Weighted value: RMB1,099.27209689 / US$164.80346869 per ADS.
- TTM baseline rechecked: revenue RMB1,044,971; common income RMB73,325; D&A RMB51,899; capex RMB155,939; working-capital investment RMB15,775; owner cash RMB(46,490).
- Hurdle: `4.98% + 4.20% = 9.18%`.
- Shares: 2,504.111018375 million ADSs.
- Net separately valued assets: RMB620,297 million.
- Translation: RMB6.6702/US$.

The applied changes remain supported by Alibaba’s June-quarter consolidated and segment tables, its external Cloud/AI revenue target, and the stated infrastructure use of the August placement proceeds. Relevant primary sources and exact locators are retained in [research.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BABA-20261029T231355Z-73f1/research.md) and [weigh.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BABA-20261029T231355Z-73f1/weigh.md).

| Applied finding | Reproduced effect by outcome, RMB/ADS | Weighted effect |
|---|---:|---:|
| Remove separately added placement proceeds | O1–O4: −27.6734 each | −26.2897 |
| Consolidate revenue, EBITA and pre-event cash | O1 +1.6514; O2 −1.5833; O3 +3.1338; O4 −5.4319; O5 +1.4074; O6 0 | +0.0427 |
| Align O1 with external-revenue target | O1 +263.1308 | +78.9392 |
| Correct NOPAT labels and capital roll-forward | No central-value effect | 0 |
| **Net change** | — | **+52.6922** |

Compare adopted no additional discrepancy.

## Recomputed changed schedules

Owner cash equals common net income plus D&A less capex and working-capital investment. Other identified reinvestment is zero. Each period ends on October 29 of the stated year.

| ID | P | Revenue | Common NI | D&A | Capex | WC investment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1 | 1,172,901 | 75,668 | 64,510 | 187,664 | 11,729 | (59,215) |
| O1 | 2 | 1,307,811 | 107,281 | 91,547 | 196,172 | 13,078 | (10,422) |
| O1 | 3 | 1,492,130 | 149,019 | 126,831 | 208,898 | 14,921 | 52,031 |
| O1 | 4 | 1,732,038 | 206,684 | 155,883 | 207,845 | 13,856 | 140,866 |
| O1 | 5 | 2,047,960 | 282,028 | 184,316 | 204,796 | 14,336 | 247,213 |
| O1 | 6 | 2,273,401 | 330,137 | 193,239 | 204,606 | 13,640 | 305,130 |
| O1 | 7 | 2,476,813 | 377,512 | 198,145 | 210,529 | 12,384 | 352,744 |
| O1 | 8 | 2,652,025 | 409,308 | 198,902 | 218,792 | 13,260 | 376,158 |
| O1 | 9 | 2,798,849 | 435,793 | 195,919 | 226,707 | 13,994 | 391,012 |
| O1 | 10 | 2,902,630 | 452,532 | 188,671 | 232,210 | 14,513 | 394,479 |
| O2 | 1 | 1,092,860 | 84,558 | 56,829 | 109,286 | 5,464 | 26,636 |
| O2 | 2 | 1,145,897 | 105,230 | 63,024 | 103,131 | 5,729 | 59,394 |
| O2 | 3 | 1,208,101 | 127,175 | 72,486 | 96,648 | 6,041 | 96,973 |
| O2 | 4 | 1,269,557 | 148,703 | 78,713 | 88,869 | 6,348 | 132,199 |
| O2 | 5 | 1,329,329 | 171,811 | 79,760 | 90,394 | 6,647 | 154,529 |
| O2 | 6 | 1,388,968 | 188,630 | 80,560 | 93,061 | 6,945 | 169,185 |
| O2 | 7 | 1,448,130 | 204,608 | 79,647 | 95,577 | 7,241 | 181,438 |
| O2 | 8 | 1,501,682 | 215,117 | 79,589 | 97,609 | 7,508 | 189,588 |
| O2 | 9 | 1,553,462 | 224,315 | 79,227 | 100,975 | 7,767 | 194,799 |
| O2 | 10 | 1,599,777 | 231,899 | 79,989 | 103,985 | 7,999 | 199,904 |
| O3 | 1 | 1,107,193 | 64,560 | 60,896 | 177,151 | 11,072 | (62,767) |
| O3 | 2 | 1,168,184 | 70,794 | 81,773 | 186,910 | 9,345 | (43,689) |
| O3 | 3 | 1,242,323 | 80,651 | 105,597 | 186,348 | 9,939 | (10,038) |
| O3 | 4 | 1,316,358 | 93,863 | 125,054 | 184,290 | 9,215 | 25,413 |
| O3 | 5 | 1,387,246 | 105,519 | 138,725 | 180,342 | 8,323 | 55,578 |
| O3 | 6 | 1,455,917 | 118,245 | 145,592 | 174,710 | 7,280 | 81,847 |
| O3 | 7 | 1,520,365 | 132,324 | 144,435 | 167,240 | 7,602 | 101,916 |
| O3 | 8 | 1,583,604 | 144,885 | 142,524 | 158,360 | 7,918 | 121,131 |
| O3 | 9 | 1,644,800 | 153,489 | 139,808 | 156,256 | 8,224 | 128,817 |
| O3 | 10 | 1,703,142 | 158,485 | 136,251 | 153,283 | 8,516 | 132,938 |
| O4 | 1 | 1,025,425 | 42,598 | 51,271 | 82,034 | (5,127) | 16,962 |
| O4 | 2 | 998,626 | 39,649 | 51,929 | 69,904 | (2,996) | 24,670 |
| O4 | 3 | 981,884 | 39,472 | 51,058 | 58,913 | (1,964) | 33,581 |
| O4 | 4 | 973,513 | 38,371 | 48,676 | 48,676 | (974) | 39,344 |
| O4 | 5 | 971,422 | 36,859 | 46,628 | 43,714 | 0 | 39,773 |
| O4 | 6 | 974,750 | 36,967 | 43,864 | 40,940 | 0 | 39,892 |
| O4 | 7 | 982,911 | 37,501 | 41,282 | 40,299 | 0 | 38,484 |
| O4 | 8 | 997,486 | 36,654 | 39,899 | 39,899 | 0 | 36,654 |
| O4 | 9 | 1,009,583 | 37,889 | 38,364 | 40,383 | 0 | 35,869 |
| O4 | 10 | 1,021,860 | 37,569 | 35,765 | 40,874 | 0 | 32,460 |

### Valuation reconciliation

| ID | PV owner cash | Terminal value | PV terminal | Net assets | Equity value | RMB/ADS | US$/ADS |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,133,971.09 | 6,574,648.77 | 2,731,754.44 | 620,297 | 4,486,022.52 | 1,791.4631 | 268.5771 |
| O2 | 804,706.88 | 3,331,730.16 | 1,384,327.74 | 620,297 | 2,809,331.62 | 1,121.8878 | 168.1940 |
| O3 | 228,956.99 | 2,039,837.78 | 847,548.83 | 620,297 | 1,696,802.82 | 677.6069 | 101.5872 |
| O4 | 207,635.25 | 400,785.74 | 166,525.74 | 620,297 | 994,457.99 | 397.1302 | 59.5380 |
| O5 | 74,223.01 pre-event receipts | — | — | — | 74,223.01 | 29.6405 | 4.4437 |
| O6 | (94,140.26) pre-event receipts | — | — | — | 0 after floor | 0.0000 | 0.0000 |

O5 uses corrected O2 cash through P2 before claim rupture. O6 uses corrected O3 cash through P2 before restructuring; its common-equity floor binds.

## Partition check

The assignment order remains:

1. O6 creditor event.
2. O5 claim-access event.
3. O1 AI Flywheel.
4. O4 Network Erosion.
5. O2 Commerce Harvest.
6. O3 residual.

O1 now measures the external Cloud/AI target consistently: P5 external revenue is US$100.5602bn, cloud margins are 18% and 20% in P4–P5, and owner-cash margins are 12.0712% in P5 and 13.59% in P10.

O2 fails O1 and O4, then passes its P8/P10 cash-margin and capex tests. O3 fails O1, O4 and O2 because P10 capex is 9% and owner-cash margin remains below 8%. O4 meets two erosion legs through consecutive CMR and activity declines. O5 and O6 are event paths with higher assignment priority.

The priority rule resolves all 15 outcome pairs, and O3 captures every solvent, accessible-shareholder residual. The partition remains mutually exclusive and jointly exhaustive.

## Change log

| Finding | ID | Probability before → after | Value before → after, RMB/ADS |
|---|---|---:|---:|
| Remove placement, consolidate results, align external target | O1 | 30% → 30% | 1,554.35 → **1,791.46** |
| Remove placement and consolidate results | O2 | 34% → 34% | 1,151.14 → **1,121.89** |
| Remove placement and consolidate results | O3 | 20% → 20% | 702.15 → **677.61** |
| Remove placement and consolidate results | O4 | 11% → 11% | 430.24 → **397.13** |
| Consolidate pre-event owner cash | O5 | 4% → 4% | 28.23 → **29.64** |
| Consolidate pre-event cash; equity floor still binds | O6 | 1% → 1% | 0.00 → **0.00** |
| NOPAT labels, capital roll-forward and pre-fade display | O1–O4 | Unchanged | Central values unchanged |

## Final outcome table

Per-share values are US dollars per BABA ADS.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI Flywheel | 30% | **US$268.58** |
| O2 | Commerce Harvest | 34% | **US$168.19** |
| O3 | Capital Trap | 20% | **US$101.59** |
| O4 | Network Erosion | 11% | **US$59.54** |
| O5 | Claim Rupture | 4% | **US$4.44** |
| O6 | Creditor Restructuring | 1% | **US$0.00** |

Weighted fair value: **US$164.80 per ADS**. The unrounded result is US$164.80346869; weighting the displayed values independently gives US$164.8036.

### Fixed

| Where | Error | Before → after |
|---|---|---|
| None | All six values, schedule links, probabilities and the weighted value reproduce to the cent | No change |

### Left as is

| Problem | Signed per-share effect |
|---|---:|
| RMB457,417m of investment candidates are carried at book value without proof that all are distributable excess assets | **−US$26.02 weighted bound** |
| Terminal excess returns are not allocated between the structural commerce moat and unproven cloud returns; cap terminal NOPAT RONIC at `r` | **−US$21.02 weighted estimate** |
| Joint, non-overlapping sensitivity | **−US$47.04**, reducing fair value to US$117.76 |

```json
[
  {
    "id": "O1",
    "name": "AI Flywheel",
    "description": "AI and cloud capacity form a profitable utilization loop while commerce remains healthy and supplies distribution.",
    "probability": 0.30,
    "fair_value": 268.58
  },
  {
    "id": "O2",
    "name": "Commerce Harvest",
    "description": "The China commerce network endures, quick-commerce spending normalizes, cloud remains profitable but not transformative, and capex falls.",
    "probability": 0.34,
    "fair_value": 168.19
  },
  {
    "id": "O3",
    "name": "Capital Trap",
    "description": "Commerce remains intact, but AI, cloud, and quick-commerce investment produces revenue without adequate owner-cash returns.",
    "probability": 0.20,
    "fair_value": 101.59
  },
  {
    "id": "O4",
    "name": "Network Erosion",
    "description": "Sustained consumer and merchant weakness erodes the China commerce network while cloud and international operations only partly offset the loss.",
    "probability": 0.11,
    "fair_value": 59.54
  },
  {
    "id": "O5",
    "name": "Claim Rupture",
    "description": "Alibaba continues operating, but ADS and Hong Kong common holders lose enforceable or distributable economic access.",
    "probability": 0.04,
    "fair_value": 4.44
  },
  {
    "id": "O6",
    "name": "Creditor Restructuring",
    "description": "A default, coercive exchange, reorganization, or liquidation transfers value and control toward creditors.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```