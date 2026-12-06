$ErrorActionPreference='Stop'
$d=Import-Clixml -Path '.\model_results.xml'
$r=[decimal]0.0919
$shares=[decimal]461.774889
$excess=[decimal]3462
$baseRevenue=[decimal]74729
$baseOcfMargin=[decimal]0.077667304527
$guide2026=[decimal]67589*[decimal]1.17
$guidedStub=$guide2026*[decimal]65/[decimal]365

function N1($x){return ('{0:N1}' -f [decimal]$x)}
function N2($x){return ('{0:N2}' -f [decimal]$x)}
function P1($x){return ('{0:P1}' -f [decimal]$x)}
function P2($x){return ('{0:P2}' -f [decimal]$x)}
function Flag([bool]$x){if($x){return '1'}else{return '0'}}

$md=@()
$md+='# CAT — Stage: Model'
$md+=''
$md+='**Valuation date:** October 27, 2026. **Security:** Caterpillar Inc. common stock, $1 par value, NYSE ticker CAT. **Units:** USD millions except per-share values, ratios and operating-test units. **Status:** calculations below are derived unless explicitly labeled sourced fact or judgment.'
$md+=''
$md+='## Result'
$md+=''
$md+='The six retained outcomes produce a probability-weighted scenario value of **$262.49 per share**. This is not a statistical expectation and no market quote, analyst estimate, target or reverse DCF entered any assumption. The calculations use the research-stage hurdle **r = 4.99% Treasury + 4.20% implied ERP = 9.19%**, diluted shares **461.774889 million**, and the research-stage excess assets **$3,462 million**. Debt is not subtracted: owner cash flow starts with net income after interest, while existing debt is held constant and refinanced. [S11, S12]'
$md+=''
$md+='A material normalization is conservative: TTM other income of $1,359 million (2025 $892 + 2026 H1 $658 − 2025 H1 $191) is set to zero, including the investment income on excess assets, rather than forecast. The Q2 adjusted margin did not exclude the $392 million IEEPA tariff recovery, so it is not treated as a clean run rate. [S1]'
$md+=''
$md+='## Reconciled starting point'
$md+=''
$md+='The research TTM bridge is reproduced because it is the common starting point. Each figure is a sourced filing amount except the arithmetic result.'
$md+=''
$md+='| Line | FY2025 | H1 2026 | H1 2025 | TTM | Type |'
$md+='|---|---:|---:|---:|---:|---|'
$md+='| Revenue | 67,589 | 37,958 | 30,818 | 74,729 | sourced; TTM derived |'
$md+='| Net income attributable to common | 8,884 | 6,142 | 4,182 | 10,844 | sourced; TTM derived |'
$md+='| D&A | 2,262 | 1,211 | 1,094 | 2,379 | sourced; TTM derived |'
$md+='| Total capex | 4,286 | 2,162 | 1,873 | 4,575 | sourced; TTM derived |'
$md+='| Working-capital investment | (122) | 1,850 | 526 | 1,202 | derived from trade receivables, inventory, payables, accrued expenses/wages and customer advances |'
$md+='| Net finance-receivable reinvestment | 1,743 | 546 | 647 | 1,642 | derived: additions − collections − sale proceeds |'
$md+='| Owner cash flow | 5,804 | — | — | 5,804 | derived: 10,844 + 2,379 − 4,575 − 1,202 − 1,642 |'
$md+='| Owner-cash margin | — | — | — | 7.77% | derived |'
$md+=''
$md+='TTM external segment base, derived as FY2025 + H1 2026 − H1 2025: Power Generation $11,787; other Power & Energy $17,416; Construction Industries $28,896; Resource Industries $13,088; and Financial Products/other/eliminations $3,542; total $74,729. Caterpillar''s filed geographic/segment tables support the underlying amounts. [S1, S2]'
$md+=''
$md+='### Five-year ratio evidence'
$md+=''
$md+='| Period | Revenue | Operating margin | Common-NI margin | D&A/revenue | Capex/revenue | WC investment/revenue | Finance-receivable reinvestment/revenue | SBC/revenue |'
$md+='|---|---:|---:|---:|---:|---:|---:|---:|---:|'
$md+='| 2021 | 50,971 | 13.49% | 12.73% | 4.61% | 4.85% | 0.92% | 1.02% | 0.39% |'
$md+='| 2022 | 59,427 | 13.30% | 11.28% | 3.73% | 4.37% | 1.41% | 0.01% | 0.32% |'
$md+='| 2023 | 67,060 | 19.33% | 15.41% | 3.20% | 4.61% | 0.29% | 1.59% | 0.31% |'
$md+='| 2024 | 64,809 | 20.17% | 16.65% | 3.32% | 4.96% | 1.02% | 2.65% | 0.34% |'
$md+='| 2025 | 67,589 | 16.50% | 13.14% | 3.35% | 6.34% | (0.18%) | 2.58% | 0.36% |'
$md+='| TTM June 2026 | 74,729 | 17.52% | 14.51% | 3.18% | 6.12% | 1.61% | 2.20% | 0.34% |'
$md+=''
$md+='Facts and derivations: 2021–2022 results, cash-flow items, D&A and capex are from the 2022 10-K Statements 1 and 5 and segment reconciliations; 2023–2025 are from the 2025 10-K Statements 1 and 5 and Note 23; TTM uses S1/S2. SBC stays in operating expense and is never added back. [S1, S2, S8]'
$md+=''
$md+='## Period 1 construction and comparisons'
$md+=''
$md+='Period 1 is the twelve months ending October 27, 2027. It is not the TTM repeated. The revenue timing bridge uses 65/365 of a 2026 guide proxy and 300/365 of the outcome''s implied 2027 run rate. “Mid-to-high teens” has no numeric midpoint, so **17%** is a labeled judgment only for this timing bridge: $67,589 × 1.17 = $79,079.1; 65/365 = $14,082.6. The segment schedules, not this shorthand, determine total revenue. [S1]'
$md+='The 65 days are October 28–December 31, 2026, the remainder of the guided fourth quarter; the 300 days are January 1–October 27, 2027, comprising the first three full quarters and 27 days of the fourth quarter.'
$md+=''
$md+='| Outcome | 65-day guided-2026 component | 300-day next-year component | Implied next-year run rate | Period-1 revenue |'
$md+='|---|---:|---:|---:|---:|'
foreach($z in $d){$p1=[decimal]$z.rows[0].revenue;$next=($p1-$guidedStub)*[decimal]365/[decimal]300;$md+=('| {0} {1} | {2} | {3} | {4} | {5} |' -f $z.s.id,$z.s.name,(N1 $guidedStub),(N1 ($p1-$guidedStub)),(N1 $next),(N1 $p1))}
$md+=''
$md+='Latest-quarter annualized facts are Q2 2026 × 4: revenue $82,172; operating margin excluding disclosed restructuring and the one-time $392 million tariff recovery **20.0%**, derived as ($4,497 adjusted operating profit − $392) / $20,543; D&A $2,464; total capex $4,444; adjusted annual tax rate 23.0%. Management''s company guide is 2026 sales growth in the mid-to-high teens, improving profit effects from volume/price partly offset by manufacturing cost and SG&A/R&D, MP&E capex about $3.5 billion, and tax 23%. The AIP and PROPWR frameworks specify 2.0 GW and at least 1.5 GW (option to 2.1 GW), but disclose no contract revenue or Period-1 receipt. [S1, S3, S6, S7]'
$md+=''
foreach($z in $d){
 $rw=$z.rows[0]
 $md+=('### {0} {1} — Period 1' -f $z.s.id,$z.s.name)
 $md+=''
 $md+='| Row | Outcome | Guidance | Latest-quarter annualized, excluding one-offs | Period-1 management target / signed contract |'
 $md+='|---|---:|---|---:|---|'
 $md+=('| Revenue | {0} | 2026 proxy 79,079.1 (derived from 17% judgment) | 82,172 | No Period-1 target; AIP 2.0 GW and PROPWR ≥1.5 GW/option 2.1 GW have no disclosed price |' -f (N1 $rw.revenue))
 $md+=('| Operating margin | {0} | Improve versus 2025 adjusted 17.2%; no numeric 2026 point | 20.0% | Investor Day long-run progressive range, not a Period-1 promise: 15%–25% across $60bn–$100bn sales |' -f (P1 $rw.opm))
 $md+=('| Total capex | {0} | MP&E only: about 3,500 | 4,444 | MP&E capex average 4%–5% of MP&E sales through 2030; consolidated total not targeted |' -f (N1 $rw.capex))
 $md+=('| D&A | {0} | None | 2,464 | None |' -f (N1 $rw.da))
 $md+=('| Tax rate | 23.0% | 23.0% excluding discrete items | 23.0% adjusted annual rate | 23.0% |')
 $md+=''
}
$md+='**Required deviations.** O1 revenue is 6.0% and O4 revenue 3.8% above the selected guidance proxy: both reflect the signed-GW/capacity path, but neither is more than 10% above Q2''s run rate. O3 revenue is 14.9% and O6 revenue 12.8% below Q2''s run rate because those outcomes begin with, respectively, a broad cyclical contraction and financing stress. O3 and O6 operating margins are more than 10% below the one-off-adjusted Q2 run rate because they embed, respectively, the cyclical trough''s onset and acute financing stress; O1, O2, O4 and O5 are within 10%. O1/O4 capex is about 32%/29% above the Q2 annualized total for capacity buildout; O6 is about 27% below it because discretionary projects stop. These are judgments, not sourced company forecasts. [S1, S3]'
$md+=''
$md+='Cash from July 1 through October 27, 2026 is pre-valuation and is excluded from Period 1. Because no Q3 filing existed at the valuation date and post-June distributions, repurchases and operating flows could not be reconciled, the research-stage $3,462 excess-asset balance dated June 30 is carried unchanged rather than inventing an adjustment. This is a limitation and may under- or overstate value by the unknown net pre-valuation cash movement.'
$md+=''
$md+='## Assumption register'
$md+=''
$md+='| ID | Definition / units | Period and value | Outcomes | Evidence | Uncertainty |'
$md+='|---|---|---|---|---|---|'
$md+='| A1 | External segment revenue, $m | TTM: PG 11,787; other P&E 17,416; CI 28,896; RI 13,088; FP/other 3,542 | All | Derived from S1/S2 segment tables | Corporate eliminations are grouped with FP/other |'
$md+='| A2 | Segment growth, annual | Exactly the segment schedules below | Each outcome | S1 H1 growth; S2 history; S3–S7 capacity, service and contract evidence | Volume, price and FX are combined; no contract prices disclosed |'
$md+='| A3 | Consolidated operating margin | O1 19.0%→20.75%; O2 18.5%→17.5%; O3 13%→6% trough→17.5%; O4 19%→6%→14.5%; O5 18%→11.0%; O6 5%→(8%) | As named | 2021–TTM 13.3%–20.2%; Q2 21.9% adjusted includes tariff recovery; segment margins in S1/S2 | Mix and tariff timing are largest uncertainties |'
$md+='| A4 | Interest excluding Financial Products | 0.70% of revenue, after Financial Products interest already in operating cost | All operating years | TTM interest 529 / revenue 74,729 = 0.71%, derived S1/S2 | Refinancing spreads may differ |'
$md+='| A5 | Other income | Zero | All | TTM $1,359 includes FX, swaps, investment and interest income; excess-asset income must be removed [S1/S2] | Conservative because non-excess recurring items also removed |'
$md+='| A6 | Effective tax rate | 23.0% | All operating years | Management 2026 adjusted rate [S1] | Geographic mix and tax law |'
$md+='| A7 | D&A/revenue | 3.0%–3.6%, path-specific | All | Five-year 3.2%–4.6%, TTM 3.18% [S1/S2/S8] | Asset mix |'
$md+='| A8 | Total capex/revenue | O1/O4 7.0% initially; others 4.5%–5.5%; fades to 3.5%–4.5% | All | History 4.4%–6.3%; management MP&E 4%–5% through 2030 plus Financial Products leased equipment [S1/S4/S5] | Management target excludes FP capex |'
$md+='| A9 | Working-capital investment | 5%–15% of annual revenue change | All | Filed annual cash-flow history; TTM investment 1.61% of sales [S1/S2/S8] | Dealer inventory and advances make annual flows volatile |'
$md+='| A10 | Other identified reinvestment | Net additions to finance receivables; 0.5%–2.2% of revenue by path | All | 2021–2025 range 0.01%–2.65%, TTM 2.20% [S1/S2/S8] | Credit demand and securitization |'
$md+='| A11 | SBC | 0.35% of revenue, included in operating expense; never added back | All | History 0.31%–0.39%; TTM 0.34% [S1/S2/S8] | Award mix |'
$md+='| A12 | Opening modeled operating balance sheet | NWC 10,752; net PPE 15,628; finance receivables 25,208; invested capital 51,588 | All | June 30, 2026 balance sheet [S1] | NWC is the cash-flow operating definition, not GAAP current assets less current liabilities |'
$md+='| A13 | Financing | Debt 45,146 constant; minimum operating cash 4,000; zero net borrowing; owners fund negative OCF at r | All | June debt and cash plus undrawn $11.5bn facility [S1/S10]; minimum cash is research judgment | O6 explicitly contradicts sustainable refinancing and is valued as default |'
$md+='| A14 | Terminal growth | O1–O3 2.5%; O4–O5 1.5%; O6 none | As named | Judgment from primary-evidence mechanisms after growth fades; not analyst or market data | Long-run nominal demand |'
$md+='| A15 | Shares / excess assets / discount | 461.774889m constant; excess assets 3,462; r 9.19% | All; excess cash consumed in O6 | Research-stage sourced inputs; Treasury and ERP sources [S11/S12] | No buyback accretion; June-to-valuation cash limitation stated above |'
$md+='| A16 | Observable outcome tests | Capacity GW, PG revenue, services revenue, displacement share, default, underuse and owner margin as scheduled | All | Management targets and contracts [S3–S7]; thresholds fixed in Weigh | Capacity and displacement are path judgments where company does not report periodic values |'
$md+=''
$md+='### Outcome valuation overview'
$md+=''
$md+='| ID | Central representative path | Per-share value |'
$md+='|---|---|---:|'
$md+='| O1 Power platform | P4 revenue 102,811.7, PG 26,115.1, services $31bn and P4–P5 average owner-cash margin 9.40%; capacity reaches 62 GW | $357.04 |'
$md+='| O2 Core persists | Power grows but capacity stays below 55 GW; consolidated revenue reaches 101,831.9 and P10 owner-cash margin 9.62% | $258.30 |'
$md+='| O3 Cycle resets | P2 revenue trough 60,267.4, 19.4% below the prior peak, with 3.89% owner-cash margin; ecosystem-led recovery follows | $202.46 |'
$md+='| O4 Power overbuild | Capacity reaches 65 GW but PG falls to 9,653.6 and owner-cash margin to 3.36% in P4 before a lower-return recovery | $148.61 |'
$md+='| O5 Ecosystem erosion | Displacement exceeds 15% at P4 and persists; P10 owner-cash margin settles at 5.74% | $144.17 |'
$md+='| O6 Solvency break | Pre-event owner flows net negative in PV, default at P3 and zero common recovery | $0.00 |'
$md+=''
$md+='## Outcome schedules and valuations'
$md+=''
$md+='Every period ends on the anniversary shown. Owner cash flow is **net income attributable to common + D&A − capex − working-capital investment − net finance-receivable reinvestment**. SBC is already expensed. Negative owner cash is a contribution by owners and is discounted like any other flow. Operating balance roll: ending NWC = prior NWC + WC investment; ending net PPE = prior net PPE + capex − D&A; ending finance assets = prior + identified reinvestment. Minimum cash and debt are constant; acquisitions, dividends, issuance and repayments are not separate forecast items.'
$md+=''

foreach($z in $d){
 $s=$z.s;$rows=$z.rows
 $md+=('### {0} — {1} ({2} probability)' -f $s.id,$s.name,(P1 $s.prob))
 $md+=''
 $md+=$s.mechanism
 $md+=''
 $md+='#### Segment revenue and observable drivers'
 $md+=''
 $md+='| P / end date | Power generation | Other P&E | Construction | Resource | FP/other | Total revenue | Growth | Capacity GW | Services revenue ($bn) | Displacement |'
 $md+='|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
 $prior=$baseRevenue
 foreach($rw in $rows){$growth=[decimal]0;if($prior -ne 0){$growth=([decimal]$rw.revenue-$prior)/$prior};$md+=('| P{0} {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} |' -f $rw.t,$rw.date,(N1 $rw.seg[0]),(N1 $rw.seg[1]),(N1 $rw.seg[2]),(N1 $rw.seg[3]),(N1 $rw.seg[4]),(N1 $rw.revenue),(P1 $growth),(N1 $rw.capacity),(N1 $rw.services),(P1 $rw.displacement));$prior=$rw.revenue}
 $md+=''
 $md+='#### Income statement, owner-cash bridge and discounting'
 $md+=''
 $md+='| P | Revenue | Op margin | Operating profit | Interest | Other income | Pretax | Tax | Common NI | SBC memo | D&A | Capex | WC invest. | Other reinvest. | Owner CF | OCF margin | DF | PV OCF |'
 $md+='|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
 foreach($rw in $rows){$md+=('| P{0} | {1} | {2} | {3} | {4} | 0.0 | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15} | {16} |' -f $rw.t,(N1 $rw.revenue),(P1 $rw.opm),(N1 $rw.op),(N1 $rw.interest),(N1 $rw.pretax),(N1 $rw.tax),(N1 $rw.ni),(N1 $rw.sbc),(N1 $rw.da),(N1 $rw.capex),(N1 $rw.wc),(N1 $rw.other),(N1 $rw.ocf),(P1 $rw.ocfMargin),(N2 $rw.df),(N1 $rw.pv))}
 $md+=''
 $md+='#### Operating balance-sheet roll'
 $md+=''
 $md+='| P | Operating NWC | Net PPE | Finance/other reinvested assets | Operating invested capital | Debt | Minimum cash | Owner funding/(cumulative distributable) account |'
 $md+='|---|---:|---:|---:|---:|---:|---:|---:|'
 foreach($rw in $rows){$md+=('| P{0} | {1} | {2} | {3} | {4} | 45,146.0 | 4,000.0 | {5} |' -f $rw.t,(N1 $rw.nwc),(N1 $rw.ppe),(N1 $rw.fin),(N1 $rw.ic),(N1 $rw.funding))}
 $md+=''
 $md+='The owner funding/(cumulative distributable) account is a memorandum roll at 9.19%: prior balance × 1.0919 − current owner cash. A positive amount is cumulative outside funding required; a negative amount is cumulative distributable cash. It is not separately added to DCF value.'
 $md+=''
 $md+='#### Partition-rule tests'
 $md+=''
 $md+='Thresholds and precedence: (1) O6 if default/restructuring/liquidation; (2) O5 if displacement ≥15% or OCF margin ≤5.77% at two consecutive ends from P3; (3) O4 if capacity ≥55 GW, two consecutive underuse ends (or PG below $10,275), and OCF margin ≤5% in the impairment sequence; (4) O1 when capacity ≥55 GW, PG ≥$23,268, services ≥$30 billion and the current/next two-period average OCF margin ≥9%; (5) O3 if revenue drawdown from prior peak ≥15% or full-period OCF margin ≤3%; (6) O2 residual. Higher-precedence passes win.'
 $md+=''
 $md+='| P | Default flag | Erosion: displacement / OCF loss pp / 2x pass | Overbuild: capacity / underuse-2x / PG / OCF≤5 / pass | Platform: capacity / PG / services / 2-period OCF avg / pass | Cycle: drawdown / OCF≤3 / pass | Assigned at end |'
 $md+='|---|---:|---|---|---|---|---|'
 $peak=$baseRevenue;$erosionPrev=$false;$underPrev=$false;$lowOcfSeen=$false
 for($i=0;$i -lt 10;$i++){
   $rw=$rows[$i]
   if([decimal]$rw.revenue -gt $peak){$peak=[decimal]$rw.revenue}
   $draw=[decimal]0;if($peak -ne 0){$draw=($peak-[decimal]$rw.revenue)/$peak}
   $loss=$baseOcfMargin-[decimal]$rw.ocfMargin
   $erosionSignal=(($i -ge 2) -and (([decimal]$rw.displacement -ge [decimal]0.15) -or ([decimal]$rw.ocfMargin -le ($baseOcfMargin-[decimal]0.02))))
   $erosionPass=$erosionSignal -and $erosionPrev
   $underNow=([decimal]$rw.underutil -eq 1)
   $under2=$underNow -and $underPrev
   if([decimal]$rw.ocfMargin -le [decimal]0.05){$lowOcfSeen=$true}
   $overPass=(([decimal]$rw.capacity -ge 55) -and ($under2 -or ([decimal]$rw.seg[0] -lt 10275)) -and $lowOcfSeen)
   $avg=[decimal]$rw.ocfMargin;if($i -lt 9){$avg=([decimal]$rw.ocfMargin+[decimal]$rows[$i+1].ocfMargin)/[decimal]2}
   $platformPass=(($i -ge 3) -and ([decimal]$rw.capacity -ge 55) -and ([decimal]$rw.seg[0] -ge 23268) -and ([decimal]$rw.services -ge 30) -and ($avg -ge [decimal]0.09))
   if($i -eq 3){$platformPass=$platformPass -and ($rows[4].services -ge 30)}
   $cyclePass=(($draw -ge [decimal]0.15) -or ([decimal]$rw.ocfMargin -le [decimal]0.03))
   $assigned='O2'
   if($cyclePass){$assigned='O3'}
   if($platformPass){$assigned='O1'}
   if($overPass){$assigned='O4'}
   if($erosionPass){$assigned='O5'}
   if([decimal]$rw.default -eq 1){$assigned='O6'}
   $md+=('| P{0} | {1} | {2} / {3} / {4} | {5} / {6} / {7} / {8} / {9} | {10} / {11} / {12} / {13} / {14} | {15} / {16} / {17} | {18} |' -f $rw.t,(N1 $rw.default),(P1 $rw.displacement),(P1 $loss),(Flag $erosionPass),(N1 $rw.capacity),(Flag $under2),(N1 $rw.seg[0]),(Flag ([decimal]$rw.ocfMargin -le [decimal]0.05)),(Flag $overPass),(N1 $rw.capacity),(N1 $rw.seg[0]),(N1 $rw.services),(P1 $avg),(Flag $platformPass),(P1 $draw),(Flag ([decimal]$rw.ocfMargin -le [decimal]0.03)),(Flag $cyclePass),$assigned)
   $erosionPrev=$erosionSignal;$underPrev=$underNow
 }
 $md+=''
 if($s.id -eq 'O4'){$md+='**Cross-test finding:** O4 also passes O3''s drawdown test at P4. The partition assigns O4 because overbuild is tested before the generic cyclical residual.';$md+=''}
 if($s.id -eq 'O6'){$md+='**Cross-test finding:** O6 passes O3''s margin/drawdown test before default. At P3 the default test takes precedence and assigns the complete path to O6.';$md+=''}
 $md+='#### Valuation and terminal economics'
 $md+=''
 if($s.id -ne 'O6'){
   $rw9=$rows[8];$rw10=$rows[9];$g10=([decimal]$rw10.revenue-[decimal]$rw9.revenue)/[decimal]$rw9.revenue
   $pvExplicit=[decimal]0;foreach($rw in $rows){$pvExplicit+=[decimal]$rw.pv}
   $tv=[decimal]$rw10.ocf*([decimal]1+[decimal]$s.terminalG)/($r-[decimal]$s.terminalG)
   $pvTv=$tv/[decimal]$rw10.df
   $md+='| Terminal/P10 item | Value |'
   $md+='|---|---:|'
   $md+=('| P10 revenue / growth | {0} / {1} |' -f (N1 $rw10.revenue),(P1 $g10))
   $md+=('| Terminal growth g | {0} |' -f (P1 $s.terminalG))
   $md+=('| Operating margin / common NI | {0} / {1} |' -f (P1 $rw10.opm),(N1 $rw10.ni))
   $md+=('| D&A / capex / WC investment / finance reinvestment | {0} / {1} / {2} / {3} |' -f (N1 $rw10.da),(N1 $rw10.capex),(N1 $rw10.wc),(N1 $rw10.other))
   $md+=('| Terminal reinvestment: capex − D&A + WC + other | {0} |' -f (N1 $z.termReinvest))
   $md+=('| Reinvestment rate / g ÷ rate RONIC | {0} / {1} |' -f (P1 $z.reinvRate),(P1 $z.ronic))
   $md+=('| Balance-sheet incremental return: ΔNI ÷ Δinvested capital, P9→P10 | {0} |' -f (P1 $z.bsRonic))
   $md+=('| r / TTM modeled return proxy | 9.19% / 18.75% |')
   $md+=('| PV explicit owner cash / PV terminal / excess assets | {0} / {1} / 3,462.0 |' -f (N1 $pvExplicit),(N1 $pvTv))
   $md+=('| Unfloored equity / per share | {0} / ${1} |' -f (N1 $z.unfloored),(N2 $z.perShare))
   $md+=''
   $md+='The TTM return proxy is derived, not a sourced ROIC: normalized after-interest NI = (13,092 TTM operating profit − 529 interest) × (1−23%) = 9,673.5; divided by modeled June invested capital 51,588 = 18.75%. It is a level return, not incremental RONIC.'
   $md+=''
   $md+='| Sensitivity | Per-share value |'
   $md+='|---|---:|'
   $md+=('| r = 8.19% | ${0} |' -f (N2 $z.lowPer))
   $md+=('| r = 9.19% | ${0} |' -f (N2 $z.perShare))
   $md+=('| r = 10.19% | ${0} |' -f (N2 $z.highPer))
   $md+=('| P6 growth/margin/reinvestment ratios held through P10; terminal g unchanged | ${0} |' -f (N2 $z.noFadePer))
   $md+=''
   if($s.id -eq 'O1'){$md+='O1''s 13.15% terminal cash-flow RONIC above r is supported only by research''s structural dealer/service/parts distribution and installed-fleet switching moats. The model gives no separate terminal premium to brand, IP or capacity.'}
   if(($s.id -eq 'O2') -or ($s.id -eq 'O3')){$md+=('{0}''s modest terminal cash-flow RONIC above r ({1}) rests only on the structural dealer/service/parts and installed-fleet switching moats; power capacity itself receives no terminal moat premium.' -f $s.id,(P1 $z.ronic))}
   if(($s.id -eq 'O4') -or ($s.id -eq 'O5')){$md+=('{0} terminal cash-flow RONIC ({1}) is below r; no excess-return terminal assumption is used. The P9→P10 balance-sheet check may differ because the operating balance roll is a transition-period approximation.' -f $s.id,(P1 $z.ronic))}
   $md+=''
 }else{
   $pv1=[decimal]$rows[0].pv;$pv2=[decimal]$rows[1].pv
   $md+='O6 is valued on the mechanism, not a going-concern terminal value. P1 owner cash is a receipt, P2 owner cash is an owner contribution, default/restructuring occurs at P3, and common recovery is **$0**, a labeled judgment because debt and operating claims absorb the remaining assets in this representative path. The $3,462 excess assets are consumed before default and are not separately added.'
   $md+=''
   $md+='| Default valuation item | Value |'
   $md+='|---|---:|'
   $md+=('| P1 owner cash / PV | {0} / {1} |' -f (N1 $rows[0].ocf),(N1 $pv1))
   $md+=('| P2 owner cash / PV | {0} / {1} |' -f (N1 $rows[1].ocf),(N1 $pv2))
   $md+='| Common recovery at P3 | 0.0 |'
   $md+=('| Unfloored equity value | {0} |' -f (N1 $z.unfloored))
   $md+='| Equity floor / reported per share | 0.0 / $0.00 |'
   $md+=''
   $md+='| Rate sensitivity after equity floor | Per-share value |'
   $md+='|---|---:|'
   $md+='| r = 8.19% | $0.00 |'
   $md+='| r = 9.19% | $0.00 |'
   $md+='| r = 10.19% | $0.00 |'
   $md+=''
   $md+='The need for outside funding and failed refinancing directly contradicts the standard financing convention; that contradiction is the defining O6 event, not silently repaired with additional debt.'
   $md+=''
 }
}

$md+='## Financing, terminal fade and limitations'
$md+=''
$md+='For O1–O5, no acquisitions, dividends, buybacks, debt issuance or repayment are forecast. Existing $45,146 debt is sustainably refinanced at constant principal, and interest is included once. If owner cash is negative, the shareholder contribution appears as negative owner cash with the same 9.19% discounting and no share-count change. This avoids counting debt or cash twice. O6 explicitly breaks this convention.'
$md+=''
$md+='All operating paths reach P10 consolidated growth within about two points of g. Margin, capex and D&A fades occur inside P1–P10; the reported “P6 ratios held” sensitivity removes the remaining fade while retaining each outcome''s terminal g. A sensitivity can be lower than the central path—O1 is an example—because holding P6 also holds its still-elevated capex ratio.'
$md+=''
$md+='The chief limitations are: no Q3 2026 filing at the valuation date; no dollar value or delivery cadence for the AIP/PROPWR frameworks; no company-reported annual GW capacity series; services disclosures do not map perfectly to the modeled service test; and grouped FP/other revenue absorbs eliminations. These missing data matter most to O1 versus O2 and to the starting excess-cash adjustment.'
$md+=''
$md+='## Outcome table'
$md+=''
$md+='| ID | Name | Probability | Per-share value | Probability-weighted contribution |'
$md+='|---|---|---:|---:|---:|'
$weighted=[decimal]0
foreach($z in $d){$con=[decimal]$z.s.prob*[decimal]$z.perShare;$weighted+=$con;$md+=('| {0} | {1} | {2} | ${3} | ${4} |' -f $z.s.id,$z.s.name,(P1 $z.s.prob),(N2 $z.perShare),(N2 $con))}
$md+=('| **Total** |  | **100.0%** |  | **${0}** |' -f (N2 $weighted))
$md+=''
$md+='No new evidence contradicted a Weigh outcome or probability. Values are new in this stage.'
$md+=''
$md+='Change log: Finding | ID | Probability before -> after | Value before -> after'
$md+=''
foreach($z in $d){$md+=('DCF completed | {0} | {1} -> {1} | not modeled -> ${2}' -f $z.s.id,(P1 $z.s.prob),(N2 $z.perShare))}
$md+=''
$md+='## Primary source register'
$md+=''
$md+='All sources were retrieved October 27, 2026 at 21:41:14 America/Chicago (UTC−05:00). Page references are filing/PDF pages; SEC HTML line locators are included where stable.'
$md+=''
$md+='- **S1 — Caterpillar Inc., “Quarterly Report on Form 10-Q for the quarter ended June 30, 2026.”** [SEC filing](https://www.sec.gov/Archives/edgar/data/18230/000001823026000046/cat-20260630.htm). Cover/financial statements pp. 5–9; segment Note 16 pp. 32–36; MD&A pp. 51–72; cash flow and capex lines 525–559 and 1631–1646; balance sheet lines 298–359; revenue/segment lines 1410–1466 and 2465–2750; guidance lines 2302–2308; Q2 adjusted margin and tariff recovery lines 2227–2238 and 2427–2431. Sourced facts; model arithmetic derived.
- **S2 — Caterpillar Inc., “Annual Report on Form 10-K for the year ended December 31, 2025.”** [SEC filing](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm). Statements 1 and 5 pp. 58 and 63; segment Note 23 pp. 118–122; external sales lines 4740–4796; D&A/capex lines 4893–4923; SBC lines 2697–2706. Sourced facts; ratios and TTM arithmetic derived.
- **S3 — Caterpillar Inc., “Second-Quarter 2026 Earnings Call Transcript.”** [Company PDF](https://s25.q4cdn.com/358376879/files/doc_financials/2026/q2/2Q-2026-Earnings-Call-Transcript.pdf). Backlog pp. 1, 3; outlook/capex/tariffs pp. 9–10; data-center demand, orders and capacity discussion pp. 10–17. Sourced management statements; modeled conversion is judgment.
- **S4 — Caterpillar Inc., “First-Quarter 2026 Earnings Call Transcript.”** [Company PDF](https://s25.q4cdn.com/358376879/files/doc_financials/2026/q1/Q1-2026-Earnings-Transcript.pdf). 6%–9% 2024–2030 sales CAGR, power-generation >3× 2024, large-engine capacity and 4%–5% MP&E capex discussion pp. 3–4 and 10–11. Sourced targets; modeled annual paths are judgments.
- **S5 — Caterpillar Inc., “2025 Investor Day Transcript.”** [Company PDF](https://s25.q4cdn.com/358376879/files/doc_events/2025/11-4-25-Investor-Day-Transcript.pdf). Enterprise targets pp. 9–10; capacity pp. 12 and 16; digital/services pp. 29 and 34; financial framework pp. 35–38. Sourced targets; extrapolation derived/judgment.
- **S6 — Caterpillar Inc., “American Intelligence & Power Forms Strategic Alliance with Caterpillar and Boyd CAT to Deploy 2 Gigawatts of Dedicated Power for Hyperscale AI Infrastructure.”** [Company announcement](https://investors.caterpillar.com/news/news-details/2026/American-Intelligence--Power-Forms-Strategic-Alliance-with-Caterpillar-and-Boyd-CAT-to-Deploy-2-Gigawatts-of-Dedicated-Power-for-Hyperscale-AI-Infrastructure/default.aspx). Entire announcement, contract capacity and parties. Sourced fact; no disclosed revenue.
- **S7 — Caterpillar Inc., “PROPWR Secures Strategic Framework Agreement with Caterpillar Inc.”** [Company announcement](https://investors.caterpillar.com/news/news-details/2026/PROPWR-Secures-Strategic-Framework-Agreement-with-Caterpillar-Inc-/default.aspx). Entire announcement, minimum 1.5 GW and option to 2.1 GW. Sourced fact; no disclosed revenue.
- **S8 — Caterpillar Inc., “Annual Report on Form 10-K for the year ended December 31, 2022.”** [SEC filing](https://www.sec.gov/Archives/edgar/data/18230/000001823023000011/cat-20221231.htm). Statements 1 and 5 lines 2058–2099 and 2312–2368; D&A/capex reconciliation lines 4805–4834; SBC lines 2637–2645. Sourced 2020–2022 history; ratios derived.
- **S9 — Caterpillar Inc., “Annual Report on Form 10-K for the year ended December 31, 2024.”** [SEC filing](https://www.sec.gov/Archives/edgar/data/18230/000001823025000008/cat-20241231.htm). MD&A operating profit lines 985–1189 and Statements 1/5. Corroborates 2022–2024 history.
- **S10 — Caterpillar Inc., Form 8-K dated September 1, 2026, credit facilities.** [SEC filing](https://www.sec.gov/Archives/edgar/data/18230/000110465926104197/tm2624321d1_8k.htm). Item 1.01 and facility descriptions: $3.5bn through 2027, $3.0bn through 2029 and $5.0bn through 2031, reported undrawn. Sourced financing capacity.
- **S11 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** [Treasury table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026). October 27, 2026 row, 10-year nominal par yield 4.99% (HTML line 774). Sourced fact.
- **S12 — Aswath Damodaran, “Implied Equity Risk Premium — October 2026.”** [October 2026 workbook](https://pages.stern.nyu.edu/~adamodar/pc/implprem/ERPOct26.xlsx). Summary output, trailing-12-month adjusted-payout U.S. ERP 4.20%. Sourced fact; percentage converted to decimal without intermediate rounding.
'

$text=$md -join "`r`n"
Set-Content -LiteralPath '.\model.md' -Value $text -Encoding UTF8
Write-Output ('model.md bytes=' + (Get-Item -LiteralPath '.\model.md').Length)


