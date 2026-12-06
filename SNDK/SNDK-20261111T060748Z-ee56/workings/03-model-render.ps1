# Render the reproducible 03-model-dcf.ps1 results as compact Markdown tables.
param([string]$Only='')
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$null = . "$PSScriptRoot\03-model-dcf.ps1"

function N([decimal]$v) { $v.ToString('N1',[Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$v) { ($v*[decimal]100).ToString('N1',[Globalization.CultureInfo]::InvariantCulture)+'%' }

foreach($id in $models.Keys) {
    if($Only -ne '' -and $id -ne $Only){ continue }
    $m=$models[$id]
    "### $id $($m.Name)"
    ''
    '| P / end | DC | Edge | Consumer | Revenue | Gross profit | Opex | EBIT | Interest | Pretax | Tax | Net income |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $m.Rows){
        "| P$($x.Period) / $($x.End) | $(N $x.DC) | $(N $x.Edge) | $(N $x.Consumer) | $(N $x.Revenue) | $(N $x.GrossProfit) | $(N $x.Opex) | $(N $x.EBIT) | $(N $x.Interest) | $(N $x.Pretax) | $(N $x.Tax) | $(N $x.NetIncome) |"
    }
    ''
    '| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $m.Rows){
        "| P$($x.Period) | $(N $x.NetIncome) | $(N $x.DA) | $(N $x.Capex) | $(N $x.WCInvestment) | $(N $x.OtherReinvestment) | $(N $x.NetBorrowing) | $(N $x.OwnerCash) | $(P $x.OwnerCashMargin) |"
    }
    ''
    '| P | Operating cash | NWC | Productive/FV assets | Goodwill | Invested capital | Debt |'
    '|---|---:|---:|---:|---:|---:|---:|'
    foreach($x in $m.Rows){
        "| P$($x.Period) | $(N $x.OperatingCash) | $(N $x.NWC) | $(N $x.CapitalAssets) | $(N $x.Goodwill) | $(N $x.InvestedCapital) | $(N $x.Debt) |"
    }
    ''
    '| P / end | Formal / pass | FV cover; loss / pass | HBF cust.; rev%; GP / pass | 3y gap; firm loss / pass | Outside NBM; pricing / pass | Assigned |'
    '|---|---:|---:|---:|---:|---:|---|'
    foreach($x in $m.Tests){
        "| P$($x.Period) / $($x.End) | $(N $x.Formal) / $($x.O1Pass) | $(N $x.FvCoverage)%; $(N $x.SupplyLoss)% / $($x.O2Pass) | $(N $x.HbfCustomers); $(N $x.HbfShare)%; $(N $x.HbfGp) / $($x.O3Pass) | $(N $x.GrowthGapPp)pp; $(N $x.FirmLoss) / $($x.O4Pass) | $(N $x.OutsideNbm)%; $(N $x.PricingCyclic) / $($x.O5Pass) | $($x.Assigned) |"
    }
    ''
}
