$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-refute-rebuild.ps1')

# MarketScreener Projected Income Statement, annual and quarterly, retrieved Dec 19 2026.
# Site labels January by end-year. FY2028 ends Jan 2028 and FY2029 ends Feb 2029.
$marketAnnualSales = @(7123,7208,7353)
$marketAnnualNI = @(607.7,526.6,594.3)
$marketQ4KnownSales = @(2655,2701)
$marketQ4KnownNI = @(312.0,341.4)
$marketFirstThreeSalesFY29 = @(1387,1553,1643)
$marketFirstThreeNIFY29 = @(84.25,71.65,57.4)
$niTailFraction = 1-$q4EbitFractionBeforeValuation

$cq = @(
    $marketQ4KnownSales[0]
    $marketQ4KnownSales[1]
    ($marketAnnualSales[2]-($marketFirstThreeSalesFY29|Measure-Object -Sum).Sum)
)
$nq = @(
    $marketQ4KnownNI[0]
    $marketQ4KnownNI[1]
    ($marketAnnualNI[2]-($marketFirstThreeNIFY29|Measure-Object -Sum).Sum)
)
$salesTailFraction = $stubSales/$q4Sales
$ePreEventInterest = $open.Debt*$cases.A.Credit[0]+$financingFeePerYear
$distressCarry = @{Interest=0.0;Loss=0.0}

function F($value,[int]$dec) { ([double]$value).ToString("N$dec",[Globalization.CultureInfo]::InvariantCulture) }
function V($v) { F $v 2 }
function M($v) { F $v 1 }
function W($v) { F $v 0 }

$diagnostic = for($j=0;$j -lt 2;$j++){
    $p = $j+1
    $a = $final.A.Rows[$j]
    $benchmarkSales = $marketAnnualSales[$p]+$salesTailFraction*($cq[$j]-$cq[$p])
    $benchmarkNI = $marketAnnualNI[$p]+$niTailFraction*($nq[$j]-$nq[$p])
    $eSales = $distress.PreEventRevenue[$j]
    $eEbit = $eSales*$distress.PreEventEBITMargin[$j]
    $eTax = Get-FederalAndOtherTax $eEbit ($eSales*$distress.PeakDA) $ePreEventInterest $operatingTax $openingTaxShields[$j] $distressCarry
    $eNI = $eEbit-$ePreEventInterest-$eTax-$noncontrollingAnnual
    $weightedSales = $probabilities.E*$eSales
    $weightedNI = $probabilities.E*$eNI
    foreach($id in @($cases.Keys)+@('F')){
        $weightedSales += $probabilities[$id]*$final[$id].Rows[$j].Revenue
        $weightedNI += $probabilities[$id]*$final[$id].Rows[$j].NI
    }
    [pscustomobject]@{P=$p; Series='Consensus rebased'; Revenue=$benchmarkSales; NI=$benchmarkNI; EPS=$benchmarkNI/$shares}
    [pscustomobject]@{P=$p; Series='Weighted outcomes'; Revenue=$weightedSales; NI=$weightedNI; EPS=$weightedNI/$shares}
    [pscustomobject]@{P=$p; Series='Most likely A'; Revenue=$a.Revenue; NI=$a.NI; EPS=$a.NI/$shares}
}
$consTable = @(
    '| Period | Series | Revenue | Net income | EPS |',
    '|---:|---|---:|---:|---:|'
)
foreach($d in $diagnostic){$consTable += "| $($d.P) | $($d.Series) | $(M $d.Revenue) | $(M $d.NI) | $(V $d.EPS) |"}

$schedules = foreach($id in @($cases.Keys)+@('F')){
    $case = $final[$id]
    "### $id $($names[$id])"
    ''
    '| P | Sales | EBIT | Interest / cash tax / NI | Capex / D&A / delta WC | Net borrowing | Closing debt | Owner flow / PV |'
    '|---:|---:|---:|---|---|---:|---:|---|'
    foreach($y in $case.Rows){
        "| $($y.P) | $(W $y.Revenue) | $(W $y.EBIT) | $(W $y.Interest) / $(W $y.Tax) / $(W $y.NI) | $(W $y.Capex) / $(W $y.DA) / $(W $y.ChangeWC) | $(W $y.Borrow) | $(W $y.Debt) | $(W $y.FCFE) / $(W $y.PV) |"
    }
    ''
}
$terminal = @(
    '| ID | P11 sales | EBIT / NOPAT | Interest / cash tax / NI | Capex / D&A / delta WC | Investment / borrowing | P11 owner flow | PV explicit | PV terminal | Equity / share |',
    '|---|---:|---|---|---|---|---:|---:|---:|---:|'
)
foreach($id in $cases.Keys){
    $case=$final[$id]
    $t=$case.Terminal
    $terminal += "| $id | $(W $t.Revenue) | $(W $t.EBIT) / $(W $t.NOPAT) | $(W $t.Interest) / $(W $t.Tax) / $(W $t.NI) | $(W $t.Capex) / $(W $t.DA) / $(W $t.ChangeWC) | $(W $t.NetInvestment) / $(W $t.Borrow) | $(W $t.FCFE) | $(W $case.PVExplicit) | $(W $case.TerminalPV) | $(V $case.Value) |"
}
$sale = $final.F
$saleTable = @('| P2 EBITDA | EV | Fees | Closing debt | Closing equity | PV closing equity | PV pre-close owner flow | Opening excess assets | Per-share value |',
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|',
    "| $(W $sale.EBITDA) | $(W $sale.EV) | $(W $sale.Fees) | $(W $sale.Debt) | $(W $sale.SaleEquity) | $(W $sale.PVSale) | $(W $sale.PreSalePV) | $(M $open.Excess) | $(V $sale.Value) |")

$balanceTable = @('| Period | A | B | C | D | F |','|---:|---|---|---|---|---|')
for($j=0;$j -lt 10;$j++){
    $cells = foreach($id in @($cases.Keys)+@('F')){
        $balance = $final[$id].Rows[$j]
        if($null -eq $balance){'-'}else{"$(W $balance.WC) / $(W $balance.PPE) / $(W $balance.Equity)"}
    }
    $balanceTable += "| $($j+1) | $($cells -join ' | ') |"
}

$workTable = @('| ID | Prior model | Independently rebuilt prior method | Revised | P5 / P10 sales |',
    '|---|---:|---:|---:|---|')
foreach($id in $final.Keys){
    $f=$final[$id]
    if($id -eq 'F'){
        $workTable += "| F | n/a | n/a | $(V $f.Value) | Exit at P2 |"
        continue
    }
    $sales = if($id -eq 'E'){'-'}else{"$(W $f.Rows[4].Revenue) / $(W $f.Rows[9].Revenue)"}
    $workTable += "| $id | $(V $quoted[$id]) | $(V $reproduction[$id].Value) | $(V $f.Value) | $sales |"
}
$sensTable = @('| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Peak margin |',
    '|---|---:|---:|---:|---:|')
foreach($id in $sens.Keys) {
    $s=$sens[$id]
    $sensTable += "| $id | $(V $s.Low) | $(V $s.High) | $(V $s.NoBorrow) | $(V $s.Peak) |"
}
$log = @('| Finding | ID | Probability before -> after | Value before -> after |',
    '|---|---|---|---|')
$n=0
foreach($fix in $steps.Keys){
    $n++
    $x=$steps[$fix]
    foreach($id in $cases.Keys){
        $old=$x.Before[$id].Value
        $new=$x.After[$id].Value
        if([math]::Abs($new-$old) -gt 0.0000001){
            $p=V $priorProbabilities[$id]
            $log += "| F$n $fix | $id | $p -> $p | $(V $old) -> $(V $new) |"
        }
    }
}
$log += "| F11 Strategic Sale | A | $(V $priorProbabilities.A) -> $(V $probabilities.A) | $(V $final.A.Value) -> $(V $final.A.Value) |"
$log += "| F11 Strategic Sale | F | 0.00 -> $(V $probabilities.F) | n/a -> $(V $final.F.Value) |"
$outcomes = @('| ID | Name | Probability | Per-share value |',
    '|---|---|---:|---:|')
$json = '['
$entries = @()
foreach($id in $final.Keys){
    $p=V $probabilities[$id]
    $v=V $final[$id].Value
    $outcomes += "| $id | $($names[$id]) | $p | $v |"
    $entries += ('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $names[$id],$p,$v)
}
$json += [Environment]::NewLine + ($entries -join (','+[Environment]::NewLine)) + [Environment]::NewLine + ']'
$decoded = ConvertFrom-Json $json
$check = [decimal]0
foreach($item in $decoded){$check += [decimal]$item.probability*[decimal]$item.fair_value}
if([math]::Round($check,2) -ne $printedTotal){throw 'JSON valuation and printed values do not agree.'}

@($schedules;'';$terminal;'';$saleTable;'';$balanceTable) | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md')
@($consTable) | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md')
@($workTable;'';$sensTable;'';$log;'';$outcomes;'';"Weighted fair value $(V $printedTotal)";'';$json) |
    Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuation.md')
$schedules
$terminal
$saleTable
$workTable
$consTable
$sensTable
$log
$outcomes
"Weighted fair value $(V $printedTotal)"
"Strategic sale weighted effect $(F $dealEffect 4)"
$json
