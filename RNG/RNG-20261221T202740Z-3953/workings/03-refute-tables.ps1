$ErrorActionPreference = 'Stop'
$consensusFiscal = @(
    @{ Sales=2782.0; Income=294.0 },
    @{ Sales=2909.0; Income=377.2 }
)
$consensusQ4 = @(
    @{ Sales=677.0; Income=55.84 },
    @{ Sales=707.3; Income=79.15 }
)
$consensus28NineMonths = @{ Sales=@(708.3,718.0,732.5); Income=@(77.31,84.07,93.34) }
$consensusEbt = @{ Fiscal27=312.4; Fiscal28=497.0; Q426=77.15; Q427=90.42 }
$outsideDcf = 81.69
$outsideShares = 83.924
$culture = [Globalization.CultureInfo]::InvariantCulture

. (Join-Path $PSScriptRoot '03-refute-rebuild.ps1')

function Number-Text([double]$Value,[string]$Format='F2') { $Value.ToString($Format,$culture) }
function New-Table([string]$Title,[string[]]$Columns) {
    "## $Title"
    ''
    '| ' + ($Columns -join ' | ') + ' |'
    '| ' + (($Columns | ForEach-Object {'---'}) -join ' | ') + ' |'
}
function Table-Row([object[]]$Cells) { '| ' + ($Cells -join ' | ') + ' |' }
function Exact-Weighted($Cases) {
    ($Cases.Values | ForEach-Object { $_.Probability*$_.Value } | Measure-Object -Sum).Sum
}

$finalCases = $stages.Final
$operatingCases = @($finalCases.Values | Where-Object ID -ne 'D')
$operatingProbability = ($operatingCases | Measure-Object Probability -Sum).Sum
$consensusQ4 += @{
    Sales=$consensusFiscal[1].Sales - ($consensus28NineMonths.Sales | Measure-Object -Sum).Sum
    Income=$consensusFiscal[1].Income - ($consensus28NineMonths.Income | Measure-Object -Sum).Sum
}
$consensus = for ($i=0; $i -lt $consensusFiscal.Count; $i++) {
    $consSales = $consensusFiscal[$i].Sales+$stubWeight*($consensusQ4[$i].Sales-$consensusQ4[$i+1].Sales)
    $consIncome = ($consensusFiscal[$i].Income+$stubWeight*($consensusQ4[$i].Income-$consensusQ4[$i+1].Income))*(1-$prefFraction)
    $modelSales = 0.0
    $modelIncome = 0.0
    foreach ($case in $operatingCases) {
        $modelSales += $case.Rows[$i].Revenue*$case.Probability/$operatingProbability
        $modelIncome += $case.Rows[$i].BookNI*$case.Probability/$operatingProbability
    }
    [pscustomobject]@{ Period=$i+1; Series='Rebased consensus'; Sales=$consSales; Income=$consIncome; EPS=$consIncome/$commonShares }
    [pscustomobject]@{ Period=$i+1; Series='Weighted model, going concerns'; Sales=$modelSales; Income=$modelIncome; EPS=$modelIncome/$commonShares }
    [pscustomobject]@{ Period=$i+1; Series='Cloud Migration'; Sales=$finalCases.C.Rows[$i].Revenue; Income=$finalCases.C.Rows[$i].BookNI; EPS=$finalCases.C.Rows[$i].BookNI/$commonShares }
}

$schedules = @(
    New-Table 'Annual owner cash flow (USD millions)' (@('Period') + @($operatingCases.ID))
    for ($i=0; $i -lt 10; $i++) {
        Table-Row (@($i+1) + @($operatingCases | ForEach-Object { Number-Text $_.Rows[$i].OwnerCash }))
    }
    ''
    New-Table 'Annual net borrowing (USD millions)' (@('Period') + @($operatingCases.ID))
    for ($i=0; $i -lt 10; $i++) {
        Table-Row (@($i+1) + @($operatingCases | ForEach-Object { Number-Text $_.Rows[$i].Borrowing }))
    }
    ''
    New-Table 'Restated Partner Pipeline Loss (USD millions)' @('P','EX','Native CX','Resale CX','AI','Other','Cost of sales','R&D','Sales and marketing','G&A','EBIT','Interest','Cash tax','Book NI to common')
    foreach ($row in $finalCases.P.Rows) {
        Table-Row (@($row.Period) + @('EX','Native','Resale','AI','Other','COGS','RAndD','SalesMarketing','GAndA','EBIT','Interest','CashTax','BookNI' | ForEach-Object { Number-Text $row.$_ }))
    }
    ''
    New-Table 'Restated Partner Pipeline Loss investment and capital (USD millions)' @('P','Capex','D&A','Change in working capital','Other investment','Net investment','Book impairment','Closing operating capital','Closing debt','Closing equity')
    foreach ($row in $finalCases.P.Rows) {
        Table-Row (@($row.Period) + @('Capex','DA','DeltaNWC','OtherInvestment','Investment','Impairment','Capital','Debt','Equity' | ForEach-Object { Number-Text $row.$_ }))
    }
    ''
    New-Table 'Revised terminal and valuation bridges (USD millions)' @('ID','P10 EBIT margin','P11 net investment','P11 borrowing','P11 owner cash','PV annual','PV terminal','PV preferred deduction')
    foreach ($case in $operatingCases) {
        $val=$case.Valuation
        Table-Row (@($case.ID,(Number-Text $case.Rows[-1].Margin 'P2')) + @('TerminalInvestment','TerminalBorrowing','TerminalCash','AnnualPV','TerminalPV','PreferredPV' | ForEach-Object { Number-Text $val.$_ }))
    }
    ''
    New-Table 'Guidance bridge and research size checks (USD millions)' @('ID','P1 sales','P1 GAAP margin','P5 sales','P5 difference','P10 sales','P10 difference')
    foreach ($case in $operatingCases) {
        $originalPath = $paths[$case.ID]
        Table-Row @($case.ID,(Number-Text $case.Rows[0].Revenue),(Number-Text $case.Rows[0].Margin 'P2'),
            (Number-Text $case.Rows[4].Revenue),(Number-Text ($case.Rows[4].Revenue/$originalPath.Research5-1) 'P2'),
            (Number-Text $case.Rows[9].Revenue),(Number-Text ($case.Rows[9].Revenue/$originalPath.Research10-1) 'P2'))
    }
)
$schedules | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
$operatingCases | ForEach-Object { $_.Rows } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation -Encoding UTF8

$changeStages = @(
    @{ Finding='F1'; Before='Original'; After='Claims' },
    @{ Finding='F2'; Before='Claims'; After='Swap' },
    @{ Finding='F3'; Before='Swap'; After='Partner' },
    @{ Finding='F14'; Before='Partner'; After='Impairment' },
    @{ Finding='F16'; Before='Impairment'; After='Guidance' },
    @{ Finding='F17'; Before='Guidance'; After='Final' }
)
$tables = @(
    New-Table 'Workings' @('Outcome','Modeled value','Independently recomputed and corrected value')
    foreach ($case in $finalCases.Values) { Table-Row @($case.ID,(Number-Text $printedBase[$case.ID]),(Number-Text $case.Value)) }
    ''
    New-Table 'Consensus' @('Period','Series','Revenue','Net income','EPS')
    foreach ($row in $consensus) { Table-Row @($row.Period,$row.Series,(Number-Text $row.Sales),(Number-Text $row.Income),(Number-Text $row.EPS)) }
    ''
    New-Table 'Sensitivities' @('ID','Base minus 100 bp','Base plus 100 bp','Without new borrowing','Ratios held at the peak margin')
    foreach ($case in $finalCases.Values) {
        Table-Row (@($case.ID) + @('Minus','Plus','NoDebt','Peak' | ForEach-Object { Number-Text $case.$_ }))
    }
    ''
    New-Table 'Change log' @('Finding','ID','Probability before -> after','Value before -> after')
    foreach ($change in $changeStages) {
        $before=$stages[$change.Before]; $after=$stages[$change.After]
        foreach ($case in $after.Values) {
            $old=$before[$case.ID]
            if ([math]::Abs($case.Value-$old.Value) -lt 0.0000001 -and $case.Probability -eq $old.Probability) { continue }
            Table-Row @($change.Finding,$case.ID,((Number-Text $old.Probability)+' -> '+(Number-Text $case.Probability)),
                ((Number-Text $old.Value 'F4')+' -> '+(Number-Text $case.Value 'F4')))
        }
    }
    ''
    New-Table 'Outcome table' @('ID','Name','Probability','Per-share value')
    foreach ($case in $finalCases.Values) { Table-Row @($case.ID,$case.Name,(Number-Text $case.Probability),('$'+(Number-Text $case.Value))) }
    ''
    '**Weighted fair value: $' + (Number-Text (Get-PrintedWeighted $finalCases)) + ' per share.**'
)

$jsonLines = @(
    '['
    $index=0
    foreach ($case in $finalCases.Values) {
        $index++
        $comma = ''
        if ($index -lt $finalCases.Count) { $comma = ',' }
        '  {"name": "' + $case.Name + '", "probability": ' + (Number-Text $case.Probability) + ', "fair_value": ' + (Number-Text $case.Value) + '}' + $comma
    }
    ']'
)
$jsonObjects = ConvertFrom-Json ($jsonLines -join "`n")
$roundTripProbability = [decimal]0
$roundTripWeighted = [decimal]0
$index=0
foreach ($case in $finalCases.Values) {
    $entry = $jsonObjects[$index++]
    if ($entry.name -cne $case.Name -or [decimal]$entry.probability -ne [decimal]$case.Probability -or
        [decimal]$entry.fair_value -ne [decimal][math]::Round($case.Value,2) -or @($entry.PSObject.Properties.Name).Count -ne 3) {
        throw "JSON failed $($case.ID)"
    }
    $roundTripProbability += [decimal]$entry.probability
    $roundTripWeighted += [decimal]$entry.probability*[decimal]$entry.fair_value
}
if ($jsonObjects.Count -ne $finalCases.Count -or $roundTripProbability -ne 1 -or $roundTripWeighted -ne (Get-PrintedWeighted $finalCases)) {
    throw 'Printed outcome check failed'
}
$tables | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-tables.md') -Encoding UTF8
[IO.File]::WriteAllLines((Join-Path $PSScriptRoot '03-refute-outcomes.json'),$jsonLines)
foreach ($change in $changeStages) {
    '{0}: weighted change from printed outcomes {1:+0.0000;-0.0000;0.0000}; weighted change at full precision {2:+0.0000;-0.0000;0.0000}' -f `
        $change.Finding,((Get-PrintedWeighted $stages[$change.After])-(Get-PrintedWeighted $stages[$change.Before])),
        ((Exact-Weighted $stages[$change.After])-(Exact-Weighted $stages[$change.Before]))
}
$uncappedWeighted=0.0
foreach ($case in $operatingCases) {
    $uncappedWeighted+=$case.Probability*(Price-Operations $case.Rows 'Final' $r $false $true).Value
}
'Full-precision base {0:F6}; uncapped terminal funding with modeled closing debt interest {1:F6}' -f (Exact-Weighted $finalCases),$uncappedWeighted
'Outside DCF on 87.401901m shares: ${0:F2}; 2028 inferred Q4 sales {1:F2}; inferred Q4 net income {2:F2}' -f `
    ($outsideDcf*$outsideShares/$commonShares),$consensusQ4[2].Sales,$consensusQ4[2].Income
$consensusPeriod1Ebt=$consensusEbt.Fiscal27+$stubWeight*($consensusEbt.Q426-$consensusEbt.Q427)
$weightedPeriod1Ebt=$consensus[1].Income/((1-$prefFraction)*(1-$normalTaxRate))
'P1 consensus pretax {0:F2}, weighted model pretax {1:F2}, consensus implied P1 and FY28 tax {2:P2}/{3:P2}; corrected stub SBC reduction {4:F3}' -f `
    $consensusPeriod1Ebt,$weightedPeriod1Ebt,(1-$consensus[0].Income/(1-$prefFraction)/$consensusPeriod1Ebt),
    (1-$consensusFiscal[1].Income/$consensusEbt.Fiscal28),(($q4.SBC-$guidedQ4Sbc)*$stubWeight)
'Verified JSON, probabilities {0:F2}, weighted from cents {1:F4}' -f $roundTripProbability,$roundTripWeighted
