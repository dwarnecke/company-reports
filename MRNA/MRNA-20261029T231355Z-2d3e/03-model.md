Completed and saved the reproducible model:

- [model.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/MRNA-20261029T231355Z-2d3e/model.md)
- [model_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/MRNA-20261029T231355Z-2d3e/model_calc.ps1)

# Moderna (MRNA) — model stage

Valuation date: **2026-10-29**. Security: Moderna, Inc. common stock, par value $0.0001, Nasdaq ticker MRNA. Periods are twelve months from the valuation date: P1 ends 2027-10-29 and P10 ends 2036-10-29. Dollar amounts are USD billions except per-share values, prices, doses and patient counts. All calculations use unrounded PowerShell decimal arithmetic.

The six weigh-stage outcomes and probabilities are unchanged. The Phase 3 melanoma result was already incorporated at the weigh stage. Scenario value is **$39.58/share**.

## Baseline carried from research

- TTM revenue $2.228 billion, GAAP net loss $3.151 billion, D&A $0.241 billion and capex $0.171 billion.
- Diluted shares: **441.235889 million**, held constant.
- Excess assets: **$7.0885 billion**.
- Discount rate: **9.18%**.
- June 30, 2026 PP&E: **$2.059 billion**.
- Operating NWC is derived as $0.017 billion receivables + $0.280 billion inventory + $0.380 billion prepaids − $0.167 billion payables − ($1.909 billion accrued liabilities − $0.950 billion settlement) − $0.295 billion deferred revenue = **−$0.744 billion**. [Moderna Q2 2026 Form 10-Q, balance sheet and Notes 8–9](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000150/mrna-20260630.htm).
- Known post-June cash movements are incorporated as $6.910 billion cash/investments − $0.950 billion settlement + $2.9573 billion note proceeds − $0.3288 billion capped-call cost − $1.500 billion operating balance = $7.0885 billion. [Q2 2026 10-Q, Liquidity](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000150/mrna-20260630.htm); [September 1, 2026 Form 8-K, “Proceeds”](https://www.sec.gov/Archives/edgar/data/1682852/000119312526378505/d108896d8k.htm).
- Unreported July–October ordinary operating burn is unavailable because the Q3 filing had not been filed. Applying research’s excess-assets figure without this burn may overstate value.
- Excess-asset interest income is removed. Debt interest starts at $0.060 billion, consistent with the $0.600 billion term loan’s reported 9.20% rate plus minor costs, and falls to $0.045–$0.050 billion after assumed refinancing. [Q2 2026 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000150/mrna-20260630.htm).
- Owner cash is **NI attributable to common + D&A − capex − working-capital investment − other reinvestment**. NI includes interest, taxes and SBC; SBC is not added back.
- Debt is not subtracted again because the DCF is after interest. Zero net borrowing and sustainable refinancing hold debt constant. Negative owner cash is funded by owners at `r`, without changing shares.

## Material assumptions

| Assumption | Value | Evidence and treatment |
|---|---:|---|
| COVID net price | $50/dose | Judgment; filings disclose revenue but not net unit price. 2025 COVID sales were $1.810 billion. [2025 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) |
| RSV net price | $160/dose | Judgment; 2025 RSV sales of only $8 million are contrary evidence to rapid uptake. |
| Flu/combo net price | $60/dose | Judgment. MFLUSIVA received FDA approval August 5, 2026 for people 50+. [FDA MFLUSIVA record](https://www.fda.gov/vaccines-blood-biologics/vaccines/mflusiva) |
| Intismeran net economics | $175,000 per patient-equivalent fading to $150,000 | Judgment, not a sourced price. Moderna and Merck generally share global costs and profits/losses equally. [Q2 2026 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000150/mrna-20260630.htm) |
| Intismeran evidence | Melanoma launch P2; second site P5 in IDs 1–2 | Judgment on timing. Phase 3 reduced recurrence/death risk by 42%; OS remained immature. [Merck/Moderna INTerpath-001 results](https://www.merck.com/news/merck-and-moderna-will-present-results-from-landmark-phase-3-interpath-001-trial-for-intismeran-autogene-plus-keytruda-pembrolizumab-at-esmo-2026-presidential-symposium/) |
| P1 cash costs | $3.70–$3.73 billion | Within management’s 2027 $3.5–$3.9 billion cash-cost target. [2025 Analyst Day](https://www.sec.gov/Archives/edgar/data/1682852/000162828025053318/exhibit9912025analystday.htm) |
| SBC | P1 $0.45 billion | 2025 SBC was $0.483 billion; H1 2026 was $0.224 billion. [2025 10-K, Note 13](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm); [Q2 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000150/mrna-20260630.htm) |
| P1 D&A/capex | $0.24/$0.25 billion | 2025 D&A/capex were $0.215/$0.192 billion; H1 2026 were $0.122/$0.099 billion. |
| Starting tax NOL | $5.5 billion | $4.1 billion federal NOL at 2025 year-end plus judgmental 2026 losses. [2025 10-K, Note 14](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000033/mrna-20251231.htm) |
| Tax rate | 21%; no loss benefit | NOL usage capped at 80% of taxable income. [IRS Form 1120 instructions](https://www.irs.gov/instructions/i1120) |
| Terminal growth | 3%, 3%, 2.5%, 2%, 0% | IDs 1–5 respectively; each P10 growth rate lies within about two points of `g`. |
| Terminal RONIC | 15%, 14%, 7.5%, 7%, n/m | IDs 1–2 exceed `r` only under the structural U.S. patent/process barriers identified in research. IDs 3–4 are below `r`; ID5 has zero growth. |
| Restructuring recovery | $0 | Judgment: secured debt and senior notes rank ahead of common, with no evidence supporting positive old-common recovery. |

## Period 1

P1 contains only receipts after 2026-10-29: November–December 2026, Q1–Q3 2027 and October 1–29, 2027. Q3 2026 ended before the valuation date and is excluded.

| ID | Nov–Dec 2026 | Q1 2027 | Q2 2027 | Q3 2027 | Oct. 2027 | P1 revenue |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.48 | 0.15 | 0.15 | 1.35 | 0.65 | 2.78 |
| 2–4 | 0.48 | 0.15 | 0.15 | 1.32 | 0.65 | 2.75 |
| 5–6 | 0.48 | 0.14 | 0.14 | 1.22 | 0.57 | 2.55 |

The 2026 revenue ceiling is $1.944 billion × 1.10 = **$2.1384 billion**. Q2 annualized revenue was $0.580 billion. Excluding the disclosed $41 million inventory write-down and $23 million unused-capacity cost, Q2 normalized operating margin was **−517.9%**. [Q2 release](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000147/exhibit9912026q2pressrelea.htm); [Q2 10-Q, MD&A](https://www.sec.gov/Archives/edgar/data/1682852/000168285226000150/mrna-20260630.htm).

| ID | Revenue | Operating margin | Capex | D&A | Tax | P1 management comparison |
|---:|---:|---:|---:|---:|---:|---|
| 1 | 2.78 | −57.9% | 0.25 | 0.24 | 0 | $3.70 billion cash costs vs $3.5–$3.9 billion target |
| 2 | 2.75 | −60.7% | 0.25 | 0.24 | 0 | $3.73 billion cash costs vs target |
| 3 | 2.75 | −59.6% | 0.25 | 0.24 | 0 | $3.70 billion cash costs vs target |
| 4 | 2.75 | −59.6% | 0.25 | 0.24 | 0 | $3.70 billion cash costs vs target |
| 5 | 2.55 | −72.2% | 0.25 | 0.24 | 0 | $3.70 billion cash costs vs target |
| 6 | 2.55 | −72.2% | 0.25 | 0.24 | 0 | $3.70 billion cash costs vs target |

All P1 revenue forecasts exceed both the 2026 ceiling and Q2 run rate by the specified thresholds. P1 is not a calendar-2026 forecast: it contains most of 2027, a full seasonal cycle, MFLUSIVA after approval and outcome-specific launches. These increments are judgments, not guidance.

## ID 1 — Dual platform

Melanoma reaches paying patients in P2, a second tumor site in P5, and two outside-intismeran products by P4. P10 revenue is $10.50 billion and owner cash is $2.69 billion, a 25.6% margin.

| P | End | COVID | RSV | Flu | Intis. | New | Other | Revenue | EBIT | Tax | NI | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 1.90 | 0.18 | 0.35 | 0.10 | 0.10 | 0.15 | 2.78 | -1.61 | 0.00 | -1.67 | -2.09 |
| 2 | 2028-10-29 | 1.85 | 0.25 | 0.70 | 0.45 | 0.15 | 0.16 | 3.56 | -0.80 | 0.00 | -0.86 | -0.83 |
| 3 | 2029-10-29 | 1.80 | 0.32 | 1.05 | 1.05 | 0.30 | 0.17 | 4.69 | 0.25 | 0.01 | 0.18 | 0.19 |
| 4 | 2030-10-29 | 1.78 | 0.38 | 1.30 | 1.70 | 0.55 | 0.18 | 5.89 | 1.31 | 0.05 | 1.19 | 1.12 |
| 5 | 2031-10-29 | 1.76 | 0.43 | 1.55 | 2.40 | 0.85 | 0.18 | 7.17 | 2.36 | 0.10 | 2.22 | 2.08 |
| 6 | 2032-10-29 | 1.75 | 0.48 | 1.75 | 3.00 | 1.10 | 0.19 | 8.27 | 3.25 | 0.13 | 3.07 | 2.87 |
| 7 | 2033-10-29 | 1.76 | 0.52 | 1.90 | 3.45 | 1.30 | 0.20 | 9.13 | 3.76 | 0.26 | 3.45 | 3.21 |
| 8 | 2034-10-29 | 1.78 | 0.55 | 2.00 | 3.75 | 1.45 | 0.20 | 9.73 | 4.03 | 0.84 | 3.14 | 2.83 |
| 9 | 2035-10-29 | 1.80 | 0.58 | 2.08 | 3.95 | 1.55 | 0.21 | 10.17 | 4.19 | 0.87 | 3.27 | 2.78 |
| 10 | 2036-10-29 | 1.82 | 0.60 | 2.15 | 4.10 | 1.62 | 0.21 | 10.50 | 4.31 | 0.90 | 3.37 | 2.69 |

| P | COGS | R&D | SG&A | SBC | D&A | Capex | ΔNWC | Other reinv. | NWC | PP&E | IC | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.85 | 1.95 | 0.90 | 0.45 | 0.24 | 0.25 | 0.41 | 0.00 | -0.33 | 2.07 | 1.74 | 1.092 | -1.91 |
| 2 | 1.00 | 1.85 | 0.86 | 0.42 | 0.23 | 0.30 | -0.09 | 0.00 | -0.43 | 2.14 | 1.71 | 1.192 | -0.70 |
| 3 | 1.17 | 1.80 | 0.84 | 0.40 | 0.23 | 0.36 | -0.14 | 0.00 | -0.56 | 2.27 | 1.71 | 1.301 | 0.14 |
| 4 | 1.35 | 1.75 | 0.84 | 0.40 | 0.24 | 0.43 | -0.11 | 0.00 | -0.68 | 2.46 | 1.78 | 1.421 | 0.79 |
| 5 | 1.58 | 1.70 | 0.86 | 0.42 | 0.25 | 0.50 | -0.11 | 0.00 | -0.79 | 2.71 | 1.92 | 1.551 | 1.34 |
| 6 | 1.78 | 1.65 | 0.88 | 0.44 | 0.27 | 0.55 | -0.08 | 0.00 | -0.87 | 2.99 | 2.12 | 1.694 | 1.70 |
| 7 | 1.92 | 1.80 | 0.90 | 0.46 | 0.29 | 0.58 | -0.04 | 0.00 | -0.91 | 3.28 | 2.37 | 1.849 | 1.74 |
| 8 | 1.99 | 2.00 | 0.92 | 0.48 | 0.31 | 0.60 | -0.01 | 0.04 | -0.92 | 3.57 | 2.68 | 2.019 | 1.40 |
| 9 | 2.03 | 2.18 | 0.94 | 0.50 | 0.33 | 0.62 | 0.01 | 0.20 | -0.92 | 3.86 | 3.18 | 2.204 | 1.26 |
| 10 | 2.10 | 2.25 | 0.97 | 0.52 | 0.35 | 0.64 | 0.02 | 0.37 | -0.89 | 4.15 | 3.86 | 2.407 | 1.12 |

P10 bridge: $3.37 NI + $0.35 D&A − $0.64 capex − $0.02 ΔNWC − $0.37 other reinvestment = **$2.69 billion**. Explicit PV $6.86 billion; terminal PV $18.62 billion; excess assets $7.0885 billion; equity $32.57 billion = **$73.81/share**.

## ID 2 — Oncology franchise

Intismeran achieves at least two tumor-site indications, but fewer than two qualifying outside products launch. P10 revenue is $7.64 billion and owner cash $1.79 billion.

| P | End | COVID | RSV | Flu | Intis. | New | Other | Revenue | EBIT | Tax | NI | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 1.90 | 0.15 | 0.35 | 0.10 | 0.10 | 0.15 | 2.75 | -1.67 | 0.00 | -1.73 | -2.16 |
| 2 | 2028-10-29 | 1.80 | 0.18 | 0.55 | 0.45 | 0.10 | 0.16 | 3.24 | -1.05 | 0.00 | -1.11 | -1.10 |
| 3 | 2029-10-29 | 1.70 | 0.20 | 0.70 | 1.10 | 0.10 | 0.17 | 3.97 | -0.35 | 0.00 | -0.41 | -0.42 |
| 4 | 2030-10-29 | 1.65 | 0.22 | 0.80 | 1.80 | 0.12 | 0.18 | 4.77 | 0.37 | 0.01 | 0.29 | 0.23 |
| 5 | 2031-10-29 | 1.60 | 0.24 | 0.85 | 2.60 | 0.14 | 0.18 | 5.61 | 1.10 | 0.04 | 1.01 | 0.90 |
| 6 | 2032-10-29 | 1.57 | 0.25 | 0.88 | 3.25 | 0.16 | 0.19 | 6.30 | 1.70 | 0.07 | 1.59 | 1.42 |
| 7 | 2033-10-29 | 1.55 | 0.26 | 0.90 | 3.75 | 0.18 | 0.19 | 6.83 | 2.15 | 0.09 | 2.01 | 1.82 |
| 8 | 2034-10-29 | 1.54 | 0.27 | 0.92 | 4.05 | 0.20 | 0.20 | 7.18 | 2.44 | 0.10 | 2.29 | 2.06 |
| 9 | 2035-10-29 | 1.54 | 0.28 | 0.94 | 4.25 | 0.22 | 0.20 | 7.43 | 2.62 | 0.11 | 2.47 | 2.13 |
| 10 | 2036-10-29 | 1.55 | 0.29 | 0.96 | 4.40 | 0.24 | 0.20 | 7.64 | 2.72 | 0.42 | 2.25 | 1.79 |

| P | COGS | R&D | SG&A | SBC | D&A | Capex | ΔNWC | Other reinv. | NWC | PP&E | IC | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.88 | 1.95 | 0.90 | 0.45 | 0.24 | 0.25 | 0.41 | 0.00 | -0.33 | 2.07 | 1.74 | 1.092 | -1.97 |
| 2 | 0.94 | 1.85 | 0.85 | 0.42 | 0.23 | 0.28 | -0.06 | 0.00 | -0.39 | 2.12 | 1.73 | 1.192 | -0.92 |
| 3 | 1.07 | 1.80 | 0.82 | 0.40 | 0.23 | 0.33 | -0.09 | 0.00 | -0.48 | 2.22 | 1.74 | 1.301 | -0.33 |
| 4 | 1.19 | 1.75 | 0.82 | 0.40 | 0.24 | 0.38 | -0.07 | 0.00 | -0.55 | 2.36 | 1.81 | 1.421 | 0.16 |
| 5 | 1.32 | 1.70 | 0.84 | 0.40 | 0.25 | 0.43 | -0.07 | 0.00 | -0.62 | 2.54 | 1.92 | 1.551 | 0.58 |
| 6 | 1.42 | 1.65 | 0.86 | 0.41 | 0.26 | 0.47 | -0.04 | 0.00 | -0.66 | 2.75 | 2.09 | 1.694 | 0.84 |
| 7 | 1.50 | 1.60 | 0.88 | 0.42 | 0.28 | 0.50 | -0.02 | 0.00 | -0.68 | 2.97 | 2.29 | 1.849 | 0.98 |
| 8 | 1.54 | 1.58 | 0.90 | 0.43 | 0.29 | 0.52 | 0.00 | 0.00 | -0.68 | 3.20 | 2.52 | 2.019 | 1.02 |
| 9 | 1.56 | 1.58 | 0.92 | 0.44 | 0.31 | 0.54 | 0.01 | 0.09 | -0.67 | 3.43 | 2.85 | 2.204 | 0.97 |
| 10 | 1.60 | 1.60 | 0.94 | 0.45 | 0.33 | 0.56 | 0.02 | 0.21 | -0.65 | 3.66 | 3.31 | 2.407 | 0.75 |

P10 bridge: $2.25 NI + $0.33 D&A − $0.56 capex − $0.02 ΔNWC − $0.21 other reinvestment = **$1.79 billion**. Explicit PV $2.07 billion; terminal PV $11.43 billion; equity $20.58 billion = **$46.65/share**.

## ID 3 — Portfolio renewal

At least two qualifying outside products launch, but intismeran has no more than one primary tumor site. P10 revenue is $5.92 billion and owner cash $1.05 billion.

| P | End | COVID | RSV | Flu | Intis. | New | Other | Revenue | EBIT | Tax | NI | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 1.90 | 0.15 | 0.35 | 0.10 | 0.10 | 0.15 | 2.75 | -1.64 | 0.00 | -1.70 | -2.12 |
| 2 | 2028-10-29 | 1.82 | 0.18 | 0.60 | 0.25 | 0.15 | 0.16 | 3.16 | -1.02 | 0.00 | -1.08 | -1.07 |
| 3 | 2029-10-29 | 1.73 | 0.21 | 0.82 | 0.50 | 0.30 | 0.17 | 3.73 | -0.39 | 0.00 | -0.45 | -0.47 |
| 4 | 2030-10-29 | 1.66 | 0.24 | 0.98 | 0.70 | 0.65 | 0.18 | 4.41 | 0.25 | 0.01 | 0.19 | 0.14 |
| 5 | 2031-10-29 | 1.60 | 0.27 | 1.10 | 0.80 | 1.05 | 0.18 | 5.00 | 0.78 | 0.03 | 0.70 | 0.62 |
| 6 | 2032-10-29 | 1.55 | 0.29 | 1.18 | 0.85 | 1.35 | 0.19 | 5.41 | 1.14 | 0.05 | 1.05 | 0.93 |
| 7 | 2033-10-29 | 1.51 | 0.31 | 1.23 | 0.85 | 1.55 | 0.19 | 5.64 | 1.37 | 0.06 | 1.27 | 1.11 |
| 8 | 2034-10-29 | 1.47 | 0.33 | 1.26 | 0.82 | 1.70 | 0.20 | 5.78 | 1.49 | 0.06 | 1.39 | 1.19 |
| 9 | 2035-10-29 | 1.44 | 0.34 | 1.28 | 0.78 | 1.80 | 0.20 | 5.84 | 1.54 | 0.06 | 1.43 | 1.13 |
| 10 | 2036-10-29 | 1.42 | 0.35 | 1.30 | 0.75 | 1.90 | 0.20 | 5.92 | 1.58 | 0.06 | 1.47 | 1.05 |

| P | COGS | R&D | SG&A | SBC | D&A | Capex | ΔNWC | Other reinv. | NWC | PP&E | IC | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.85 | 1.95 | 0.90 | 0.45 | 0.24 | 0.25 | 0.41 | 0.00 | -0.33 | 2.07 | 1.74 | 1.092 | -1.95 |
| 2 | 0.92 | 1.80 | 0.82 | 0.41 | 0.23 | 0.27 | -0.05 | 0.00 | -0.38 | 2.11 | 1.73 | 1.192 | -0.90 |
| 3 | 1.03 | 1.70 | 0.78 | 0.38 | 0.23 | 0.30 | -0.05 | 0.00 | -0.43 | 2.18 | 1.75 | 1.301 | -0.36 |
| 4 | 1.15 | 1.65 | 0.76 | 0.36 | 0.24 | 0.34 | -0.06 | 0.00 | -0.49 | 2.28 | 1.79 | 1.421 | 0.10 |
| 5 | 1.25 | 1.60 | 0.76 | 0.36 | 0.25 | 0.37 | -0.04 | 0.00 | -0.53 | 2.40 | 1.87 | 1.551 | 0.40 |
| 6 | 1.33 | 1.55 | 0.77 | 0.36 | 0.26 | 0.40 | -0.02 | 0.00 | -0.54 | 2.54 | 2.00 | 1.694 | 0.55 |
| 7 | 1.35 | 1.50 | 0.78 | 0.37 | 0.27 | 0.42 | 0.01 | 0.00 | -0.54 | 2.69 | 2.15 | 1.849 | 0.60 |
| 8 | 1.36 | 1.48 | 0.79 | 0.38 | 0.28 | 0.44 | 0.02 | 0.02 | -0.52 | 2.85 | 2.35 | 2.019 | 0.59 |
| 9 | 1.34 | 1.48 | 0.80 | 0.39 | 0.29 | 0.46 | 0.02 | 0.11 | -0.50 | 3.02 | 2.65 | 2.204 | 0.51 |
| 10 | 1.36 | 1.46 | 0.82 | 0.40 | 0.30 | 0.48 | 0.02 | 0.21 | -0.47 | 3.20 | 3.07 | 2.407 | 0.44 |

P10 bridge: $1.47 NI + $0.30 D&A − $0.48 capex − $0.02 ΔNWC − $0.21 other reinvestment = **$1.05 billion**. Explicit PV −$0.01 billion; terminal PV $5.07 billion; equity $12.15 billion = **$27.53/share**.

## ID 4 — Intismeran bridge

Melanoma launches, but intismeran never reaches two tumor sites and fewer than two outside products launch. P10 revenue is $4.43 billion and owner cash $0.53 billion.

| P | End | COVID | RSV | Flu | Intis. | New | Other | Revenue | EBIT | Tax | NI | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 1.90 | 0.15 | 0.35 | 0.10 | 0.10 | 0.15 | 2.75 | -1.64 | 0.00 | -1.70 | -2.12 |
| 2 | 2028-10-29 | 1.80 | 0.17 | 0.50 | 0.40 | 0.09 | 0.16 | 3.12 | -1.01 | 0.00 | -1.07 | -1.04 |
| 3 | 2029-10-29 | 1.70 | 0.18 | 0.60 | 0.75 | 0.08 | 0.16 | 3.47 | -0.49 | 0.00 | -0.55 | -0.55 |
| 4 | 2030-10-29 | 1.62 | 0.19 | 0.68 | 1.05 | 0.07 | 0.17 | 3.78 | -0.07 | 0.00 | -0.13 | -0.15 |
| 5 | 2031-10-29 | 1.55 | 0.20 | 0.75 | 1.25 | 0.06 | 0.17 | 3.98 | 0.24 | 0.01 | 0.18 | 0.14 |
| 6 | 2032-10-29 | 1.50 | 0.21 | 0.80 | 1.40 | 0.05 | 0.18 | 4.14 | 0.45 | 0.02 | 0.39 | 0.34 |
| 7 | 2033-10-29 | 1.46 | 0.22 | 0.84 | 1.50 | 0.05 | 0.18 | 4.25 | 0.62 | 0.02 | 0.55 | 0.49 |
| 8 | 2034-10-29 | 1.43 | 0.23 | 0.87 | 1.55 | 0.05 | 0.19 | 4.32 | 0.72 | 0.03 | 0.65 | 0.56 |
| 9 | 2035-10-29 | 1.41 | 0.24 | 0.90 | 1.58 | 0.05 | 0.19 | 4.37 | 0.77 | 0.03 | 0.69 | 0.56 |
| 10 | 2036-10-29 | 1.40 | 0.25 | 0.93 | 1.60 | 0.05 | 0.20 | 4.43 | 0.78 | 0.03 | 0.71 | 0.53 |

| P | COGS | R&D | SG&A | SBC | D&A | Capex | ΔNWC | Other reinv. | NWC | PP&E | IC | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.85 | 1.95 | 0.90 | 0.45 | 0.24 | 0.25 | 0.41 | 0.00 | -0.33 | 2.07 | 1.74 | 1.092 | -1.95 |
| 2 | 0.94 | 1.75 | 0.80 | 0.41 | 0.23 | 0.25 | -0.04 | 0.00 | -0.37 | 2.09 | 1.71 | 1.192 | -0.87 |
| 3 | 1.01 | 1.60 | 0.74 | 0.38 | 0.23 | 0.26 | -0.02 | 0.00 | -0.40 | 2.12 | 1.72 | 1.301 | -0.42 |
| 4 | 1.06 | 1.50 | 0.70 | 0.36 | 0.23 | 0.27 | -0.02 | 0.00 | -0.42 | 2.16 | 1.74 | 1.421 | -0.11 |
| 5 | 1.07 | 1.40 | 0.68 | 0.35 | 0.24 | 0.28 | 0.00 | 0.00 | -0.42 | 2.20 | 1.78 | 1.551 | 0.09 |
| 6 | 1.10 | 1.35 | 0.66 | 0.34 | 0.24 | 0.29 | 0.00 | 0.00 | -0.41 | 2.25 | 1.84 | 1.694 | 0.20 |
| 7 | 1.11 | 1.30 | 0.65 | 0.33 | 0.25 | 0.30 | 0.01 | 0.00 | -0.40 | 2.30 | 1.90 | 1.849 | 0.26 |
| 8 | 1.10 | 1.28 | 0.64 | 0.33 | 0.25 | 0.31 | 0.01 | 0.01 | -0.39 | 2.36 | 1.98 | 2.019 | 0.28 |
| 9 | 1.09 | 1.28 | 0.64 | 0.33 | 0.26 | 0.32 | 0.02 | 0.05 | -0.37 | 2.42 | 2.11 | 2.204 | 0.26 |
| 10 | 1.11 | 1.30 | 0.65 | 0.33 | 0.26 | 0.33 | 0.02 | 0.09 | -0.35 | 2.49 | 2.28 | 2.407 | 0.22 |

P10 bridge: $0.71 NI + $0.26 D&A − $0.33 capex − $0.02 ΔNWC − $0.09 other reinvestment = **$0.53 billion**. Explicit PV −$2.04 billion; terminal PV $2.40 billion; equity $7.44 billion = **$16.86/share**.

## ID 5 — Solvent retrenchment

No intismeran launch or outside-product pair. Existing respiratory products remain while aggressive cuts bring the company just above cash breakeven.

| P | End | COVID | RSV | Flu | Other | Revenue | EBIT | Tax | NI | Owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 1.90 | 0.15 | 0.35 | 0.15 | 2.55 | -1.84 | 0.00 | -1.90 | -2.35 |
| 2 | 2028-10-29 | 1.70 | 0.15 | 0.45 | 0.14 | 2.44 | -1.04 | 0.00 | -1.10 | -1.11 |
| 3 | 2029-10-29 | 1.50 | 0.14 | 0.52 | 0.13 | 2.29 | -0.62 | 0.00 | -0.68 | -0.68 |
| 4 | 2030-10-29 | 1.30 | 0.13 | 0.58 | 0.12 | 2.13 | -0.33 | 0.00 | -0.39 | -0.37 |
| 5 | 2031-10-29 | 1.15 | 0.12 | 0.62 | 0.12 | 2.01 | -0.16 | 0.00 | -0.21 | -0.20 |
| 6 | 2032-10-29 | 1.05 | 0.11 | 0.65 | 0.11 | 1.92 | -0.09 | 0.00 | -0.14 | -0.13 |
| 7 | 2033-10-29 | 0.98 | 0.10 | 0.67 | 0.11 | 1.86 | -0.03 | 0.00 | -0.07 | -0.08 |
| 8 | 2034-10-29 | 0.92 | 0.10 | 0.68 | 0.10 | 1.80 | 0.00 | 0.00 | -0.05 | -0.06 |
| 9 | 2035-10-29 | 0.88 | 0.10 | 0.69 | 0.10 | 1.77 | 0.06 | 0.00 | 0.01 | -0.01 |
| 10 | 2036-10-29 | 0.85 | 0.10 | 0.70 | 0.10 | 1.75 | 0.09 | 0.00 | 0.04 | 0.04 |

| P | COGS | R&D | SG&A | SBC | D&A | Capex | ΔNWC | NWC | PP&E | IC | DF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0.85 | 1.95 | 0.90 | 0.45 | 0.24 | 0.25 | 0.44 | -0.31 | 2.07 | 1.76 | 1.092 | -2.15 |
| 2 | 0.81 | 1.40 | 0.70 | 0.35 | 0.22 | 0.20 | 0.04 | -0.27 | 2.05 | 1.78 | 1.192 | -0.93 |
| 3 | 0.80 | 1.05 | 0.58 | 0.28 | 0.20 | 0.16 | 0.04 | -0.23 | 2.01 | 1.78 | 1.301 | -0.52 |
| 4 | 0.77 | 0.80 | 0.48 | 0.23 | 0.18 | 0.13 | 0.04 | -0.19 | 1.96 | 1.77 | 1.421 | -0.26 |
| 5 | 0.74 | 0.65 | 0.42 | 0.20 | 0.16 | 0.12 | 0.03 | -0.16 | 1.92 | 1.76 | 1.551 | -0.13 |
| 6 | 0.71 | 0.58 | 0.39 | 0.18 | 0.15 | 0.12 | 0.03 | -0.13 | 1.89 | 1.75 | 1.694 | -0.08 |
| 7 | 0.67 | 0.54 | 0.37 | 0.17 | 0.14 | 0.12 | 0.02 | -0.11 | 1.87 | 1.76 | 1.849 | -0.04 |
| 8 | 0.63 | 0.52 | 0.36 | 0.16 | 0.13 | 0.12 | 0.02 | -0.09 | 1.86 | 1.77 | 2.019 | -0.03 |
| 9 | 0.60 | 0.50 | 0.34 | 0.15 | 0.12 | 0.12 | 0.02 | -0.07 | 1.86 | 1.79 | 2.204 | 0.00 |
| 10 | 0.60 | 0.48 | 0.33 | 0.14 | 0.12 | 0.12 | 0.00 | -0.07 | 1.86 | 1.79 | 2.407 | 0.02 |

P10 bridge: $0.04 NI + $0.12 D&A − $0.12 capex = **$0.04 billion**. Explicit PV −$4.14 billion; terminal PV $0.14 billion; equity $3.09 billion = **$7.00/share**.

## ID 6 — Capital restructuring

All commercial gates fail and restructuring occurs in P6 around the 2032 note-maturity window.

| P | End | Revenue | COGS | R&D | SG&A | SBC | D&A | EBIT | NI | ΔNWC | Capex | Owner cash | DF | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 2.55 | 0.85 | 1.95 | 0.90 | 0.45 | 0.24 | -1.84 | -1.90 | 0.44 | 0.25 | -2.35 | 1.092 | -2.15 |
| 2 | 2028-10-29 | 2.33 | 0.84 | 1.70 | 0.80 | 0.40 | 0.22 | -1.63 | -1.69 | 0.07 | 0.22 | -1.76 | 1.192 | -1.48 |
| 3 | 2029-10-29 | 2.01 | 0.80 | 1.50 | 0.72 | 0.35 | 0.20 | -1.56 | -1.62 | 0.07 | 0.20 | -1.70 | 1.301 | -1.30 |
| 4 | 2030-10-29 | 1.69 | 0.76 | 1.30 | 0.65 | 0.30 | 0.18 | -1.50 | -1.56 | 0.06 | 0.18 | -1.62 | 1.421 | -1.14 |
| 5 | 2031-10-29 | 1.32 | 0.66 | 1.10 | 0.58 | 0.25 | 0.16 | -1.43 | -1.48 | 0.05 | 0.16 | -1.53 | 1.551 | -0.99 |
| 6 | 2032-10-29 | 0.93 | 0.51 | 0.90 | 0.50 | 0.20 | 0.14 | -1.32 | -1.37 | 0.03 | 0.14 | -1.40 | 1.694 | -0.83 |

Explicit funding PV is **−$7.88 billion**. Recovery and terminal value are zero. After adding excess assets, unfloored equity is **−$0.80 billion**, or −$1.80/share; reported value is floored at **$0**.

## Partition tests

Sequences show P1 through P10. `I` is a marketed intismeran product; `O` is the number of tumor-site indications; `P` is the qualifying outside-product count; `R` is restructuring.

| ID | I sequence | O sequence | P sequence | R sequence | Pass sequence | P10 assignment |
|---:|---|---|---|---|---|---|
| 1 | 0,1,1,1,1,1,1,1,1,1 | 0,1,1,1,2,2,2,2,2,2 | 0,0,1,2,2,2,2,2,2,2 | all 0 | all 1 | O≥2 & P≥2 |
| 2 | 0,1,1,1,1,1,1,1,1,1 | 0,1,1,1,2,2,2,2,2,2 | all 0 | all 0 | all 1 | O≥2 & P<2 |
| 3 | 0,1,1,1,1,1,1,1,1,1 | 0,1,1,1,1,1,1,1,1,1 | 0,0,1,2,2,2,2,2,2,2 | all 0 | all 1 | O<2 & P≥2 |
| 4 | 0,1,1,1,1,1,1,1,1,1 | 0,1,1,1,1,1,1,1,1,1 | all 0 | all 0 | all 1 | O<2 & P<2 & I |
| 5 | all 0 | all 0 | all 0 | all 0 | all 1 | residual |
| 6 | all 0 | all 0 | all 0 | 0,0,0,0,0,1,1,1,1,1 | all 1 | R override |

The threshold dates are I by P2 for IDs 1–4, O=2 by P5 for IDs 1–2, P=2 by P4 for IDs 1 and 3, and R by P6 for ID6. No modeled path satisfies another outcome’s P10 assignment. All pairs are non-overlapping and the residual captures every remaining non-restructuring future.

## Terminal economics and sensitivities

| ID | P10 revenue | P10 growth | Owner margin | g | Reinvestment rate | Implied RONIC | Balance-sheet RONIC | Terminal treatment |
|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 10.50 | 3.25% | 25.6% | 3.0% | 20.0% | 15.0% | 14.4% | Structural U.S. patents/process power support excess return |
| 2 | 7.64 | 2.83% | 23.4% | 3.0% | 21.4% | 14.0% | 16.5% | Same barriers, limited to the oncology franchise |
| 3 | 5.92 | 1.37% | 17.7% | 2.5% | 33.3% | 7.5% | 7.9% | No structural moat credited; below `r` |
| 4 | 4.43 | 1.37% | 12.0% | 2.0% | 28.6% | 7.0% | 6.7% | Outcome-dependent barrier; below `r` |
| 5 | 1.75 | −1.13% | 2.3% | 0% | 0% | n/m | n/m | Zero growth and no excess return |

Terminal value is `terminal OCF × (1+g)/(r−g)`. P7–P10 other reinvestment is the amount needed, after net capex and NWC, to support the stated reinvestment rate. Terminal OCF uses a normalized 21% tax rate.

The held-ratio sensitivity fixes P7–P10 COGS, R&D, SG&A, SBC, D&A, capex and NWC at their P6 revenue ratios.

| ID | Base | r − 100 bp | r + 100 bp | P6 ratios held |
|---:|---:|---:|---:|---:|
| 1 | $73.81 | $88.17 | $63.51 | $71.48 |
| 2 | $46.65 | $55.39 | $40.41 | $38.76 |
| 3 | $27.53 | $31.27 | $24.79 | $24.19 |
| 4 | $16.86 | $18.46 | $15.69 | $13.79 |
| 5 | $7.00 | $6.90 | $7.11 | $5.33 |
| 6 | $0.00 | $0.00 | $0.00 | $0.00 |

ID5 rises slightly at the higher rate because its large early owner contributions are discounted more heavily while terminal value is small.

## Findings and limitations

- Zero net borrowing is imposed. IDs 1–5 refinance existing debt; ID6 explicitly fails this assumption and is valued on restructuring.
- Shares remain 441.235889 million. No buyback accretion is assumed.
- Intismeran pricing, patient volumes, reimbursement and timing remain judgments. Phase 3 RFS is established; OS was immature.
- The principal baseline limitation is unreported July–October operating burn.
- Probabilities sum to exactly 1.000. Repeated multiplication produced the discount factors; no power method or intermediate rounding was used.

Outcome table:  ID | Name | Probability | Per-share value
---|---|---:|---:
1 | Dual platform | 24% | $73.81
2 | Oncology franchise | 30% | $46.65
3 | Portfolio renewal | 12% | $27.53
4 | Intismeran bridge | 25% | $16.86
5 | Solvent retrenchment | 5% | $7.00
6 | Capital restructuring | 4% | $0.00
**Total** | **Scenario value** | **100%** | **$39.58**

Change log: Finding | ID | Probability before -> after | Value before -> after
---|---:|---:|---:
First model-stage DCF; Phase 3 melanoma evidence was already reflected in weigh probabilities | 1 | 24% -> 24% | not set -> $73.81
First model-stage DCF | 2 | 30% -> 30% | not set -> $46.65
First model-stage DCF | 3 | 12% -> 12% | not set -> $27.53
First model-stage DCF | 4 | 25% -> 25% | not set -> $16.86
First model-stage DCF | 5 | 5% -> 5% | not set -> $7.00
Common-equity floor binds after P6 restructuring | 6 | 4% -> 4% | not set -> $0.00