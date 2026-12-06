`r = 9.56% = 5.15% Treasury 10-year nominal par yield (2026-11-13) + 4.41% Damodaran U.S. implied ERP, TTM adjusted payout (2026-11-01) | Valuation date: 2026-11-14 | Diluted shares: 121.555396m | Excess assets: $34m | L = $5,158m debt / $5,245m operating invested capital = 98.341277407% | Schedules: USD millions except per-share amounts and percentages`

# The Clorox Company — Stage 03 Model

F = sourced fact; D = derived amount; J = judgment. Fiscal years end June 30.

The probability-weighted scenario value is **$76.80 per CLX share**. No market quotation, consensus estimate, analyst target or reverse DCF was used.

No new evidence invalidated the five weigh-stage outcomes or their probabilities. The detailed model does refine their financial paths:

- The fixed financing rule produces materially different owner-cash margins from the preliminary weigh-stage bridges because net borrowing is now calculated every period as exactly `L × net investment`.
- O1–O4 retain their causal mechanisms and probabilities. Their modelled owner-cash margins at periods 1/5/10 are respectively 9.51%/11.81%/12.26%, 8.91%/9.96%/10.39%, 7.27%/7.18%/6.65%, and 5.54%/4.15%/5.05%.
- The weigh-stage descriptions of rapid or gradual discretionary debt repayment cannot be imposed separately under the policy’s financing formula. Debt changes only through the prescribed net-borrowing calculation.
- O5 is valued as a financing break and recovery, not as an uninterrupted going concern.

The complete decimal calculation and reconciliation checks are in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/CLX/CLX-20261115T041740Z-d464/workings/03-model-dcf.ps1).

## 1. Common rate, timing and opening balance sheet

### Equity hurdle

The newest Treasury observation available on the Saturday valuation date was the November 13, 2026 nominal ten-year par yield of 5.15%. Damodaran’s newest monthly implied U.S. ERP was 4.41% as of November 1, 2026. [M1; M2]

\[
r=0.0515+0.0441=0.0956
\]

No beta, company spread, market quote or outcome-specific discount rate enters `r`. Every outcome uses 9.56%, with sensitivities at 8.56% and 10.56%.

### Forecast timing

Period `t` is the twelve months ending `t` years after November 14, 2026, with cash received at period-end.

Period 1 is assembled as:

\[
\frac{7.5}{9}\times(\text{FY2027}-\text{reported Q1 FY2027})
+\frac{4.5}{12}\times\text{FY2028}.
\]

This excludes October 1–November 14, 2026 from future receipts. Because no post-September 30 balance sheet exists, September 30 debt, invested capital and working capital remain the valuation-date proxies. This is a limitation: unreported stub-period balance-sheet changes are neither forecast again nor observable enough to update reliably.

Periods 2–10 use 7.5 months of one fiscal year plus 4.5 months of the following fiscal year.

### Operating invested capital and financing

At September 30, 2026: [M3, balance sheet and debt note]

\[
\begin{aligned}
\text{Operating liabilities}
&=1{,}689+89+347+412+16\\
&=2{,}553,\\
\text{Operating invested capital}
&=7{,}832-34-2{,}553\\
&=5{,}245,\\
L&=\frac{5{,}158}{5{,}245}=98.341277407\%.
\end{aligned}
\]

For O1–O4:

\[
\begin{aligned}
\text{Net investment}_t
&=\text{capex}_t-\text{D\&A}_t+\Delta WC_t+\text{other reinvestment}_t,\\
\text{Net borrowing}_t&=L\times\text{Net investment}_t,\\
\text{Debt}_t&=\text{Debt}_{t-1}+\text{Net borrowing}_t,\\
\text{Invested capital}_t
&=\text{Invested capital}_{t-1}+\text{Net investment}_t.
\end{aligned}
\]

No filing evidence supports a different lender-funded share for any operating outcome, so the same `L` is retained. O5 is instead valued through distressed recovery. Interest is charged on opening debt.

Excess cash of $34 million is added once to equity value. Its income is absent because the model starts from operating EBIT. Shares remain 121.555396 million in every outcome, with no buyback accretion. Dividends and future acquisitions are not separate forecast items. Owners would fund any shortfall at `r`, without additional shares; none of O1–O4 produces negative period owner cash.

## 2. Historical and management anchors

The five-year record used to set margins, D&A, capex, working capital and SBC is: [M4; M9]

| Fiscal year | Revenue | Gross margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2022 | 7,107 | 35.81% | 6.50% | 3.15% | 3.53% | 1.87% | 0.73% |
| 2023 | 7,389 | 39.36% | 2.02% | 3.19% | 3.09% | (2.72%) | 0.99% |
| 2024 | 7,093 | 42.97% | 3.95% | 3.31% | 2.99% | 1.33% | 1.04% |
| 2025 | 7,104 | 45.23% | 11.40% | 3.08% | 3.10% | 3.03% | 1.14% |
| 2026 | 6,720 | 42.32% | 8.74% | 3.68% | 3.08% | (1.79%) | 0.71% |
| TTM to 2026-09-30 | 7,196 | — | 9.41% | 3.68% | 2.90% | (0.89%) | 0.65% |

Q1 FY2027 reported revenue of $1,905 million, gross profit of $770 million, adjusted EBIT of $284 million, D&A of $74 million and capex of $38 million. Management guided FY2027 revenue growth to 13%–14%, gross margin to approximately 41.5%, and the effective tax rate to approximately 23%. [M3, statements and MD&A; M5, pp. 1–5]

Management’s longer-run objectives are 3%–5% sales growth, 25–50 basis points of annual adjusted EBIT-margin expansion, and company-defined FCF of 11%–13% of sales. That FCF measure is CFO less capex and is not the policy owner-cash definition. [M7, “Long Term Financial Goals”]

GOJO’s disclosed anchors are nearly $800 million of annual sales, about 5% historical growth, more than 80% of sales through B2B distributors, approximately 20 million installed dispensers and at least $50 million of targeted run-rate synergies. These are management claims, not guaranteed contracts. [M6]

## 3. Assumption register

| Assumption | Definition, units and period | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| FY2027 revenue | Fiscal-year revenue, USDm | O1 7,627.2; O2 7,593.6; O3 7,492.8; O4 7,358.4 | O1–O4 | O1 equals guidance midpoint; other paths reflect the weigh-stage mechanisms. J anchored to M5. |
| GOJO annualization | Residual added to FY2027 H&W after organic segment growth | O1 637.2; O2 639.6; O3 635.1; O4 636.1 | O1–O4 | Consistent with a full year of the nearly $800m business after $211m was already included in FY2026. D/J; M4 Note 2, M6. |
| Segment growth | Multiplicative `(1+price/mix)×(1+volume)-1` | Detailed below | O1–O4 | J, anchored to Q1 segment results, GOJO scale, long-term goals and outcome mechanisms. |
| Gross margin | Periods 1/5/10 | O1 42.0/44.5/45.0%; O2 41.5/43.5/44.0%; O3 40.0/38.5/38.0%; O4 38.5/35.0/37.0% | O1–O4 | J; historical range 35.81%–45.23%, Q1 40.42%, FY2027 guide 41.5%. |
| Adjusted EBIT margin | Before modelled integration charges; periods 1/5/10 | O1 15.5/18.0/18.5%; O2 14.8/16.0/16.5%; O3 13.0/13.0/12.5%; O4 11.5/10.5/11.5% | O1–O4 | J; FY2026 adjusted margin 15.33%, FY2025 18.52%, Q1 run rate 14.91%. |
| Integration costs | Pretax expense, USDm, periods 1 onward | O1/O2 20,10,0 thereafter; O3 25,10,0; O4 40,50,40,30,20,10,0 thereafter | O1–O4 | J, informed by $84m of TTM GOJO acquisition/integration cost and transaction-risk disclosures. M3–M5. |
| D&A/revenue | Periods 1/5/10 | O1 3.8/3.3/3.0%; O2 3.8/3.4/3.1%; O3 3.9/3.5/3.2%; O4 4.0/4.0/3.5% | O1–O4 | J; five-year 3.08%–3.68%, with GOJO intangible amortization increasing near-term D&A. |
| Capex/revenue | Periods 1/5/10 | O1 3.1/3.0/4.58%; O2 3.1/3.0/4.76%; O3 3.0/2.9/3.68%; O4 3.0/2.7/3.50% | O1–O4 | P1/P5 are J anchored to five-year 2.99%–3.53%; P10 is derived to fund terminal growth and WC. |
| Ending operating WC/revenue | Periods 1/5/10 | O1 1.25/1.40/1.50%; O2 1.50/1.65/1.75%; O3 1.00/1.00/1.00%; O4 2.50/3.00/3.00% | O1–O4 | J; history ranges from a 2.72% release to a 3.03% use and GOJO adds B2B working-capital uncertainty. |
| Interest on opening debt | Periods 1/5/10 | O1 4.05/4.40/4.60%; O2 4.10/4.70/4.80%; O3 4.40/5.20/5.50%; O4 5.00/6.50/7.00% | O1–O4 | J anchored to Q1 interest/debt, 1.80%–5.25% coupons, FY2028–FY2036 maturities, BBB/Baa1 ratings and outcome credit quality. M3–M4. |
| Tax | Pretax income | 23% | O1–O4 | F/J; FY2027 guidance. The Q1 reported 16.4% rate contained an international legal-entity reorganization effect and is not annualized. M3, M5. |
| NCI | Charge after consolidated net income | 0.15% of revenue | O1–O4 | J; small continuing allowance because exact future subsidiary attribution is undisclosed. |
| SBC | Included in EBIT and never added back | O1/O2 0.70%; O3 0.65%; O4 0.60% of revenue | O1–O4 | J anchored to 0.65% TTM and 0.71% FY2026. |
| Other reinvestment | Acquisitions or identified investment outside capex/WC | Zero | O1–O4 | J; no additional acquisition is required by these outcomes. Existing GOJO/Glad purchases are already in the opening balance sheet. |
| Terminal growth | After period 10 | O1 2.5%; O2 2.0%; O3 0.5%; O4 0% | Respective outcome | J; growth is within roughly two points of the period-10 operating trajectory. |
| Terminal return on new capital | `g / reinvestment rate` | O1 22%; O2 15%; O3 10%; O4 n.m. because g and reinvestment are zero | Respective outcome | J bounded by historical adjusted returns of 18.44%–34.13%; moat justification below. M8. |
| O5 recovery | Asset-specific distressed recovery | 100% cash, 80% AR, 60% inventory, 25% prepaid/other current, 50% PP&E, 15% intangibles, 25% ROU/other assets | O5 | J; book amounts are sourced from M3. No comparable recovery disclosure exists. |

Segment price/mix and volume assumptions are:

- O1 FY2028 starting price/volume: H&W 2%/3%, Household 2%/1%, Lifestyle 2%/1%, International 3%/1%; all fade by FY2037 to 2%/0.5%.
- O2: H&W 2%/0%, Household 2%/(0.5%), Lifestyle 2%/(0.25%), International 2.5%/0%; all converge to approximately 2% total growth.
- O3 through FY2031: H&W 1.5%/(1.5%), Household 2%/(4%), Lifestyle 1.5%/(3%), International 2%/(0.5%); all stabilize at 0% thereafter.
- O4 through FY2031: H&W 1%/(3.4%), Household 1%/(2%), Lifestyle 1%/(2%), International 2%/(1%); approximately zero thereafter.

## 4. Period-1 comparisons

“Margin” shows gross margin and adjusted EBIT margin. “Run rate” annualizes Q1 FY2027 and excludes the one-time tax effect. No company capex or D&A guidance was given.

| Outcome | Line | FY2027 guidance | Latest-quarter annualized run rate | Management target/transaction input | Model period 1 |
|---|---|---:|---:|---|---:|
| O1 | Revenue | 7,627.2 midpoint | 7,620.0 | GOJO nearly 800 annual sales | 7,745.9 |
| O1 | Margin | 41.5% GM; no EBIT guide | 40.42% GM / 14.91% EBIT | ≥50 GOJO synergies; long-run EBIT +25–50 bp/year | 42.00% / 15.50% |
| O1 | Capex | Not given | 152.0 | No period-1 target | 240.1 |
| O1 | D&A | Not given | 296.0 | No period-1 target | 294.3 |
| O1 | Tax | 23.0% | 23.0% normalized | No separate target | 23.0% |
| O2 | Revenue | 7,627.2 midpoint | 7,620.0 | GOJO nearly 800 annual sales | 7,642.6 |
| O2 | Margin | 41.5% GM; no EBIT guide | 40.42% / 14.91% | Same disclosed targets | 41.50% / 14.80% |
| O2 | Capex | Not given | 152.0 | No period-1 target | 236.9 |
| O2 | D&A | Not given | 296.0 | No period-1 target | 290.4 |
| O2 | Tax | 23.0% | 23.0% normalized | No separate target | 23.0% |
| O3 | Revenue | 7,627.2 midpoint | 7,620.0 | GOJO nearly 800 annual sales | 7,451.9 |
| O3 | Margin | 41.5% GM; no EBIT guide | 40.42% / 14.91% | Same disclosed targets | 40.00% / 13.00% |
| O3 | Capex | Not given | 152.0 | No period-1 target | 223.6 |
| O3 | D&A | Not given | 296.0 | No period-1 target | 290.6 |
| O3 | Tax | 23.0% | 23.0% normalized | No separate target | 23.0% |
| O4 | Revenue | 7,627.2 midpoint | 7,620.0 | GOJO nearly 800 annual sales | 7,266.5 |
| O4 | Margin | 41.5% GM; no EBIT guide | 40.42% / 14.91% | Same disclosed targets | 38.50% / 11.50% |
| O4 | Capex | Not given | 152.0 | No period-1 target | 218.0 |
| O4 | D&A | Not given | 296.0 | No period-1 target | 290.7 |
| O4 | Tax | 23.0% | 23.0% normalized | No separate target | 23.0% |

No model revenue is more than 2% above guidance; O1 is 1.56% above the midpoint.

All capex estimates are more than 10% above the annualized Q1 run rate: O1 58.0%, O2 55.9%, O3 47.1% and O4 43.4%. Q1 capex was only 1.99% of revenue, while every full fiscal year from FY2022 through FY2026 was 2.99%–3.53%; the model uses the more representative full-year history.

O3 and O4 adjusted EBIT margins are respectively 12.8% and 22.9% below the Q1 run rate. O3 reflects persistent legacy-brand volume and promotional pressure. O4 adds GOJO customer/distributor disruption, lower synergies and integration inefficiency. These are their defining mechanisms, not generic margin haircuts.

## 5. O1 — Health-led Renewal

GOJO/Purell refill and cross-selling growth, realized synergies and recovery in legacy share lift revenue to $10.40 billion by period 10. Adjusted EBIT reaches 18.5%. The value is **$112.98 per share**, or **$104.70 with net borrowing set to zero**.

### Segment revenue

| T / end | H&W | Household | Lifestyle | International | Total |
|---|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 3,476.1 | 1,892.4 | 1,188.6 | 1,188.8 | 7,745.9 |
| 2 / 2028-11-14 | 3,695.5 | 1,917.3 | 1,216.6 | 1,227.5 | 8,056.8 |
| 3 / 2029-11-14 | 3,867.9 | 1,973.7 | 1,252.3 | 1,274.1 | 8,368.0 |
| 4 / 2030-11-14 | 4,037.5 | 2,030.6 | 1,288.5 | 1,320.3 | 8,676.9 |
| 5 / 2031-11-14 | 4,203.1 | 2,088.0 | 1,324.9 | 1,365.9 | 8,982.0 |
| 6 / 2032-11-14 | 4,363.6 | 2,145.9 | 1,361.6 | 1,410.8 | 9,282.0 |
| 7 / 2033-11-14 | 4,517.8 | 2,204.2 | 1,398.6 | 1,454.9 | 9,575.5 |
| 8 / 2034-11-14 | 4,664.7 | 2,262.8 | 1,435.8 | 1,497.8 | 9,861.1 |
| 9 / 2035-11-14 | 4,803.2 | 2,321.6 | 1,473.2 | 1,539.5 | 10,137.4 |
| 10 / 2036-11-14 | 4,932.2 | 2,380.7 | 1,510.6 | 1,579.7 | 10,403.2 |

### Income schedule

| T | Revenue | Gross margin | Gross profit | Adjusted EBIT | Integration | GAAP EBIT | Interest | Pretax | Tax | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,745.9 | 42.00% | 3,253.3 | 1,200.6 | 20.0 | 1,180.6 | 208.9 | 971.7 | 223.5 | 736.6 |
| 2 | 8,056.8 | 42.63% | 3,434.2 | 1,299.2 | 10.0 | 1,289.2 | 212.8 | 1,076.4 | 247.6 | 816.7 |
| 3 | 8,368.0 | 43.25% | 3,619.2 | 1,401.6 | — | 1,401.6 | 215.6 | 1,186.1 | 272.8 | 900.7 |
| 4 | 8,676.9 | 43.88% | 3,807.0 | 1,507.6 | — | 1,507.6 | 218.6 | 1,289.1 | 296.5 | 979.6 |
| 5 | 8,982.0 | 44.50% | 3,997.0 | 1,616.8 | — | 1,616.8 | 221.8 | 1,394.9 | 320.8 | 1,060.6 |
| 6 | 9,282.0 | 44.60% | 4,139.8 | 1,680.0 | — | 1,680.0 | 223.0 | 1,457.1 | 335.1 | 1,108.0 |
| 7 | 9,575.5 | 44.70% | 4,280.2 | 1,742.7 | — | 1,742.7 | 225.6 | 1,517.2 | 348.9 | 1,153.9 |
| 8 | 9,861.1 | 44.80% | 4,417.8 | 1,804.6 | — | 1,804.6 | 229.8 | 1,574.8 | 362.2 | 1,197.8 |
| 9 | 10,137.4 | 44.90% | 4,551.7 | 1,865.3 | — | 1,865.3 | 235.7 | 1,629.5 | 374.8 | 1,239.5 |
| 10 | 10,403.2 | 45.00% | 4,681.5 | 1,924.6 | — | 1,924.6 | 243.6 | 1,681.0 | 386.6 | 1,278.7 |

### Owner cash and operating balance sheet

| T | NI common | D&A | Capex | WC investment | Net investment | Net borrowing | Owner cash | PV owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 736.6 | 294.3 | 240.1 | 38.8 | (15.4) | (15.1) | 736.9 | 672.6 | 5,142.9 | 5,229.6 |
| 2 | 816.7 | 296.1 | 247.7 | 6.9 | (41.4) | (40.7) | 817.4 | 681.0 | 5,102.1 | 5,188.2 |
| 3 | 900.7 | 297.1 | 255.2 | 7.1 | (34.7) | (34.1) | 901.3 | 685.4 | 5,068.0 | 5,153.5 |
| 4 | 979.6 | 297.2 | 262.5 | 7.3 | (27.4) | (26.9) | 980.0 | 680.2 | 5,041.1 | 5,126.1 |
| 5 | 1,060.6 | 296.4 | 269.5 | 7.5 | (19.4) | (19.1) | 1,061.0 | 672.1 | 5,022.0 | 5,106.7 |
| 6 | 1,108.0 | 300.7 | 307.8 | 6.1 | 13.2 | 12.9 | 1,107.8 | 640.5 | 5,034.9 | 5,119.8 |
| 7 | 1,153.9 | 304.5 | 347.9 | 6.1 | 49.4 | 48.6 | 1,153.0 | 608.5 | 5,083.5 | 5,169.3 |
| 8 | 1,197.8 | 307.7 | 389.4 | 6.1 | 87.9 | 86.4 | 1,196.3 | 576.3 | 5,170.0 | 5,257.2 |
| 9 | 1,239.5 | 310.2 | 432.4 | 6.1 | 128.3 | 126.2 | 1,237.4 | 544.1 | 5,296.1 | 5,385.4 |
| 10 | 1,278.7 | 312.1 | 476.7 | 6.0 | 170.6 | 167.8 | 1,275.9 | 512.0 | 5,463.9 | 5,556.1 |

Period-1 bridge:

\[
736.6+294.3-240.1-38.8-0-15.1=736.9.
\]

Terminal revenue is $10,663.3 million; adjusted EBIT margin 18.5%; D&A $319.9 million; capex $488.6 million; WC investment $3.9 million; net investment $172.6 million; net borrowing $169.7 million; owner cash $1,306.6 million.

The 11.36% terminal reinvestment rate implies 22.00% RONIC. The independently rolled balance sheet gives 21.46% incremental return and 27.34% total ROIC. Returns above `r` are supported by the structural Purell dispenser switching-cost moat and the continuing whole-company brand/trust moat. They end if compatible substitution, distributor/customer bargaining, rival placement, recalls or sustained private-label displacement destroys those barriers.

| Valuation | Amount |
|---|---:|
| Explicit-period PV | 6,272.6 |
| Terminal value at period 10 | 18,507.1 |
| Terminal-value PV | 7,427.1 |
| Excess assets | 34.0 |
| Equity value | 13,733.7 |
| Per share | **$112.98** |
| Net borrowing set to zero | $104.70 |
| `r` − 100 bp | $132.46 |
| `r` + 100 bp | $98.37 |
| FY2031 drivers and ratios held through period 10 | $114.79 |

## 6. O2 — Managed Repair

ERP normalizes and GOJO integrates without material channel disruption, but retailer power and value-seeking behavior hold growth near 2%. Adjusted EBIT reaches 16.5%. Value is **$83.79 per share**, or **$76.75 without net borrowing**.

### Segment revenue

| T / end | H&W | Household | Lifestyle | International | Total |
|---|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 3,406.5 | 1,871.0 | 1,176.2 | 1,188.9 | 7,642.6 |
| 2 / 2028-11-14 | 3,525.8 | 1,869.7 | 1,190.5 | 1,208.8 | 7,794.9 |
| 3 / 2029-11-14 | 3,596.4 | 1,899.1 | 1,211.7 | 1,238.1 | 7,945.3 |
| 4 / 2030-11-14 | 3,668.3 | 1,929.9 | 1,233.7 | 1,267.5 | 8,099.3 |
| 5 / 2031-11-14 | 3,741.6 | 1,962.4 | 1,256.4 | 1,296.8 | 8,257.1 |
| 6 / 2032-11-14 | 3,816.5 | 1,996.5 | 1,279.8 | 1,326.0 | 8,418.8 |
| 7 / 2033-11-14 | 3,892.8 | 2,032.3 | 1,304.1 | 1,355.2 | 8,584.5 |
| 8 / 2034-11-14 | 3,970.7 | 2,069.9 | 1,329.2 | 1,384.3 | 8,754.1 |
| 9 / 2035-11-14 | 4,050.1 | 2,109.4 | 1,355.2 | 1,413.2 | 8,928.0 |
| 10 / 2036-11-14 | 4,131.1 | 2,150.9 | 1,382.1 | 1,442.0 | 9,106.0 |

### Income schedule

| T | Revenue | Gross margin | Gross profit | Adjusted EBIT | Integration | GAAP EBIT | Interest | Pretax | Tax | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,642.6 | 41.50% | 3,171.7 | 1,131.1 | 20.0 | 1,111.1 | 211.5 | 899.6 | 206.9 | 681.3 |
| 2 | 7,794.9 | 42.00% | 3,273.9 | 1,177.0 | 10.0 | 1,167.0 | 219.3 | 947.7 | 218.0 | 718.0 |
| 3 | 7,945.3 | 42.50% | 3,376.7 | 1,223.6 | — | 1,223.6 | 225.2 | 998.4 | 229.6 | 756.8 |
| 4 | 8,099.3 | 43.00% | 3,482.7 | 1,271.6 | — | 1,271.6 | 231.2 | 1,040.4 | 239.3 | 789.0 |
| 5 | 8,257.1 | 43.50% | 3,591.9 | 1,321.1 | — | 1,321.1 | 237.3 | 1,083.9 | 249.3 | 822.2 |
| 6 | 8,418.8 | 43.60% | 3,670.6 | 1,355.4 | — | 1,355.4 | 237.0 | 1,118.4 | 257.2 | 848.6 |
| 7 | 8,584.5 | 43.70% | 3,751.4 | 1,390.7 | — | 1,390.7 | 238.3 | 1,152.4 | 265.1 | 874.5 |
| 8 | 8,754.1 | 43.80% | 3,834.3 | 1,426.9 | — | 1,426.9 | 241.2 | 1,185.8 | 272.7 | 899.9 |
| 9 | 8,928.0 | 43.90% | 3,919.4 | 1,464.2 | — | 1,464.2 | 245.8 | 1,218.3 | 280.2 | 924.7 |
| 10 | 9,106.0 | 44.00% | 4,006.7 | 1,502.5 | — | 1,502.5 | 252.4 | 1,250.1 | 287.5 | 949.0 |

### Owner cash and operating balance sheet

| T | NI common | D&A | Capex | WC investment | Net investment | Net borrowing | Owner cash | PV owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 681.3 | 290.4 | 236.9 | 56.6 | 3.1 | 3.1 | 681.2 | 621.8 | 5,161.1 | 5,248.1 |
| 2 | 718.0 | 288.4 | 239.7 | 5.2 | (43.5) | (42.8) | 718.7 | 598.8 | 5,118.3 | 5,204.6 |
| 3 | 756.8 | 286.0 | 242.3 | 5.3 | (38.4) | (37.8) | 757.5 | 576.0 | 5,080.5 | 5,166.2 |
| 4 | 789.0 | 283.5 | 245.0 | 5.5 | (33.0) | (32.5) | 789.5 | 548.0 | 5,048.1 | 5,133.2 |
| 5 | 822.2 | 280.7 | 247.7 | 5.6 | (27.4) | (26.9) | 822.7 | 521.1 | 5,021.1 | 5,105.8 |
| 6 | 848.6 | 281.2 | 282.2 | 4.4 | 5.4 | 5.3 | 848.5 | 490.6 | 5,026.4 | 5,111.2 |
| 7 | 874.5 | 281.6 | 318.0 | 4.5 | 40.9 | 40.2 | 873.8 | 461.2 | 5,066.6 | 5,152.1 |
| 8 | 899.9 | 281.9 | 355.1 | 4.6 | 77.8 | 76.5 | 898.6 | 432.9 | 5,143.1 | 5,229.8 |
| 9 | 924.7 | 282.1 | 393.5 | 4.8 | 116.2 | 114.2 | 922.8 | 405.7 | 5,257.3 | 5,346.0 |
| 10 | 949.0 | 282.3 | 433.4 | 4.9 | 156.0 | 153.4 | 946.4 | 379.8 | 5,410.8 | 5,502.0 |

Period-1 bridge:

\[
681.3+290.4-236.9-56.6-0+3.1=681.2.
\]

Terminal revenue is $9,288.1 million; EBIT margin 16.5%; D&A $287.9 million; capex $442.1 million; WC investment $3.2 million; net investment $157.3 million; net borrowing $154.7 million; owner cash $963.5 million.

The 13.33% reinvestment rate implies 15.00% RONIC; the balance-sheet calculation gives 14.71%, versus `r` of 9.56%. The Purell installed dispenser base and continuing—but not strengthening—brand trust support this excess return. The assumption ends if refill compatibility, customer churn, retailer pressure or brand substitution erodes those barriers.

| Valuation | Amount |
|---|---:|
| Explicit-period PV | 5,035.8 |
| Terminal value at period 10 | 12,745.2 |
| Terminal-value PV | 5,114.8 |
| Excess assets | 34.0 |
| Equity value | 10,184.6 |
| Per share | **$83.79** |
| Net borrowing set to zero | $76.75 |
| `r` − 100 bp | $96.83 |
| `r` + 100 bp | $73.80 |
| FY2031 drivers and ratios held through period 10 | $83.11 |

## 7. O3 — Brand Erosion

GOJO remains operational, but Household and Lifestyle volume declines and promotional pressure erode the legacy portfolio through FY2031. Revenue then stabilizes. Value is **$45.31 per share**, or **$44.94 without net borrowing**.

### Segment revenue

| T / end | H&W | Household | Lifestyle | International | Total |
|---|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 3,342.4 | 1,803.6 | 1,134.9 | 1,171.0 | 7,451.9 |
| 2 / 2028-11-14 | 3,398.4 | 1,744.9 | 1,115.7 | 1,181.3 | 7,440.4 |
| 3 / 2029-11-14 | 3,397.7 | 1,708.6 | 1,098.5 | 1,198.9 | 7,403.7 |
| 4 / 2030-11-14 | 3,396.9 | 1,673.0 | 1,081.5 | 1,216.8 | 7,368.3 |
| 5 / 2031-11-14 | 3,396.4 | 1,651.1 | 1,071.0 | 1,228.1 | 7,346.6 |
| 6 / 2032-11-14 | 3,396.4 | 1,651.1 | 1,071.0 | 1,228.1 | 7,346.6 |
| 7 / 2033-11-14 | 3,396.4 | 1,651.1 | 1,071.0 | 1,228.1 | 7,346.6 |
| 8 / 2034-11-14 | 3,396.4 | 1,651.1 | 1,071.0 | 1,228.1 | 7,346.6 |
| 9 / 2035-11-14 | 3,396.4 | 1,651.1 | 1,071.0 | 1,228.1 | 7,346.6 |
| 10 / 2036-11-14 | 3,396.4 | 1,651.1 | 1,071.0 | 1,228.1 | 7,346.6 |

### Income schedule

| T | Revenue | Gross margin | Gross profit | Adjusted EBIT | Integration | GAAP EBIT | Interest | Pretax | Tax | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,451.9 | 40.00% | 2,980.7 | 968.7 | 25.0 | 943.7 | 227.0 | 716.8 | 164.9 | 540.8 |
| 2 | 7,440.4 | 39.63% | 2,948.2 | 967.2 | 10.0 | 957.2 | 235.0 | 722.3 | 166.1 | 545.0 |
| 3 | 7,403.7 | 39.25% | 2,905.9 | 962.5 | — | 962.5 | 242.3 | 720.2 | 165.6 | 543.4 |
| 4 | 7,368.3 | 38.88% | 2,864.4 | 957.9 | — | 957.9 | 249.6 | 708.2 | 162.9 | 534.3 |
| 5 | 7,346.6 | 38.50% | 2,828.5 | 955.1 | — | 955.1 | 257.1 | 698.0 | 160.5 | 526.4 |
| 6 | 7,346.6 | 38.40% | 2,821.1 | 947.7 | — | 947.7 | 257.7 | 690.0 | 158.7 | 520.3 |
| 7 | 7,346.6 | 38.30% | 2,813.8 | 940.4 | — | 940.4 | 259.2 | 681.2 | 156.7 | 513.5 |
| 8 | 7,346.6 | 38.20% | 2,806.4 | 933.0 | — | 933.0 | 261.5 | 671.6 | 154.5 | 506.1 |
| 9 | 7,346.6 | 38.10% | 2,799.1 | 925.7 | — | 925.7 | 264.6 | 661.1 | 152.1 | 498.0 |
| 10 | 7,346.6 | 38.00% | 2,791.7 | 918.3 | — | 918.3 | 268.5 | 649.8 | 149.5 | 489.3 |

### Owner cash and operating balance sheet

| T | NI common | D&A | Capex | WC investment | Net investment | Net borrowing | Owner cash | PV owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 540.8 | 290.6 | 223.6 | 16.5 | (50.5) | (49.7) | 541.6 | 494.3 | 5,108.3 | 5,194.5 |
| 2 | 545.0 | 282.7 | 221.4 | (0.1) | (61.5) | (60.5) | 546.0 | 454.9 | 5,047.8 | 5,133.0 |
| 3 | 543.4 | 273.9 | 218.4 | (0.4) | (55.9) | (55.0) | 544.4 | 413.9 | 4,992.8 | 5,077.1 |
| 4 | 534.3 | 265.3 | 215.5 | (0.4) | (50.1) | (49.3) | 535.1 | 371.4 | 4,943.6 | 5,027.0 |
| 5 | 526.4 | 257.1 | 213.1 | (0.2) | (44.3) | (43.6) | 527.2 | 334.0 | 4,900.0 | 4,982.7 |
| 6 | 520.3 | 252.7 | 224.5 | — | (28.3) | (27.8) | 520.7 | 301.1 | 4,872.2 | 4,954.4 |
| 7 | 513.5 | 248.3 | 235.9 | — | (12.5) | (12.2) | 513.7 | 271.1 | 4,860.0 | 4,942.0 |
| 8 | 506.1 | 243.9 | 247.3 | — | 3.4 | 3.3 | 506.0 | 243.8 | 4,863.3 | 4,945.3 |
| 9 | 498.0 | 239.5 | 258.7 | — | 19.2 | 18.9 | 497.7 | 218.8 | 4,882.1 | 4,964.5 |
| 10 | 489.3 | 235.1 | 270.1 | — | 35.0 | 34.4 | 488.8 | 196.1 | 4,916.6 | 4,999.5 |

Period-1 bridge:

\[
540.8+290.6-223.6-16.5-0-49.7=541.6.
\]

Terminal revenue is $7,383.4 million; EBIT margin 12.5%; D&A $236.3 million; capex $271.4 million; WC investment $0.4 million; net investment $35.5 million; net borrowing $34.9 million; owner cash $490.8 million.

The 5.00% terminal reinvestment rate implies 10.00% RONIC, while the balance-sheet calculation gives 9.95%. This is only 39–44 basis points above `r`. It assumes the Purell dispenser switching-cost moat survives even while legacy-brand advantages erode. If dispenser replacement or compatible substitution defeats that moat, no terminal excess return is justified.

| Valuation | Amount |
|---|---:|
| Explicit-period PV | 3,299.4 |
| Terminal value at period 10 | 5,416.9 |
| Terminal-value PV | 2,173.8 |
| Excess assets | 34.0 |
| Equity value | 5,507.3 |
| Per share | **$45.31** |
| Net borrowing set to zero | $44.94 |
| `r` − 100 bp | $50.65 |
| `r` + 100 bp | $41.01 |
| FY2031 drivers and ratios held through period 10 | $46.85 |

## 8. O4 — Acquisition Strain

GOJO channel and distributor disruption, incomplete synergies, higher working capital and elevated refinancing costs reduce revenue through FY2031. Operations then stabilize, but margins recover only partially. Value is **$29.95 per share**, or **$30.93 without net borrowing**.

The zero-borrowing sensitivity is higher because the base model’s negative net investment requires debt repayment in most periods; setting borrowing to zero also eliminates those repayments.

### Segment revenue

| T / end | H&W | Household | Lifestyle | International | Total |
|---|---:|---:|---:|---:|---:|
| 1 / 2027-11-14 | 3,264.5 | 1,756.9 | 1,103.3 | 1,141.8 | 7,266.5 |
| 2 / 2028-11-14 | 3,248.4 | 1,726.8 | 1,096.2 | 1,150.6 | 7,222.0 |
| 3 / 2029-11-14 | 3,169.3 | 1,709.2 | 1,085.0 | 1,161.9 | 7,125.4 |
| 4 / 2030-11-14 | 3,092.2 | 1,691.7 | 1,074.0 | 1,173.3 | 7,031.1 |
| 5 / 2031-11-14 | 3,044.7 | 1,680.8 | 1,067.1 | 1,180.4 | 6,973.0 |
| 6 / 2032-11-14 | 3,044.7 | 1,680.7 | 1,067.0 | 1,180.3 | 6,972.6 |
| 7 / 2033-11-14 | 3,044.7 | 1,680.5 | 1,066.8 | 1,180.1 | 6,972.2 |
| 8 / 2034-11-14 | 3,044.7 | 1,680.3 | 1,066.7 | 1,180.0 | 6,971.8 |
| 9 / 2035-11-14 | 3,044.7 | 1,680.2 | 1,066.6 | 1,179.9 | 6,971.4 |
| 10 / 2036-11-14 | 3,044.7 | 1,680.0 | 1,066.5 | 1,179.8 | 6,971.0 |

### Income schedule

| T | Revenue | Gross margin | Gross profit | Adjusted EBIT | Integration | GAAP EBIT | Interest | Pretax | Tax | NI common |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7,266.5 | 38.50% | 2,797.6 | 835.6 | 40.0 | 795.6 | 257.9 | 537.7 | 123.7 | 403.2 |
| 2 | 7,222.0 | 37.63% | 2,717.3 | 812.5 | 50.0 | 762.5 | 279.9 | 482.5 | 111.0 | 360.7 |
| 3 | 7,125.4 | 36.75% | 2,618.6 | 783.8 | 40.0 | 743.8 | 295.5 | 448.3 | 103.1 | 334.5 |
| 4 | 7,031.1 | 35.88% | 2,522.4 | 755.8 | 30.0 | 725.8 | 310.2 | 415.6 | 95.6 | 309.5 |
| 5 | 6,973.0 | 35.00% | 2,440.5 | 732.2 | 20.0 | 712.2 | 324.1 | 388.0 | 89.2 | 288.3 |
| 6 | 6,972.6 | 35.40% | 2,468.3 | 746.1 | 10.0 | 736.1 | 323.7 | 412.4 | 94.8 | 307.1 |
| 7 | 6,972.2 | 35.80% | 2,496.0 | 760.0 | — | 760.0 | 323.8 | 436.2 | 100.3 | 325.4 |
| 8 | 6,971.8 | 36.20% | 2,523.8 | 773.9 | — | 773.9 | 325.0 | 448.9 | 103.2 | 335.2 |
| 9 | 6,971.4 | 36.60% | 2,551.5 | 787.8 | — | 787.8 | 327.3 | 460.4 | 105.9 | 344.1 |
| 10 | 6,971.0 | 37.00% | 2,579.3 | 801.7 | — | 801.7 | 330.8 | 470.8 | 108.3 | 352.1 |

### Owner cash and operating balance sheet

| T | NI common | D&A | Capex | WC investment | Net investment | Net borrowing | Owner cash | PV owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 403.2 | 290.7 | 218.0 | 123.7 | 51.0 | 50.2 | 402.3 | 367.2 | 5,208.2 | 5,296.0 |
| 2 | 360.7 | 288.9 | 211.2 | 7.9 | (69.7) | (68.6) | 361.9 | 301.5 | 5,139.6 | 5,226.3 |
| 3 | 334.5 | 285.0 | 203.1 | 6.4 | (75.6) | (74.3) | 335.7 | 255.3 | 5,065.3 | 5,150.7 |
| 4 | 309.5 | 281.2 | 195.1 | 6.2 | (79.9) | (78.6) | 310.8 | 215.7 | 4,986.7 | 5,070.8 |
| 5 | 288.3 | 278.9 | 188.3 | 7.0 | (83.6) | (82.2) | 289.7 | 183.5 | 4,904.4 | 4,987.2 |
| 6 | 307.1 | 271.9 | 199.4 | — | (72.5) | (71.3) | 308.3 | 178.2 | 4,833.1 | 4,914.6 |
| 7 | 325.4 | 264.9 | 210.6 | — | (54.4) | (53.5) | 326.3 | 172.2 | 4,779.6 | 4,860.2 |
| 8 | 335.2 | 258.0 | 221.7 | — | (36.3) | (35.7) | 335.8 | 161.7 | 4,744.0 | 4,824.0 |
| 9 | 344.1 | 251.0 | 232.8 | — | (18.1) | (17.8) | 344.4 | 151.4 | 4,726.1 | 4,805.8 |
| 10 | 352.1 | 244.0 | 244.0 | — | — | — | 352.1 | 141.3 | 4,726.1 | 4,805.8 |

Period-1 bridge:

\[
403.2+290.7-218.0-123.7-0+50.2=402.3.
\]

Terminal revenue is $6,971.0 million; EBIT margin 11.5%; D&A and capex are both $244.0 million; working-capital investment, net investment and net borrowing are zero; owner cash is $352.1 million.

With zero terminal growth, the reinvestment rate and return on new capital are both zero. The 12.84% total ROIC is earned on legacy capital and is not an assumption that new capital earns more than `r`.

| Valuation | Amount |
|---|---:|
| Explicit-period PV | 2,128.1 |
| Terminal value at period 10 | 3,683.0 |
| Terminal-value PV | 1,478.0 |
| Excess assets | 34.0 |
| Equity value | 3,640.1 |
| Per share | **$29.95** |
| Net borrowing set to zero | $30.93 |
| `r` − 100 bp | $33.44 |
| `r` + 100 bp | $27.12 |
| FY2031 drivers and ratios held through period 10 | $27.19 |

## 9. O5 — Financing Break

The event is assumed to occur by the March 2027 short-facility expiry, before the first forecast period ends. No pre-event common receipt is assumed. Recovery is based on the September 30 balance sheet, with explicit distressed-recovery judgments.

| Asset | Book amount | Recovery rate | Recovered |
|---|---:|---:|---:|
| Cash | 184 | 100% | 184.0 |
| Receivables | 745 | 80% | 596.0 |
| Inventory | 774 | 60% | 464.4 |
| Prepaids/current other | 228 | 25% | 57.0 |
| PP&E | 1,482 | 50% | 741.0 |
| Goodwill, trademarks and other intangibles | 3,525 | 15% | 528.8 |
| ROU and other assets | 894 | 25% | 223.5 |
| **Recovered assets** |  |  | **2,794.7** |

Liabilities of $7,711 million plus $160 million of noncontrolling interests produce claims of $7,871 million. [M3, balance sheet]

\[
\begin{aligned}
\text{Unfloored common equity}
&=2{,}794.65-7{,}871\\
&=-5{,}076.35,\\
\text{Unfloored per share}
&=-\$41.76,\\
\text{Reported common value}
&=\max(0,-\$41.76)=\mathbf{\$0.00}.
\end{aligned}
\]

The rate and zero-borrowing sensitivities remain $0 because the equity floor binds.

## 10. Terminal and valuation comparison

| ID | Terminal growth | Terminal reinvestment rate | Implied RONIC | Balance-sheet incremental return | Terminal PV / equity value | Per share | Zero borrowing | `r` − 100 bp | `r` + 100 bp | Pre-fade ratios |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2.50% | 11.36% | 22.00% | 21.46% | 54.08% | $112.98 | $104.70 | $132.46 | $98.37 | $114.79 |
| O2 | 2.00% | 13.33% | 15.00% | 14.71% | 50.22% | $83.79 | $76.75 | $96.83 | $73.80 | $83.11 |
| O3 | 0.50% | 5.00% | 10.00% | 9.95% | 39.47% | $45.31 | $44.94 | $50.65 | $41.01 | $46.85 |
| O4 | 0.00% | 0.00% | n.m. | n.m. | 40.60% | $29.95 | $30.93 | $33.44 | $27.12 | $27.19 |
| O5 | n.m. | n.m. | n.m. | n.m. | n.m. | $0.00 | $0.00 | $0.00 | $0.00 | n.m. |

The pre-fade sensitivity holds FY2031 segment drivers and financial ratios through period 10, then applies the outcome’s terminal-growth rate. It is not a separate outcome.

The calculation script reports zero error in every annual owner-cash bridge and every invested-capital roll-forward. Probabilities sum to exactly 1.00.

## 11. Principal limitations

- GOJO standalone EBITDA, capex, dispenser-placement cost, refill economics, distributor concentration and retention remain undisclosed. That is the largest missing operating input.
- The September 30 balance sheet is used as the November 14 opening proxy because no intervening balance sheet exists.
- Working capital has been distorted by ERP timing and the GOJO acquisition; ending-WC ratios are judgments rather than stable historical averages.
- The fixed 98.34% lender-funded share follows the required policy but creates unusually small book owner-capital balances. It should not be read as a target capital structure.
- O5 recovery rates are explicit judgments; Clorox provides no liquidation appraisal.
- The diluted share count uses October 19 shares outstanding plus Q1 treasury-stock dilution. It is the best-supported valuation-date estimate, not an exact spot count.
- No probability, outcome or value was changed in response to the valuation result. This is the first model-stage value, so there is no before-to-after change log.

## 12. Primary sources

All sources were retrieved November 14, 2026, CST.

- **M1 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates,”** 2026 table, November 13 row, 10-year column: [Treasury table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026). Retrieved 22:44–22:55 CST.
- **M2 — Aswath Damodaran, NYU Stern, “Implied Equity Risk Premiums,”** November 1, 2026 FCFE implied ERP using trailing-12-month adjusted payout, 4.41%: [Damodaran home page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Retrieved 22:44–22:55 CST.
- **M3 — The Clorox Company, Form 10-Q for the quarter ended September 30, 2026,** cover; condensed financial statements; cash flows; EPS and debt notes; MD&A pp. 18–25: [SEC filing](https://www.sec.gov/Archives/edgar/data/21076/000002107626000046/clx-20260930.htm). Retrieved 22:18–22:55 CST.
- **M4 — The Clorox Company, “2026 Annual Report,”** financial statements pp. 27 and 31; GOJO Note 2 pp. 38–39; debt and segment notes pp. 38–68: [SEC exhibit](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm). Retrieved 22:18–22:55 CST.
- **M5 — The Clorox Company, “First-Quarter Fiscal Year 2027 Results and Outlook,”** pp. 1–5 and segment schedules, November 2, 2026: [SEC exhibit](https://www.sec.gov/Archives/edgar/data/21076/000002107626000044/ex991-pressreleasedatednov.htm). Retrieved 22:18–22:55 CST.
- **M6 — The Clorox Company, “Clorox to Acquire GOJO Industries,”** strategic rationale, sales, growth, installed base and synergy target, January 22, 2026: [SEC exhibit](https://www.sec.gov/Archives/edgar/data/21076/000120677426000048/clx4585201-ex991.htm). Retrieved 22:18–22:55 CST.
- **M7 — The Clorox Company, “CAGNY 2026 Presentation,”** “Long Term Financial Goals,” February 19, 2026: [company presentation](https://s204.q4cdn.com/178752512/files/doc_events/2026/Feb/19/Clorox-Presentation-at-CAGNY-2026.pdf). Retrieved 22:31–22:55 CST.
- **M8 — The Clorox Company, “FY2026 Economic Profit Reconciliation,”** adjusted after-tax profit, average capital and capital charge: [SEC exhibit](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/fy26clxex992reconciliation.htm). Retrieved 22:18–22:55 CST.
- **M9 — The Clorox Company, annual reports for FY2022–FY2025,** financial statements and cash flows: [2025](https://www.sec.gov/Archives/edgar/data/21076/000002107625000039/clx-20250630_d2.htm), [2024](https://www.sec.gov/Archives/edgar/data/21076/000002107624000030/clx-20240630_d2.htm), [2023](https://www.sec.gov/Archives/edgar/data/21076/000002107623000037/clx-20230630_d2.htm), [2022](https://www.sec.gov/Archives/edgar/data/21076/000002107622000026/clx-20220630_d2.htm). Retrieved 22:18–22:28 CST.
- **M10 — The Clorox Company, “Official Launch of Clorox Purell ProCare,”** unified B2B organization and distributor approach, September 28, 2026: [company announcement](https://investors.thecloroxcompany.com/news/news-details/2026/The-Clorox-Company-Announces-the-Official-Launch-of-Clorox-Purell-ProCare/default.aspx). Retrieved 22:31–22:55 CST.

# Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Health-led Renewal | 25% | $112.98 |
| O2 | Managed Repair | 45% | $83.79 |
| O3 | Brand Erosion | 18% | $45.31 |
| O4 | Acquisition Strain | 9% | $29.95 |
| O5 | Financing Break | 3% | $0.00 |
| **Total / scenario value** |  | **100%** | **$76.80** |