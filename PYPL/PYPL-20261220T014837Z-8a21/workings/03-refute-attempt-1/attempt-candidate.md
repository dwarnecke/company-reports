# PayPal refutation

**Weighted fair value is $106.93 per PYPL share as of December 19, 2026, down $0.24 from the saved model.** The audit corrected interest on customer balances, removed the terminal return premium from checkout recovery, and added a 5% probability that commerce media becomes a material business.

The valuation uses 839.658298 million estimated diluted common shares, $8.405bn of estimated excess assets, a 56.4118656% debt share of investment, and 2.75% perpetual nominal growth. The discount rate is `0.0498 + 0.0462 = 0.0960`, using Treasury’s December 18 nominal 10-year par yield and Damodaran’s December 1 implied U.S. equity premium with trailing 12-month adjusted payout. December cash mobility and the diluted share ledger remain unreported. Amounts below are USD billions unless stated otherwise. Sources were retrieved December 19, 2026 U.S. Central time. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 18 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_=&type=daily_treasury_yield_curve), [Damodaran Online, Equity Risk Premiums, December 1](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [PayPal Q3 2026 Form 10-Q, cover and liquidity](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

## Evidence and working

I wrote the upside and downside failure stories before opening external sources and recorded the independent findings before reading outside valuations. I rebuilt each original case from reported starting balances and the disclosed driver inputs, using separate PowerShell calculations for transaction volumes, yields, direct costs, shared expenses, debt, taxes, reinvestment and recovery. All seven original values reproduced within $0.0000001 per share. The operating balance sheets balanced each year. The closest call on the size check was F’s period-10 revenue, 8.2% above its research anchor versus the 25% threshold. In G, $59.04bn of modeled realizable assets less $63.39bn of senior claims gave a discounted **unfloored recovery of −$4.31 per share**, floored at zero. I found no verified filing or company news after the valuation cutoff that changed an outcome. [Independent rebuild](<C:/Users/Dylan/projects/company-reports/PYPL/PYPL-20261220T014837Z-8a21/workings/03-refute-rebuild.ps1>), [Size checks](<C:/Users/Dylan/projects/company-reports/PYPL/PYPL-20261220T014837Z-8a21/workings/03-refute-size-check.md>), [PayPal EDGAR filings](https://www.sec.gov/edgar/browse/?CIK=1633917&owner=exclude).

The period-1 rebuild includes 12/92 of fiscal Q4 2026 and 96.651% of forecast fiscal 2027. The Q4 assumptions imply 2.0% year-over-year revenue growth, $15.74bn of full-year transaction margin and about $1.36 of Q4 normalized EPS. October guidance called for low-single-digit Q4 currency-neutral revenue growth, roughly $15.7bn of full-year transaction margin and $1.37 of Q4 GAAP EPS. The original cases’ $35.69–36.17bn of period-1 revenue imply 3.5–4.9% growth from the $34.469bn fiscal 2026 estimate, compared with 2% reported growth in Q3. The forecast acceleration depends on processing volumes and consumer monetization. PayPal disclosed branded checkout growth of 1% currency-neutral in Q3, which limits the case for faster near-term checkout growth. [PayPal Q3 2026 earnings release, results and financial guidance](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000086/pypl3q-26earningsrelease.htm), [Q3 earnings presentation, slides 8–9](https://s205.q4cdn.com/875401827/files/content_files/PYPL-3Q-26-Earnings-Presentation.pdf).

**F1. Customer float.** The original model earned float interest on balances owed to customers while also earning loan income on amounts redeployed into loans. The filing identifies interest on customer-account assets and interest and fees on loans as separate sources. In the rebuild, the original effective float yield is multiplied by the ratio of actual average customer assets to average customer assets at the original funding mix. This preserves the starting income calibration and holds the settlement-receivable mix constant. The period-10 share of customer liabilities used as loan funding is 6.3% in B and 7.8% in C, versus 6.1% in A. It is 5.4%, 5.1% and 5.2% in D, E and F. The balance sheet already netted that funding against loans. Instrument-level realized yields are unavailable. [PayPal FY2025 Form 10-K, Note 1, Funds Receivable and Customer Accounts](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm), [PayPal Q3 2026 Form 10-Q, Note 8 and Item 2, Other Value Added Services](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

**F2 and F7. Moats and incremental returns.** Existing billing agreements still protect some repeat transactions while authorizations remain active. The checkout recovery case is driven by new placement and higher conversion, and PayPal’s evidence covers 11 selected merchants accounting for about 20% of its U.S. branded volume. That evidence supports continued testing of the operating upside. It does not establish that billing mandates protect the returns on the new capital needed to win those placements. B keeps its operating margin path, and its terminal return falls from 12% to 9.60%. In C, the retained Venmo group network is directly involved in customer acquisition and commercial conversion. Interoperability lowers the barrier, and E already covers coordinated migration to competing networks. C retains a conditional 11% return. Block’s reported marketing payback of under three quarters supports the direction of the benefit, with no standalone Venmo return disclosed. PayPal’s derived FY2025 cash-adjusted ROIC of 22.37% measures the existing capital base. Visa’s 38.79% gross book-capital proxy reflects different network economics. [PayPal billing agreement conversion FAQ, conversion instructions](https://www.paypal.com/us/cshelp/article/how-do-i-convert-my-billing-agreements-into-payment-tokens-help1084), [PayPal Q3 presentation, slide 5](https://s205.q4cdn.com/875401827/files/content_files/PYPL-3Q-26-Earnings-Presentation.pdf), [PayPal Venmo interoperability announcement, rollout description](https://newsroom.paypal-corp.com/2026-03-23-200-Million-More-Friends-on-Venmo-Send-Money-to-PayPal-Users-Around-the-World), [Block Q3 2026 shareholder letter, pp. 6–7](https://www.sec.gov/Archives/edgar/data/1512673/000162828026069513/q32026shareholderletter.htm), [Visa FY2026 Form 10-K, Item 8 financial statements](https://www.sec.gov/Archives/edgar/data/1403161/000140316126000134/v-20260930.htm).

**F3. H, Commerce Media Scale.** Advertisers repeatedly buy paid placement and measurement based on purchases matched across merchants. This adds ad-budget revenue while the underlying payments business follows A, including its downturn. PayPal names campaigns with Adorama, Best Buy and Etsy and disclosed testing with ad-technology partners. Criteo reported more than $4.3bn of activated media spend in 2025 and disclosed the loss of some retailer scope in Q3 2026. Klarna reported $190m of FY2025 advertising revenue. These are evidence that commerce media can scale and that retailers can take business elsewhere. PayPal has yet to disclose standalone revenue, retained pricing or repeat advertiser spend. I moved 0.05 from A’s residual probability to H. **Resolved by FY2032**, when repeated campaigns and partner disclosures establish approximately $1bn of annual retained media revenue, or adoption falls short and PayPal curtails the expansion. [PayPal Ads June campaign results, advertiser case studies](https://newsroom.paypal-corp.com/2026-06-22-PayPal-Ads-Delivers-Bottom-Line-Growth-Advertisers-Can-Measure), [PayPal Ads ID announcement, partner tests](https://newsroom.paypal-corp.com/2026-04-27-PayPal-Brings-New-Commerce-Grade-Identity-Solution-to-Advertising-Industry), [Criteo FY2025 Form 10-K, Item 1](https://www.sec.gov/Archives/edgar/data/1576427/000157642726000014/crto-20251231.htm), [Criteo Q3 2026 release, Retail Media and financial highlights](https://www.sec.gov/Archives/edgar/data/1576427/000162828026069790/exhibit991-8xkq32026.htm), [Klarna FY2025 Form 20-F, Advertising](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm).

H’s middle case assumes annual advertiser spend routed through PayPal of $2.50bn in P5 and $7.50bn in P10. PayPal retains 40% as modeled revenue after media payments. Direct delivery costs fall from 50% to 40% of retained revenue. Additional cash operating expenses are 21% plus a fixed rollout budget that peaks at $0.24bn and falls to $0.05bn by P10. Incremental SBC, capex, D&A and operating working capital are 3.0%, 4.5%, 3.3% and 4.5% of ad revenue, with up to $0.02bn of additional capex in each of the first three periods. These are judgments. Criteo’s reported spend and contribution after traffic-acquisition costs anchor the scale and economics. The comparison cannot establish PayPal’s accounting presentation or contracts. H’s total revenue grows 6.59% annually to P5 from estimated FY2026 and 5.60% from P5 to P10, versus PayPal’s derived FY2023–25 growth of 5.56%. H earns 9.60% on terminal new capital.

**F4, F5 and F12. The downside tests.** Braintree’s orchestration lets merchants use multiple processors. Its Q3 transaction revenue nevertheless grew by about $270m. The filing says its transaction expense rates generally exceed those on other PayPal products. The model’s 30.2–36.0% terminal retained fraction of core processing fees remains a judgment because merchant-specific pricing and cost are private. PayPal can stop bidding for uneconomic volume. In credit, the FCA rules tighten affordability requirements, while renewed European funding and a separate U.S. loan buyer weigh against permanent withdrawal. PayPal reported $23.8bn of nine-month net forward-flow proceeds. In Germany, the regulator’s republished November 11 release confirms that it sent a preliminary assessment. The U.K. wallet investigation has yet to establish a breach, and the U.S. *Sabol* dismissal concerned standing. The evidence supports F’s mechanism. It leaves the cash cost and geographic reach of a binding remedy unresolved, so F stays at 0.09. D remains distinct because wallet distribution is lost even without a mandatory price change. [Braintree Orchestration Overview](https://developer.paypal.com/braintree/docs/guides/orchestration/overview), [PayPal Q3 Form 10-Q, Item 2 and Notes 11 and 13](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm), [FCA final rules PS26/1, scope and protections](https://www.fca.org.uk/publications/policy-statements/ps26-1-regulation-deferred-payment-credit), [PayPal KKR renewal](https://newsroom.paypal-corp.com/2025-11-17PayPal-and-KKR-Renew-Agreement-for-European-Pay-Later-Receivables), [PayPal Blue Owl agreement](https://newsroom.paypal-corp.com/2025-09-24-PayPal-Announces-a-Multi-Year-Relationship-for-US-Buy-Now-Pay-Later-Receivables-with-Funds-Managed-by-Blue-Owl-Capital), [Bundeskartellamt November 11 release extract](https://officially.news/p/01a1ca2a-d53f-701a-8fb0-8cd4d817be5c), [FCA Competition Act investigation](https://www.fca.org.uk/news/press-releases/competition-act-1998-investigations), [U.S. District Court, Sabol, order pp. 2–4](https://www.govinfo.gov/content/pkg/USCOURTS-cand-4_23-cv-05100/pdf/USCOURTS-cand-4_23-cv-05100-4.pdf).

## Outside views

- **GuruFocus, $137.56 in the December 2 snapshot.** The model starts with $6.994 of historical cash flow per share, compounds it at 14.4% for ten years, then grows it at 4% for another ten years, with a 12% discount rate. Its calculation does not disclose a separate diluted denominator. This run forecasts cash to common after SBC and net credit investment per fixed diluted share and includes a perpetuity. PayPal’s cash-flow statement shows employee stock compensation and loan-sale timing affect the historical cash basis, and the latest growth and margin disclosures do not establish a repetition of the historic per-share growth rate. [GuruFocus, Intrinsic Value Calculation](https://www.gurufocus.com/term/intrinsic-value-dcf-fcf-based/PYPL), [PayPal FY2025 Form 10-K, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm), [PayPal Q3 2026 earnings release, financial guidance](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000086/pypl3q-26earningsrelease.htm).
- **MCH Analysis, $53.28 blended and $61.00 from its five-year DCF in the December 11 snapshot.** The DCF uses enterprise cash flow, 9% WACC, an 8× exit multiple, net debt and about 880m shares after an assumed year of dilution. Its own 2.5% perpetual-growth check is $98.99. Its separate $43.23 one-year scenario figure uses earnings multiples. PayPal’s disclosures corroborate weak branded growth and stablecoin incentives. They also show PayPal offers PYUSD through a partner, so cheaper rails can change funding economics in either direction. The evidence supports fee and distribution pressure already modeled in D, E and F. It does not establish a separate broad migration to stablecoins. [MCH Analysis, Thesis, Valuation Triangulation and Model Appendix](https://www.mchanalysis.com/research/pypl-research-2026.html), [PayPal Q3 2026 Form 10-Q, Item 2 revenue and Part II stablecoin risks](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).
- **JB Global Fund, Q2 investor letter.** The public letter lays out an owner’s thesis based on earnings power, a sum of the parts and a DCF. The horizon, diluted count, cash-flow bridge and discount rate are in subscriber material. The letter’s $60.50 refers to a reported offer. PayPal’s Q2 filing verifies the buyback activity and improved guidance. I could not verify an announced transaction. In this run, future repurchases would use cash already valued as available to owners. [JB Global Fund, Q2 2026 Investor Letter, PayPal Holdings](https://jbglobalfund.substack.com/p/q2-2026-investor-letter), [PayPal Q2 2026 earnings release, liquidity and guidance](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000080/pypl2q-26earningsrelease.htm).

## Changed schedules

P1–P10 end December 19 of 2027–2036. NI is normalized common net income after SBC. Owner cash flow equals NI less net investment plus net borrowing. The annual ledger includes direct costs, taxes, capex, D&A, working capital and the closing balance sheets. A changes only in probability. [Full changed annual ledger](<C:/Users/Dylan/projects/company-reports/PYPL/PYPL-20261220T014837Z-8a21/workings/03-refute-changed-annual.csv>).

### B. Checkout Share Recovery

| P | Checkout | PSP | Consumer | Sales | EBIT / margin | NI | Net investment | Borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 17.35 | 13.14 | 5.68 | 36.17 | 6.15 / 17.0% | 4.63 | −0.31 | −0.18 | 4.76 | 4.35 |
| 2 | 17.70 | 13.89 | 5.92 | 37.50 | 5.78 / 15.4% | 4.33 | 0.35 | 0.20 | 4.18 | 3.48 |
| 3 | 19.43 | 15.12 | 6.32 | 40.88 | 6.38 / 15.6% | 4.81 | 0.42 | 0.23 | 4.63 | 3.52 |
| 4 | 22.94 | 17.16 | 6.98 | 47.09 | 8.70 / 18.5% | 6.56 | 0.39 | 0.22 | 6.39 | 4.43 |
| 5 | 26.59 | 19.13 | 7.62 | 53.33 | 10.84 / 20.3% | 8.25 | 0.40 | 0.22 | 8.07 | 5.10 |
| 6 | 29.89 | 20.77 | 8.16 | 58.82 | 12.39 / 21.1% | 9.34 | 0.41 | 0.23 | 9.16 | 5.28 |
| 7 | 33.06 | 22.42 | 8.67 | 64.15 | 13.89 / 21.7% | 10.52 | 0.41 | 0.23 | 10.34 | 5.44 |
| 8 | 35.97 | 24.03 | 9.12 | 69.12 | 14.97 / 21.7% | 11.37 | 0.41 | 0.23 | 11.19 | 5.37 |
| 9 | 38.41 | 25.51 | 9.49 | 73.41 | 16.25 / 22.1% | 12.38 | 0.42 | 0.24 | 12.20 | 5.34 |
| 10 | 40.29 | 26.76 | 9.79 | 76.84 | 17.33 / 22.6% | 13.22 | 0.42 | 0.24 | 13.04 | 5.21 |

### C. Venmo Commerce Flywheel

| P | Checkout | PSP | Consumer | Sales | EBIT / margin | NI | Net investment | Borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 17.27 | 13.12 | 5.75 | 36.14 | 6.15 / 17.0% | 4.63 | −0.15 | −0.08 | 4.69 | 4.28 |
| 2 | 17.10 | 13.74 | 6.23 | 37.07 | 5.62 / 15.2% | 4.20 | 0.71 | 0.40 | 3.89 | 3.24 |
| 3 | 17.85 | 14.77 | 7.01 | 39.63 | 6.01 / 15.2% | 4.50 | 0.90 | 0.51 | 4.11 | 3.12 |
| 4 | 19.89 | 16.54 | 8.15 | 44.59 | 7.94 / 17.8% | 5.94 | 0.88 | 0.49 | 5.55 | 3.85 |
| 5 | 21.64 | 18.17 | 9.31 | 49.12 | 9.54 / 19.4% | 7.19 | 0.84 | 0.47 | 6.82 | 4.31 |
| 6 | 22.87 | 19.50 | 10.37 | 52.74 | 10.51 / 19.9% | 7.80 | 0.85 | 0.48 | 7.43 | 4.28 |
| 7 | 24.07 | 20.78 | 11.37 | 56.22 | 11.39 / 20.3% | 8.48 | 0.78 | 0.44 | 8.14 | 4.28 |
| 8 | 25.20 | 22.07 | 12.29 | 59.57 | 11.92 / 20.0% | 8.88 | 0.70 | 0.40 | 8.58 | 4.12 |
| 9 | 26.26 | 23.29 | 13.04 | 62.59 | 12.66 / 20.2% | 9.45 | 0.61 | 0.35 | 9.19 | 4.03 |
| 10 | 27.25 | 24.32 | 13.57 | 65.14 | 13.23 / 20.3% | 9.89 | 0.51 | 0.29 | 9.67 | 3.87 |

### D. Wallet Default Loss

| P | Checkout | PSP | Consumer | Sales | EBIT / margin | NI | Net investment | Borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 17.02 | 13.03 | 5.64 | 35.69 | 6.20 / 17.4% | 4.66 | −0.38 | −0.22 | 4.83 | 4.41 |
| 2 | 15.24 | 13.37 | 5.75 | 34.36 | 5.19 / 15.1% | 3.86 | 0.25 | 0.14 | 3.75 | 3.12 |
| 3 | 13.13 | 14.02 | 5.94 | 33.09 | 4.73 / 14.3% | 3.48 | 0.17 | 0.09 | 3.41 | 2.59 |
| 4 | 12.19 | 15.27 | 6.30 | 33.76 | 5.43 / 16.1% | 3.91 | 0.15 | 0.08 | 3.85 | 2.67 |
| 5 | 11.05 | 16.33 | 6.63 | 34.02 | 5.71 / 16.8% | 4.13 | 0.21 | 0.12 | 4.04 | 2.56 |
| 6 | 10.11 | 17.12 | 6.88 | 34.10 | 5.65 / 16.6% | 3.91 | 0.27 | 0.15 | 3.79 | 2.19 |
| 7 | 9.64 | 17.87 | 7.11 | 34.62 | 5.72 / 16.5% | 3.96 | 0.27 | 0.15 | 3.84 | 2.02 |
| 8 | 9.42 | 18.57 | 7.33 | 35.33 | 5.60 / 15.8% | 3.86 | 0.27 | 0.15 | 3.74 | 1.80 |
| 9 | 9.40 | 19.20 | 7.53 | 36.13 | 5.70 / 15.8% | 3.93 | 0.28 | 0.16 | 3.81 | 1.67 |
| 10 | 9.47 | 19.76 | 7.70 | 36.93 | 5.84 / 15.8% | 4.03 | 0.29 | 0.17 | 3.91 | 1.56 |

### E. Bank Network Substitution

| P | Checkout | PSP | Consumer | Sales | EBIT / margin | NI | Net investment | Borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 17.23 | 13.12 | 5.62 | 35.98 | 6.18 / 17.2% | 4.65 | −0.39 | −0.22 | 4.82 | 4.39 |
| 2 | 16.98 | 13.72 | 5.67 | 36.37 | 5.60 / 15.4% | 4.19 | 0.36 | 0.20 | 4.03 | 3.35 |
| 3 | 17.57 | 14.72 | 5.75 | 38.04 | 5.79 / 15.2% | 4.34 | 0.31 | 0.17 | 4.21 | 3.19 |
| 4 | 19.38 | 16.46 | 5.80 | 41.65 | 7.28 / 17.5% | 5.42 | 0.21 | 0.12 | 5.32 | 3.69 |
| 5 | 20.88 | 18.05 | 5.66 | 44.59 | 8.32 / 18.7% | 6.24 | 0.28 | 0.16 | 6.12 | 3.87 |
| 6 | 21.91 | 19.34 | 5.47 | 46.73 | 8.76 / 18.7% | 6.44 | 0.36 | 0.20 | 6.28 | 3.62 |
| 7 | 22.94 | 20.58 | 5.37 | 48.89 | 9.23 / 18.9% | 6.81 | 0.36 | 0.20 | 6.65 | 3.50 |
| 8 | 23.91 | 21.83 | 5.35 | 51.09 | 9.42 / 18.4% | 6.95 | 0.38 | 0.22 | 6.78 | 3.26 |
| 9 | 24.84 | 22.99 | 5.39 | 53.22 | 9.93 / 18.7% | 7.34 | 0.39 | 0.22 | 7.17 | 3.14 |
| 10 | 25.72 | 23.97 | 5.48 | 55.17 | 10.40 / 18.9% | 7.71 | 0.41 | 0.23 | 7.53 | 3.01 |

### F. Mandated Wallet Repricing

| P | Checkout | PSP | Consumer | Sales | EBIT / margin | NI | Net investment | Borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 17.18 | 13.00 | 5.65 | 35.83 | 6.15 / 17.2% | 4.62 | −0.39 | −0.22 | 4.79 | 4.37 |
| 2 | 16.57 | 13.43 | 5.81 | 35.81 | 5.24 / 14.6% | 3.90 | 0.32 | 0.18 | 3.76 | 3.13 |
| 3 | 15.88 | 14.22 | 6.07 | 36.18 | 4.52 / 12.5% | 3.32 | 0.27 | 0.15 | 3.20 | 2.43 |
| 4 | 16.33 | 15.68 | 6.54 | 38.55 | 4.72 / 12.2% | 3.36 | 0.23 | 0.13 | 3.26 | 2.26 |
| 5 | 16.95 | 16.94 | 7.00 | 40.90 | 5.56 / 13.6% | 4.02 | 0.27 | 0.15 | 3.90 | 2.47 |
| 6 | 17.41 | 17.94 | 7.36 | 42.71 | 5.69 / 13.3% | 3.96 | 0.31 | 0.17 | 3.82 | 2.21 |
| 7 | 17.95 | 18.90 | 7.70 | 44.56 | 5.93 / 13.3% | 4.14 | 0.35 | 0.20 | 3.98 | 2.10 |
| 8 | 18.53 | 19.83 | 8.02 | 46.38 | 5.92 / 12.8% | 4.12 | 0.38 | 0.21 | 3.96 | 1.90 |
| 9 | 19.17 | 20.68 | 8.28 | 48.13 | 6.17 / 12.8% | 4.31 | 0.40 | 0.22 | 4.14 | 1.81 |
| 10 | 19.78 | 21.48 | 8.50 | 49.76 | 6.43 / 12.9% | 4.51 | 0.42 | 0.24 | 4.32 | 1.73 |

### H. Commerce Media Scale

| P | Checkout | PSP | Consumer | Ads | Sales | EBIT / margin | NI | Net investment | Borrowing | Owner CF | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 17.23 | 13.12 | 5.67 | 0.02 | 36.05 | 6.04 / 16.8% | 4.54 | −0.29 | −0.16 | 4.66 | 4.26 |
| 2 | 16.98 | 13.73 | 5.88 | 0.08 | 36.67 | 5.40 / 14.7% | 4.03 | 0.38 | 0.22 | 3.86 | 3.21 |
| 3 | 17.57 | 14.76 | 6.25 | 0.21 | 38.78 | 5.71 / 14.7% | 4.27 | 0.47 | 0.26 | 4.07 | 3.09 |
| 4 | 19.38 | 16.52 | 6.84 | 0.49 | 43.24 | 7.50 / 17.3% | 5.60 | 0.45 | 0.26 | 5.40 | 3.74 |
| 5 | 20.88 | 18.14 | 7.41 | 1.00 | 47.43 | 8.99 / 18.9% | 6.78 | 0.49 | 0.28 | 6.56 | 4.15 |
| 6 | 21.91 | 19.46 | 7.88 | 1.46 | 50.72 | 9.86 / 19.4% | 7.32 | 0.52 | 0.29 | 7.09 | 4.09 |
| 7 | 22.94 | 20.73 | 8.32 | 1.88 | 53.87 | 10.72 / 19.9% | 7.99 | 0.51 | 0.29 | 7.77 | 4.09 |
| 8 | 23.91 | 22.01 | 8.72 | 2.30 | 56.95 | 11.29 / 19.8% | 8.43 | 0.51 | 0.29 | 8.21 | 3.94 |
| 9 | 24.84 | 23.22 | 9.05 | 2.66 | 59.77 | 12.03 / 20.1% | 9.01 | 0.50 | 0.28 | 8.79 | 3.85 |
| 10 | 25.72 | 24.23 | 9.33 | 3.00 | 62.28 | 12.74 / 20.4% | 9.56 | 0.47 | 0.27 | 9.35 | 3.74 |

### Terminal schedules

| ID | R | NOPAT reinvested | P11 NOPAT | P11 NI | P11 investment | P11 borrowing | P11 owner CF | P1–10 PV | Terminal PV | Value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| B | 9.60% | 28.65% | 14.07 | 13.59 | 4.03 | 2.27 | 11.84 | 47.53 | 69.10 | $148.92 |
| C | 11.00% | 25.00% | 10.74 | 10.17 | 2.69 | 1.51 | 9.00 | 39.39 | 52.55 | $119.50 |
| D | 9.60% | 28.65% | 4.68 | 4.15 | 1.34 | 0.76 | 3.57 | 24.58 | 20.84 | $64.10 |
| E | 9.60% | 28.65% | 8.42 | 7.93 | 2.41 | 1.36 | 6.88 | 35.03 | 40.13 | $99.53 |
| F | 9.60% | 28.65% | 5.16 | 4.64 | 1.48 | 0.83 | 4.00 | 24.41 | 23.32 | $66.85 |
| H | 9.60% | 28.65% | 10.34 | 9.83 | 2.96 | 1.67 | 8.53 | 38.17 | 49.82 | $114.80 |

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome or finding |
|---|---|---|---|
| Large merchants route among acquirers and bid away most of the core processing spread | Processing growth carries lasting contribution | [PayPal Braintree, Orchestration Overview](https://developer.paypal.com/braintree/docs/guides/orchestration/overview) | F4. Conditions the going concerns. A sustained collapse in realized spreads remains unproved. |
| Device and storefront defaults take the checkout button, then take repeat mandates and route payments elsewhere | PayPal retains placement and repeat authorizations | [Apple Pay, Third-Party Browser support](https://applepaypartners.apple.com/merchants/features/apple-pay-in-third-party-browsers), [Google UCP rollout, merchant integrations](https://blog.google/products-and-platforms/products/shopping/ucp-checkout-expansion/) | D |
| Loan buyers leave, PayPal shrinks credit, and checkout and debit attach deteriorate | Loan sales keep credit a modest use of capital | FCA rules, actual sale proceeds and buyer renewals in F5 | F5. G covers the separate loss of settlement funding. |
| A safeguarding loss traps assets and payment sponsors withdraw | Corporate liquidity can bridge disruption | [PayPal FY2025 Form 10-K, Item 1A, customer-funds risk](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm) | G |
| Promotions and support absorb gross savings | Shared expenses grow slower than sales through recovery | [PayPal Q3 presentation, slide 6, gross cost program](https://s205.q4cdn.com/875401827/files/content_files/PYPL-3Q-26-Earnings-Presentation.pdf) | Conditions all going concerns through savings reinvestment. |
| Agents buy PayPal identity, fraud and payment services independent of the button | Agent adoption mainly affects checkout and PSP share | [Google UCP rollout](https://blog.google/products-and-platforms/products/shopping/ucp-checkout-expansion/), [PayPal Agent Ready, Overview](https://developer.paypal.com/agent-ready/overview) | A/B capture payment adoption. A distinct, material identity fee remains unproved. |
| Advertisers commit recurring budgets to verified off-store commerce | Transaction data earns mainly through payment economics | PayPal advertiser cases and Criteo spend in F3 | H |
| Venmo becomes a primary spending account | Established P2P groups rarely generate paid spend | [PayPal Q3 earnings transcript, pp. 4–6](https://s205.q4cdn.com/875401827/files/content_files/PYPL-3Q-26-Earnings-Transcript.pdf), [Block Q3 letter, pp. 6–7](https://www.sec.gov/Archives/edgar/data/1512673/000162828026069513/q32026shareholderletter.htm) | C |
| Bank routing cuts expense while PayPal retains merchant pricing | Competing wallets can obtain and pass through similar savings | [Visa Tink Pay by Bank, merchant offering](https://www.visa.com/en-us/products/pay-by-bank) | Conditions funding costs. A PayPal-specific cost barrier remains unproved. |
| A strategic buyer realizes distribution synergies earlier | PayPal stays independent | [PayPal EDGAR filings](https://www.sec.gov/edgar/browse/?CIK=1633917&owner=exclude) contain no verified agreement at the cutoff | F11 |

## Findings

Effects are sequential changes in the weighted value displayed to cents. F8 and F12 apply factual clarifications with zero valuation effect.

| ID | Type | Finding and source | Disposition | Signed effect/share |
|---|---|---|---|---:|
| F1 | Calculation error | Float earnings base included balances deployed in loans. PayPal FY2025 Note 1 and Q3 Item 2 separate the income sources. | Confirmed | −$0.02 |
| F2 | Assumption | Billing mandates do not establish a terminal return premium on B’s incremental investment. PayPal conversion FAQ and Q3 slide 5. | Confirmed | −$0.48 |
| F3 | Assumption | Paid cross-merchant advertising can become a separate business. PayPal June campaigns, Criteo Item 1 and Klarna advertising disclosure. | Confirmed | +$0.26 |
| F4 | Assumption | Multi-processor routing increases competition. Braintree docs and PayPal Q3 Item 2 leave realized fee compression uncertain. | Partly confirmed | — |
| F5 | Assumption | Credit rules increase friction. FCA PS26/1, PayPal loan-sale proceeds and buyer agreements leave long-run access credible. | Partly confirmed | — |
| F6 | Calculation error | Alleged DCF, timing or size mismatch failed the independent rerun. | Rejected | — |
| F7 | Assumption | Evidence was insufficient to remove C’s conditional commercial benefit from retained Venmo groups. PayPal interoperability rollout and Block Q3 cohort economics. | Rejected | — |
| F8 | Assumption | Treasury’s rendered December 18 table confirms the figure previously obtained from a reproduction. Opening shares and deployable cash remain estimates. | Confirmed | +$0.00 |
| F9 | Outside discrepancy | GuruFocus provides a reproducible formula. Extrapolating historical FCF per share has weak support in PayPal’s current operations. | Rejected | — |
| F10 | Outside discrepancy | MCH discloses a credible fee-pressure mechanism and a low valuation strongly driven by its exit multiple. PayPal filings support pressure already represented. | Partly confirmed | — |
| F11 | Outside discrepancy | JB Global Fund substantiates the capital-return thesis with Q2 data. The acquisition claim and standalone valuation inputs remain unverified. | Partly confirmed | — |
| F12 | Assumption | Bundeskartellamt’s November 11 release extract establishes a preliminary notice. The U.K. and U.S. records leave the scale of an eventual remedy uncertain. | Confirmed | +$0.00 |

## Workings

The comparison below reruns the original driver inputs before applying the findings.

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A | $109.57 | $109.57 |
| B | $151.38 | $151.38 |
| C | $119.69 | $119.69 |
| D | $64.05 | $64.05 |
| E | $99.47 | $99.47 |
| F | $66.78 | $66.78 |
| G | $0.00 | $0.00 |

## Consensus

The December 18 snapshot gives FY2026–28 consensus sales of $34.526bn, $35.896bn and $37.503bn and net income of $4.438bn, $4.601bn and $4.607bn. I rebased each series by adding 12/92 of the preceding Q4 estimate and removing the same fraction of the ending Q4. The FY2028 Q4 estimate uses the annual estimate less the first three quarters. EPS divides rebased net income by this run’s diluted shares. The weighted operating series allocates the 99% going-concern weight across the operating cases. P2’s $1.03bn revenue gap and roughly $0.45bn net income gap reflect the modeled consumer downturn, transaction and credit losses, and the mix of wallet-loss cases. Consensus uses reported-basis net income and the model uses normalized common net income, which also limits the comparison. [MarketScreener, Projected Income Statement, annual and quarterly net sales and net income](https://www.marketscreener.com/quote/stock/PAYPAL-HOLDINGS-INC-23377703/finances/).

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | Rebased consensus | 35.84 | 4.60 | $5.48 |
| P1 | Weighted operating model | 36.00 | 4.64 | $5.52 |
| P1 | Most likely, A | 36.03 | 4.65 | $5.54 |
| P2 | Rebased consensus | 37.46 | 4.59 | $5.47 |
| P2 | Weighted operating model | 36.43 | 4.14 | $4.92 |
| P2 | Most likely, A | 36.60 | 4.19 | $4.99 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |
|---|---:|---:|---:|---:|
| A | $126.16 | $96.92 | $98.22 | $109.57 |
| B | $173.55 | $130.21 | $132.59 | $148.92 |
| C | $139.72 | $104.47 | $107.80 | $119.50 |
| D | $71.81 | $58.16 | $58.63 | $69.62 |
| E | $114.07 | $88.43 | $89.68 | $99.66 |
| F | $75.36 | $60.33 | $60.71 | $85.04 |
| H | $132.67 | $101.20 | $102.55 | $114.80 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | B | 0.20 → 0.20 | $151.38 → $151.36 |
| F1 | C | 0.15 → 0.15 | $119.69 → $119.50 |
| F1 | D | 0.15 → 0.15 | $64.05 → $64.10 |
| F1 | E | 0.05 → 0.05 | $99.47 → $99.53 |
| F1 | F | 0.09 → 0.09 | $66.78 → $66.85 |
| F2 | B | 0.20 → 0.20 | $151.36 → $148.92 |
| F3 | A | 0.35 → 0.30 | $109.57 → $109.57 |
| F3 | H | 0.00 → 0.05 | — → $114.80 |

## Final outcomes

The probabilities total **1.00**. Multiplying the displayed per-share values by those probabilities gives $106.9280, which rounds to **$106.93 per share**.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Processing Led Growth | 0.30 | $109.57 |
| B | Checkout Share Recovery | 0.20 | $148.92 |
| C | Venmo Commerce Flywheel | 0.15 | $119.50 |
| D | Wallet Default Loss | 0.15 | $64.10 |
| E | Bank Network Substitution | 0.05 | $99.53 |
| F | Mandated Wallet Repricing | 0.09 | $66.85 |
| G | Settlement Funding Failure | 0.01 | $0.00 |
| H | Commerce Media Scale | 0.05 | $114.80 |

```json
[
  {"name": "Processing Led Growth", "probability": 0.30, "fair_value": 109.57},
  {"name": "Checkout Share Recovery", "probability": 0.20, "fair_value": 148.92},
  {"name": "Venmo Commerce Flywheel", "probability": 0.15, "fair_value": 119.50},
  {"name": "Wallet Default Loss", "probability": 0.15, "fair_value": 64.10},
  {"name": "Bank Network Substitution", "probability": 0.05, "fair_value": 99.53},
  {"name": "Mandated Wallet Repricing", "probability": 0.09, "fair_value": 66.85},
  {"name": "Settlement Funding Failure", "probability": 0.01, "fair_value": 0.00},
  {"name": "Commerce Media Scale", "probability": 0.05, "fair_value": 114.80}
]
```