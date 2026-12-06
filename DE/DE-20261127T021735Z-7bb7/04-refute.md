# Deere & Company — Refutation

The valuation largely survives refutation. I reproduced one calculation error in O5’s liquidation inputs and corrected it, but the common-equity recovery remains zero. All going-concern values, probabilities and the **$280.65 probability-weighted value** remain unchanged.

## Findings and evidence

### Baseline and owner cash flow

The FY2026 baseline independently re-adds as follows:

- Revenue: `15,682 + 11,739 + 13,871 + 5,502 + 910 = $47,704`.
- Segment operating profit: `1,778 + 1,771 + 1,473 + 1,129 = $6,151`.
- Common net income: `6,151 + 293 reconciling items – 1,584 tax = $4,860`.
- Model-compatible trailing owner cash flow is `$4,490`:

`4,860 NI + 1,365 equipment D&A – 1,141 equipment capex – 382 working capital – 455 acquisitions – 8 increase in FS equity + 251 industrial net borrowing`.

Industrial net borrowing is `$63` of short-term proceeds plus `$529` issued less `$341` repaid. These figures come directly from Deere’s segment, consolidating and cash-flow tables. [Deere/SEC FY2026 release, HTML lines 203–223, 531–558 and 665–715, retrieved November 26, 2026](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm).

The unresolved tariff-recovery normalization remains a judgment. Deere did not disclose enough to remove the `$383 million` recovery without also estimating the tariff costs it offset, so I made no unsupported adjustment.

### Discount rate, probabilities and timing

The November 25 Treasury row confirms a 4.85% nominal 10-year par yield, and Damodaran confirms a November 1 trailing adjusted-payout ERP of 4.41%. Their exact sum is 9.26%. [Treasury daily curve, November 25 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), both retrieved November 26, 2026.

The probabilities add exactly:

`0.25 + 0.50 + 0.15 + 0.08 + 0.02 = 1.00`.

No post-valuation-date evidence exists to incorporate because both the valuation and this review are dated November 26, 2026. Deere’s latest SEC filing available through that date is the November 25 earnings 8-K. [SEC filing index](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/0001104659-26-131741-index.htm), retrieved November 26, 2026.

### Period 1

Deere’s FY2027 reported net-income guidance is `$4.50–$5.25 billion`, including a `$250–$400 million` noncash pension charge. At the model’s 24% tax rate, the corresponding normalized range is approximately:

`$4.50 + $0.25×76% = $4.690 billion`

to

`$5.25 + $0.40×76% = $5.554 billion`.

O2’s period-1 normalized net income of `$5.080 billion` is inside this range. Its PPA, SAT and CF growth and margins use management’s segment midpoints. O1’s `$5.288 billion` and O3’s `$4.713 billion` also lie inside the normalized company range, while making their stated cause-specific segment departures. O4’s `$2.835 billion` is below guidance because its defined financing shock is not management’s current case. [Deere FY2026 release, lines 25–31](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm); [Deere 4Q26 earnings slides, pp.7–14](https://s22.q4cdn.com/253594569/files/content_files/DE-4Q26-Earnings-Call-Slides.pdf), retrieved November 26, 2026.

Using the FY2027 annual run rate for the 340 remaining FY2027 days and the same exit rate for the first 25 days of FY2028 is an approximation, but it does not count the elapsed 25 FY2027 days as forecast cash flow. Cash generated during those elapsed days is assumed to be offset by ordinary balance-sheet movement because no updated November 26 balance sheet exists.

### Outcome challenge

The outcomes remain mutually distinguishable:

- O1 requires a new structural integrated-platform moat.
- O2 assumes precision remains an embedded feature and existing incumbent moats persist.
- O3 requires identified customer-captivity and technology barriers to fail.
- O4 requires Financial Services stress—not ordinary cyclicality or interoperability—to dominate.
- O5 is the required separate default/restructuring outcome.

A large-ag recovery, recession, construction strength, tariff shock or strike changes severity within these outcomes but does not supply a separate company-specific cause. O5 is an extreme tail of financial stress economically, but the weigh-stage rule expressly requires default or restructuring to remain separate.

No probability rationale is missing or contradicted by the reviewed evidence. Accordingly, none is changed.

### Moat and `R` challenge

Deere’s present barriers are supported by primary evidence:

- Approximately 2,050 U.S. and Canadian dealer locations, centralized parts distribution and proprietary parts support customer uptime and repurchase behavior.
- Financial Services is integrated with retail and wholesale equipment sales and retains security interests in financed equipment.
- Scale, broad product coverage and dealer support span the three equipment segments rather than a small ancillary business.
- Deere explicitly says competition is substantial and includes traditional manufacturers, technology companies and start-ups.

[Deere 2025 Form 10-K, lines 297–329 and 321–335](https://www.sec.gov/Archives/edgar/data/315189/000110465925122321/de-20251102x10k.htm), retrieved November 26, 2026.

The FTC settlement weakens repair exclusivity, but equivalent repair-resource access does not reproduce Deere’s parts logistics, field-service capacity, manufacturing scale or captive finance. O3 already isolates the case in which openness materially erodes captivity. [FTC, “FTC, States Secure Settlement with Deere & Company,” opening settlement terms](https://www.ftc.gov/news-events/news/press-releases/2026/07/ftc-states-secure-settlement-deere-company-advancing-farmers-right-repair), retrieved November 26, 2026.

Therefore:

- O1’s `R = 14.0%` is gated by the platform moat becoming structural.
- O2’s `R = 12.0%` rests on company-wide dealer, scale and finance barriers.
- O3’s `R = 10.5%` credits only weakened surviving scale, dealer and finance barriers.
- O4’s `R = 10.0%` credits only surviving dealer and scale barriers after recapitalization.

The precise `R` figures are judgments, not directly observable returns on new projects. Deere’s derived FY2026 ROIC of 15.64% is a whole-company historical benchmark rather than proof of incremental returns. However, evidence does not establish that any stated `R` is wrong, and each is below that benchmark. No correction is supported.

### Economics and calculation checks

The independent recomputation in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/DE/DE-20261127T021735Z-7bb7/workings/04-refute-recompute.ps1:1) does not import the model script or its schedules.

It reproduced:

- Every period’s owner cash flow from revenue, margin, tax, reinvestment and borrowing drivers.
- Every discount factor through repeated decimal multiplication.
- All four terminal values.
- Every sensitivity to the cent.
- A zero balance-sheet roll error in every period.
- No SBC addback.
- Industrial interest on opening debt.
- Financial Services capital as other reinvestment.

Period-11 reinvestment checks exactly:

| Outcome | Period-11 NOPAT | `g / R` | Required net investment |
|---|---:|---:|---:|
| O1 | 10,262.3 | 3.0% / 14.0% | 2,199.1 |
| O2 | 7,896.3 | 2.5% / 12.0% | 1,645.1 |
| O3 | 5,093.2 | 1.5% / 10.5% | 727.6 |
| O4 | 5,145.7 | 2.0% / 10.0% | 1,029.1 |

There is a real increase from explicit period-10 net investment to terminal investment:

- O1: `$727.5 → $2,199.1`
- O2: `$494.3 → $1,645.1`
- O3: `$461.4 → $727.6`
- O4: `$93.9 → $1,029.1`

This is not a terminal-value formula error: period 11 uses the required `g/R × NOPAT` amount in full. It shows that the accounting reinvestment ratios do not independently converge to the economic terminal requirement. Existing capacity, capital release and the separate terminal return assumption can explain the difference, and no primary evidence establishes a replacement fade schedule. Changing it would introduce a new unsupported judgment, so no value correction is made.

The `$3,333 million` excess-asset figure remains weakly evidenced. Deere directly reports `$5,333 million` of equipment cash and marketable securities, but neither trapped cash nor a minimum operating balance. The `$2,000 million` reserve is therefore a disclosed model judgment. The stage rules treat the excess-assets convention as policy, and evidence cannot establish a better amount, so it is unchanged.

### Applied correction: O5 consolidation eliminations

The model constructed O5 asset classes by adding equipment and Financial Services columns while applying only part of Deere’s consolidating eliminations. Deere’s actual consolidated balance sheet reports `$105,568 million` of assets and `$77,313 million` of liabilities. The model had used `$107,757 million` and `$79,502 million`.

The corrected recovery calculation is:

| Item | Model stage | Corrected |
|---|---:|---:|
| Consolidated book assets | 107,757.0 | 105,568.0 |
| Liability claims | 79,502.0 | 77,313.0 |
| Haircutted recovered assets | 61,448.0 | 60,029.5 |
| Unfloored common value | (18,054.0) | (17,283.5) |
| Unfloored value per share | $(66.72) | $(63.87) |
| Floored value per share | $0.00 | $0.00 |

The corrected categories use consolidated trade receivables of `$7,149`, financing receivables of `$43,573`, securitized receivables of `$5,668`, other receivables of `$2,927`, retirement assets of `$3,438`, deferred-tax assets of `$2,441` and other assets of `$3,310`. [Deere FY2026 release, consolidated balance sheet lines 294–335 and consolidating table lines 584–643](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), retrieved November 26, 2026.

The O5 deficit remains `$17.284 billion`; therefore the common-equity floor remains zero. The weighted effect is exactly `$0.00` per share. The underlying model script has been corrected.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | O5 used incompletely eliminated divisional balance-sheet amounts instead of Deere’s `$105,568m` consolidated assets and `$77,313m` liabilities; FY2026 release lines 294–335 and 584–643. | Confirmed, applied | +$0.00 |
| R2 | Assumption | The outcomes might overlap or omit construction-led growth, but the five retained outcomes have distinct platform, incumbent, openness, finance and default causes; Deere 10-K and FTC settlement. | Rejected | — |
| R3 | Assumption | Returns above `r` might lack a moat, but Deere’s dealer/parts, scale and finance barriers span the equipment business, while repair-access failure is isolated in O3; Deere 10-K lines 297–335 and FTC settlement. | Rejected | — |
| R4 | Calculation error | Discounting, probabilities, terminal reinvestment or balance-sheet rolls might be wrong, but independent decimal recomputation matched all values and produced zero terminal and balance errors. | Rejected | — |
| R5 | Assumption | Period 1 might contradict guidance, but O2 uses segment midpoints and `$5.080bn` normalized NI lies inside the derived `$4.690–$5.554bn` normalized range; Deere FY2026 release lines 25–31 and earnings slides pp.7–14. | Rejected | — |
| R6 | Assumption | The `$3,333m` excess-asset amount might be overstated, but the filing establishes only `$5,333m` gross equipment cash/securities and provides no defensible replacement for the judgmental `$2,000m` reserve. | Rejected | — |
| R7 | Assumption | Period-10-to-terminal reinvestment increases sharply, but period 11 correctly applies `g/R × NOPAT` and no sourced evidence establishes a different explicit fade. | Rejected | — |
| R8 | Calculation error | SBC, industrial borrowing or Financial Services capital might be mishandled, but SBC remains expensed, FY2026 industrial net borrowing recomputes to `$251m`, and FS equity is separately reinvested. | Rejected | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| Trailing baseline owner cash flow, USDm | Not stated | $4,490.0 |
| O1 | $368.12 | $368.12 |
| O2 | $291.58 | $291.58 |
| O3 | $190.93 | $190.93 |
| O4 | $177.38 | $177.38 |
| O5 | $0.00; unfloored $(66.72) | $0.00; unfloored $(63.87) |
| **Probability-weighted** | **$280.65** | **$280.65** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $437.43 | $317.87 | $349.96 | $352.80 |
| O2 | $339.22 | $256.11 | $279.16 | $290.52 |
| O3 | $216.68 | $171.02 | $184.39 | $191.30 |
| O4 | $204.70 | $156.68 | $171.39 | $165.80 |
| O5 | N/A—recovery waterfall | N/A—recovery waterfall | N/A—recovery waterfall | N/A—recovery waterfall |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform leadership | 0.25 | $368.12 |
| O2 | Cyclical incumbent | 0.50 | $291.58 |
| O3 | Open-stack erosion | 0.15 | $190.93 |
| O4 | Finance retrenchment | 0.08 | $177.38 |
| O5 | Severe restructuring | 0.02 | $0.00 |
| **Weighted** | **Probability-weighted fair value** | **1.00** | **$280.65** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O5 | 0.02 → 0.02 | $0.00 → $0.00; unfloored $(66.72) → $(63.87) |