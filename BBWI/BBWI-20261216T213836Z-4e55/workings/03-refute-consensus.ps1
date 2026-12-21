$ErrorActionPreference = 'Stop'
# MarketScreener Projected Income Statement, January ending labels 2027, 2028, 2029.
# Keep annual consensus anchored where the separately polled quarters do not add to it.
$shares = [decimal]198.824759
$portion = [decimal]0.41
$annualSales = [decimal[]](7123,7208,7353)
$annualNI = [decimal[]](607.7,526.6,594.3)
$quarterSales = [decimal[]](2655,2701,(7353-1387-1553-1643))
$quarterNI = [decimal[]](312,341.4,([decimal]594.3-[decimal]84.25-[decimal]71.65-[decimal]57.40))
$caseRows = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$caseA = $caseRows[0]
$survivalWeight = [decimal]0.95
$output = foreach ($period in 1..2) {
    $salesField = "P${period}Sales"
    $incomeField = "P${period}NI"
    $csales = $annualSales[$period] + $portion * ($quarterSales[$period-1] - $quarterSales[$period])
    $cni = $annualNI[$period] + $portion * ($quarterNI[$period-1] - $quarterNI[$period])
    $expectedSales = [decimal]0
    $expectedNI = [decimal]0
    foreach ($case in $caseRows) {
        if ($case.ID -eq 'D') { continue }
        $expectedSales += [decimal]$case.$salesField * [decimal]$case.Probability
        $expectedNI += [decimal]$case.$incomeField * [decimal]$case.Probability
    }
    $aSales = [decimal]$caseA.$salesField
    $aIncome = [decimal]$caseA.$incomeField
    $gap = $cni - $aIncome
    $scale = ($csales - $aSales) * $aIncome / $aSales
    [pscustomobject]@{
        Period=$period; ConsensusSales=$csales; ConsensusNI=$cni; ConsensusEPS=$cni/$shares;
        ExpectedSales=$expectedSales; ExpectedNI=$expectedNI; ExpectedEPS=$expectedNI/$shares;
        SurvivalSales=$expectedSales/$survivalWeight; SurvivalNI=$expectedNI/$survivalWeight;
        SurvivalEPS=$expectedNI/$survivalWeight/$shares; ASales=$aSales; ANI=$aIncome; AEPS=$aIncome/$shares;
        Gap=$gap; Scale=$scale; Unallocated=$gap-$scale
    }
}
$output | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$output | Format-List

