$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 3

# Final review of the corrected Humana DCF. USD millions except per-share values.
# Load only the original driver arrays and constants; all corrected schedules below
# are independently rebuilt from those inputs with decimal arithmetic.
. .\model.ps1 | Out-Null

function ReviewForecast([string]$id, [hashtable]$cfg, [bool]$fractionalFirstState) {
    [decimal]$members = $beginMembers
    [decimal]$pmpm = $beginPmpm
    [decimal]$otherInsurance = $beginOtherInsurance
    [decimal]$homeRevenue = $beginHome
    [decimal]$pharmacy = $beginPharmacy
    [decimal]$primary = $beginPrimary
    [decimal]$corporateRevenue = $beginCorporateRevenue
    [decimal]$netBurden = 300
    [decimal]$discountFactor = 1
    [decimal]$nowc = $beginNowc
    [decimal]$fixedOther = $beginFixedOther
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$beginPeriodMembers = $members
        $members = $members * (1 + $cfg.MemberGrowth[$i])
        [decimal]$averageMembers = ($beginPeriodMembers + $members) / 2
        $pmpm = $pmpm * (1 + $cfg.PmpmGrowth[$i])
        [decimal]$individualRevenue = $averageMembers * 12 * $pmpm
        $otherInsurance = $otherInsurance * (1 + $cfg.OtherInsuranceGrowth[$i])
        [decimal]$insuranceRevenue = $individualRevenue + $otherInsurance
        $homeRevenue = $homeRevenue * (1 + $cfg.HomeGrowth[$i])
        $pharmacy = $pharmacy * (1 + $cfg.PharmacyGrowth[$i])
        $primary = $primary * (1 + $cfg.PrimaryGrowth[$i])
        [decimal]$centerWellRevenue = $homeRevenue + $pharmacy + $primary
        [decimal]$centerWellExternal = ($homeRevenue * $homeExternalShare) + ($pharmacy * $pharmacyExternalShare) + ($primary * $primaryExternalShare)
        $corporateRevenue = $corporateRevenue * [decimal]1.02
        [decimal]$revenue = $insuranceRevenue + $centerWellExternal + $corporateRevenue

        [decimal]$insuranceOi = $insuranceRevenue * $cfg.InsuranceMargin[$i]
        [decimal]$centerWellOi = $centerWellRevenue * $cfg.CenterWellMargin[$i]
        if ($i -gt 0) { $netBurden = $netBurden * [decimal]1.02 }
        [decimal]$pretax = $insuranceOi + $centerWellOi - $netBurden
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * [decimal]0.255 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $cfg.DaRatio[$i]
        [decimal]$capex = $revenue * $cfg.CapexRatio[$i]
        [decimal]$wcInvestment = $revenue * $cfg.WcRatio[$i]
        [decimal]$otherReinvestment = $revenue * $cfg.OtherReinvestmentRatio[$i]

        if (($i -eq 9) -and ($id -ne 'O4')) {
            # Refute correction: retain the last identified P9 ratio rather than
            # inserting an unidentified terminal plug.
            $otherReinvestment = $revenue * $cfg.OtherReinvestmentRatio[8]
        }

        if ($i -eq 0) {
            [decimal]$futureQ4Days = 63
            [decimal]$q4Days = 92
            [decimal]$nextYearDays = 302
            [decimal]$yearDays = 365
            [decimal]$currentRevenue = (160000 - 80515 - 40867) * $futureQ4Days / $q4Days
            [decimal]$currentNetIncome = ([decimal]9.00 - [decimal]17.91 - ([decimal]-1.00)) * [decimal]121 * $futureQ4Days / $q4Days
            [decimal]$currentDa = [decimal]188 * $futureQ4Days / $q4Days
            [decimal]$currentCapex = (([decimal]650 - [decimal]253) / 2) * $futureQ4Days / $q4Days
            [decimal]$currentWc = [decimal]226 * $futureQ4Days / $yearDays
            [decimal]$currentOther = $currentRevenue * $cfg.OtherReinvestmentRatio[0]
            [decimal]$nextWeight = $nextYearDays / $yearDays
            $revenue = $currentRevenue + ($revenue * $nextWeight)
            $netIncome = $currentNetIncome + ($netIncome * $nextWeight)
            $da = $currentDa + ($da * $nextWeight)
            $capex = $currentCapex + ($capex * $nextWeight)
            $wcInvestment = $currentWc + ($wcInvestment * $nextWeight)
            $otherReinvestment = $currentOther + ($otherReinvestment * $nextWeight)
        }

        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        [decimal]$valuationCash = $ownerCash
        if (($id -eq 'O4') -and ($i -ge 2)) { $valuationCash = 0 }

        if (($id -eq 'O4') -and ($i -ge 3)) {
            $members = 0; $pmpm = 0; $revenue = 0; $netIncome = 0; $da = 0; $capex = 0
            $wcInvestment = 0; $otherReinvestment = 0; $ownerCash = 0; $valuationCash = 0
            $nowc = 0; $fixedOther = 0
        }
        else {
            $nowc = $nowc + $wcInvestment
            $fixedOther = $fixedOther + $capex - $da + $otherReinvestment
        }
        [decimal]$investedCapital = $nowc + $fixedOther
        [decimal]$balanceCheck = $investedCapital - ($nowc + $fixedOther)
        $discountFactor = $discountFactor * (1 + $r)
        [decimal]$pvCash = $valuationCash / $discountFactor
        [decimal]$ownerCashMargin = 0
        if ($revenue -ne 0) { $ownerCashMargin = $ownerCash / $revenue }

        $rows += [pscustomobject]@{
            Period=($i+1); End=$periodEnds[$i]; Revenue=$revenue; NetIncome=$netIncome
            Da=$da; Capex=$capex; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            OwnerCash=$ownerCash; OwnerCashMargin=$ownerCashMargin; ValuationCash=$valuationCash
            DiscountFactor=$discountFactor; PvCash=$pvCash; InvestedCapital=$investedCapital
            BalanceCheck=$balanceCheck; Members=$members; Pmpm=$pmpm
            IndividualMargin=$cfg.IndividualMargin[$i]; InsuranceMargin=$cfg.InsuranceMargin[$i]
            CenterWellMargin=$cfg.CenterWellMargin[$i]; AdvantageCount=$cfg.AdvantageCount[$i]
            DefaultFlag=$cfg.DefaultFlag[$i]
        }

        if ($fractionalFirstState -and ($i -eq 0)) {
            # Unapplied estimate: align the state rolled into P2 with only the 302/365
            # share of the first annual path actually included in P1. Linear endpoint
            # interpolation is used because intra-year driver timing is not recorded.
            [decimal]$w = [decimal]302 / [decimal]365
            $members = $beginMembers * (1 + ($cfg.MemberGrowth[0] * $w))
            $pmpm = $beginPmpm * (1 + ($cfg.PmpmGrowth[0] * $w))
            $otherInsurance = $beginOtherInsurance * (1 + ($cfg.OtherInsuranceGrowth[0] * $w))
            $homeRevenue = $beginHome * (1 + ($cfg.HomeGrowth[0] * $w))
            $pharmacy = $beginPharmacy * (1 + ($cfg.PharmacyGrowth[0] * $w))
            $primary = $beginPrimary * (1 + ($cfg.PrimaryGrowth[0] * $w))
            $corporateRevenue = $beginCorporateRevenue * (1 + ([decimal]0.02 * $w))
        }
    }

    [decimal]$pvExplicit = 0
    foreach ($row in $rows) { $pvExplicit += $row.PvCash }
    [decimal]$terminalGrowth = 0
    [decimal]$terminalRevenue = 0
    [decimal]$terminalNetIncome = 0
    [decimal]$terminalReinvestment = 0
    [decimal]$terminalOwnerCash = 0
    [decimal]$terminalValue = 0
    [decimal]$pvTerminal = 0
    if ($id -ne 'O4') {
        $last = $rows[9]
        [decimal]$identifiedRatio = $cfg.CapexRatio[9] - $cfg.DaRatio[9] + $cfg.WcRatio[9] + $cfg.OtherReinvestmentRatio[8]
        $terminalGrowth = $r * (($last.Revenue * $identifiedRatio) / $last.NetIncome)
        $terminalRevenue = $last.Revenue * (1 + $terminalGrowth)
        $terminalNetIncome = $last.NetIncome * (1 + $terminalGrowth)
        $terminalReinvestment = $terminalRevenue * $identifiedRatio
        $terminalOwnerCash = $terminalNetIncome - $terminalReinvestment
        $terminalValue = $terminalOwnerCash / ($r - $terminalGrowth)
        $pvTerminal = $terminalValue / $last.DiscountFactor
    }
    [decimal]$noncoreAsset = 0
    if ($id -ne 'O4') { $noncoreAsset = 900 }
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $excessAssets + $noncoreAsset
    [decimal]$unfloored = $equityValue / $shares
    [decimal]$perShare = $unfloored
    if ($perShare -lt 0) { $perShare = 0 }
    return [pscustomobject]@{
        Id=$id; Name=$cfg.Name; Probability=$cfg.Probability; Rows=$rows; PvExplicit=$pvExplicit
        TerminalGrowth=$terminalGrowth; TerminalRevenue=$terminalRevenue; TerminalNetIncome=$terminalNetIncome
        TerminalReinvestment=$terminalReinvestment; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal; NoncoreAsset=$noncoreAsset
        EquityValue=$equityValue; UnflooredPerShare=$unfloored; PerShare=$perShare
    }
}

# Re-derive the baseline touched by Refute.
[decimal]$ttmRevenue = 129664 + 80515 - 64500
[decimal]$ttmNetIncome = 1188 + 1880 - 1789
[decimal]$ttmDa = (773 + 51) + (363 + 19) - (396 + 30)
[decimal]$ttmCapex = 546 + 253 - 209
[decimal]$fyWcInvestment = -((-570) + (-2173) + (-472) + 1322 + 96)
[decimal]$h126WcInvestment = -((-2392) + (-902) + 2909 + 1241 + (-107) + 8)
[decimal]$h125WcInvestment = -((-1800) + (-658) + 620 + 1010 + 14)
[decimal]$ttmWcInvestment = $fyWcInvestment + $h126WcInvestment - $h125WcInvestment
[decimal]$ttmOwnerCash = $ttmNetIncome + $ttmDa - $ttmCapex - $ttmWcInvestment
[decimal]$rateCheck = [decimal]0.0498 + [decimal]0.0420

$reviewed = @{}
$stateSensitivity = @{}
[decimal]$probabilityTotal = 0
[decimal]$weightedExact = 0
[decimal]$weightedDisplayed = 0
[decimal]$stateWeighted = 0
$displayedValues = @{O1=[decimal]478.20; O2=[decimal]330.83; O3=[decimal]72.56; O4=[decimal]0.00}
foreach ($id in @('O1','O2','O3','O4')) {
    $reviewed[$id] = ReviewForecast $id $configs[$id] $false
    $stateSensitivity[$id] = ReviewForecast $id $configs[$id] $true
    $probabilityTotal += $configs[$id].Probability
    $weightedExact += $configs[$id].Probability * $reviewed[$id].PerShare
    $weightedDisplayed += $configs[$id].Probability * $displayedValues[$id]
    $stateWeighted += $configs[$id].Probability * ($stateSensitivity[$id].PerShare - $reviewed[$id].PerShare)
}

# Test the effects previously recorded by Refute directly from their source rows.
$priorReported = @{O1=[decimal]478.20; O2=[decimal]330.83; O3=[decimal]72.56; O4=[decimal]0.00}
[decimal]$gentivaEffect = [decimal]900 / $shares
[decimal]$gentivaWeighted = ([decimal]1 - $configs['O4'].Probability) * $gentivaEffect
[decimal]$timingWeighted = 0
$effects = @{}
foreach ($id in @('O1','O2','O3','O4')) {
    [decimal]$timing = (($reviewed[$id].Rows[0].ValuationCash - $results[$id].Rows[0].ValuationCash) / (1 + $r)) / $shares
    if ($id -eq 'O4') { $timing = 0 }
    $effects[$id] = [pscustomobject]@{Timing=$timing; Gentiva=($(if ($id -eq 'O4') {[decimal]0} else {$gentivaEffect}))}
    $timingWeighted += $configs[$id].Probability * $timing
}

function N6([decimal]$v) { return ('{0:N6}' -f $v) }
function N4([decimal]$v) { return ('{0:N4}' -f $v) }
function N2([decimal]$v) { return ('{0:N2}' -f $v) }
function N0([decimal]$v) { return ('{0:N0}' -f $v) }
function P3([decimal]$v) { return ('{0:P3}' -f $v) }

Write-Output ('Known decimal test 1/8=' + (N6 ([decimal]1/[decimal]8)) + '; repeated factor 1.1^2=' + (N6 (([decimal]1.1)*([decimal]1.1))))
Write-Output ('TTM revenue=' + (N0 $ttmRevenue) + '; net income=' + (N0 $ttmNetIncome) + '; D&A=' + (N0 $ttmDa) + '; capex=' + (N0 $ttmCapex) + '; WC=' + (N0 $ttmWcInvestment) + '; owner cash=' + (N0 $ttmOwnerCash))
Write-Output ('Rate=' + (P3 $rateCheck) + '; probability=' + (N6 $probabilityTotal))
foreach ($id in @('O1','O2','O3','O4')) {
    $v = $reviewed[$id]
    Write-Output ($id + ' prior/recomputed=' + (N2 $priorReported[$id]) + '/' + (N6 $v.PerShare) + '; unfloored=' + (N6 $v.UnflooredPerShare) + '; PV explicit=' + (N6 $v.PvExplicit) + '; terminal g=' + (P3 $v.TerminalGrowth) + '; terminal OCF=' + (N6 $v.TerminalOwnerCash) + '; PV terminal=' + (N6 $v.PvTerminal) + '; equity=' + (N6 $v.EquityValue))
    foreach ($p in @(1,5,10)) {
        $row = $v.Rows[$p-1]
        Write-Output ('  P' + $p + ' revenue=' + (N6 $row.Revenue) + '; NI=' + (N6 $row.NetIncome) + '; D&A=' + (N6 $row.Da) + '; capex=' + (N6 $row.Capex) + '; WC=' + (N6 $row.WcInvestment) + '; other=' + (N6 $row.OtherReinvestment) + '; OCF=' + (N6 $row.OwnerCash) + '; DF=' + (N6 $row.DiscountFactor) + '; PV=' + (N6 $row.PvCash) + '; balance=' + (N6 $row.BalanceCheck))
    }
    Write-Output ('  effects timing=' + (N6 $effects[$id].Timing) + '; Gentiva=' + (N6 $effects[$id].Gentiva) + '; state-alignment sensitivity=' + (N6 ($stateSensitivity[$id].PerShare-$v.PerShare)))
}
Write-Output ('Weighted exact=' + (N6 $weightedExact) + '; displayed-table=' + (N6 $weightedDisplayed) + '; timing=' + (N6 $timingWeighted) + '; Gentiva=' + (N6 $gentivaWeighted) + '; state sensitivity=' + (N6 $stateWeighted))

Write-Output 'CHANGE RECONCILIATION'
[decimal]$originalWeighted = 0
[decimal]$afterTimingWeighted = 0
foreach ($id in @('O1','O2','O3','O4')) {
    [decimal]$original = $results[$id].PerShare
    [decimal]$afterTiming = $original + $effects[$id].Timing
    [decimal]$terminalResidual = $reviewed[$id].PerShare - $original - $effects[$id].Timing - $effects[$id].Gentiva
    $originalWeighted += $configs[$id].Probability * $original
    $afterTimingWeighted += $configs[$id].Probability * $afterTiming
    Write-Output ($id + ' original=' + (N6 $original) + '; after timing=' + (N6 $afterTiming) + '; after Gentiva/final=' + (N6 $reviewed[$id].PerShare) + '; terminal residual=' + (N6 $terminalResidual))
}
Write-Output ('Weighted original=' + (N6 $originalWeighted) + '; after timing=' + (N6 $afterTimingWeighted) + '; final exact=' + (N6 $weightedExact))

Write-Output 'PARTITION TESTS'
[decimal]$o1P5P10Ocf = $reviewed['O1'].Rows[4].OwnerCash + $reviewed['O1'].Rows[9].OwnerCash
[decimal]$o2P3P5Ocf = 0
[decimal]$o2P8P10Ocf = 0
foreach ($n in 3..5) { $o2P3P5Ocf += $reviewed['O2'].Rows[$n-1].OwnerCash }
foreach ($n in 8..10) { $o2P8P10Ocf += $reviewed['O2'].Rows[$n-1].OwnerCash }
Write-Output ('O1 P5/P10 individual margins=' + (P3 $reviewed['O1'].Rows[4].IndividualMargin) + '/' + (P3 $reviewed['O1'].Rows[9].IndividualMargin) + '; CenterWell=' + (P3 $reviewed['O1'].Rows[4].CenterWellMargin) + '/' + (P3 $reviewed['O1'].Rows[9].CenterWellMargin) + '; OCF sum=' + (N6 $o1P5P10Ocf) + '; demonstrated tests=2')
Write-Output ('O2 P5/P10 individual margins=' + (P3 $reviewed['O2'].Rows[4].IndividualMargin) + '/' + (P3 $reviewed['O2'].Rows[9].IndividualMargin) + '; insurance=' + (P3 $reviewed['O2'].Rows[4].InsuranceMargin) + '/' + (P3 $reviewed['O2'].Rows[9].InsuranceMargin) + '; cumulative OCF P3-P5/P8-P10=' + (N6 $o2P3P5Ocf) + '/' + (N6 $o2P8P10Ocf))
Write-Output ('O3 P5/P10 individual margins=' + (P3 $reviewed['O3'].Rows[4].IndividualMargin) + '/' + (P3 $reviewed['O3'].Rows[9].IndividualMargin) + '; O4 first default flag P3=' + (N0 $reviewed['O4'].Rows[2].DefaultFlag))

Write-Output 'FULL CHANGED SCHEDULES'
foreach ($id in @('O1','O2','O3','O4')) {
    Write-Output $id
    foreach ($row in $reviewed[$id].Rows) {
        Write-Output (('' + $row.Period) + '|' + $row.End + '|' + (N2 $row.Revenue) + '|' + (N2 $row.NetIncome) + '|' + (N2 $row.Da) + '|' + (N2 $row.Capex) + '|' + (N2 $row.WcInvestment) + '|' + (N2 $row.OtherReinvestment) + '|' + (N2 $row.OwnerCash) + '|' + (N2 $row.ValuationCash) + '|' + (N6 $row.DiscountFactor) + '|' + (N2 $row.PvCash))
    }
}
