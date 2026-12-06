# JPMorgan Chase — Review

One small reporting error required correction: the final cent-rounded outcome values weight to **$278.90**, not $278.89. No outcome value, probability, schedule, or partition rule changed.

Figures are USD millions except per-share amounts. **[F]** denotes sourced fact, **[D]** derived amount, and **[J]** judgment. Sources were re-opened November 9, 2026, approximately 4:54–4:56 p.m. CST.

## Recomputed changed schedule

Only O5’s schedule changed after the original model: Refute finding R3 removed the unsupported 25% P1 lender contribution. No applied finding changed the trailing baseline.

### O5 — Resolution event

The schedule was rebuilt from its revenue, loss, reinvestment, and balance-sheet drivers, with zero net borrowing in every period.

| Period | End date | Revenue | Common net income | Net investment | Net borrowing | Owner cash | Discount factor | PV receipt | Closing debt |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | Nov. 9, 2027 | 181,451.0612 | (33,703.0907) | 72,309.3600 | 0.0000 | (106,012.4507) | 1.092900000000 | (97,001.0529) | 531,499.0000 |
| P2 | Nov. 9, 2028 | 145,622.9967 | (112,957.9129) | 117,141.1632 | 0.0000 | (230,099.0761) | 1.194430410000 | (192,643.3504) | 531,499.0000 |
| P3 | Nov. 9, 2029 | 78,752.6080 | (258,056.4930) | 327,995.2570 | 0.0000 | (586,051.7500) | 1.305392995089 | (448,946.6024) | 531,499.0000 |

The owner-cash bridge is:

\[
\text{common NI}-\text{net investment}+\text{net borrowing}
\]

The P1–P3 present value is **$(738,591.0058)** [D]. Resolution ends ordinary common-equity receipts after P3, so terminal value is zero. The unfloored value is:

\[
-738{,}591.0058 / 2{,}660.009509
=\mathbf{-\$277.66479904}
\]

The common-equity floor therefore produces **$0.00 per share**, exactly matching the Refute-stage correction. Every annual balance sheet balanced to $0.00000000.

The zero-borrowing treatment is supported by JPM’s resolution plan, which provides for pre-positioned internal resources and loss absorption at the parent by shareholders and creditors; it does not support a new-lender contribution after market access fails. [JPMorgan Chase, *2025 Resolution Plan Public Filing*, “Single Point of Entry” and resolution-resource discussion, pp. 11–16](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2025/2025-resolution-plan-public-filing/resolution-plan-public-filing.pdf).

The independent calculation is reproducible in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/JPM/JPM-20261109T213927Z-192f/workings/06-review-final.ps1).

## Applied-finding audit

| Finding | Review result |
|---|---|
| R1 — terminal RONIC | Reproduced. Terminal return must use NOPAT and total net investment. Corrected RONIC remains O1 9.28%, O2 8.73%, O3 6.23%, and O4 7.61%, all below the 9.29% hurdle. No valuation effect. |
| R2 — pre-fade sensitivity | Reproduced. Holding P6 growth and operating ratios gives the previously corrected $7.59 weighted sensitivity. It remains diagnostic and does not alter base values. |
| R3 — O5 borrowing | Reproduced above. Removing $18,077.34 of P1 borrowing reduces unfloored O5 by approximately $6.22 per share, but its reported value remains zero because the equity floor binds. |
| R4 — partition-test disclosure | Confirmed. Several tests remain forecast as binary flags rather than independently forecast operating variables. The qualification remains necessary, but no sourced replacement values support a valuation or probability change. |
| R5 — P1 calendar decomposition | Confirmed. JPM provided preliminary NII and expense indications, but not total-revenue guidance from which to replace the annual figures. The table remains correctly relabeled as a decomposition. [JPMorgan Chase, *Q3 2026 earnings transcript*, prepared remarks pp. 2–3 and Q&A pp. 4–5](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf). |
| C6 — payment developments | Confirmed as topic coverage only. The announcements establish live products and named users but do not disclose enough contract revenue, margins, or invested capital to change an operating path: [Receivables Matching, launch and customer-results sections](https://www.jpmorgan.com/payments/newsroom/receivables-matching-cash-application); [Mercado Libre, Key Takeaways and pilot](https://www.jpmorgan.com/payments/newsroom/mercado-libre-global-selling-embedded-payments); [JPM Coin on Ethereum](https://www.jpmorgan.com/payments/newsroom/jpm-coin-live-on-ethereum); [ADB risk-sharing framework, Key Takeaways](https://www.jpmorgan.com/payments/newsroom/adb-working-capital-access-india). |
| C7 — Project Agorá | Confirmed as a cross-cutting payments-substitution condition. BIS reports controlled real-value testing, 28 participating institutions and JPM participation, while describing the project as enhancing rather than replacing correspondent banking. [BIS, *Project Agorá*, “Real-Value Testing”](https://www.bis.org/project/agora); [BIS, sovereign money and settlement-layer speech, Project Agorá Q&A](https://www.bis.org/speeches/20261019-big-issues-debate-sovereign-money-question-cbdcs-stablecoins-and-fight-settlement-layer). |

Each applied change therefore meets the policy’s change rule: R1–R3 are reproduced calculations or a source-supported financing correction; R4–R5 correct disclosures; C6–C7 add primary-evidence topic coverage without asserting unsupported economics.

## Final integrity checks

- Probabilities sum to **1.0000000000** [D].
- All five IDs are present and unique.
- Every outcome has a name, probability, and cent-rounded value.
- No outcome was added or changed by Compare.
- O5 is the only schedule changed by Refute, and its recomputed value matches.
- The final JSON parses; probabilities and fair values are numeric and match the table.
- No applied finding lacks its required change-log treatment.
- No larger unsupported change or unresolved partition defect was found in this review.

The ordered partition remains exclusive and exhaustive:

1. O5 is assigned first upon resolution, bail-in, receivership, or coercive common-equity recapitalization.
2. Absent O5, O3 receives futures meeting the sustained competitive-barrier-failure test.
3. Absent O5 and O3, O4 receives severe loss-and-capital-reset futures.
4. Absent those outcomes, O1 receives futures satisfying the investment-maturation test.
5. O2 receives every residual future.

Thus O5 cannot overlap an operating outcome; persistent barrier failure takes precedence over temporary capital impairment; capital reset takes precedence over investment maturation; and the residual rule covers every remaining future. C6 and C7 affect the existing investment and barrier tests rather than creating separate outcomes.

## Weighted-value correction

The prior $278.89 total was rounded from hidden, unrounded schedule values:

\[
\mathbf{\$278.89278050}\rightarrow \$278.89
\]

But the required final table and JSON contain cent-rounded outcome values. Those displayed values recompute as:

\[
\begin{aligned}
&(0.30\times350.92)+(0.47\times294.77)\\
&+(0.12\times149.97)+(0.10\times170.81)+(0.01\times0.00)\\
&=\mathbf{278.89530000}\rightarrow\mathbf{\$278.90}
\end{aligned}
\]

The correction is a one-cent presentation reconciliation, not an economic-model change.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O1–O5 / weighted total | Outcomes unchanged; total 100% → 100% | Outcome values unchanged; weighted fair value **$278.89 → $278.90** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Investment flywheel | 30% | $350.92 |
| O2 | Franchise compounding | 47% | $294.77 |
| O3 | Moat erosion | 12% | $149.97 |
| O4 | Capital reset | 10% | $170.81 |
| O5 | Resolution event | 1% | $0.00 |

**Weighted fair value: $278.90**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The prior final total used hidden unrounded outcome values, producing $278.89278050 and a displayed $278.89. The required cent-valued table and JSON instead weight to $278.89530000, which rounds to $278.90. Correct the final displayed weighted value; no outcome schedule, probability, or fair value changes. | Confirmed | Yes | O1–O5: **$0.00 each**; weighted reporting effect: **+$0.01 exact**. |

```json
[
  {
    "id": "O1",
    "name": "Investment flywheel",
    "description": "Branch, adviser, Apple, wholesale and technology investments mature into additional primary relationships and fee and spread revenue.",
    "probability": 0.30,
    "fair_value": 350.92
  },
  {
    "id": "O2",
    "name": "Franchise compounding",
    "description": "Existing funding, switching costs and efficient scale persist while new investments earn mixed returns through ordinary credit and market cycles.",
    "probability": 0.47,
    "fair_value": 294.77
  },
  {
    "id": "O3",
    "name": "Moat erosion",
    "description": "Deposit substitution, payments and market-making competition weaken customer captivity and scale economics while defensive spending rises.",
    "probability": 0.12,
    "fair_value": 149.97
  },
  {
    "id": "O4",
    "name": "Capital reset",
    "description": "A severe credit, counterparty, operational, cyber or legal loss absorbs capital but the franchise survives and recovers.",
    "probability": 0.10,
    "fair_value": 170.81
  },
  {
    "id": "O5",
    "name": "Resolution event",
    "description": "Default, receivership, bail-in or coercive recapitalization impairs existing common equity and ordinary external financing is unavailable.",
    "probability": 0.01,
    "fair_value": 0.00
  }
]
```