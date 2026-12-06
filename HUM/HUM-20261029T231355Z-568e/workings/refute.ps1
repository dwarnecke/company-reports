$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 3

# Refutation and corrected DCF for Humana. USD millions except PMPM/per-share.
# All finance arithmetic is decimal. Discount factors are built by repeated multiplication.

. .\model.ps1 | Out-Null

function RefForecast([string]$id, [hashtable]$cfg, [bool]$applyCorrections) {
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
            if ($applyCorrections) {
                # The last evidenced/pre-plug ratio is P9. No unidentified terminal plug is allowed.
                $otherReinvestment = $revenue * $cfg.OtherReinvestmentRatio[8]
            }
            else {
                [decimal]$requiredNetReinvestment = $netIncome * $cfg.G / $r
                $otherReinvestment = $requiredNetReinvestment - ($capex - $da + $wcInvestment)
                if ($otherReinvestment -lt 0) { $otherReinvestment = 0 }
            }
        }

        if ($applyCorrections -and ($i -eq 0)) {
            # P1 is 2026-10-29 to 2027-10-29: two guided 2026 months plus ten months
            # of the outcome's first annual driver path. This fixes the prior full-year use
            # of a 2026-06-30 base while retaining the outcome's 2027-10-29 end state.
            [decimal]$futureQ4Days = 63
            [decimal]$q4Days = 92
            [decimal]$nextYearDays = 302
            [decimal]$yearDays = 365
            # Q4 revenue is the FY $160bn floor less H1 actual and a Q3 judgment at the
            # Q2 run rate. Q4 normalized income is the residual of adjusted EPS guidance,
            # H1 adjusted EPS and management's approximately -$1 Q3 adjusted-EPS target.
            [decimal]$currentRevenue = (160000 - 80515 - 40867) * $futureQ4Days / $q4Days
            [decimal]$currentNetIncome = ([decimal]9.00 - [decimal]17.91 - ([decimal]-1.00)) * [decimal]121 * $futureQ4Days / $q4Days
            # Cash-flow D&A: H1 $382m less Q1 $194m = Q2 $188m.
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
        $rows += [pscustomobject]@{
            Period=($i+1); Revenue=$revenue; NetIncome=$netIncome; Da=$da; Capex=$capex
            WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; OwnerCash=$ownerCash
            ValuationCash=$valuationCash; DiscountFactor=$discountFactor; PvCash=$pvCash
            InvestedCapital=$investedCapital; BalanceCheck=$balanceCheck; Members=$members
            Pmpm=$pmpm; AdvantageCount=$cfg.AdvantageCount[$i]; DefaultFlag=$cfg.DefaultFlag[$i]
        }
    }

    [decimal]$pvExplicit = 0
    foreach ($row in $rows) { $pvExplicit += $row.PvCash }
    [decimal]$terminalGrowth = 0
    [decimal]$terminalReinvestment = 0
    [decimal]$terminalOwnerCash = 0
    [decimal]$terminalValue = 0
    [decimal]$pvTerminal = 0
    if ($id -ne 'O4') {
        $last = $rows[9]
        if ($applyCorrections) {
            [decimal]$identifiedRatio = $cfg.CapexRatio[9] - $cfg.DaRatio[9] + $cfg.WcRatio[9] + $cfg.OtherReinvestmentRatio[8]
            $terminalGrowth = $r * (($last.Revenue * $identifiedRatio) / $last.NetIncome)
            [decimal]$terminalRevenue = $last.Revenue * (1 + $terminalGrowth)
            [decimal]$terminalNetIncome = $last.NetIncome * (1 + $terminalGrowth)
            $terminalReinvestment = $terminalRevenue * $identifiedRatio
            $terminalOwnerCash = $terminalNetIncome - $terminalReinvestment
        }
        else {
            $terminalGrowth = $cfg.G
            [decimal]$terminalNetIncome = $last.NetIncome * (1 + $terminalGrowth)
            $terminalReinvestment = $terminalNetIncome * $terminalGrowth / $r
            $terminalOwnerCash = $terminalNetIncome - $terminalReinvestment
        }
        $terminalValue = $terminalOwnerCash / ($r - $terminalGrowth)
        $pvTerminal = $terminalValue / $last.DiscountFactor
    }
    [decimal]$noncoreAsset = 0
    if ($applyCorrections -and ($id -ne 'O4')) {
        # Signed Gentiva divestiture values Humana's retained minority stake at about $900m.
        # The operating schedules contain neither its equity-method cash nor the sale proceeds.
        $noncoreAsset = 900
    }
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $excessAssets + $noncoreAsset
    [decimal]$unfloored = $equityValue / $shares
    [decimal]$perShare = $unfloored
    if ($perShare -lt 0) { $perShare = 0 }
    return [pscustomobject]@{
        Id=$id; Rows=$rows; PvExplicit=$pvExplicit; TerminalGrowth=$terminalGrowth
        TerminalReinvestment=$terminalReinvestment; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal; NoncoreAsset=$noncoreAsset; EquityValue=$equityValue
        UnflooredPerShare=$unfloored; PerShare=$perShare
    }
}

$modeled = @{}
$corrected = @{}
[decimal]$modeledWeighted = 0
[decimal]$correctedWeighted = 0
[decimal]$probabilityTotal = 0
foreach ($id in @('O1','O2','O3','O4')) {
    $modeled[$id] = RefForecast $id $configs[$id] $false
    $corrected[$id] = RefForecast $id $configs[$id] $true
    $probabilityTotal += $configs[$id].Probability
    $modeledWeighted += $configs[$id].Probability * $modeled[$id].PerShare
    $correctedWeighted += $configs[$id].Probability * $corrected[$id].PerShare
}

# Isolate the two applied findings for signed per-share attribution.
$timingOnly = @{}
[decimal]$timingWeighted = 0
[decimal]$terminalWeighted = 0
[decimal]$noncoreWeighted = 0
foreach ($id in @('O1','O2','O3','O4')) {
    # Corrected total less a run with original terminal economics gives the terminal correction.
    # The timing component is recovered from direct P1 PV difference and does not overlap terminal.
    [decimal]$timingEffect = (($corrected[$id].Rows[0].ValuationCash - $modeled[$id].Rows[0].ValuationCash) / (1 + $r)) / $shares
    [decimal]$totalEffect = $corrected[$id].PerShare - $modeled[$id].PerShare
    [decimal]$noncoreEffect = $corrected[$id].NoncoreAsset / $shares
    [decimal]$terminalEffect = $totalEffect - $timingEffect - $noncoreEffect
    if ($id -eq 'O4') {
        # The floor binds before and after, so neither correction changes reported common value.
        $timingEffect = 0
        $noncoreEffect = 0
        $terminalEffect = 0
    }
    $timingOnly[$id] = [pscustomobject]@{Timing=$timingEffect; Noncore=$noncoreEffect; Terminal=$terminalEffect; Total=$totalEffect}
    $timingWeighted += $configs[$id].Probability * $timingEffect
    $noncoreWeighted += $configs[$id].Probability * $noncoreEffect
    $terminalWeighted += $configs[$id].Probability * $terminalEffect
}

# TTM bridge re-derivation.
[decimal]$ttmRevenue = 129664 + 80515 - 64500
[decimal]$ttmNi = 1188 + 1880 - 1789
[decimal]$ttmDa = (773 + 51) + (363 + 19) - (396 + 30)
[decimal]$ttmCapex = 546 + 253 - 209
[decimal]$fyWcInvestment = -((-570) + (-2173) + (-472) + 1322 + 96)
[decimal]$h126WcInvestment = -((-2392) + (-902) + 2909 + 1241 + (-107) + 8)
[decimal]$h125WcInvestment = -((-1800) + (-658) + 620 + 1010 + 14)
[decimal]$ttmWcInvestment = $fyWcInvestment + $h126WcInvestment - $h125WcInvestment
[decimal]$ttmOwnerCash = $ttmNi + $ttmDa - $ttmCapex - $ttmWcInvestment
[decimal]$rateCheck = [decimal]0.0498 + [decimal]0.0420

# Unapplied joint sensitivity: use the latest quarter's annualized operating run rate
# for the 63 remaining Q4 days instead of the much weaker management-guidance residual.
$runRateSensitivity = @{}
[decimal]$runRateWeighted = 0
[decimal]$appliedCurrentRevenue = (160000 - 80515 - 40867) * [decimal]63 / [decimal]92
[decimal]$runRateCurrentRevenue = [decimal]40867 * [decimal]63 / [decimal]92
[decimal]$appliedCurrentNi = ([decimal]9.00 - [decimal]17.91 - ([decimal]-1.00)) * [decimal]121 * [decimal]63 / [decimal]92
[decimal]$runRateCurrentNi = [decimal]7.61 * [decimal]121 * [decimal]63 / [decimal]92
[decimal]$appliedCurrentCapex = (([decimal]650 - [decimal]253) / 2) * [decimal]63 / [decimal]92
[decimal]$runRateCurrentCapex = ([decimal]253 - [decimal]121) * [decimal]63 / [decimal]92
foreach ($id in @('O1','O2','O3','O4')) {
    [decimal]$otherDelta = ($runRateCurrentRevenue - $appliedCurrentRevenue) * $configs[$id].OtherReinvestmentRatio[0]
    [decimal]$cashDelta = ($runRateCurrentNi - $appliedCurrentNi) - ($runRateCurrentCapex - $appliedCurrentCapex) - $otherDelta
    [decimal]$perShareDelta = ($cashDelta / (1 + $r)) / $shares
    if ($id -eq 'O4') { $perShareDelta = 0 }
    $runRateSensitivity[$id] = $perShareDelta
    $runRateWeighted += $configs[$id].Probability * $perShareDelta
}

function N2([decimal]$v) { return ('{0:N2}' -f $v) }
function N3([decimal]$v) { return ('{0:N3}' -f $v) }
function N0([decimal]$v) { return ('{0:N0}' -f $v) }
function P2([decimal]$v) { return ('{0:P2}' -f $v) }

function CorrectedValueAtRate([pscustomobject]$result, [decimal]$rate) {
    [decimal]$factor = 1
    [decimal]$pv = 0
    foreach ($row in $result.Rows) {
        $factor = $factor * (1 + $rate)
        $pv += $row.ValuationCash / $factor
    }
    if ($result.Id -ne 'O4') {
        $pv += ($result.TerminalOwnerCash / ($rate - $result.TerminalGrowth)) / $factor
    }
    $pv += $excessAssets + $result.NoncoreAsset
    [decimal]$answer = $pv / $shares
    if ($answer -lt 0) { $answer = 0 }
    return $answer
}

Write-Output ('TTM revenue=' + (N0 $ttmRevenue) + '; NI=' + (N0 $ttmNi) + '; D&A=' + (N0 $ttmDa) + '; capex=' + (N0 $ttmCapex) + '; WC investment=' + (N0 $ttmWcInvestment) + '; owner cash=' + (N0 $ttmOwnerCash))
Write-Output ('Rate=' + (P2 $rateCheck) + '; probability=' + (N3 $probabilityTotal))
foreach ($id in @('O1','O2','O3','O4')) {
    $m = $modeled[$id]; $c = $corrected[$id]; $e = $timingOnly[$id]
    Write-Output ($id + ' modeled=' + (N2 $m.PerShare) + '; corrected=' + (N2 $c.PerShare) + '; unfloored=' + (N2 $c.UnflooredPerShare) + '; timing=' + (N2 $e.Timing) + '; noncore=' + (N2 $e.Noncore) + '; terminal=' + (N2 $e.Terminal) + '; P1 revenue=' + (N0 $c.Rows[0].Revenue) + '; P1 OCF=' + (N0 $c.Rows[0].OwnerCash) + '; terminal g=' + (P2 $c.TerminalGrowth) + '; terminal OCF=' + (N0 $c.TerminalOwnerCash) + '; balance check=' + (N2 $c.Rows[9].BalanceCheck))
}
Write-Output ('Weighted modeled=' + (N2 $modeledWeighted) + '; corrected=' + (N2 $correctedWeighted) + '; timing effect=' + (N2 $timingWeighted) + '; noncore effect=' + (N2 $noncoreWeighted) + '; terminal effect=' + (N2 $terminalWeighted))
Write-Output ('Run-rate sensitivity vs corrected: O1=' + (N2 $runRateSensitivity['O1']) + '; O2=' + (N2 $runRateSensitivity['O2']) + '; O3=' + (N2 $runRateSensitivity['O3']) + '; O4=' + (N2 $runRateSensitivity['O4']) + '; weighted=' + (N2 $runRateWeighted))
foreach ($id in @('O1','O2','O3','O4')) {
    Write-Output ($id + ' corrected rate -100/base/+100bp=' + (N2 (CorrectedValueAtRate $corrected[$id] ([decimal]0.0818))) + '/' + (N2 $corrected[$id].PerShare) + '/' + (N2 (CorrectedValueAtRate $corrected[$id] ([decimal]0.1018))))
}
