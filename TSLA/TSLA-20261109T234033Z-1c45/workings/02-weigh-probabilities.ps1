# Tesla weigh-stage outcome and period checks.
# Probabilities are subjective judgments based only on primary evidence reviewed
# in the research and weigh stages. Owner-cash margins are percentages of revenue.

$ErrorActionPreference = 'Stop'

$valuationDate = [datetime]'2026-11-09'
$tolerance = [decimal]0.000000001

$outcomes = @(
    [pscustomobject]@{ ID='X'; Name='SpaceX Combination'; Probability=[decimal]'0.06'; P1to3Margin='0% to 5% Tesla standalone; post-deal not estimable'; P4to6Margin='Transaction-dependent'; P7to10Margin='Transaction-dependent' }
    [pscustomobject]@{ ID='A'; Name='Physical AI'; Probability=[decimal]'0.22'; P1to3Margin='-3% to 2%'; P4to6Margin='5% to 10%'; P7to10Margin='12% to 18%' }
    [pscustomobject]@{ ID='E'; Name='Energy Leader'; Probability=[decimal]'0.18'; P1to3Margin='-1% to 3%'; P4to6Margin='4% to 8%'; P7to10Margin='7% to 11%' }
    [pscustomobject]@{ ID='C'; Name='Core Electrification'; Probability=[decimal]'0.36'; P1to3Margin='0% to 3%'; P4to6Margin='4% to 7%'; P7to10Margin='5% to 8%' }
    [pscustomobject]@{ ID='O'; Name='Strategic Overreach'; Probability=[decimal]'0.16'; P1to3Margin='-8% to 0%'; P4to6Margin='-5% to 1%'; P7to10Margin='-3% to 2%' }
    [pscustomobject]@{ ID='D'; Name='Financial Distress'; Probability=[decimal]'0.02'; P1to3Margin='Negative'; P4to6Margin='Negative or not meaningful'; P7to10Margin='Not meaningful after restructuring/liquidation' }
)

Write-Output 'Known decimal arithmetic check: 10 / 4'
[decimal]$knownA = 10
[decimal]$knownB = 4
Write-Output ($knownA / $knownB)

$probabilitySum = [decimal](($outcomes | Measure-Object -Property Probability -Sum).Sum)
$difference = [decimal][math]::Abs([double]($probabilitySum - [decimal]1))
if ($difference -gt $tolerance) {
    throw "Probability sum $probabilitySum differs from 1 by $difference"
}
if (($outcomes.ID | Select-Object -Unique).Count -ne $outcomes.Count) {
    throw 'Outcome IDs are not unique.'
}

Write-Output "`nOutcome probability and owner-cash-margin checks"
$outcomes | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
Write-Output "Probability sum=$probabilitySum; difference from 1=$difference; tolerance=$tolerance"

Write-Output "`nTwelve-month period-end tests"
1..10 | ForEach-Object {
    [pscustomobject]@{
        Period = "P$_"
        StartExclusive = $valuationDate.AddYears($_ - 1).ToString('yyyy-MM-dd')
        EndInclusive = $valuationDate.AddYears($_).ToString('yyyy-MM-dd')
    }
} | Format-Table -AutoSize | Out-String -Width 100 | Write-Output

[decimal]$nonDistress = 1 - ($outcomes | Where-Object ID -eq 'D').Probability
[decimal]$nonDistressNonCombination = 1 - ($outcomes | Where-Object ID -in @('D','X') | Measure-Object -Property Probability -Sum).Sum
Write-Output "`nConditional probability diagnostics"
Write-Output "P(SpaceX Combination | no distress)=$((($outcomes | Where-Object ID -eq 'X').Probability) / $nonDistress)"
foreach ($id in @('A','E','C','O')) {
    $p = ($outcomes | Where-Object ID -eq $id).Probability
    Write-Output "P($id | no distress and no SpaceX combination)=$($p / $nonDistressNonCombination)"
}

Write-Output "`nBaseline scaling diagnostics"
[decimal]$ttmRevenue = 103570
[decimal]$ttmOwnerCash = 73
[decimal]$ttmGrossProfit = 19974
[decimal]$ttmEnergyGrossProfit = 3644
[decimal]$ttmFreeCashFlow = 3303
[pscustomobject]@{
    TTMOwnerCashMarginPct = [decimal]100 * $ttmOwnerCash / $ttmRevenue
    TTMEnergyShareOfGrossProfitPct = [decimal]100 * $ttmEnergyGrossProfit / $ttmGrossProfit
    TTMReportedFreeCashFlowMarginPct = [decimal]100 * $ttmFreeCashFlow / $ttmRevenue
} | Format-List | Out-String | Write-Output
