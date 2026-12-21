Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

# USD billions except EPS, MarketScreener annual and quarterly projected income statements, retrieved 2026-12-19.
$fiscalRevenue=41.815d,53.729d,66.405d
$fiscalIncome=1.860d,2.617d,3.629d
$publishedEPS=36.6d,51.6d,72.2d
$filedYtdRevenue=29.764d
$filedYtdIncome=1.331d
$quotedQuarterRevenue=11.964d,15.667d
$quotedQuarterIncome=0.5046d,0.881d
$shares=0.050696914d
$daysInQ4=92d
$overhang=12d/$daysInQ4
$brlPerUSD=5.6807d
$bdrPerShare=120d
$btgTargetPerBDR=115d

if (121d/(1.1d*1.1d) -ne 100d) { throw 'Decimal arithmetic check failed' }

# Keep the FY26 and latest 9M realized amounts on the annual consensus basis. FY27 Q4 has its own consensus.
# Infer FY28 Q4 from FY27 Q4's percentage of that year's respective annual forecast.
$quarterRevenue=($fiscalRevenue[0]-$filedYtdRevenue),$quotedQuarterRevenue[1],($quotedQuarterRevenue[1]*$fiscalRevenue[2]/$fiscalRevenue[1])
$quarterIncome=($fiscalIncome[0]-$filedYtdIncome),$quotedQuarterIncome[1],($quotedQuarterIncome[1]*$fiscalIncome[2]/$fiscalIncome[1])
$schedule=Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$values=Import-Csv (Join-Path $PSScriptRoot '03-refute-valuation.csv')
$diagnostics=foreach ($period in 1..2) {
    $rev=$fiscalRevenue[$period]+$overhang*($quarterRevenue[$period-1]-$quarterRevenue[$period])
    $ni=$fiscalIncome[$period]+$overhang*($quarterIncome[$period-1]-$quarterIncome[$period])
    $a=$schedule | Where-Object { $_.ID -eq 'A' -and [int]$_.Period -eq $period }
    $aRev=[decimal]$a.Revenue; $aNI=[decimal]$a.NI
    $probRev=0d; $probNI=0d; $goingWeight=0d
    foreach ($cell in $schedule | Where-Object { [int]$_.Period -eq $period }) {
        $case=$values | Where-Object ID -EQ $cell.ID
        $prob=[decimal]$case.Probability
        $probRev+=$prob*[decimal]$cell.Revenue
        $probNI+=$prob*[decimal]$cell.NI
        $goingWeight+=$prob
    }
    $scale=($rev-$aRev)*$aNI/$aRev
    [pscustomobject]@{ Period=$period; ConsensusRevenue=$rev; ConsensusNI=$ni; ConsensusEPS=$ni/$shares; ARevenue=$aRev; ANI=$aNI; AEPS=$aNI/$shares;
        WeightedRevenue=$probRev; WeightedNI=$probNI; WeightedEPS=$probNI/$shares;
        ConditionalRevenue=$probRev/$goingWeight; ConditionalNI=$probNI/$goingWeight; ConditionalEPS=$probNI/$goingWeight/$shares;
        NIGap=$ni-$aNI; Scale=$scale; UnallocatedBasisAndMargin=$ni-$aNI-$scale }
}
'Q4 revenue {0:F3}, {1:F3}, {2:F3}; Q4 NI {3:F3}, {4:F3}, {5:F3}' -f ($quarterRevenue+$quarterIncome)
'BTG common share diagnostic {0:F2}; BRL 100m tax threshold in USD million {1:F2}' -f ($btgTargetPerBDR*$bdrPerShare/$brlPerUSD),(100d/$brlPerUSD)
'Published FY EPS {0:F2}, {1:F2}, {2:F2}; FY NI/convention shares {3:F2}, {4:F2}, {5:F2}' -f ($publishedEPS+@($fiscalIncome | ForEach-Object {$_/$shares}))
$diagnostics | Format-List
$diagnostics | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
