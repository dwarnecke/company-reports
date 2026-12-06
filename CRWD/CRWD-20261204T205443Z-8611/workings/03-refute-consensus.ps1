$ErrorActionPreference = 'Stop'
$Shares = [decimal]'1.056955521'
$AnnualFY29Revenue = [decimal]'9.328'
$AnnualFY29Income = [decimal]'0.7484'
$QuarterRevenue = [decimal[]]@(1.643, 1.727, 1.823, 1.944, 2.031, 2.077, 2.237, 2.380)
$QuarterIncome = [decimal[]]@(.05374, .04054, .06337, .08415, .1164, .0975, .1309, .1468)
$YearEnd = [datetime]'2027-01-31'
$StubStart = [datetime]'2026-11-01'
$ValuationDate = [datetime]'2026-12-04'
$FullQuarterDays = ($YearEnd - $StubStart).Days + 1
$FirstStub = [decimal](($YearEnd - $ValuationDate).Days) / $FullQuarterDays
$LastStub = 1 - $FirstStub
$QuarterRevenue = $QuarterRevenue + @($AnnualFY29Revenue - $QuarterRevenue[5] - $QuarterRevenue[6] - $QuarterRevenue[7])
$QuarterIncome = $QuarterIncome + @($AnnualFY29Income - $QuarterIncome[5] - $QuarterIncome[6] - $QuarterIncome[7])
$Models = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-stage-3.csv'))
$Consensus = @()
$Gaps = @()
for ($Period = 1; $Period -le 2; $Period++) {
    $Start = ($Period - 1) * 4
    $Revenue = $QuarterRevenue[$Start] * $FirstStub + $QuarterRevenue[$Start + 4] * $LastStub
    $Income = $QuarterIncome[$Start] * $FirstStub + $QuarterIncome[$Start + 4] * $LastStub
    for ($Index = $Start + 1; $Index -lt $Start + 4; $Index++) {
        $Revenue += $QuarterRevenue[$Index]
        $Income += $QuarterIncome[$Index]
    }
    $RevenueKey = "Revenue$Period"
    $IncomeKey = "NI$Period"
    [decimal]$WeightedRevenue = 0
    [decimal]$WeightedIncome = 0
    foreach ($Model in $Models) {
        if ($Model.ID -ne 'F') {
            $WeightedRevenue += [decimal]$Model.P * [decimal]$Model.$RevenueKey
            $WeightedIncome += [decimal]$Model.P * [decimal]$Model.$IncomeKey
        }
    }
    $MostLikely = $Models | Sort-Object { [decimal]$_.P } -Descending | Select-Object -First 1
    $ARevenue = [decimal]$MostLikely.$RevenueKey
    $AIncome = [decimal]$MostLikely.$IncomeKey
    $Consensus += [pscustomobject]@{Period=$Period; Series='Consensus'; Revenue=$Revenue; Income=$Income; EPS=$Income/$Shares}
    $Consensus += [pscustomobject]@{Period=$Period; Series='Probability weighted'; Revenue=$WeightedRevenue; Income=$WeightedIncome; EPS=$WeightedIncome/$Shares}
    $Consensus += [pscustomobject]@{Period=$Period; Series=$MostLikely.Name; Revenue=$ARevenue; Income=$AIncome; EPS=$AIncome/$Shares}
    $Gap = $Income - $AIncome
    $Scale = ($Revenue - $ARevenue) * ($AIncome / $ARevenue)
    $Gaps += [pscustomobject]@{Period=$Period; Gap=$Gap; Scale=$Scale; BasisPlusMargin=$Gap-$Scale}
}
$Consensus | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$Gaps | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-gaps.csv')
"Stub days: $($FullQuarterDays - ($ValuationDate - $StubStart).Days - 1) and $(($ValuationDate - $StubStart).Days + 1)"
"Derived FY29 Q4: revenue $($QuarterRevenue[8]); net income $($QuarterIncome[8])"
$Consensus | Format-Table -AutoSize
$Gaps | Format-Table -AutoSize
