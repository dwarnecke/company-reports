[CmdletBinding()]
param()

$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')

function N1([decimal]$x) { return $x.ToString('0.0',[Globalization.CultureInfo]::InvariantCulture) }
function N2([decimal]$x) { return $x.ToString('0.00',[Globalization.CultureInfo]::InvariantCulture) }
function P1([decimal]$x) { return ($x*[decimal]100).ToString('0.0',[Globalization.CultureInfo]::InvariantCulture)+'%' }

foreach ($s in $scenarios) {
    "## $($s.ID) $($s.Name)"
    '| P | End | Homes k | $/home k | Home rev | Service tx k | $/service tx k | Service rev | Revenue |'
    '|---:|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $s.Rows) {
        "| $($x.Period) | $($x.EndDate) | $(N1 $x.HomeUnitsK) | $(N1 $x.HomePriceK) | $(N1 $x.HomeRevenue) | $(N1 $x.ServiceTransactionsK) | $(N2 $x.ServiceRevenuePerTransactionK) | $(N1 $x.ServiceRevenue) | $(N1 $x.Revenue) |"
    }
    ''
    '| P | Home CM | Service CM | Contribution | Warehouse cost | Other cash op-ex | SBC | D&A | EBIT | Corp. interest | Tax | Net income |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $s.Rows) {
        [decimal]$contribution=[decimal]$x.HomeContribution+[decimal]$x.ServiceContribution
        [decimal]$other=[decimal]$x.HomeExtraCost+[decimal]$x.ServiceExtraCost+[decimal]$x.FixedCashOpex
        "| $($x.Period) | $(P1 $x.HomeContributionMargin) | $(P1 $x.ServiceContributionMargin) | $(N1 $contribution) | $(N1 $x.WarehouseCost) | $(N1 $other) | $(N1 $x.SBC) | $(N1 $x.DA) | $(N1 $x.EBIT) | $(N1 $x.CorporateInterest) | $(N1 $x.Tax) | $(N1 $x.NetIncome) |"
    }
    ''
    '| P | Net income | +D&A | -Capex | -WC invest. | -Other reinvest. | +Net borrow | Owner cash | Gross inventory | Warehouse liability | Corp. debt | Invested capital |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $s.Rows) {
        "| $($x.Period) | $(N1 $x.NetIncome) | $(N1 $x.DA) | $(N1 $x.Capex) | $(N1 $x.WCInvestment) | $(N1 $x.OtherReinvestment) | $(N1 $x.NetBorrowing) | $(N1 $x.OwnerCashFlow) | $(N1 ([decimal]$x.NetInventory+[decimal]$x.WarehouseLiability)) | $(N1 $x.WarehouseLiability) | $(N1 $x.CorporateDebt) | $(N1 $x.InvestedCapital) |"
    }
    ''
    "Terminal: revenue=$(N1 $s.Terminal.Revenue); EBIT margin=$(P1 $s.Terminal.EBITMargin); D&A=$(N1 $s.Terminal.DA); capex=$(N1 $s.Terminal.Capex); WC investment=$(N1 $s.Terminal.WCInvestment); net investment=$(N1 $s.Terminal.NetInvestment); net borrowing=$(N1 $s.Terminal.NetBorrowing); owner cash=$(N1 $s.Terminal.OwnerCashFlow); reinvestment rate=$(P1 $s.Terminal.ReinvestmentRate); return on new capital=$(P1 $s.Terminal.ImpliedReturnNewCapital); balance-sheet return=$(P1 $s.Terminal.BalanceSheetReturn)."
    "Valuation: PV explicit=$(N1 $s.Valuation.PvExplicit); TV at P10=$(N1 $s.Valuation.TerminalValueAtT10); PV TV=$(N1 $s.Valuation.PvTerminal); excess assets=$(N1 $s.Valuation.AddedAssets); unfloored equity=$(N1 $s.Valuation.UnflooredEquity); per share=$(N2 $s.Valuation.PerShare); zero-borrow per share=$(N2 $s.ZeroBorrow.PerShare); r-100bp=$(N2 $s.RateDown.PerShare); r+100bp=$(N2 $s.RateUp.PerShare); pre-fade=$(N2 $s.PreFade.PerShare)."
    ''
}

'## Period 1 components'
'| ID | Remainder Q4 2026 | Q1 2027 | Q2 2027 | Q3 2027 | First 43 days Q4 2027 | Total | Full-Q4 2027 run-rate |'
'|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($c in $period1Components) {
    [decimal]$total=[decimal]$c.RemainderQ4_2026+[decimal]$c.Q1_2027+[decimal]$c.Q2_2027+[decimal]$c.Q3_2027+[decimal]$c.First43DaysQ4_2027
    "| $($c.ID) | $(N1 $c.RemainderQ4_2026) | $(N1 $c.Q1_2027) | $(N1 $c.Q2_2027) | $(N1 $c.Q3_2027) | $(N1 $c.First43DaysQ4_2027) | $(N1 $total) | $(N1 $c.FullQ4_2027RunRate) |"
}

'## Period 1 comparison'
'| ID / line | Outcome | Q4 2026 guidance | Q3 annualized run-rate | Management target / signed contract |'
'|---|---:|---|---:|---|'
foreach ($s in $scenarios) {
    $x=$s.Rows[0]
    "| $($s.ID) revenue | $(N1 $x.Revenue) | >=1,030.4 for Q4 only | 4,088.0 | >7,000 Q3 acquisition contracts; no contracted revenue |"
    "| $($s.ID) net-income margin | $(P1 ([decimal]$x.NetIncome/[decimal]$x.Revenue)) | Adj. EBITDA loss 70-85; not GAAP margin | -21.3% | Q2 target: positive adjusted-NI run-rate by end-2026; Q3 said behind |"
    "| $($s.ID) capex | $(N1 $x.Capex) | none | 16.0 | none |"
    "| $($s.ID) D&A | $(N1 $x.DA) | none | 24.0 | none |"
    "| $($s.ID) tax | $(N1 $x.Tax) | none | 4.0 | none |"
}

'## O5 recovery'
'| Line | Amount / rate |'
'|---|---:|'
"| Inventory recovery rate | $(P1 $o5.InventoryRecoveryPct) |"
"| VIE inventory recovery | $(N1 $o5.InventoryRecovery) |"
"| VIE restricted cash recovery | $(N1 $o5.RestrictedCashRecovery) |"
"| VIE escrow/other-current recovery | $(N1 $o5.VieOtherCurrentRecovery) |"
"| VIE recovery before warehouse claim | $(N1 $o5.VieRecovery) |"
"| Warehouse claim | $(N1 $o5.VieDebtClaim) |"
"| VIE surplus to parent | $(N1 $o5.VieSurplusToParent) |"
"| Parent cash | $(N1 $o5.ParentCash) |"
"| Parent restricted-cash recovery | $(N1 $o5.ParentRestrictedCashRecovery) |"
"| Parent inventory recovery | $(N1 $o5.ParentInventoryRecovery) |"
"| Mainstay recovery | $(N1 $o5.MainstayRecovery) |"
"| Escrow/current-asset recovery | $(N1 $o5.EscrowAndCurrentRecovery) |"
"| Other-asset recovery | $(N1 $o5.OtherAssetRecovery) |"
"| Parent recoveries | $(N1 $o5.ParentRecoveries) |"
"| Corporate-debt claim | $(N1 $o5.CorporateDebtClaim) |"
"| Other liabilities | $(N1 $o5.OtherLiabilities) |"
"| Wind-down cost | $(N1 $o5.WindDownCost) |"
"| Common recovery, unfloored at event | $(N1 $o5.CommonRecoveryUnfloored) |"
"| PV common recovery, unfloored | $(N1 $o5.PvUnfloored) |"
"| Reported common value/share after floor | $(N2 $o5.PerShare) |"

'## Valuation summary'
'| ID | Probability | Value/share | Unfloored/share | Zero-borrow/share | r -100 bp | r +100 bp | Pre-fade ratios | Weighted contribution |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($s in $scenarios) {
    "| $($s.ID) | $(P1 $s.Probability) | $(N2 $s.Valuation.PerShare) | $(N2 $s.Valuation.UnflooredPerShare) | $(N2 $s.ZeroBorrow.PerShare) | $(N2 $s.RateDown.PerShare) | $(N2 $s.RateUp.PerShare) | $(N2 $s.PreFade.PerShare) | $(N2 ([decimal]$s.Probability*[decimal]$s.Valuation.PerShare)) |"
}
"| O5 | $(P1 $o5.Probability) | $(N2 $o5.PerShare) | $(N2 $o5.UnflooredPerShare) | n/a | n/a | n/a | n/a | $(N2 ([decimal]$o5.Probability*[decimal]$o5.PerShare)) |"
