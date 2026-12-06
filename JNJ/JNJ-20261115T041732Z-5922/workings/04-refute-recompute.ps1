# Johnson & Johnson (JNJ) refute-stage independent recomputation.
# USD millions except per-share amounts. Rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]7 / [decimal]4
if ($known -ne [decimal]'1.75') { throw 'Decimal arithmetic test failed.' }
Write-Output "Decimal test: 7 / 4 = $known"

function D([string]$x) { [decimal]$x }
function DF([decimal]$rate,[int]$period) {
    $factor = [decimal]1
    foreach ($unused in 1..$period) { $factor *= ([decimal]1 + $rate) }
    $factor
}
function R2([decimal]$x) { [math]::Round($x,2) }
function R3([decimal]$x) { [math]::Round($x,3) }

# Re-derived TTM inputs: FY2025 + 9M2026 - 9M2025.
$ttmInput = [ordered]@{
    Revenue = @([decimal]94193,[decimal]74771,[decimal]69629)
    NetIncome = @([decimal]26804,[decimal]10979,[decimal]21688)
    DA = @([decimal]7503,[decimal]6080,[decimal]5492)
    Capex = @([decimal]4832,[decimal]3732,[decimal]2995)
    WC = @([decimal]854,[decimal]1462,[decimal]2465)
    NetBorrowing = @([decimal]9637,[decimal]-2892,[decimal]7532)
}
$ttm = [ordered]@{}
foreach ($key in $ttmInput.Keys) {
    $x = $ttmInput[$key]
    $ttm[$key] = $x[0] + $x[1] - $x[2]
}
$ttmOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WC + $ttm.NetBorrowing
Write-Output "TTM check: revenue=$($ttm.Revenue); net income=$($ttm.NetIncome); D&A=$($ttm.DA); capex=$($ttm.Capex); WC investment=$($ttm.WC); net borrowing=$($ttm.NetBorrowing); owner cash=$ttmOwnerCash"

# Common sourced/report inputs.
$treasury = D '0.0515'
$erp = D '0.0441'
$r = $treasury + $erp
$shares = D '2446.310266'
$cashAndInvestments = D '9377'
$claims = D '9900'
$contingentConsideration = D '729'
$debt0 = D '44651'
$equity0 = D '81529'
$reportedOperatingIC = $debt0 + $equity0 - $cashAndInvestments
$claimAdjustedIC = $reportedOperatingIC + $claims
$fullyAdjustedIC = $claimAdjustedIC + $contingentConsideration
$reportedL = $debt0 / $reportedOperatingIC
$claimAdjustedL = $debt0 / $claimAdjustedIC
$fullyAdjustedL = $debt0 / $fullyAdjustedIC
$valuationDate = [datetime]'2026-11-14'

# Period-one construction.
$fy2026 = D '101200'
$nineMonths2026 = D '74771'
$q4 = $fy2026 - $nineMonths2026
$q4Future = $q4 * (D '50') / (D '98')
$baseIM = D '65700'
$baseMT = D '25800'
$baseOrtho = D '9700'
$p1Q4IM = $q4Future * $baseIM / $fy2026
$p1Q4MT = $q4Future * $baseMT / $fy2026
$p1Q4Ortho = $q4Future * $baseOrtho / $fy2026
$interestRates = @('0.042','0.045','0.047','0.049','0.050','0.051','0.052','0.052','0.052','0.052') | ForEach-Object { D $_ }
# 9M2026 interest income annualized, divided by the latest cash/current-securities balance.
# Only the $10bn operating-cash judgment earns this in the corrected forecast; income on
# separately valued excess cash remains excluded.
$operatingCash = D '10000'
$operatingCashYield = ((D '634') * (D '4') / (D '3')) / (D '17228')

function New-Case(
    [string]$id,[string]$name,[string]$probability,[string]$g,
    [string[]]$imGrowth,[string[]]$mtGrowth,[string[]]$orthoGrowth,
    [string[]]$ebitMargin,[string[]]$tax,[string[]]$da,
    [string[]]$capex,[string[]]$wc,[string[]]$otherNine
) {
    $case = [ordered]@{
        ID=$id; Name=$name; Probability=D $probability; G=D $g
        IMGrowth=@($imGrowth | ForEach-Object { D $_ })
        MTGrowth=@($mtGrowth | ForEach-Object { D $_ })
        OrthoGrowth=@($orthoGrowth | ForEach-Object { D $_ })
        EBITMargin=@($ebitMargin | ForEach-Object { D $_ })
        Tax=@($tax | ForEach-Object { D $_ })
        DA=@($da | ForEach-Object { D $_ })
        Capex=@($capex | ForEach-Object { D $_ })
        WC=@($wc | ForEach-Object { D $_ })
        Other=@($otherNine | ForEach-Object { D $_ })
    }
    if ($case.IMGrowth.Count -ne 10 -or $case.Other.Count -ne 9) { throw "Bad case arrays: $id" }
    $terminalNetInvestmentPct = $case.G / $r * $case.EBITMargin[9] * ([decimal]1 - $case.Tax[9])
    $case.Other += $terminalNetInvestmentPct - $case.Capex[9] + $case.DA[9] - $case.WC[9]
    [pscustomobject]$case
}

$cases = @(
    (New-Case 'O1' 'Launch flywheel' '0.24' '0.0300' `
        @('0.080','0.090','0.090','0.080','0.070','0.060','0.055','0.048','0.040','0.035') `
        @('0.070','0.080','0.090','0.090','0.080','0.070','0.060','0.050','0.040','0.035') `
        @('0.045','0.045','0.045','0.040','0.035','0.035','0.032','0.030','0.030','0.030') `
        @('0.300','0.305','0.310','0.315','0.315','0.312','0.309','0.305','0.300','0.295') `
        @('0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180') `
        @('0.081','0.080','0.079','0.078','0.077','0.075','0.074','0.072','0.071','0.070') `
        @('0.058','0.060','0.062','0.062','0.060','0.058','0.055','0.052','0.050','0.048') `
        @('0.008','0.008','0.008','0.007','0.007','0.006','0.006','0.005','0.005','0.005') `
        @('0.015','0.020','0.025','0.030','0.035','0.045','0.055','0.067','0.080')),
    (New-Case 'O2' 'Orderly handoff' '0.46' '0.0300' `
        @('0.060','0.060','0.050','0.040','0.030','0.020','0.010','0.020','0.030','0.030') `
        @('0.050','0.060','0.060','0.060','0.055','0.050','0.045','0.040','0.035','0.032') `
        @('0.035','0.035','0.035','0.033','0.032','0.030','0.030','0.030','0.030','0.030') `
        @('0.290','0.292','0.294','0.292','0.288','0.282','0.278','0.276','0.275','0.275') `
        @('0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180') `
        @('0.081','0.080','0.079','0.078','0.077','0.075','0.074','0.072','0.071','0.070') `
        @('0.055','0.056','0.057','0.057','0.055','0.053','0.051','0.049','0.048','0.047') `
        @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005') `
        @('0.015','0.020','0.025','0.030','0.035','0.045','0.055','0.067','0.078')),
    (New-Case 'O3' 'Patent squeeze' '0.18' '0.0250' `
        @('0.030','0.020','0.000','-0.040','-0.040','-0.020','0.000','0.010','0.020','0.025') `
        @('0.040','0.040','0.040','0.040','0.030','0.030','0.030','0.030','0.030','0.030') `
        @('0.025','0.025','0.025','0.025','0.025','0.028','0.030','0.030','0.030','0.030') `
        @('0.260','0.250','0.235','0.220','0.215','0.212','0.215','0.218','0.220','0.220') `
        @('0.190','0.190','0.190','0.190','0.190','0.190','0.190','0.190','0.190','0.190') `
        @('0.083','0.082','0.081','0.080','0.078','0.076','0.074','0.072','0.071','0.070') `
        @('0.050','0.048','0.045','0.043','0.042','0.042','0.043','0.044','0.045','0.045') `
        @('0.002','0.002','0.000','0.000','0.000','0.000','0.000','0.000','0.000','0.000') `
        @('0.010','0.010','0.015','0.020','0.025','0.035','0.045','0.055','0.065')),
    (New-Case 'O4' 'Device stall' '0.09' '0.0275' `
        @('0.060','0.060','0.050','0.040','0.030','0.020','0.010','0.020','0.030','0.030') `
        @('0.010','0.010','0.000','-0.010','0.000','0.010','0.020','0.025','0.030','0.030') `
        @('0.010','0.010','0.000','0.000','0.010','0.020','0.025','0.030','0.030','0.030') `
        @('0.275','0.270','0.265','0.255','0.245','0.240','0.240','0.240','0.240','0.240') `
        @('0.185','0.185','0.185','0.185','0.185','0.185','0.185','0.185','0.185','0.185') `
        @('0.082','0.081','0.080','0.079','0.078','0.077','0.075','0.074','0.073','0.072') `
        @('0.060','0.062','0.062','0.060','0.057','0.055','0.053','0.051','0.050','0.050') `
        @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005') `
        @('0.010','0.015','0.020','0.025','0.030','0.040','0.050','0.060','0.068')),
    (New-Case 'O5' 'Capital retreat' '0.03' '0.0200' `
        @('0.000','-0.010','-0.020','-0.020','-0.010','0.000','0.010','0.015','0.020','0.025') `
        @('0.000','-0.020','-0.020','-0.010','0.000','0.010','0.010','0.020','0.020','0.025') `
        @('-0.010','-0.020','-0.010','0.000','0.010','0.015','0.020','0.020','0.025','0.025') `
        @('0.200','0.180','0.160','0.150','0.150','0.155','0.160','0.165','0.170','0.170') `
        @('0.200','0.200','0.200','0.200','0.200','0.200','0.200','0.200','0.200','0.200') `
        @('0.080','0.078','0.075','0.072','0.070','0.068','0.067','0.066','0.065','0.065') `
        @('0.045','0.040','0.035','0.035','0.035','0.036','0.038','0.040','0.040','0.040') `
        @('0.002','0.000','-0.002','-0.002','0.000','0.000','0.000','0.000','0.000','0.000') `
        @('0.005','0.005','0.005','0.010','0.015','0.025','0.035','0.043','0.049'))
)

# Exact known fiscal boundaries for an alternative timing test. FY2032 has 53 weeks.
$fiscalYears = @(
    [pscustomobject]@{FY=2027;Start=[datetime]'2027-01-04';End=[datetime]'2028-01-02'},
    [pscustomobject]@{FY=2028;Start=[datetime]'2028-01-03';End=[datetime]'2028-12-31'},
    [pscustomobject]@{FY=2029;Start=[datetime]'2029-01-01';End=[datetime]'2029-12-30'},
    [pscustomobject]@{FY=2030;Start=[datetime]'2029-12-31';End=[datetime]'2030-12-29'},
    [pscustomobject]@{FY=2031;Start=[datetime]'2030-12-30';End=[datetime]'2031-12-28'},
    [pscustomobject]@{FY=2032;Start=[datetime]'2031-12-29';End=[datetime]'2033-01-02'},
    [pscustomobject]@{FY=2033;Start=[datetime]'2033-01-03';End=[datetime]'2034-01-01'},
    [pscustomobject]@{FY=2034;Start=[datetime]'2034-01-02';End=[datetime]'2034-12-31'},
    [pscustomobject]@{FY=2035;Start=[datetime]'2035-01-01';End=[datetime]'2035-12-30'},
    [pscustomobject]@{FY=2036;Start=[datetime]'2035-12-31';End=[datetime]'2036-12-28'}
)
function Overlap-Days([datetime]$aStart,[datetime]$aEnd,[datetime]$bStart,[datetime]$bEnd) {
    $start = if ($aStart -gt $bStart) { $aStart } else { $bStart }
    $end = if ($aEnd -lt $bEnd) { $aEnd } else { $bEnd }
    if ($end -lt $start) { return 0 }
    [int](($end - $start).TotalDays + 1)
}
function Get-AnnualSeries([decimal]$base,[decimal[]]$growth) {
    $series = @()
    $value = $base
    foreach ($g in $growth) { $value *= ([decimal]1 + $g); $series += $value }
    ,$series
}
function Fiscal-Blend([decimal[]]$annual,[int]$period) {
    if ($period -eq 1) { throw 'P1 is constructed separately.' }
    $start = $valuationDate.AddYears($period-1).AddDays(1)
    $end = $valuationDate.AddYears($period)
    $total = [decimal]0
    for ($i=0; $i -lt $fiscalYears.Count; $i++) {
        $days = Overlap-Days $start $end $fiscalYears[$i].Start $fiscalYears[$i].End
        if ($days -gt 0) {
            $fyDays = [decimal](($fiscalYears[$i].End - $fiscalYears[$i].Start).TotalDays + 1)
            $total += $annual[$i] * [decimal]$days / $fyDays
        }
    }
    $total
}

function Value-Case(
    $case,[decimal]$lenderShare,[decimal]$openingIC,[decimal]$extraLiabilityDeduction,
    [bool]$fiscalBlend,[decimal]$interestShift,[bool]$holdPeriodFiveRatios,
    [bool]$includeOperatingCashIncome
) {
    $annualIM = Get-AnnualSeries $baseIM $case.IMGrowth
    $annualMT = Get-AnnualSeries $baseMT $case.MTGrowth
    $annualOrtho = Get-AnnualSeries $baseOrtho $case.OrthoGrowth
    $im = $p1Q4IM + $annualIM[0] * (D '315') / (D '364')
    $mt = $p1Q4MT + $annualMT[0] * (D '315') / (D '364')
    $ortho = $p1Q4Ortho + $annualOrtho[0] * (D '315') / (D '364')
    $debt = $debt0
    $ic = $openingIC
    $pv = [decimal]0
    $rows = @()
    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            if ($fiscalBlend) {
                $im = Fiscal-Blend $annualIM ($i+1)
                $mt = Fiscal-Blend $annualMT ($i+1)
                $ortho = Fiscal-Blend $annualOrtho ($i+1)
            } else {
                $im *= ([decimal]1 + $case.IMGrowth[$i])
                $mt *= ([decimal]1 + $case.MTGrowth[$i])
                $ortho *= ([decimal]1 + $case.OrthoGrowth[$i])
            }
        }
        $idx = if ($holdPeriodFiveRatios -and $i -gt 4) { 4 } else { $i }
        $revenue = $im + $mt + $ortho
        $ebit = $revenue * $case.EBITMargin[$idx]
        $rate = $interestRates[$i] + $interestShift
        $interest = $debt * $rate
        $cashIncome = if ($includeOperatingCashIncome) { $operatingCash * $operatingCashYield } else { [decimal]0 }
        $pretax = $ebit + $cashIncome - $interest
        $netIncome = $pretax * ([decimal]1 - $case.Tax[$idx])
        $da = $revenue * $case.DA[$idx]
        $capex = $revenue * $case.Capex[$idx]
        $wc = $revenue * $case.WC[$idx]
        $other = $revenue * $case.Other[$idx]
        $investment = $capex - $da + $wc + $other
        $netBorrowing = $lenderShare * $investment
        $ownerCash = $netIncome + $da - $capex - $wc - $other + $netBorrowing
        $openingDebt = $debt
        $openingIC = $ic
        $debt += $netBorrowing
        $ic += $investment
        $pv += $ownerCash / (DF $r ($i+1))
        $balanceError = ($ic-$debt) - (($openingIC-$openingDebt) + ($investment-$netBorrowing))
        $bridgeError = $ownerCash - ($netIncome+$da-$capex-$wc-$other+$netBorrowing)
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue;CashInterestIncome=$cashIncome;NetIncome=$netIncome;DA=$da;Capex=$capex;WC=$wc;Other=$other;Investment=$investment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;Debt=$debt;IC=$ic;BalanceError=$balanceError;BridgeError=$bridgeError}
    }
    $last = $rows[9]
    $terminalIdx = if ($holdPeriodFiveRatios) { 4 } else { 9 }
    $termRevenue = $last.Revenue * ([decimal]1 + $case.G)
    $termEBIT = $termRevenue * $case.EBITMargin[$terminalIdx]
    $termNOPAT = $termEBIT * ([decimal]1 - $case.Tax[$terminalIdx])
    $termRate = $interestRates[9] + $interestShift
    $termCashIncome = if ($includeOperatingCashIncome) { $operatingCash * $operatingCashYield } else { [decimal]0 }
    $termNI = ($termEBIT + $termCashIncome - $last.Debt * $termRate) * ([decimal]1 - $case.Tax[$terminalIdx])
    $termDA = $termRevenue * $case.DA[$terminalIdx]
    $termCapex = $termRevenue * $case.Capex[$terminalIdx]
    $termWC = $termRevenue * $case.WC[$terminalIdx]
    $termOther = $termRevenue * $case.Other[$terminalIdx]
    $termInvestment = $termCapex - $termDA + $termWC + $termOther
    $termBorrowing = $lenderShare * $termInvestment
    $termOwnerCash = $termNI + $termDA - $termCapex - $termWC - $termOther + $termBorrowing
    $terminalValue = $termOwnerCash / ($r - $case.G)
    $pvTerminal = $terminalValue / (DF $r 10)
    $equity = $pv + $pvTerminal + $cashAndInvestments - $claims - $extraLiabilityDeduction
    $priorNOPAT = $last.Revenue * $case.EBITMargin[$terminalIdx] * ([decimal]1-$case.Tax[$terminalIdx])
    [pscustomobject]@{
        Rows=$rows; PV=$pv; PVTerminal=$pvTerminal; Equity=$equity; PerShare=$equity/$shares
        TerminalRevenue=$termRevenue; TerminalOwnerCash=$termOwnerCash
        TerminalReinvestmentRate=$termInvestment/$termNOPAT
        TerminalRONIC=$case.G/($termInvestment/$termNOPAT)
        BalanceSheetRONIC=($termNOPAT-$priorNOPAT)/$termInvestment
    }
}

Write-Output "Rate check: $treasury + $erp = $r"
Write-Output "IC/L check: reported IC=$reportedOperatingIC L=$reportedL; +claims IC=$claimAdjustedIC L=$claimAdjustedL; +contingent consideration IC=$fullyAdjustedIC L=$fullyAdjustedL"
Write-Output "Operating-cash-income check: (634 * 4/3) / 17228 = $operatingCashYield; on $operatingCash = $($operatingCash*$operatingCashYield) per year before tax"

$results = @()
$oldWeighted = [decimal]0
$finalWeightedOldProb = [decimal]0
$finalWeightedNewProb = [decimal]0
$timingWeighted = [decimal]0
$interestWeighted = [decimal]0
$claimLWeighted = [decimal]0
$contingentWeighted = [decimal]0
$operatingCashWeighted = [decimal]0
$newProbability = @{O1=(D '0.24');O2=(D '0.47');O3=(D '0.17');O4=(D '0.09');O5=(D '0.03')}
foreach ($case in $cases) {
    $reported = Value-Case $case $reportedL $reportedOperatingIC ([decimal]0) $false ([decimal]0) $false $false
    $cashIncome = Value-Case $case $reportedL $reportedOperatingIC ([decimal]0) $false ([decimal]0) $false $true
    $claimL = Value-Case $case $claimAdjustedL $claimAdjustedIC ([decimal]0) $false ([decimal]0) $false $true
    $final = Value-Case $case $fullyAdjustedL $fullyAdjustedIC $contingentConsideration $false ([decimal]0) $false $true
    $timing = Value-Case $case $fullyAdjustedL $fullyAdjustedIC $contingentConsideration $true ([decimal]0) $false $true
    $lowerInterest = Value-Case $case $fullyAdjustedL $fullyAdjustedIC $contingentConsideration $false (D '-0.005') $false $true
    $zeroBorrowing = Value-Case $case ([decimal]0) $fullyAdjustedIC $contingentConsideration $false ([decimal]0) $false $true
    $preFade = Value-Case $case $fullyAdjustedL $fullyAdjustedIC $contingentConsideration $false ([decimal]0) $true $true
    $oldWeighted += $case.Probability * $reported.PerShare
    $finalWeightedOldProb += $case.Probability * $final.PerShare
    $finalWeightedNewProb += $newProbability[$case.ID] * $final.PerShare
    $timingWeighted += $case.Probability * ($timing.PerShare-$final.PerShare)
    $interestWeighted += $case.Probability * ($lowerInterest.PerShare-$final.PerShare)
    $claimLWeighted += $case.Probability * ($claimL.PerShare-$cashIncome.PerShare)
    $contingentWeighted += $case.Probability * ($final.PerShare-$claimL.PerShare)
    $operatingCashWeighted += $case.Probability * ($cashIncome.PerShare-$reported.PerShare)
    $maxBalanceError = ($final.Rows | ForEach-Object { if ($_.BalanceError -lt 0) { -$_.BalanceError } else { $_.BalanceError } } | Measure-Object -Maximum).Maximum
    $maxBridgeError = ($final.Rows | ForEach-Object { if ($_.BridgeError -lt 0) { -$_.BridgeError } else { $_.BridgeError } } | Measure-Object -Maximum).Maximum
    $results += [pscustomobject]@{
        ID=$case.ID; Probability=$case.Probability
        Reported=R2 $reported.PerShare
        CashIncome=R2 $cashIncome.PerShare
        CashIncomeEffect=R2 ($cashIncome.PerShare-$reported.PerShare)
        ClaimsL=R2 $claimL.PerShare
        Final=R2 $final.PerShare
        ClaimLEffect=R2 ($claimL.PerShare-$cashIncome.PerShare)
        ContingentEffect=R2 ($final.PerShare-$claimL.PerShare)
        FiscalBlend=R2 $timing.PerShare
        FiscalBlendEffect=R2 ($timing.PerShare-$final.PerShare)
        LowerInterest=R2 $lowerInterest.PerShare
        LowerInterestEffect=R2 ($lowerInterest.PerShare-$final.PerShare)
        ZeroBorrowing=R2 $zeroBorrowing.PerShare
        PreFade=R2 $preFade.PerShare
        TerminalRR=R3 $final.TerminalReinvestmentRate
        TerminalRONIC=R3 $final.TerminalRONIC
        BSRONIC=R3 $final.BalanceSheetRONIC
        P1Revenue=R2 $final.Rows[0].Revenue
        P1NetIncome=R2 $final.Rows[0].NetIncome
        P1NetMargin=R3 ($final.Rows[0].NetIncome/$final.Rows[0].Revenue)
        P1DA=R2 $final.Rows[0].DA
        P1Capex=R2 $final.Rows[0].Capex
        P1OwnerCash=R2 $final.Rows[0].OwnerCash
        PVForecast=R2 $final.PV
        PVTerminal=R2 $final.PVTerminal
        Equity=R2 $final.Equity
        TerminalRevenue=R2 $final.TerminalRevenue
        TerminalOwnerCash=R2 $final.TerminalOwnerCash
        OwnerCashSeries=(($final.Rows | ForEach-Object { [math]::Round($_.OwnerCash,1).ToString('0.0') }) -join ', ')
        MaxBalanceError=$maxBalanceError; MaxBridgeError=$maxBridgeError
    }
}

$probabilitySum = [decimal]0
foreach ($case in $cases) { $probabilitySum += $newProbability[$case.ID] }
if ($probabilitySum -ne [decimal]1) { throw "Revised probabilities sum to $probabilitySum" }

Write-Output "`nPer-share recomputation and isolated tests:"
$results | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
Write-Output "Old weighted=$(R2 $oldWeighted); corrected model at old probabilities=$(R2 $finalWeightedOldProb); corrected and revised probabilities=$(R2 $finalWeightedNewProb)"
Write-Output "Weighted effects: operating-cash income=$(R2 $operatingCashWeighted); claim-L=$(R2 $claimLWeighted); contingent=$(R2 $contingentWeighted); fiscal-blend sensitivity=$(R2 $timingWeighted); -50bp interest-path sensitivity=$(R2 $interestWeighted); probability update=$(R2 ($finalWeightedNewProb-$finalWeightedOldProb))"
Write-Output "Unrounded weighted values: old=$oldWeighted; corrected-old-prob=$finalWeightedOldProb; corrected-new-prob=$finalWeightedNewProb"
Write-Output "Unrounded effects: operating-cash=$operatingCashWeighted; claim-L=$claimLWeighted; contingent=$contingentWeighted; fiscal-blend=$timingWeighted; interest=$interestWeighted; probability=$($finalWeightedNewProb-$finalWeightedOldProb)"
Write-Output "`nCorrected valuation components and terminal checks:"
$results | Select-Object ID,P1OwnerCash,PVForecast,PVTerminal,Equity,Final,TerminalRevenue,TerminalOwnerCash,TerminalRR,TerminalRONIC,BSRONIC,MaxBalanceError,MaxBridgeError | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
Write-Output "Corrected sensitivities:"
$results | Select-Object ID,ZeroBorrowing,PreFade,FiscalBlend,FiscalBlendEffect,LowerInterest,LowerInterestEffect | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
foreach ($x in $results) { Write-Output "Check $($x.ID): BS-RONIC=$($x.BSRONIC); max balance error=$($x.MaxBalanceError); max bridge error=$($x.MaxBridgeError)" }
Write-Output "Corrected period-one check:"
$results | Select-Object ID,P1Revenue,P1NetIncome,P1NetMargin,P1DA,P1Capex,P1OwnerCash | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
foreach ($x in $results) { Write-Output "Owner cash $($x.ID), P1-P10: $($x.OwnerCashSeries)" }
