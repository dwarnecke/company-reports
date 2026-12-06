$ErrorActionPreference = 'Stop'
$root=$PSScriptRoot
$annual=Import-Csv (Join-Path $root '02-model-annual.csv')
$segments=Import-Csv (Join-Path $root '02-model-segments.csv')
$summary=Import-Csv (Join-Path $root '02-model-summary.csv')
$terminal=Import-Csv (Join-Path $root '02-model-terminal.csv')
$evidence=Import-Csv (Join-Path $root '02-model-evidence-tests.csv')
$sens=Import-Csv (Join-Path $root '02-model-sensitivities.csv')

function B($v) { ([decimal]$v/1000).ToString('0.00') }
function N($v) { ([decimal]$v).ToString('0.00') }
function P($v) { ([decimal]$v*100).ToString('0.00')+'%' }
function Row([object[]]$cells) { '| '+($cells -join ' | ')+' |' }

$lines = foreach ($res in $summary | Where-Object ID -ne E) {
    ''
    '### '+$res.ID+' — '+$res.Name
    ''
    '| P | Sales | Gross profit | Demand | Overhead | EBIT margin | Interest / cash tax / NI to common | D&A | Capex | ΔWC | Net borrow | Owner CF | PV |'
    '|---:|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|'
    foreach ($r in $annual | Where-Object ID -eq $res.ID) {
        Row @($r.Period,(B $r.Revenue),(B $r.Gross),(B $r.Demand),(B $r.Overhead),(P $r.OpMargin),((B $r.Interest)+' / '+(B $r.CashTax)+' / '+(B $r.NICommon)),(B $r.DA),(B $r.Capex),(B $r.WCInvestment),(B $r.NetBorrow),(B $r.OwnerCF),(B $r.PV))
    }
    ''
    '| P | NA | EMEA | China | APLA | Converse | Global / Corp | Working capital | PP&E | Assets | Op. liabilities | Debt | Equity |'
    '|---:|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|'
    foreach ($r in $annual | Where-Object ID -eq $res.ID) {
        $seg=@($segments | Where-Object { $_.ID -eq $r.ID -and $_.Period -eq $r.Period })
        Row @($r.Period,(B $seg[0].Sales),(B $seg[1].Sales),(B $seg[2].Sales),(B $seg[3].Sales),(B $seg[4].Sales),((B $seg[5].Sales)+' / '+(B $seg[6].Sales)),(B $r.WorkingCapital),(B $r.PPE),(B $r.Assets),(B $r.OperatingLiabilities),(B $r.ClosingDebt),(B $r.Equity))
    }
}
$lines | Set-Content -Encoding UTF8 (Join-Path $root '02-model-schedules.md')
$weightedValue = [decimal]0
foreach ($row in $summary) { $weightedValue += [decimal]$row.Weighted }
$results = @(
    '| ID | P1 | P5 | P10 | P10 growth | P10 EBIT | PV annual | PV terminal | Unfloored | Price |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($s in $summary) {
        Row @($s.ID,(B $s.P1),(B $s.P5),(B $s.P10),(P $s.P10Growth),(P $s.P10Margin),(B $s.PVAnnual),(B $s.PVTerminal),(N $s.Unfloored),(N $s.PerShare))
    }
    ''
    '| ID | Sales | EBIT | Interest | NOPAT | Net income | Reinvest | Net borrowing | Owner CF | Terminal value | PV | R | Reinvestment % |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($t in $terminal) {
        Row @($t.ID,(B $t.Sales),(B $t.EBIT),(B $t.Interest),(B $t.NOPAT),(B $t.NetIncome),(B $t.NetInvestment),(B $t.NetBorrow),(B $t.OwnerCF),(B $t.Value),(B $t.PV),(P $t.R),(P $t.ReinvestmentRate))
    }
    ''
    '| ID | Base | −100 bp | +100 bp | No net borrowing | Hold P8 ratios |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($r in $sens) {
        Row @($r.ID,(N $r.Base),(N $r.Minus100bp),(N $r.Plus100bp),(N $r.WithoutNewBorrowing),(N $r.PrefadeRatios))
    }
    ''
    '| Assumption | Low | High | Value at low | Value at high | Difference |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($r in $evidence) {
        Row @($r.Assumption,$r.Low,$r.High,(N $r.WeightedLow),(N $r.WeightedHigh),(N $r.Span))
    }
    ''
    'Weighted: '+(N $weightedValue)
    'FY2026 cash tax rate adjusted for both disclosed cash payments: '+(P (([decimal]1270-268-260)/3900))
)
$results | Set-Content -Encoding UTF8 (Join-Path $root '02-model-valuation-tables.md')
$results


