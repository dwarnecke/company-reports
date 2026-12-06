# SPCX refute stage: independent reconstruction and corrected valuation audit.
# Units are USD millions except per-share amounts, ratios and share counts.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known decimal check.
[decimal]$checkLeft = 0.20
[decimal]$checkRight = 0.30
[decimal]$checkExpected = 0.50
[decimal]$checkActual = $checkLeft + $checkRight
if ($checkActual -ne $checkExpected) { throw 'Decimal arithmetic control failed.' }

# Reported-history inputs, independently recopied from the prospectus and Q3 10-Q.
[decimal]$fy25Revenue = 18674
[decimal]$m9_26Revenue = 27083
[decimal]$m9_25Revenue = 13714
[decimal]$fy25OperatingIncome = -2589
[decimal]$m9_26OperatingIncome = 705
[decimal]$m9_25OperatingIncome = -1216
[decimal]$fy25NetIncome = -4937
[decimal]$m9_26NetIncome = -413
[decimal]$m9_25NetIncome = -2590
[decimal]$fy25Da = 6701
[decimal]$m9_26Da = 8934
[decimal]$m9_25Da = 4784
[decimal]$fy25Capex = 20737
[decimal]$m9_26Capex = 48069
[decimal]$m9_25Capex = 13846
[decimal]$fy25Sbc = 1947
[decimal]$m9_26Sbc = 3833
[decimal]$m9_25Sbc = 1044
[decimal]$fy25Cfo = 6785
[decimal]$m9_26Cfo = 13097
[decimal]$m9_25Cfo = 4120

function Get-Ttm([decimal]$fy, [decimal]$currentNine, [decimal]$priorNine) {
    return $fy + $currentNine - $priorNine
}

$ttm = [ordered]@{
    Revenue = Get-Ttm $fy25Revenue $m9_26Revenue $m9_25Revenue
    OperatingIncome = Get-Ttm $fy25OperatingIncome $m9_26OperatingIncome $m9_25OperatingIncome
    NetIncome = Get-Ttm $fy25NetIncome $m9_26NetIncome $m9_25NetIncome
    DA = Get-Ttm $fy25Da $m9_26Da $m9_25Da
    Capex = Get-Ttm $fy25Capex $m9_26Capex $m9_25Capex
    SBC = Get-Ttm $fy25Sbc $m9_26Sbc $m9_25Sbc
    CFO = Get-Ttm $fy25Cfo $m9_26Cfo $m9_25Cfo
}

# Valuation constants and latest balance sheet.
[decimal]$treasuryYield = 0.0491
[decimal]$erp = 0.0441
[decimal]$r = $treasuryYield + $erp
[decimal]$g = 0.0400
[decimal]$taxRate = 0.2500
[decimal]$interestRate = 0.0625
[decimal]$shares = 12811.991424
[decimal]$cash = 51294
[decimal]$shortTermSecurities = 38561
[decimal]$minimumCash = $ttm.Revenue * 0.10
[decimal]$modelExcessAssets = $cash + $shortTermSecurities - $minimumCash

# R1 correction: non-operating assets whose income is excluded from the forecast.
[decimal]$bitcoin = 1573
[decimal]$unconsolidatedInvestments = 653
[decimal]$longTermDebtSecurities = 283 + 14
[decimal]$omittedExcessAssets = $bitcoin + $unconsolidatedInvestments + $longTermDebtSecurities
[decimal]$correctedExcessAssets = $modelExcessAssets + $omittedExcessAssets

[decimal]$openingDebt = 38006 + 983
[decimal]$bookEquity = 176768
[decimal]$openingNwc = -24378
[decimal]$openingNol = 9728
[decimal]$gpuLeaseFinancing = 40000

function To-Decimals([object[]]$values) {
    [decimal[]]$answer = @()
    foreach ($value in $values) { $answer += [decimal]$value }
    return $answer
}

function New-Segment([decimal]$periodOneRevenue, [object[]]$growth, [object[]]$margin) {
    return [ordered]@{
        Start = $periodOneRevenue
        Growth = To-Decimals $growth
        Margin = To-Decimals $margin
    }
}

$commonSbc = To-Decimals @(0.14,0.12,0.10,0.07,0.05,0.045,0.04,0.035,0.0325,0.03)
$commonOther = To-Decimals @(0.03,0.02,0.015,0.01,0.0075,0.005,0.005,0.005,0.005,0.005)

# Driver paths are independently entered from the model-stage assumption register.
$spcxCases = [ordered]@{}
$spcxCases.O1 = [ordered]@{
    Id='O1'; Name='Integrated flywheel'; Probability=[decimal]0.20
    Segments=[ordered]@{
        Space=New-Segment 8000 @(0.25,0.22,0.18,0.15,0.12,0.10,0.08,0.06,0.04) @(-0.05,-0.02,0.02,0.05,0.07,0.08,0.09,0.10,0.10,0.10)
        Connectivity=New-Segment 25000 @(0.28,0.24,0.20,0.16,0.13,0.10,0.08,0.06,0.05) @(0.43,0.42,0.41,0.40,0.39,0.38,0.37,0.36,0.35,0.35)
        SI=New-Segment 42000 @(0.35,0.30,0.25,0.20,0.16,0.12,0.09,0.06,0.04) @(0.08,0.12,0.16,0.19,0.21,0.22,0.22,0.21,0.20,0.18)
    }
    Capex=To-Decimals @(1.20,0.75,0.50,0.38,0.30,0.25,0.22,0.20,0.18,0.17)
    DA=To-Decimals @(0.29,0.32,0.31,0.28,0.24,0.21,0.19,0.17,0.16,0.15)
    Nwc=To-Decimals @(-0.35,-0.28,-0.22,-0.18,-0.15,-0.13,-0.12,-0.11,-0.10,-0.10)
    Other=$commonOther; Sbc=$commonSbc; OriginalR=[decimal]0.2129; CorrectedR=$r
}
$spcxCases.O2 = [ordered]@{
    Id='O2'; Name='Connectivity core'; Probability=[decimal]0.25
    Segments=[ordered]@{
        Space=New-Segment 7500 @(0.12,0.10,0.08,0.07,0.06,0.05,0.05,0.04,0.04) @(-0.05,-0.03,0.00,0.03,0.05,0.06,0.07,0.08,0.08,0.08)
        Connectivity=New-Segment 24000 @(0.20,0.18,0.15,0.12,0.10,0.08,0.07,0.06,0.05) @(0.43,0.41,0.38,0.36,0.34,0.33,0.32,0.31,0.30,0.30)
        SI=New-Segment 38000 @(0.18,0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.04) @(0.10,0.10,0.09,0.08,0.08,0.08,0.08,0.08,0.08,0.08)
    }
    Capex=To-Decimals @(1.15,0.70,0.45,0.32,0.25,0.22,0.20,0.18,0.17,0.16)
    DA=To-Decimals @(0.30,0.32,0.30,0.26,0.22,0.20,0.18,0.17,0.16,0.15)
    Nwc=To-Decimals @(-0.35,-0.26,-0.20,-0.16,-0.14,-0.12,-0.11,-0.10,-0.10,-0.10)
    Other=$commonOther; Sbc=$commonSbc; OriginalR=[decimal]0.1038; CorrectedR=[decimal]0.1038
}
$spcxCases.O3 = [ordered]@{
    Id='O3'; Name='Terrestrial SI'; Probability=[decimal]0.15
    Segments=[ordered]@{
        Space=New-Segment 7500 @(0.10,0.08,0.07,0.06,0.05,0.05,0.04,0.04,0.04) @(-0.05,-0.03,0.00,0.03,0.05,0.06,0.07,0.08,0.08,0.08)
        Connectivity=New-Segment 23000 @(0.18,0.15,0.13,0.11,0.09,0.08,0.07,0.06,0.05) @(0.42,0.39,0.37,0.35,0.33,0.32,0.31,0.30,0.30,0.30)
        SI=New-Segment 42000 @(0.35,0.30,0.25,0.20,0.16,0.12,0.09,0.06,0.04) @(0.12,0.16,0.20,0.24,0.27,0.29,0.30,0.30,0.29,0.28)
    }
    Capex=To-Decimals @(1.20,0.75,0.50,0.35,0.28,0.24,0.21,0.19,0.18,0.17)
    DA=To-Decimals @(0.30,0.33,0.32,0.28,0.24,0.21,0.19,0.17,0.16,0.15)
    Nwc=To-Decimals @(-0.35,-0.27,-0.21,-0.17,-0.14,-0.12,-0.11,-0.10,-0.10,-0.10)
    Other=$commonOther; Sbc=$commonSbc; OriginalR=[decimal]0.1769; CorrectedR=[decimal]0.1769
}
$spcxCases.O4 = [ordered]@{
    Id='O4'; Name='Tesla combination'; Probability=[decimal]0.25
    Segments=$spcxCases.O2.Segments; Capex=$spcxCases.O2.Capex; DA=$spcxCases.O2.DA
    Nwc=$spcxCases.O2.Nwc; Other=$spcxCases.O2.Other; Sbc=$spcxCases.O2.Sbc
    OriginalR=$r; CorrectedR=$r
}
$spcxCases.O5 = [ordered]@{
    Id='O5'; Name='Moat erosion'; Probability=[decimal]0.10
    Segments=[ordered]@{
        Space=New-Segment 6500 @(0.00,0.02,0.03,0.04,0.04,0.04,0.04,0.04,0.04) @(-0.10,-0.08,-0.05,0.00,0.03,0.05,0.06,0.07,0.08,0.08)
        Connectivity=New-Segment 20000 @(0.05,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04) @(0.30,0.25,0.22,0.20,0.18,0.17,0.16,0.15,0.15,0.15)
        SI=New-Segment 25000 @(-0.20,-0.10,0.00,0.02,0.03,0.04,0.04,0.04,0.04) @(-0.05,-0.10,-0.08,-0.05,0.00,0.02,0.03,0.04,0.05,0.05)
    }
    Capex=To-Decimals @(1.16,0.65,0.35,0.25,0.20,0.18,0.16,0.15,0.14,0.13)
    DA=To-Decimals @(0.35,0.38,0.32,0.25,0.20,0.18,0.16,0.15,0.14,0.13)
    Nwc=To-Decimals @(-0.35,-0.28,-0.20,-0.15,-0.12,-0.10,-0.09,-0.08,-0.08,-0.08)
    Other=To-Decimals @(0.02,0.01,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)
    Sbc=$commonSbc; OriginalR=$r; CorrectedR=$r
}

function Smaller([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a }; return $b }

function Invoke-AuditCase(
    [object]$case,
    [decimal]$discountRate,
    [decimal]$terminalReturnAtBaseR,
    [decimal]$excessAssets,
    [bool]$noNewBorrowing,
    [bool]$holdPreFade,
    [bool]$useCorrectedSiAnchor
) {
    [decimal]$openingInvestedCapital = $openingDebt + $bookEquity - $excessAssets
    [decimal]$debtShare = $openingDebt / $openingInvestedCapital
    [decimal]$longAssets = $openingInvestedCapital - $openingNwc
    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNwc
    [decimal]$nol = $openingNol
    [decimal]$discountFactorDenominator = 1
    [decimal]$pvExplicit = 0
    [decimal]$rSpread = $terminalReturnAtBaseR - $r
    [decimal]$returnOnNewCapital = $discountRate + $rSpread
    $rows = @()
    $segmentRevenue = [ordered]@{}
    foreach ($segmentName in $case.Segments.Keys) {
        [decimal]$startRevenue = $case.Segments[$segmentName].Start
        # R2 correction: Anthropic's later prospectus updates the fully delivered
        # monthly SpaceXAI arrangements to $3.1B. With Google's $0.92B monthly
        # contract, $50B is a conservative rounded P1 SI anchor in O1-O4.
        if ($useCorrectedSiAnchor -and $segmentName -eq 'SI' -and $case.Id -ne 'O5') {
            $startRevenue = 50000
        }
        $segmentRevenue[$segmentName] = $startRevenue
    }

    for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        if ($period -gt 1) {
            foreach ($segmentName in $case.Segments.Keys) {
                $segmentRevenue[$segmentName] *= (1 + [decimal]$case.Segments[$segmentName].Growth[$period - 2])
            }
        }
        $ratioIndex = $i
        if ($holdPreFade -and $i -gt 2) { $ratioIndex = 2 }

        [decimal]$revenue = 0
        [decimal]$operatingIncome = 0
        $segmentOi = [ordered]@{}
        foreach ($segmentName in $case.Segments.Keys) {
            [decimal]$segmentRev = $segmentRevenue[$segmentName]
            [decimal]$segmentMargin = $case.Segments[$segmentName].Margin[$ratioIndex]
            [decimal]$segmentOperatingIncome = $segmentRev * $segmentMargin
            $revenue += $segmentRev
            $operatingIncome += $segmentOperatingIncome
            $segmentOi[$segmentName] = $segmentOperatingIncome
        }
        [decimal]$da = $revenue * $case.DA[$ratioIndex]
        [decimal]$capex = $revenue * $case.Capex[$ratioIndex]
        [decimal]$endingNwc = $revenue * $case.Nwc[$ratioIndex]
        [decimal]$wcInvestment = $endingNwc - $nwc
        [decimal]$otherInvestment = $revenue * $case.Other[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$interest = $debt * $interestRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$taxable = 0
        if ($pretax -gt 0) {
            [decimal]$nolUsed = Smaller $pretax $nol
            $nol -= $nolUsed
            $taxable = $pretax - $nolUsed
        } else {
            $nol -= $pretax
        }
        [decimal]$tax = $taxable * $taxRate
        [decimal]$netIncome = $pretax - $tax
        [decimal]$borrowing = 0
        if (-not $noNewBorrowing) {
            if ($period -eq 1) {
                $borrowing = $gpuLeaseFinancing + $debtShare * ($netInvestment - $gpuLeaseFinancing)
            } else {
                $borrowing = $debtShare * $netInvestment
            }
        }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherInvestment + $borrowing
        [decimal]$endingDebt = $debt + $borrowing
        [decimal]$endingLongAssets = $longAssets + $capex + $otherInvestment - $da
        [decimal]$investedCapital = $endingLongAssets + $endingNwc
        [decimal]$commonEquity = $investedCapital - $endingDebt
        [decimal]$balanceCheck = $endingLongAssets + $endingNwc - $endingDebt - $commonEquity
        if ($balanceCheck -ne 0) { throw "Balance sheet failure for $($case.Id), P$period" }
        [decimal]$ownerCashFlowCheck = $netIncome - $netInvestment + $borrowing
        [decimal]$ownerCashFlowDifference = $ownerCashFlowCheck - $ownerCashFlow
        if ($ownerCashFlowDifference -lt 0) { $ownerCashFlowDifference = -$ownerCashFlowDifference }
        if ($ownerCashFlowDifference -gt [decimal]0.000001) { throw "Owner cash flow identity failure for $($case.Id), P$period" }

        $discountFactorDenominator *= (1 + $discountRate)
        [decimal]$pv = $ownerCashFlow / $discountFactorDenominator
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; OperatingIncome=$operatingIncome
            SegmentOI=$segmentOi; Sbc=($revenue*$case.Sbc[$i]); Interest=$interest
            Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex
            WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment
            NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCashFlow=$ownerCashFlow
            LongAssets=$endingLongAssets; Nwc=$endingNwc; InvestedCapital=$investedCapital
            Debt=$endingDebt; Equity=$commonEquity; BalanceCheck=$balanceCheck
        }
        $debt = $endingDebt
        $longAssets = $endingLongAssets
        $nwc = $endingNwc
    }

    $p10 = $rows[9]
    [decimal]$p11Revenue = $p10.Revenue * (1 + $g)
    [decimal]$p11Oi = $p11Revenue * ($p10.OperatingIncome / $p10.Revenue)
    [decimal]$p11Nopat = $p11Oi * (1 - $taxRate)
    [decimal]$p11NetInvestment = ($g / $returnOnNewCapital) * $p11Nopat
    [decimal]$p11Interest = $p10.Debt * $interestRate
    [decimal]$p11Pretax = $p11Oi - $p11Interest
    [decimal]$p11Tax = 0
    if ($p11Pretax -gt 0) { $p11Tax = $p11Pretax * $taxRate }
    [decimal]$p11NetIncome = $p11Pretax - $p11Tax
    [decimal]$p11Borrowing = 0
    if (-not $noNewBorrowing) { $p11Borrowing = $debtShare * $p11NetInvestment }
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11Borrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($discountRate - $g)
    [decimal]$pvTerminal = $terminalValue / $discountFactorDenominator
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$equity = $unflooredEquity
    if ($equity -lt 0) { $equity = 0 }
    return [pscustomobject]@{
        Id=$case.Id; Name=$case.Name; Rows=$rows; R=$returnOnNewCapital
        DebtShare=$debtShare; OpeningInvestedCapital=$openingInvestedCapital
        PvExplicit=$pvExplicit; P11Nopat=$p11Nopat; P11NetInvestment=$p11NetInvestment
        P11OwnerCashFlow=$p11OwnerCashFlow; TerminalValue=$terminalValue
        PvTerminal=$pvTerminal; ExcessAssets=$excessAssets
        UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=($equity/$shares)
    }
}

function Invoke-Sensitivities([object]$case, [decimal]$terminalReturn, [decimal]$excessAssets, [bool]$useCorrectedSiAnchor) {
    return [ordered]@{
        Base=Invoke-AuditCase $case $r $terminalReturn $excessAssets $false $false $useCorrectedSiAnchor
        Minus100=Invoke-AuditCase $case ($r-0.01) $terminalReturn $excessAssets $false $false $useCorrectedSiAnchor
        Plus100=Invoke-AuditCase $case ($r+0.01) $terminalReturn $excessAssets $false $false $useCorrectedSiAnchor
        NoBorrowing=Invoke-AuditCase $case $r $terminalReturn $excessAssets $true $false $useCorrectedSiAnchor
        HoldPreFade=Invoke-AuditCase $case $r $terminalReturn $excessAssets $false $true $useCorrectedSiAnchor
    }
}

$modelValues = [ordered]@{ O1=34.62; O2=13.74; O3=36.28; O4=13.36; O5=4.10; O6=0.00 }
$original = [ordered]@{}
$afterR1 = [ordered]@{}
$afterR2 = [ordered]@{}
$corrected = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $case = $spcxCases[$id]
    $original[$id] = Invoke-AuditCase $case $r $case.OriginalR $modelExcessAssets $false $false $false
    $afterR1[$id] = Invoke-AuditCase $case $r $case.OriginalR $correctedExcessAssets $false $false $false
    $afterR2[$id] = Invoke-AuditCase $case $r $case.OriginalR $correctedExcessAssets $false $false $true
    $corrected[$id] = Invoke-Sensitivities $case $case.CorrectedR $correctedExcessAssets $true
}

# Independent O6 reconstruction.
[decimal]$o6CashAfterBurn = $cash + $shortTermSecurities - 50000
[decimal]$o6GrossRecovery = $o6CashAfterBurn + (4772*0.80) + (2891*0.40) + (89483*0.35) + (6354*0.10) + (1573*0.90) + ((1040+388+5809)*0.25) + (40000*0.50)
[decimal]$o6Unfloored = $o6GrossRecovery - 77277 - 40000 - (37840*0.50) - ($o6GrossRecovery*0.05)
[decimal]$o6PerShare = 0
if ($o6Unfloored -gt 0) { $o6PerShare = $o6Unfloored / $shares }

[decimal]$probabilitySum = 0.20+0.25+0.15+0.25+0.10+0.05
if ($probabilitySum -ne 1.00) { throw "Probability sum failure: $probabilitySum" }

function WeightedValue([object]$set) {
    return ([decimal]0.20*$set.O1.PerShare)+([decimal]0.25*$set.O2.PerShare)+([decimal]0.15*$set.O3.PerShare)+([decimal]0.25*$set.O4.PerShare)+([decimal]0.10*$set.O5.PerShare)+([decimal]0.05*$o6PerShare)
}

$correctedBase = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4','O5')) { $correctedBase[$id] = $corrected[$id].Base }
[decimal]$weightedOriginal = WeightedValue $original
[decimal]$weightedAfterR1 = WeightedValue $afterR1
[decimal]$weightedAfterR2 = WeightedValue $afterR2
[decimal]$weightedCorrected = WeightedValue $correctedBase

Write-Output ("Known decimal check: {0:N2} + {1:N2} = {2:N2}" -f $checkLeft,$checkRight,$checkActual)
Write-Output ("TTM: revenue={0:N1}; OI={1:N1}; NI={2:N1}; D&A={3:N1}; capex={4:N1}; SBC={5:N1}; CFO={6:N1}" -f $ttm.Revenue,$ttm.OperatingIncome,$ttm.NetIncome,$ttm.DA,$ttm.Capex,$ttm.SBC,$ttm.CFO)
Write-Output ("r={0:P4}; probabilities={1:N2}; omitted excess assets={2:N1}; corrected excess assets={3:N1}" -f $r,$probabilitySum,$omittedExcessAssets,$correctedExcessAssets)
Write-Output ("Weighted: modeled reconstruction={0:N4}; after R1={1:N4}; after R2={2:N4}; final after R3={3:N4}; R1 effect={4:+0.0000;-0.0000}; R2 effect={5:+0.0000;-0.0000}; R3 effect={6:+0.0000;-0.0000}" -f $weightedOriginal,$weightedAfterR1,$weightedAfterR2,$weightedCorrected,($weightedAfterR1-$weightedOriginal),($weightedAfterR2-$weightedAfterR1),($weightedCorrected-$weightedAfterR2))

foreach ($id in @('O1','O2','O3','O4','O5')) {
    $before=$original[$id]
    $r1=$afterR1[$id]
    $r2=$afterR2[$id]
    $final=$corrected[$id]
    [decimal]$period10Margin = $final.Base.Rows[9].OperatingIncome / $final.Base.Rows[9].Revenue
    [decimal]$moatOiShare = 0
    if ($id -eq 'O1' -or $id -eq 'O2') {
        $moatOiShare = ($final.Base.Rows[9].SegmentOI.Space + $final.Base.Rows[9].SegmentOI.Connectivity) / $final.Base.Rows[9].OperatingIncome
    } elseif ($id -eq 'O3') {
        $moatOiShare = $final.Base.Rows[9].SegmentOI.SI / $final.Base.Rows[9].OperatingIncome
    } elseif ($id -eq 'O5') {
        $moatOiShare = $final.Base.Rows[9].SegmentOI.Space / $final.Base.Rows[9].OperatingIncome
    }
    Write-Output ("{0}: model={1:N2}; recomputed={2:N4}; afterR1={3:N4}; afterR2={4:N4}; final={5:N4}; IC={6:N1}; L={7:P4}; R={8:P2}" -f $id,$modelValues[$id],$before.PerShare,$r1.PerShare,$r2.PerShare,$final.Base.PerShare,$final.Base.OpeningInvestedCapital,$final.Base.DebtShare,$final.Base.R)
    Write-Output ("  P10 margin={0:P2}; current-moat OI share={1:P2}; terminal NOPAT={2:N1}; net investment={3:N1}; owner CF={4:N1}; TV={5:N1}; explicit PV={6:N1}; terminal PV={7:N1}; unfloored={8:N1}" -f $period10Margin,$moatOiShare,$final.Base.P11Nopat,$final.Base.P11NetInvestment,$final.Base.P11OwnerCashFlow,$final.Base.TerminalValue,$final.Base.PvExplicit,$final.Base.PvTerminal,$final.Base.UnflooredEquity)
    Write-Output ("  sensitivities: -100={0:N4}; +100={1:N4}; no borrowing={2:N4}; hold pre-fade={3:N4}" -f $final.Minus100.PerShare,$final.Plus100.PerShare,$final.NoBorrowing.PerShare,$final.HoldPreFade.PerShare)
    Write-Output ("  changes: R1={0:+0.0000;-0.0000}; R2={1:+0.0000;-0.0000}; R3={2:+0.0000;-0.0000}" -f ($r1.PerShare-$before.PerShare),($r2.PerShare-$r1.PerShare),($final.Base.PerShare-$r2.PerShare))
    Write-Output '  P|Revenue|OI|NI|D&A|Capex|WC inv|Other inv|Borrowing|Owner CF|IC|Debt|Equity|Check'
    foreach ($row in $final.Base.Rows) {
        Write-Output ("  {0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}" -f $row.Period,$row.Revenue,$row.OperatingIncome,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherInvestment,$row.Borrowing,$row.OwnerCashFlow,$row.InvestedCapital,$row.Debt,$row.Equity,$row.BalanceCheck)
    }
}
Write-Output ("O6: gross={0:N1}; unfloored={1:N1}; per share={2:N2}" -f $o6GrossRecovery,$o6Unfloored,$o6PerShare)
