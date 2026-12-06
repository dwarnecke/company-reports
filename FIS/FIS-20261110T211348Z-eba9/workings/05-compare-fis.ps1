# FIS compare-stage calculations
# USD millions except per-share values. Rates are decimals.
# Reuses the independently checked outcome engine from the refute stage.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$priorOutput = . .\04-refute-fis-recompute.ps1

function F2c([decimal]$x) { '{0:N2}' -f $x }

# Decimal arithmetic self-test.
$compareTest = (D '9.00') / (D '4.00')
if ($compareTest -ne (D '2.25')) { throw 'Compare-stage decimal test failed.' }

# S&P Global consensus redistributed by Simply Wall St, page updated 2026-11-10.
# "Earnings" is GAAP net income. FY2026 actual 9M amounts are removed so only
# post-valuation Q4 cash-period earnings enter P1.
$consensus = [ordered]@{
    FY2026Revenue = D '13485'; FY2026NetIncome = D '2973'
    FY2027Revenue = D '13623'; FY2027NetIncome = D '1445'
    FY2028Revenue = D '14011'; FY2028NetIncome = D '1854'
}
$actual9MRevenue = D '10126'
$actual9MNetIncome = D '2954'
$daysQ4AfterValuation = D '51'
$daysQ4 = D '92'
$daysJanToNov10NonLeap = D '314'
$daysNonLeapYear = D '365'
$daysJanToNov10Leap = D '315'
$daysLeapYear = D '366'

$consensusP1Revenue = (($consensus.FY2026Revenue-$actual9MRevenue)*$daysQ4AfterValuation/$daysQ4) + ($consensus.FY2027Revenue*$daysJanToNov10NonLeap/$daysNonLeapYear)
$consensusP1NI = (($consensus.FY2026NetIncome-$actual9MNetIncome)*$daysQ4AfterValuation/$daysQ4) + ($consensus.FY2027NetIncome*$daysJanToNov10NonLeap/$daysNonLeapYear)
$consensusP2Revenue = ($consensus.FY2027Revenue*($daysNonLeapYear-$daysJanToNov10NonLeap)/$daysNonLeapYear) + ($consensus.FY2028Revenue*$daysJanToNov10Leap/$daysLeapYear)
$consensusP2NI = ($consensus.FY2027NetIncome*($daysNonLeapYear-$daysJanToNov10NonLeap)/$daysNonLeapYear) + ($consensus.FY2028NetIncome*$daysJanToNov10Leap/$daysLeapYear)

function Weighted-ModelPeriod([int]$Index) {
    $rev=D '0'; $ni=D '0'
    foreach ($o in $outcomes) {
        $rev += $o.Probability*$new[$o.Id].Rows[$Index].Revenue
        $ni += $o.Probability*$new[$o.Id].Rows[$Index].NI
    }
    [pscustomobject]@{Revenue=$rev;NI=$ni;EPS=$ni/$shares}
}
$weightedP1=Weighted-ModelPeriod 0
$weightedP2=Weighted-ModelPeriod 1
$o2P1=$new.O2.Rows[0]
$o2P2=$new.O2.Rows[1]

# Gap decomposition: consensus minus O2. Both sides use GAAP net income and the
# same share count, so the identifiable basis difference is zero. Any unknown
# consensus treatment (including excess-cash interest) is inseparable and stays
# in the margin residual.
function Gap-Decomposition([decimal]$cRev,[decimal]$cNI,[pscustomobject]$row) {
    $gap=$cNI-$row.NI
    $basis=D '0'
    $scale=($cRev-$row.Revenue)*($row.NI/$row.Revenue)
    $margin=$gap-$basis-$scale
    [pscustomobject]@{Gap=$gap;Basis=$basis;Scale=$scale;Margin=$margin}
}
$gapP1=Gap-Decomposition $consensusP1Revenue $consensusP1NI $o2P1
$gapP2=Gap-Decomposition $consensusP2Revenue $consensusP2NI $o2P2

# Direct-NI-only diagnostic effect of substituting consensus NI for O2 in P1/P2.
$df1=(D '1')+$newRate
$df2=$df1*$df1
$o2ConsensusNIEffect=(($gapP1.Gap/$df1)+($gapP2.Gap/$df2))/$shares
$weightedConsensusNIEffect=(D '0.53')*$o2ConsensusNIEffect

# Outside adjusted EPS series from QDD (not comparable to GAAP model NI).
# Q1-Q3 actual adjusted EPS were 1.36, 1.48 and 1.61.
$adjustedFY2026=D '5.99'; $adjustedFY2027=D '5.88'; $adjustedFY2028=D '6.44'
$actual9MAdjustedEPS=(D '1.36')+(D '1.48')+(D '1.61')
$adjustedP1EPS=(($adjustedFY2026-$actual9MAdjustedEPS)*$daysQ4AfterValuation/$daysQ4)+($adjustedFY2027*$daysJanToNov10NonLeap/$daysNonLeapYear)
$adjustedP2EPS=($adjustedFY2027*($daysNonLeapYear-$daysJanToNov10NonLeap)/$daysNonLeapYear)+($adjustedFY2028*$daysJanToNov10Leap/$daysLeapYear)

# SweetValueLab diagnostic bridge. Its method is FCFF/WACC; applying its WACC
# to this run's equity cash flow is intentionally only a one-convention bridge.
$outsideWACC=D '0.0588'
$weightedOutsideRate=D '0'
foreach ($o in $outcomes) { $weightedOutsideRate += $o.Probability*(Invoke-DCF $o $outsideWACC).Value }

# Change all operating outcomes' terminal growth to the outside method's 2.5%.
$weightedG25=D '0'
foreach ($o in $outcomes) {
    $savedG=$o.G
    if ($o.Restructure -eq 0) { $o.G=D '0.025' }
    $weightedG25 += $o.Probability*(Invoke-DCF $o $newRate).Value
    $o.G=$savedG
}

# Change the diluted count from 516.470244m to the outside page's rounded 520m.
$outsideShares=D '520'
$weightedShares520=$weightedNew*$shares/$outsideShares

# Five-year explicit horizon using each outcome's P5 state and then the same
# terminal owner-cash formula. This changes only the horizon/terminalization date.
function Value-FiveYear([pscustomobject]$o) {
    $m=$new[$o.Id]
    $pv=D '0'
    foreach ($row in $m.Rows[0..4]) { $pv += $row.PV }
    $pvTerminal=D '0'
    if ($o.Restructure -eq 0) {
        $last=$m.Rows[4]
        $termRev=$last.Revenue*((D '1')+$o.G)
        $termEbitda=$termRev*$last.Margin
        $termDA=$termRev*$last.DARatio
        $termOp=$termEbitda-$termDA
        $termInterest=$last.Debt*$o.Interest[4]
        $termPretax=$termOp-$termInterest
        $termTax=if ($termPretax -gt 0) { $termPretax*$o.Tax[4] } else { D '0' }
        $termNI=$termPretax-$termTax
        $termCapex=$termRev*$last.CapexRatio
        $termWC=$last.WC*$o.G
        $termOther=$termRev*$o.TermOther
        $termNetInv=$termCapex-$termDA+$termWC+$termOther
        $termNB=$L*$termNetInv
        $termOwner=$termNI+$termDA-$termCapex-$termWC-$termOther+$termNB
        $pvTerminal=($termOwner/($newRate-$o.G))/$last.DF
    }
    $asset=if ($o.AddCash) { $excessAssets } else { D '0' }
    $unfloored=$pv+$pvTerminal+$asset
    if ($unfloored -lt 0) { return D '0' }
    $unfloored/$shares
}
$weightedFiveYear=D '0'
foreach ($o in $outcomes) { $weightedFiveYear += $o.Probability*(Value-FiveYear $o) }

# QDD cash discrepancy: its $1,039m equals filed cash $740m plus $299m of
# settlement deposits. Treating the latter as distributable would add $299m.
$settlementDepositMisclassification=D '299'
$cashPerShareEffect=$settlementDepositMisclassification/$shares
$cashWeightedEffect=(D '0.98')*$cashPerShareEffect

# Direct substitutions are reported only to size outside-model differences;
# they are not bridges and are never applied.
$sweetValueDirectEffect=(D '47.77')-$weightedNew
$morningstarSecondaryDirectEffect=(D '61.00')-$weightedNew
$glsDcfDirectEffect=(D '86.63')-$weightedNew

Write-Output ("Decimal self-test: 9 / 4 = {0}" -f (F2c $compareTest))
Write-Output '|Period|Series|Revenue|Net income|EPS|'
Write-Output '|---|---|---:|---:|---:|'
Write-Output ('|P1|S&P GAAP consensus rebased|{0:N1}|{1:N1}|{2}|' -f $consensusP1Revenue,$consensusP1NI,(F2c ($consensusP1NI/$shares)))
Write-Output ('|P1|Probability-weighted model|{0:N1}|{1:N1}|{2}|' -f $weightedP1.Revenue,$weightedP1.NI,(F2c $weightedP1.EPS))
Write-Output ('|P1|O2 Sticky plateau|{0:N1}|{1:N1}|{2}|' -f $o2P1.Revenue,$o2P1.NI,(F2c ($o2P1.NI/$shares)))
Write-Output ('|P2|S&P GAAP consensus rebased|{0:N1}|{1:N1}|{2}|' -f $consensusP2Revenue,$consensusP2NI,(F2c ($consensusP2NI/$shares)))
Write-Output ('|P2|Probability-weighted model|{0:N1}|{1:N1}|{2}|' -f $weightedP2.Revenue,$weightedP2.NI,(F2c $weightedP2.EPS))
Write-Output ('|P2|O2 Sticky plateau|{0:N1}|{1:N1}|{2}|' -f $o2P2.Revenue,$o2P2.NI,(F2c ($o2P2.NI/$shares)))
Write-Output '|Period|NI gap consensus-O2|Basis|Scale|Margin residual|'
Write-Output '|---|---:|---:|---:|---:|'
Write-Output ('|P1|{0:N1}|{1:N1}|{2:N1}|{3:N1}|' -f $gapP1.Gap,$gapP1.Basis,$gapP1.Scale,$gapP1.Margin)
Write-Output ('|P2|{0:N1}|{1:N1}|{2:N1}|{3:N1}|' -f $gapP2.Gap,$gapP2.Basis,$gapP2.Scale,$gapP2.Margin)
Write-Output ("Direct-NI-only O2 value effect {0}; weighted effect {1}" -f (F2c $o2ConsensusNIEffect),(F2c $weightedConsensusNIEffect))
Write-Output ("Adjusted EPS diagnostic P1 {0}, P2 {1}" -f (F2c $adjustedP1EPS),(F2c $adjustedP2EPS))
Write-Output '|Bridge convention|Diagnostic value|Effect vs 63.18|'
Write-Output '|---|---:|---:|'
Write-Output ('|SweetValueLab 5.88% WACC applied to equity cash flows|{0}|{1}|' -f (F2c $weightedOutsideRate),(F2c ($weightedOutsideRate-$weightedNew)))
Write-Output ('|Explicit horizon 10 years to 5 years|{0}|{1}|' -f (F2c $weightedFiveYear),(F2c ($weightedFiveYear-$weightedNew)))
Write-Output ('|All terminal growth rates to 2.5%|{0}|{1}|' -f (F2c $weightedG25),(F2c ($weightedG25-$weightedNew)))
Write-Output ('|Diluted shares 516.470244m to 520m|{0}|{1}|' -f (F2c $weightedShares520),(F2c ($weightedShares520-$weightedNew)))
Write-Output ("Settlement-deposit cash misclassification: per outcome effect {0}; weighted {1}" -f (F2c $cashPerShareEffect),(F2c $cashWeightedEffect))
Write-Output ("Direct outside-value substitutions vs 63.18: SweetValueLab {0}; Morningstar secondary {1}; GLS DCF {2}" -f (F2c $sweetValueDirectEffect),(F2c $morningstarSecondaryDirectEffect),(F2c $glsDcfDirectEffect))
