# Renders the exact decimal model in 03-model-aapl-dcf.ps1 as compact Markdown.
. "$PSScriptRoot\03-model-aapl-dcf.ps1" | Out-Null

function B([decimal]$x) { return ('{0:N1}' -f ($x/[decimal]1000)) }
function Pc([decimal]$x) { return ('{0:N1}%' -f ($x*[decimal]100)) }
function Ix([decimal]$x) { return ('{0:N0}' -f $x) }

foreach($o in $Outcomes) {
    $res=$Results[$o.Id]
    "## $($o.Id) - $($o.Name)"
    ''
    '| P / end | iPhone | Mac | iPad | Wearables | Services | Revenue | Growth | Product GM | Services GM | Total GM |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $res.Rows) {
        "| $($x.Period) / $($x.EndDate) | $(B $x.iPhone) | $(B $x.Mac) | $(B $x.iPad) | $(B $x.Wearables) | $(B $x.Services) | $(B $x.Revenue) | $(Pc $x.RevenueGrowth) | $(Pc $x.ProductGm) | $(Pc $x.ServiceGm) | $(Pc $x.GrossMargin) |"
    }
    ''
    '| P | R&D | SG&A | Op. income | Interest / rate | Pretax | Tax / rate | NI common | SBC memo |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $res.Rows) {
        "| $($x.Period) | $(B $x.RandD) | $(B $x.Sga) | $(B $x.OperatingIncome) | $(B $x.Interest) / $(Pc $x.InterestRate) | $(B $x.Pretax) | $(B $x.Tax) / $(Pc $x.TaxRate) | $(B $x.NetIncome) | $(B $x.Sbc) |"
    }
    ''
    '| P | NI | +D&A | -capex | -change WC | -other reinv. | +net borrow | Owner cash | OC margin | DF | PV owner cash |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $res.Rows) {
        "| $($x.Period) | $(B $x.NetIncome) | $(B $x.Da) | $(B $x.Capex) | $(B $x.WcInvestment) | $(B $x.OtherReinvestment) | $(B $x.NetBorrowing) | $(B $x.OwnerCash) | $(Pc $x.OwnerMargin) | $('{0:N4}' -f $x.DiscountFactor) | $(B $x.DiscountedOwnerCash) |"
    }
    ''
    '| P | Operating NWC | Fixed + intang. | Other net op. assets | Invested capital | Opening debt | Closing debt | Operating equity |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $res.Rows) {
        "| $($x.Period) | $(B $x.Nwc) | $(B $x.FixedAssets) | $(B $x.OtherNetOperatingAssets) | $(B $x.InvestedCapital) | $(B $x.OpeningDebt) | $(B $x.Debt) | $(B $x.OperatingEquity) |"
    }
    ''
    '| P | Base idx | Account idx | iPhone+Services vs peak | Migration tests (of 3) | Reg. blocs | Services GM | Total GM | OC margin | New rev. share | Growth attributed | O5 | O3 | O4 | O1 |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($t in (Get-PartitionTests $res)) {
        "| $($t.Period) | $(Ix $t.BaseIndex) | $(Ix $t.AccountIndex) | $(Pc $t.IphoneServicesFromPeak) | $($t.MigrationCount) | $(Ix $t.RegBlocs) | $(Pc $t.ServiceGm) | $(Pc $t.GrossMargin) | $(Pc $t.OwnerMargin) | $(Pc $t.NewShare) | $(Pc $t.GrowthAttributed) | $($t.O5) | $($t.O3) | $($t.O4) | $($t.O1) |"
    }
    ''
    "Terminal: revenue $(B $res.TerminalRevenue); GM $(Pc $res.TerminalGrossMargin); NI $(B $res.TerminalNi); D&A $(B $res.TerminalDa); capex $(B $res.TerminalCapex); change WC $(B $res.TerminalWcInvestment); other reinvestment $(B $res.TerminalOther); total net investment $(B $res.TerminalNetInvestment); net borrowing $(B $res.TerminalBorrowing); owner cash $(B $res.TerminalOwnerCash); reinvestment rate $(Pc $res.ReinvestmentRate); g/RI $(Pc $res.ImpliedRoc); balance-sheet incremental return $(Pc $res.BalanceSheetRoc)."
    ''
}
