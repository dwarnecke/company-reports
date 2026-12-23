$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions. Published inputs are from MarketScreener's projected income
# statements, cross-checked with the S&P Global series via Simply Wall St.
$streetRevenue = @(1177.0,1232.0,1289.0)
$streetNetIncome = @(158.3,176.6,202.7)
$streetQ4Revenue = @(312.2,325.5,$null)
$streetQ4NetIncome = @(45.74,50.47,$null)
$street2028Q123Revenue = @(310.4,318.1,320.5)
$street2028Q123Income = @(40.98,48.72,47.63)
$decemberStubDays = 10
$q4Days = 92
$insolvencyDiagnosticProxy = 'E'
$forecastDirectory = $PSScriptRoot
$outsideEnterprise = 5510.0
$outsideNetDebt = 359.93
$outsideShares = 48.5
$restrictedFY25 = 720.061
$h1CashFromOperations = 142.513
$h1StockPay = 46.586
$h1TotalCapex = 4.117+26.127
$h1Repurchases = 111.637
$h1Proceeds = 209.500
$h1DebtRepaid = 180.857
$horizonYears = 10

. (Join-Path $forecastDirectory '03-refute-independent.ps1')

$culture = [System.Globalization.CultureInfo]::InvariantCulture
function Fmt([double]$n,[string]$pattern='N2') {
    return $n.ToString($pattern,$culture)
}
function Join-Numbers($numbers,[string]$pattern='N1') {
    return (($numbers | ForEach-Object { Fmt $_ $pattern }) -join ' / ')
}
function Write-Table([string]$filename,[string[]]$lines) {
    $lines | Set-Content -LiteralPath (Join-Path $forecastDirectory $filename) -Encoding utf8
}

$streetQ4Revenue[2] = $streetRevenue[2]-($street2028Q123Revenue | Measure-Object -Sum).Sum
$streetQ4NetIncome[2] = $streetNetIncome[2]-($street2028Q123Income | Measure-Object -Sum).Sum
$stubFraction=$decemberStubDays/[double]$q4Days
$consensus = foreach($year in 1..2) {
    $before = $year-1
    $revenue = $streetRevenue[$year] + $stubFraction*($streetQ4Revenue[$before]-$streetQ4Revenue[$year])
    $income = $streetNetIncome[$year] + $stubFraction*($streetQ4NetIncome[$before]-$streetQ4NetIncome[$year])
    [pscustomobject]@{P=$year; Series='Street, rebased'; Revenue=$revenue; NI=$income; EPS=$income/$shareCount}
    $weightedRevenue = 0.0; $weightedIncome = 0.0; $weightedInterest = 0.0
    foreach($item in $results) {
        $id = if($item.ID -eq 'F'){$insolvencyDiagnosticProxy}else{$item.ID}
        $row = $audited[$id].Rows[$before]
        $weightedRevenue += $row.Revenue*$item.AfterP
        $weightedIncome += $row.BookNI*$item.AfterP
        $weightedInterest += ($row.Interest-$row.Float)*$item.AfterP
    }
    [pscustomobject]@{P=$year; Series='Weighted model'; Revenue=$weightedRevenue; NI=$weightedIncome; EPS=$weightedIncome/$shareCount}
    $a = $audited.A.Rows[$before]
    [pscustomobject]@{P=$year; Series='A, Embedded Renewals'; Revenue=$a.Revenue; NI=$a.BookNI; EPS=$a.BookNI/$shareCount}
    Write-Verbose "P${year} weighted net interest $weightedInterest and A net interest $($a.Interest-$a.Float)."
}
Write-Table '03-refute-consensus.md' @(
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
    foreach($row in $consensus){"| P$($row.P) | $($row.Series) | $(Fmt $row.Revenue 'N1') | $(Fmt $row.NI 'N1') | $(Fmt $row.EPS) |"}
)

$prevRevenue = $fy26GuidanceCase
$h = $audited.H
$ops = foreach($row in $h.Rows) {
    $demand = Join-Numbers @($row.Contract,$row.Transactions,$row.Services)
    $costs = Join-Numbers @($row.Network,$row.Delivery,$row.Selling,$row.Research,$row.GA)
    $finance = Join-Numbers @($row.Float,$row.Interest,$row.Fee,$row.CashTax)
    $growth = Fmt ($row.Revenue/$prevRevenue-1) 'P1'
    "| $($row.Year) | $demand | $(Fmt $row.Revenue 'N1') / $growth | $costs | $(Fmt $row.DA 'N1') | $(Fmt $row.EBIT 'N1') / $(Fmt $row.Margin 'P1') | $finance | $(Join-Numbers @($row.BookNI,$row.NI)) |"
    $prevRevenue = $row.Revenue
}
Write-Table '03-refute-H-schedule.md' @(
    '| P | Contract / transactions / services | Revenue / growth | Network / delivery / sales / R&D / G&A | D&A | EBIT / margin | Float / interest / refinance fees / cash tax | Book NI / owner NI |'
    '|---:|---|---|---|---:|---|---|---|'
    $ops
    ''
    '| P | PP&E / software / change in WC / other | Net investment | Net borrowing | Owner cash flow | PV | Capital / debt / book equity |'
    '|---:|---|---:|---:|---:|---:|---|'
    foreach($row in $h.Rows){"| $($row.Year) | $(Join-Numbers @($row.Plant,$row.Dev,$row.WCInvestment,$row.Other)) | $(Fmt $row.NetInvestment 'N1') | $(Fmt $row.NetBorrowing 'N1') | $(Fmt $row.OCF 'N1') | $(Fmt $row.PV 'N1') | $(Join-Numbers @($row.Capital,$row.Debt,$row.Equity)) |"}
)

$caseBefore = @{}
$priorTable = Get-Content -Encoding utf8 -LiteralPath (Join-Path $forecastDirectory '..\02-model.md')
foreach($line in $priorTable){
    if($line -match '^\| ([A-G]) \| ([A-Za-z ]+) \| (0\.\d+) \| \$([0-9.]+) \|$'){
        $caseBefore[$Matches[1]] = @{Name=$Matches[2]; Probability=[decimal]$Matches[3]; Display=[decimal]$Matches[4]}
    }
}
if($caseBefore.Count -ne 7){throw 'Original model table failed to parse.'}
$pPrinted=[decimal]0
$weightedPrinted=[decimal]0
$lines = foreach($item in $results){
    $p = [decimal]$item.AfterP
    $v = [decimal]$item.Printed
    $pPrinted += $p
    $weightedPrinted += $p*$v
    if($caseBefore.ContainsKey($item.ID) -and ($caseBefore[$item.ID].Display -ne $v -or $caseBefore[$item.ID].Probability -ne [decimal]$item.BeforeP)){
        throw "Original displayed value or probability differs for $($item.ID)."
    }
    "| $($item.ID) | $($item.Name) | $(Fmt $p '0.00') | `$$((Fmt $v '0.00')) |"
}
if($pPrinted -ne 1 -or [math]::Round($weightedPrinted,2) -ne [math]::Round([decimal]$afterPrinted,2)){
    throw 'Printed outcomes failed the probability and weighted value checks.'
}
Write-Table '03-refute-outcomes.md' (@('| ID | Name | Probability | Per-share value |','|---|---|---:|---:|')+$lines)
Write-Table '03-refute-workings.md' @(
    '| Outcome | Modeled value | Your recomputed value |'
    '|---|---:|---:|'
    foreach($item in $results){
        $v0=if($caseBefore.ContainsKey($item.ID)){('$'+(Fmt $caseBefore[$item.ID].Display))}else{'-'}
        "| $($item.ID) | $v0 | `$$((Fmt $item.Printed)) |"
    }
)
$rawWeighted = ($results | ForEach-Object { $_.AfterP*$_.Value } | Measure-Object -Sum).Sum
$anchorTests = foreach($item in $results){
    if($item.ID -eq 'F'){continue}
    $d=if($item.ID -eq 'H'){$stress}else{$cases[$item.ID]}
    [pscustomobject]@{ID=$item.ID; Period5Pct=$item.P5/$d.P5-1; Period10Pct=$item.P10/$d.P10-1}
}
$weightedUnborrowed = 0.0
$weightedReturnAtRate = 0.0
foreach($item in $results){
    if($item.ID -eq 'F'){continue}
    $d=if($item.ID -eq 'H'){$stress}else{$cases[$item.ID]}
    $weightedUnborrowed += $item.AfterP*(Rebuild-Outcome $d $rate 'NoBorrow').PerShare
    $unprotected=$d.Clone()
    $unprotected.Moat=$false
    $weightedReturnAtRate += $item.AfterP*(Rebuild-Outcome $unprotected $rate).PerShare
}
$peakA = $audited.A.Rows|Sort-Object @{Expression='Margin';Descending=$true},Year|Select-Object -First 1
$sensitivityA = @((Rebuild-Outcome $cases.A ($rate-.01)).PerShare,(Rebuild-Outcome $cases.A ($rate+.01)).PerShare,(Rebuild-Outcome $cases.A $rate 'NoBorrow').PerShare,(Rebuild-Outcome $cases.A $rate 'Original' $peakA).PerShare)
$sensitivityH = @($HSensitivity.Low,$HSensitivity.High,$HSensitivity.NoBorrow,$HSensitivity.Peak)
Write-Table '03-refute-sensitivities.md' @(
    '| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |'
    '|---|---:|---:|---:|---:|'
    ('| A | '+(($sensitivityA|ForEach-Object { '$'+(Fmt $_) }) -join ' | ')+' |')
    ('| H | '+(($sensitivityH|ForEach-Object { '$'+(Fmt $_) }) -join ' | ')+' |')
)
Write-Table '03-refute-change-log.md' @(
    '| Finding | ID | Probability before -> after | Value before -> after |'
    '|---|---|---:|---:|'
    ('| F1 | A | '+(Fmt $caseBefore.A.Probability '0.00')+' -> '+(Fmt $results[0].AfterP '0.00')+' | $'+(Fmt $caseBefore.A.Display)+' -> $'+(Fmt $results[0].Printed)+' |')
    ('| F1 | H | 0.00 -> '+(Fmt $results[-1].AfterP '0.00')+' | - -> $'+(Fmt $results[-1].Printed)+' |')
)
$jsonLines = for($i=0;$i -lt $results.Count;$i++){
    $item=$results[$i]
    $jsonName=ConvertTo-Json -Compress -InputObject $item.Name
    $comma=if($i -lt $results.Count-1){','}else{''}
    ('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}{3}' -f $jsonName,(Fmt $item.AfterP '0.00'),(Fmt $item.Printed '0.00'),$comma)
}
$json = @('[';$jsonLines;']') -join "`n"
$decoded = ConvertFrom-Json -InputObject $json
if($decoded.Count -ne $results.Count){throw 'JSON count differs from outcome table.'}
for($i=0;$i -lt $results.Count;$i++){
    if($decoded[$i].name -cne $results[$i].Name -or [decimal]$decoded[$i].probability -ne [decimal]$results[$i].AfterP -or [decimal]$decoded[$i].fair_value -ne [decimal]$results[$i].Printed){
        throw 'JSON differs from outcome table.'
    }
}
Write-Table '03-refute-outcomes.json' @($json)

[pscustomobject]@{
    P1AInterest=$audited.A.Rows[0].Interest; P2AInterest=$audited.A.Rows[1].Interest
    P1AEBIT=$audited.A.Rows[0].EBIT; P2AEBIT=$audited.A.Rows[1].EBIT
    HOpenWorkingCapital=$wc0; HOpenCapital=$startingCapital; HCalendarP1=$h.Rows[0].AnnualRevenue
    H11Revenue=$h.TerminalRevenue; H11EBIT=$h.TerminalEBIT; H11Interest=$h.TerminalInterest; H11Nopat=$h.TerminalNopat; H11NI=$h.TerminalNI
    H11NetInvestment=$h.TerminalInvestment; H11NetBorrowing=$h.TerminalBorrow; H11OCF=$h.TerminalOCF
    H11Capital=$h.TerminalCapital; H11Debt=$h.TerminalDebt; H11Equity=$h.TerminalEquity
    H10YearCagr=[math]::Pow($h.Rows[-1].Revenue/$fy26GuidanceCase,1.0/$horizonYears)-1
    HOrdinaryP2=$h.Rows[1].NetLeverageProxy; HPresentOwner=$h.PresentOwner; HPresentTerminal=$h.PVTerminal; HPeak=$HSensitivity.PeakPeriod
    BPresentTerminal=$audited.B.PVTerminal; ANewTerminalDebt=$audited.A.TerminalBorrow; ADebtIfAtG=$audited.A.Rows[-1].Debt*$g
    WeightedProbability=$pPrinted; WeightedPrinted=$weightedPrinted; WeightedRaw=$rawWeighted; WeightedNoBorrow=$weightedUnborrowed
    WeightedAllTerminalReturnsAtRate=$weightedReturnAtRate
    FUnflooredRecovery=$audited.F.Unfloored; FUnflooredValue=$audited.F.UnflooredPerShare
    FBreakEvenMultiple=$cases.F.Multiple-$audited.F.Unfloored/$cases.F.EBITDA
    StreetQ42028Revenue=$streetQ4Revenue[2]; StreetQ42028NI=$streetQ4NetIncome[2]
    H1OwnerCash=$h1CashFromOperations-$h1StockPay-$h1TotalCapex; H1Repurchases=$h1Repurchases; H1NetDebt=$h1Proceeds-$h1DebtRepaid
    OutsideValueRebuilt=($outsideEnterprise-$outsideNetDebt)/$outsideShares
    OutsideRestrictedCashPerShare=$restrictedFY25/$outsideShares
} | Format-List
$anchorTests | Format-Table -AutoSize
foreach($name in @('consensus','H-schedule','workings','sensitivities','change-log','outcomes')){
    Get-Content -Encoding utf8 -LiteralPath (Join-Path $forecastDirectory "03-refute-$name.md")
}
$json
