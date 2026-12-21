# Dollar amounts are USD millions. Use reported principal, consolidated equity including
# preferred and NCI, separately presented redeemable NCI, and balance-sheet cash.
$equity = @([decimal]868.4, [decimal]1017.7, [decimal]1947)
$principal = @([decimal]1772.5, [decimal]2872.5, [decimal]4589)
$cash = @([decimal]455, [decimal]1211.9, [decimal]964)
$redeemable = @([decimal]0, [decimal]0, [decimal]10)
$ebit = @([decimal]115, [decimal]247, [decimal]351)
$illustrativeTax = [decimal]0.25
$gbPurchaseNet = [decimal]2612
$gbNetIncomeHalfYear = [decimal]45
$cfo = @([decimal]642, [decimal]634, [decimal]500, [decimal]346)
$physicalCapex = @(150,135,108,92)
$capitalizedSoftware = @(121,99,65,44)
$residuals = @(11,27,16,9)
$otherIntangible = @(0,0,0,2)
$sbc = @(91,82,65,57)
$forecastInterest = [decimal]306
$forecastPreferredDividend = [decimal]61
$ttmEbit = [decimal]403
$ttmDA = [decimal]537
$expected = [decimal]1.21
$tested = ([decimal]1.1 * [decimal]1.1)
if ($tested -ne $expected) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal arithmetic check: $tested"
$invested = @(0..2 | ForEach-Object { $equity[$_] + $principal[$_] - $cash[$_] + $redeemable[$_] })
[pscustomobject]@{
    InvestedCapitalFY2023 = $invested[0]
    InvestedCapitalFY2024 = $invested[1]
    InvestedCapitalFY2025 = $invested[2]
    FY2024ReportedROICPercent = $ebit[1]*(1-$illustrativeTax)/(($invested[0]+$invested[1])/2)*100
    FY2025ReportedROICPercent = $ebit[2]*(1-$illustrativeTax)/(($invested[1]+$invested[2])/2)*100
    GlobalBlueAnnualizedNetIncomeOnPricePercent = 2*$gbNetIncomeHalfYear/$gbPurchaseNet*100
    TrailingEbitOverNext12MonthsInterest = $ttmEbit/$forecastInterest
    TrailingEbitdaOverNext12MonthsInterestPlusPref = ($ttmEbit+$ttmDA)/($forecastInterest+$forecastPreferredDividend)
} | Format-List
$labels = @('TTM','FY2025','FY2024','FY2023')
0..3 | ForEach-Object {
    $cashAfter = $cfo[$_] - $physicalCapex[$_] - $capitalizedSoftware[$_] - $residuals[$_] - $otherIntangible[$_]
    [pscustomobject]@{ Period=$labels[$_]; OperatingCashAfterListedReinvestment=$cashAfter;
      AfterSbcProxy=$cashAfter-$sbc[$_] }
} | Format-Table -AutoSize
