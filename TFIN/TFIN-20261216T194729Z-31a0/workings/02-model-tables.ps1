# Read exact decimal outputs and render reproducible reporting tables.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$source = Join-Path $PSScriptRoot '02-model-results.json'
$result = Get-Content -LiteralPath $source -Raw | ConvertFrom-Json
$fmt = [System.Globalization.CultureInfo]::InvariantCulture
function N($x) { [decimal]::Round([decimal]$x,1).ToString('F1',$fmt) }
function V($x) { [decimal]::Round([decimal]$x,2).ToString('F2',$fmt) }
function P($x) { [decimal]::Round([decimal]$x*100d,2).ToString('F2',$fmt)+'%' }
function Row($cells) { '| '+($cells -join ' | ')+' |' }
$output = foreach ($outcome in $result.Outcomes) {
    if (-not $outcome.Rows) { continue }
    ''
    '### '+$outcome.ID+' — '+$outcome.Name
    ''
    '| P | Bank | Factor | Pay | Data | Revenue | Opex | Credit | Operating profit / margin | Parent interest | Tax | Net to common |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($r in $outcome.Rows) {
        Row @($r.Year,(N $r.Bank),(N $r.Factoring),(N $r.Payments),(N $r.Intelligence),(N $r.Revenue),(N $r.Opex),(N $r.Provision),
            ((N $r.Operating)+' / '+(P $r.OpMargin)),(N $r.ParentInterest),(N $r.Tax),(N $r.Net))
    }
    ''
    '| P | Gross loans | ACL | Liquid assets | PP&E + software | Goodwill + acquired intangibles | Other assets | Assets | Deposits | Other liab. | Debt | Common | CET1 proxy |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($r in $outcome.Rows) {
        Row @($r.Year,(N $r.GrossLoans),(N $r.ACL),(N $r.Liquidity),(N ([decimal]$r.PPE+[decimal]$r.Software)),
            (N ([decimal]$r.Goodwill+[decimal]$r.Intangibles)),(N $r.OtherAssets),(N $r.Assets),(N $r.Deposits),(N $r.OtherLiab),
            (N $r.Debt),(N $r.Common),(P $r.CET1Ratio))
    }
    ''
    '| P | D&A | Capex | Working-capital investment | Net funded financial investment | Net borrowing | Owner cash | PV |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($r in $outcome.Rows) {
        Row @($r.Year,(N $r.DA),(N $r.Capex),(N $r.WCInvestment),(N $r.OtherInvestment),(N $r.Borrowing),(N $r.OwnerCF),(N $r.PV))
    }
    ''
    'Covered terminal metrics in USDm with per-share value in USD.'
    '| Terminal revenue | Terminal operating income | NOPAT | Terminal NI common | Reinvestment | Borrowing | Owner cash | Terminal value at P10 | PV of interim | PV of terminal | Unfloored/floored per share |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    Row @((N $outcome.TerminalRevenue),(N $outcome.TerminalOperating),(N $outcome.NOPAT),(N $outcome.TerminalNet),
          (N $outcome.TerminalInvestment),(N $outcome.TerminalBorrow),(N $outcome.TerminalOwner),(N $outcome.TerminalValue),
          (N $outcome.PVFlows),(N $outcome.PVTerminal),((V $outcome.Unfloored)+' / '+(V $outcome.Value)))
}
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding utf8
$evidence = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-range-runs.csv')
$counterfactuals = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$summary = @(
    '| ID | Minus 100 bp | Plus 100 bp | No new borrowing | Pre-fade ratios |'
    '|---|---:|---:|---:|---:|'
    foreach ($entry in $counterfactuals) {
        Row @($entry.ID,(V $entry.Minus100),(V $entry.Plus100),(V $entry.NoBorrow),(V $entry.PreFade))
    }
    ''
    '| ID | Name | Probability | Value |'
    '|---|---|---:|---:|'
    foreach ($entry in $result.Outcomes) { Row @($entry.ID,$entry.Name,(V $entry.Probability),(V $entry.Value)) }
    Row @('','Probability weighted','1.00',(V $result.Weighted))
    ''
    '| Assumption | Base | Low | High | Low value | High value |'
    '|---|---:|---:|---:|---:|---:|'
    foreach ($entry in $evidence) {
        Row @($entry.Assumption,$entry.Base,$entry.Low,$entry.High,(V $entry.LowValue),(V $entry.HighValue))
    }
)
$summary | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-summary-tables.md') -Encoding utf8

# Historical TFIN ROIC, same classification of debt and operating cash as the forecast.
# Triumph 2025/2024 Form 10-K statements of income, key metrics, balance sheets.
$historical = @(
    @{Year='2022'; Pretax=137.004d; Tax=34.693d; ParentInterest=7.874d; AverageEquity=873.9175d; StartDebt=147.559d; EndDebt=148.958d},
    @{Year='2023'; Pretax=52.815d; Tax=11.734d; ParentInterest=9.702d; AverageEquity=855.488d; StartDebt=148.958d; EndDebt=150.418d},
    @{Year='2024'; Pretax=20.468d; Tax=4.378d; ParentInterest=9.347d; AverageEquity=886.900d; StartDebt=150.418d; EndDebt=112.014d},
    @{Year='2025'; Pretax=32.991d; Tax=7.632d; ParentInterest=6.751d; AverageEquity=918.850d; StartDebt=112.014d; EndDebt=112.870d}
)
foreach ($y in $historical) {
    $invested = $y.AverageEquity+($y.StartDebt+$y.EndDebt)/2d
    $opIncome = ($y.Pretax+$y.ParentInterest)*(1d-$y.Tax/$y.Pretax)
    'Historical ROIC {0}: {1} on {2}m' -f $y.Year,(P ($opIncome/$invested)),(V $invested)
}
# ACI Worldwide 2025 10-K, Item 8 consolidated balance sheets and income statement.
$aciInvested = ((1519.078d+817.608d-196.462d)+(1424.327d+924.577d-216.394d))/2d
$aciNopat = 329.914d*(1d-80.012d/306.670d)
'ACI operating ROIC proxy FY25: {0}' -f (P ($aciNopat/$aciInvested))
$first=$result.Outcomes[0]
'Opening IC {0}, common {1}, debt {2}, modeled retained pre-date cash {3}, stub net {4}' -f
    (V $first.Opening.IC),(V $first.Opening.Common),(V $first.Opening.Debt),(V $first.Opening.CashRetained),(V $first.Opening.StubIncome)
$transport26 = (112.867d+5.824d+32.297d+31.824d+7.146d)+$q4.Factoring+$q4.Payments+$q4.Intelligence
'FY27 group {0}, transportation {1}, opex {2}, common NI {3}, EPS {4}; FY26 transportation base {5}; implied growth {6}' -f
    (V $first.Fiscal27Revenue),(V $first.Fiscal27Transport),(V $first.Fiscal27Opex),(V $first.Fiscal27Net),
    (V ([decimal]$first.Fiscal27Net/$shares)),(V $transport26),(P ([decimal]$first.Fiscal27Transport/$transport26-1d))
foreach ($item in $result.Outcomes | Where-Object { $_.Rows }) {
    $spec=$case[$item.ID]
    $row=$item.Rows[9]
    'ID {0}: P5 vs size {1}, P10 vs size {2}, P10 growth {3}, margin {4}, R {5} reinvest {6}, P10 D&A/assets investment {7}/{8}, FY10 cash tax {9}' -f
        $item.ID,(P ([decimal]$item.Rows[4].Revenue/$spec.RefP5-1d)),(P ([decimal]$row.Revenue/$spec.RefP10-1d)),
        (P $item.Growth10),(P $row.OpMargin),(P $item.R),(P $item.ReinvestRate),(V $row.DA),(V $row.TotalInvestment),(V $row.Tax)
}

