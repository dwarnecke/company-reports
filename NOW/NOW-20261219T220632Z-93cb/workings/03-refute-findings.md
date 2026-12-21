| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | Rebuild of the adjusted Q4 bridge missed the direct GAAP and SBC guidance in ServiceNow Q3 Exhibit 99.1, p. 18. | Confirmed, applied | -0.0036 |
| F2 | Calculation error | The date roll in 02-model-dcf.ps1 applied FY27 operating costs to the remaining days of December 2026, whose cost base is anchored by ServiceNow Q3 Exhibit 99.1. | Confirmed, applied | +0.0113 |
| F3 | Calculation error | The stressed creditor recovery used debt carrying value where ServiceNow Q3 10-Q Note 11 shows $7.600bn principal. | Confirmed, applied | 0.00 |
| F4 | Calculation error | 02-model-dcf.ps1 disabled scheduled repayments when withholding new debt proceeds. | Confirmed, applied | 0.00 |
| F5 | Calculation error | PowerShell selected an integer overload for the late expansion ramp in 02-model-dcf.ps1. | Confirmed, applied | 0.00 |
| F6 | Assumption | ServiceNow's Sweep case and Atlassian's Axpo case show lower migration cost can overturn the core switching barrier across customers today. | Rejected | 0.00 |
| F7 | Assumption | A separately compounded terminal debt ledger would lower the result under continued issuance but replaces the specified single Gordon cash flow. | Rejected as a model substitution | 0.00 |
| F8 | Outside discrepancy | Morningstar, named equity research, uses longer mid-single-digit persistence and a different October fair value with undisclosed aligned inputs. | Rejected | 0.00 |
| F9 | Outside discrepancy | Guosen, sell-side report, projects faster 2027–28 growth and higher net income with June assumptions and 22% forecast tax. | Rejected | 0.00 |
| F10 | Outside discrepancy | Argus, named analyst report, projects higher earnings on adjusted EPS and uses a 12-month target blending several methods. | Rejected | 0.00 |
| F11 | Outside discrepancy | MarketScreener and Simply Wall St, aggregators, show higher near-term earnings on incomplete cost data. | Rejected as a model change | 0.00 |
| F12 | Outside discrepancy | MarketScreener, aggregator, lists $20m FY26 interest paid despite $50m already reported in the first nine months. | Rejected | 0.00 |
| F13 | Outside discrepancy | FactorsToday, independent online research, values five years and a terminal stream of unlevered cash at a different discount rate and equity bridge. | Rejected | 0.00 |
| F14 | Outside discrepancy | Verra Research, public summary, gives a 12.8% trailing operating margin where the filed GAAP bridge yields 9.7%. | Rejected | 0.00 |
| F15 | Outside discrepancy | Public secondary coverage of Wells Fargo's December 18 report shows a changed target but no auditable cash-flow or valuation bridge. | Rejected | 0.00 |

## Outside and consensus alignment

MarketScreener NYSE financial calendar annual December 2026–28 revenue $16.225bn / $19.248bn / $22.747bn and NI $1.488bn / $2.197bn / $3.274bn, quarterly December 2026 and 2027 revenue $4.371bn / $5.134bn and NI $0.427bn / $0.636bn. P2 uses inferred Q4 2028 $6.288bn revenue and $1.031bn NI. Consensus EPS divided by 1.045986bn diluted share proxy. Separately sourced adjusted EPS is not used to infer total income. The reported 2027 and 2028 GAAP-like EPS series implies a different, unreconciled denominator or panel.

Weighted and A outputs include F1 and F2. Provisional and corrected schedules reproduce the model to numerical tolerance using only the original cases' driver anchors. Differences in terminal capitalization appear as a diagnostic rather than a replacement for required terminal methodology.

Morningstar 2026-10-29 uses mid-single-digit growth into the late 2030s/2040s. Guosen 2026-06-02 gives financial forecast lines with positive net financial income estimates and 22% tax for 2026–28. Argus 2026-10-07 uses non-GAAP 2027 EPS and a blended 12-month target. Wells Fargo December 18 public coverage does not disclose valuation mechanics. The MarketScreener annual adjusted EBIT line is unusable for an exact GAAP consensus bridge. Neither MarketScreener nor Simply Wall St discloses projected additions/exclusions underlying the exact near-term income basis.
