. (Join-Path $PSScriptRoot '03-refute-inputs.ps1')
$all=Import-Csv .\03-refute-annual.csv
$cases=Import-Csv .\03-refute-terminal.csv
$outcome=Import-Csv .\03-refute-outcomes.csv
$sens=Import-Csv .\03-refute-sensitivities.csv
$bpDollar=foreach ($period in 1..10) {
    $notional=0.0
    $coupon=0.0
    foreach ($note in $Notes) {
        if ($note[0] -eq $period) { $notional+=$note[1]; $coupon+=$note[1]*$note[2] }
    }
    [pscustomobject]@{ Period=$period; ExactCoupon=($coupon/$notional); AnnualInterestDeltaB=($notional*$MaturingCoupon[$period-1]-$coupon) }
}
$pvPower=[math]::Pow(1+$DiscountRate,10)
$discountSpread=$DiscountRate-$TerminalGrowth
$moatValue=0.0
$leverage=26.422/46.275
foreach ($case in $cases) {
    if ($case.R -and [double]$case.R -gt $DiscountRate) {
        $investmentUplift=($TerminalGrowth/$DiscountRate-$TerminalGrowth/[double]$case.R)*[double]$case.NOPAT
        $moatValue+=[double]$case.Probability*$investmentUplift*(1-$leverage)*1000/($DilutedShares*$pvPower*$discountSpread)
    }
}
$weightedSens=[ordered]@{}
foreach ($test in @('Minus100','Plus100','NoBorrow','Peak')) {
    $total=0.0
    foreach ($s in $sens) {
        $matching=$outcome | Where-Object ID -eq $s.ID
        $total+=[double]$s.$test*[double]$matching.Probability
    }
    $weightedSens[$test]=$total
}
$q3Ebit= -5.494+6.452+.068-.102
$q4PerModel=1.208
$p1A=$all | Where-Object { $_.ID -eq 'A' -and $_.Period -eq '1' }
$p2A=$all | Where-Object { $_.ID -eq 'A' -and $_.Period -eq '2' }
# Source-weighted diagnostics. For indicative comparable adjusted EPS use A's
# stub operating path, excluding the shown charges and using issuer tax basis.
$diagnostic=foreach ($p in @($p1A,$p2A)) {
    $cashTax=[double]$p.Tax
    $pretax=([double]$p.EBIT-[double]$p.Interest)
    $adjustedAddbacks=[double]$p.LegacyAmort+[double]$p.Transformation
    $proxyTax=.195*($pretax+$adjustedAddbacks)
    $adjustedProxyNI=[double]$p.NetIncome+$adjustedAddbacks+$cashTax-$proxyTax
    [pscustomobject]@{ P=$p.Period; ModelMargin=([double]$p.Margin); AdjustedNIProxy=$adjustedProxyNI; AdjustedComparableEPS=(1000*$adjustedProxyNI/$DilutedShares) }
}
$bpDollar | Format-Table -AutoSize
$diagnostic | Format-Table -AutoSize
[pscustomobject]@{ Q3NormalizedEBIT=$q3Ebit; Q3NormalizedEbitAnnualized=4*$q3Ebit; Q4Ebit=$q4PerModel; Q3ExPostageRevenue=5.196-.344
    Q4ExPostageRevenue=5.580-.390; Q4CompanyEpsLow=7.20-5.38; Q4CompanyEpsHigh=7.40-5.38
    FY26AdjustedGrowth=(19.680/(21.193-1.389)-1)
    AYear10DebtGrowthToFirstTerminal=([double]($cases | Where-Object ID -eq 'A').TerminalBorrowing/[double]($all | Where-Object { $_.ID -eq 'A' -and $_.Period -eq '10' }).Debt)
    TerminalWeightedMoatValue=$moatValue; MeanMinus100=$weightedSens.Minus100; MeanPlus100=$weightedSens.Plus100
    MeanWithoutNewBorrowing=$weightedSens.NoBorrow; MeanPeak=$weightedSens.Peak
    MaximumAnnualBalanceError=(($all | ForEach-Object { [math]::Abs([double]$_.Check) } | Measure-Object -Maximum).Maximum)
} | Format-List
