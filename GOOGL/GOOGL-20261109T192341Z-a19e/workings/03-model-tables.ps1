$ErrorActionPreference='Stop'

# Formatting layer for 03-model-dcf.ps1. This script performs no new valuation
# arithmetic; it renders the full-precision model objects as reproducible tables.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

function Money([decimal]$x){ return ('{0:N0}' -f $x) }
function Pct([decimal]$x){ return ('{0:P1}' -f $x) }
function Num([decimal]$x){ return ('{0:N2}' -f $x) }
function MdRow([string]$label,[object[]]$values){ return '| '+$label+' | '+(($values -join ' | '))+' |' }

function ScheduleTable($m,[string]$kind){
    $periods=@($m.Rows | ForEach-Object { 'P'+$_.Period })
    MdRow 'Line' $periods
    MdRow '---' @($periods | ForEach-Object {'---:'})
    if($kind -eq 'income'){
        MdRow 'End date' @($m.Rows | ForEach-Object {$_.EndDate})
        MdRow 'Search & other ads revenue' @($m.Rows | ForEach-Object {Money $_.Search})
        MdRow 'Other Services revenue' @($m.Rows | ForEach-Object {Money $_.OtherServices})
        MdRow 'Cloud revenue' @($m.Rows | ForEach-Object {Money $_.Cloud})
        MdRow 'Other Bets revenue' @($m.Rows | ForEach-Object {Money $_.OtherBets})
        MdRow 'Total revenue' @($m.Rows | ForEach-Object {Money $_.Revenue})
        MdRow 'Services margin' @($m.Rows | ForEach-Object {Pct $_.ServicesMargin})
        MdRow 'Cloud margin' @($m.Rows | ForEach-Object {Pct $_.CloudMargin})
        MdRow 'Operating income' @($m.Rows | ForEach-Object {Money $_.OperatingIncome})
        MdRow 'Operating margin' @($m.Rows | ForEach-Object {Pct $_.OperatingMargin})
        MdRow 'Interest on opening debt' @($m.Rows | ForEach-Object {Money $_.InterestExpense})
        MdRow 'Cash tax' @($m.Rows | ForEach-Object {Money $_.Tax})
        MdRow 'Net income to common' @($m.Rows | ForEach-Object {Money $_.NetIncomeCommon})
    } else {
        MdRow 'Net income to common' @($m.Rows | ForEach-Object {Money $_.NetIncomeCommon})
        MdRow '+ D&A' @($m.Rows | ForEach-Object {Money $_.DandA})
        MdRow '- Capex' @($m.Rows | ForEach-Object {Money $_.Capex})
        MdRow '- Working-capital investment' @($m.Rows | ForEach-Object {Money $_.WorkingCapitalInvestment})
        MdRow '- Other reinvestment' @($m.Rows | ForEach-Object {Money $_.OtherReinvestment})
        MdRow '= Net investment' @($m.Rows | ForEach-Object {Money $_.NetInvestment})
        MdRow '+ Net borrowing' @($m.Rows | ForEach-Object {Money $_.NetBorrowing})
        MdRow '= Owner cash' @($m.Rows | ForEach-Object {Money $_.OwnerCash})
        MdRow 'Owner-cash margin' @($m.Rows | ForEach-Object {Pct $_.OwnerCashMargin})
        MdRow 'Ending debt' @($m.Rows | ForEach-Object {Money $_.ClosingDebt})
        MdRow 'Ending invested capital' @($m.Rows | ForEach-Object {Money $_.ClosingInvestedCapital})
        MdRow 'Ending operating equity' @($m.Rows | ForEach-Object {Money $_.ClosingOperatingEquity})
        MdRow 'Balance check' @($m.Rows | ForEach-Object {Money $_.BalanceCheck})
        MdRow 'Discount factor' @($m.Rows | ForEach-Object {('{0:N4}' -f $_.DiscountFactor)})
        MdRow 'PV owner cash' @($m.Rows | ForEach-Object {Money $_.PresentValue})
    }
}

function PartitionTrace($m){
    '| Period | End date | Distress | Separation | Search revenue | CPI index | Rolling real Search CAGR | Services margin | Cloud revenue | Rolling real Cloud CAGR | Cloud margin | Owner-cash margin | Net borrowing/revenue |'
    '|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($row in $m.Rows){
        $searchCagr=if($row.Period -ge 4){Pct $row.RollingRealSearchCagr}else{'N/M'}
        $cloudCagr=if($row.Period -ge 4){Pct $row.RollingRealCloudCagr}else{'N/M'}
        '| P{0} | {1} | {2} | {3} | {4} | {5:N3} | {6} | {7} | {8} | {9} | {10} | {11} | {12} |' -f $row.Period,$row.EndDate,$row.DistressFlag,$row.SeparationFlag,(Money $row.Search),$row.InflationIndex,$searchCagr,(Pct $row.ServicesMargin),(Money $row.Cloud),$cloudCagr,(Pct $row.CloudMargin),(Pct $row.OwnerCashMargin),(Pct ($row.PolicyNetBorrowing/$row.Revenue))
    }
    ''
    '| P10 definitive test | Threshold | Value | Pass |'
    '|---|---:|---:|---:|'
    "| Real Search revenue CAGR, P8-P10 | >= 0.0% | $(Pct $m.SearchRealCagr) | $($m.SearchPass) |"
    "| Average Services margin, P8-P10 | >= 30.0% | $(Pct $m.AverageServicesMargin) | $([int]($m.AverageServicesMargin -ge [decimal]'.30')) |"
    "| Real Cloud revenue CAGR, P8-P10 | >= 10.0% | $(Pct $m.CloudRealCagr) | $([int]($m.CloudRealCagr -ge [decimal]'.10')) |"
    "| Average Cloud margin, P8-P10 | >= 20.0% | $(Pct $m.AverageCloudMargin) | $([int]($m.AverageCloudMargin -ge [decimal]'.20')) |"
    "| Average owner-cash margin, P8-P10 | >= 12.0% | $(Pct $m.AverageOwnerCashMargin) | $([int]($m.AverageOwnerCashMargin -ge [decimal]'.12')) |"
    "| Average net borrowing/revenue, P8-P10 | <= 2.0% | $(Pct $m.AverageNetBorrowingRatio) | $([int]($m.AverageNetBorrowingRatio -le [decimal]'.02')) |"
    "| Search-retention combined | Both Search tests | - | $($m.SearchPass) |"
    "| AI-capital-productivity combined | All four capital tests | - | $($m.CapitalPass) |"
}

foreach($key in @('O1','O2','O3','O4','O5')){
    $m=$models[$key]
    "## $key $($m.Name)"
    ''
    '### Income schedule'
    ''
    ScheduleTable $m 'income'
    ''
    '### Owner-cash bridge and operating balance sheet'
    ''
    ScheduleTable $m 'cash'
    ''
    '### Partition trace'
    ''
    PartitionTrace $m
    ''
    '### Terminal and valuation'
    ''
    '| Item | Amount |'
    '|---|---:|'
    "| Terminal growth | $(Pct $m.TerminalGrowth) |"
    "| Terminal revenue | $(Money $m.TerminalRevenue) |"
    "| Terminal operating margin | $(Pct $m.TerminalOperatingMargin) |"
    "| Terminal D&A | $(Money $m.TerminalDandA) |"
    "| Terminal capex | $(Money $m.TerminalCapex) |"
    "| Terminal working-capital investment | $(Money $m.TerminalWorkingCapital) |"
    "| Terminal other reinvestment | $(Money $m.TerminalOtherReinvestment) |"
    "| Terminal net investment | $(Money $m.TerminalNetInvestment) |"
    "| Terminal reinvestment rate | $(Pct $m.TerminalReinvestmentRate) |"
    "| Implied RONIC, g/reinvestment rate | $(Pct $m.ImpliedReturnFromRate) |"
    "| Implied RONIC, change in NOPAT/change in IC | $(Pct $m.ImpliedReturnFromBalance) |"
    "| P10 NOPAT/ending invested capital | $(Pct $m.P10Roic) |"
    "| PV explicit owner cash | $(Money $m.PvExplicit) |"
    "| PV terminal value | $(Money $m.PvTerminal) |"
    "| Excess assets | $(Money $ExcessAssets) |"
    "| Equity value | $(Money $m.EquityValue) |"
    "| Per share | $([math]::Round([double]$m.PerShare,2)) |"
    "| Per share, net borrowing = 0 | $([math]::Round([double]$m.PerShareNoBorrowing,2)) |"
    "| Per share, r - 100 bp | $([math]::Round([double]$rateDownModels[$key].PerShare,2)) |"
    "| Per share, r + 100 bp | $([math]::Round([double]$rateUpModels[$key].PerShare,2)) |"
    "| Per share, P6 ratios held P7-P10 | $([math]::Round([double]$prefadeModels[$key].PerShare,2)) |"
    ''
}

'## O6 Financial Distress'
''
'| Period | End date | Revenue | Net income to common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Distress flag | Common recovery |'
'|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach($row in $models.O6.Rows){
    '| P{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} |' -f $row.Period,$row.EndDate,(Money $row.Revenue),(Money $row.NetIncomeCommon),(Money $row.DandA),(Money $row.Capex),(Money $row.WorkingCapitalInvestment),(Money $row.OtherReinvestment),(Money $row.NetBorrowing),(Money $row.OwnerCash),$row.DistressFlag,(Money $row.CommonRecovery)
}
''
'| Item | Amount |'
'|---|---:|'
"| PV pre-event owner cash | $(Money $models.O6.PvExplicit) |"
"| Common recovery | $(Money $models.O6.CommonRecovery) |"
"| Unfloored equity value | $(Money $models.O6.UnflooredEquityValue) |"
"| Floored per-share value | $([math]::Round([double]$models.O6.PerShare,2)) |"
"| Per share, net borrowing = 0 | $([math]::Round([double]$models.O6.PerShareNoBorrowing,2)) |"
"| Per share, r -/+ 100 bp | 0.00 / 0.00 |"
''
"Weighted scenario value per share: $([math]::Round([double]$weightedValue,2))"
"Weighted value with net borrowing set to zero: $([math]::Round([double]$weightedNoBorrowing,2))"
