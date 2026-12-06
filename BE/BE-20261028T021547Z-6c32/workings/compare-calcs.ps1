$ErrorActionPreference = 'Stop'

# All monetary values are $ billions except per-share amounts and share counts.
# Load the refute-stage schedules and corrections while suppressing its report.
. .\refute-calcs.ps1 | Out-Null

$known = [decimal]7 * [decimal]8
Write-Output "KNOWN|7x8=$known"

function Get-ComparePv {
    param([decimal]$Amount, [int]$Period, [decimal]$Rate)
    $factor = [decimal]1
    if ($Period -gt 0) {
        1..$Period | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    }
    return $Amount / $factor
}

function Get-CorrectedTerminalOwnerCash {
    param($Outcome)
    if ($Outcome.Summary.Id -eq 'O4') { return [decimal]0 }
    if (($Outcome.Summary.Id -eq 'O1') -or ($Outcome.Summary.Id -eq 'O3')) {
        $last = $Outcome.Rows[9]
        $p10Nopat = $last.OperatingIncome * ([decimal]1 - $last.TaxRate)
        $reinvestmentAtHurdle = $p10Nopat * $g / $auditR
        return $Outcome.Summary.TerminalNiCommon - $reinvestmentAtHurdle
    }
    return $Outcome.Summary.TerminalOwnerCash
}

function Get-CorrectedPreClaimEquity {
    param(
        $Outcome,
        [decimal]$DiscountRate,
        [bool]$MidyearExplicit
    )
    if ($Outcome.Summary.Id -eq 'O4') { return [decimal]0 }

    $stagePv = [decimal]0
    $halfYearFactor = [decimal]1
    if ($MidyearExplicit) {
        # Newton iteration for sqrt(1+r), using only decimal +, / and multiplication.
        $halfYearFactor = [decimal]1
        1..12 | ForEach-Object {
            $halfYearFactor = ($halfYearFactor + (([decimal]1 + $DiscountRate) / $halfYearFactor)) / [decimal]2
        }
    }
    foreach ($row in $Outcome.Rows) {
        $pv = Get-ComparePv -Amount $row.OwnerCash -Period $row.T -Rate $DiscountRate
        if ($MidyearExplicit) { $pv = $pv * $halfYearFactor }
        $stagePv += $pv
    }

    $terminalOwnerCash = Get-CorrectedTerminalOwnerCash -Outcome $Outcome
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $g)
    # Sonde discounts terminal value from the end of the explicit horizon even though
    # it discounts the explicit annual cash flows at mid-year.
    $terminalPv = Get-ComparePv -Amount $terminalValue -Period 10 -Rate $DiscountRate
    $vendorCorrection = -$currentVendorAdvance / ([decimal]1 + $DiscountRate)
    return $stagePv + $terminalPv + $netExcessAssets + $vendorCorrection
}

function Get-PreClaimEquityAtTerminalGrowth {
    param($Outcome, [decimal]$TerminalGrowth)
    if ($Outcome.Summary.Id -eq 'O4') { return [decimal]0 }
    $stagePv = [decimal]0
    foreach ($row in $Outcome.Rows) {
        $stagePv += Get-ComparePv -Amount $row.OwnerCash -Period $row.T -Rate $auditR
    }
    $last = $Outcome.Rows[9]
    $terminalNi = $last.NetIncomeCommon * ([decimal]1 + $TerminalGrowth)
    if (($Outcome.Summary.Id -eq 'O1') -or ($Outcome.Summary.Id -eq 'O3')) {
        $p10Nopat = $last.OperatingIncome * ([decimal]1 - $last.TaxRate)
        $terminalReinvestment = $p10Nopat * $TerminalGrowth / $auditR
    } else {
        $terminalReinvestment = $last.InvestedCapital * $TerminalGrowth
    }
    $terminalOwnerCash = $terminalNi - $terminalReinvestment
    $terminalValue = $terminalOwnerCash / ($auditR - $TerminalGrowth)
    $terminalPv = Get-ComparePv -Amount $terminalValue -Period 10 -Rate $auditR
    $vendorCorrection = -$currentVendorAdvance / ([decimal]1 + $auditR)
    return $stagePv + $terminalPv + $netExcessAssets + $vendorCorrection
}

function Get-SondeClaimValue {
    param([string]$Id, [decimal]$PreClaimEquity)
    if (($Id -eq 'O4') -or ($PreClaimEquity -le [decimal]0)) { return [decimal]0 }
    # Sonde counts all vested options and the 2029 green notes as shares, adds option
    # exercise cash, excludes unvested awards, and leaves the 0% notes as debt below
    # their $194.97 conversion price.
    $sondeShares = $coverShares + $optionCount + $greenShares
    $optionCash = ($optionCount * $optionStrike) / [decimal]1000
    $equityAfterClaims = $PreClaimEquity + $optionCash - $zeroNotePrincipal
    if ($equityAfterClaims -le [decimal]0) { return [decimal]0 }
    return ($equityAfterClaims * [decimal]1000) / $sondeShares
}

# Reproduce the corrected refute values, then change one outside convention at a time.
$baseWeighted = [decimal]0
$rateWeighted = [decimal]0
$midyearWeighted = [decimal]0
$shareWeighted = [decimal]0
$fundRateWeighted = [decimal]0
$fundGrowthWeighted = [decimal]0
$sondeRate = [decimal]0.1000
$fundRate = [decimal]0.1320
$fundGrowth = [decimal]0.0250
foreach ($outcome in $all) {
    $id = $outcome.Summary.Id
    $p = $outcome.Summary.Probability
    $basePreClaim = Get-CorrectedPreClaimEquity -Outcome $outcome -DiscountRate $auditR -MidyearExplicit $false
    $baseValue = Get-ClaimAdjustedValue -Id $id -PreClaimEquity $basePreClaim
    $ratePreClaim = Get-CorrectedPreClaimEquity -Outcome $outcome -DiscountRate $sondeRate -MidyearExplicit $false
    $rateValue = Get-ClaimAdjustedValue -Id $id -PreClaimEquity $ratePreClaim
    $midyearPreClaim = Get-CorrectedPreClaimEquity -Outcome $outcome -DiscountRate $auditR -MidyearExplicit $true
    $midyearValue = Get-ClaimAdjustedValue -Id $id -PreClaimEquity $midyearPreClaim
    $shareValue = Get-SondeClaimValue -Id $id -PreClaimEquity $basePreClaim
    $fundRatePreClaim = Get-CorrectedPreClaimEquity -Outcome $outcome -DiscountRate $fundRate -MidyearExplicit $false
    $fundRateValue = Get-ClaimAdjustedValue -Id $id -PreClaimEquity $fundRatePreClaim
    $fundGrowthPreClaim = Get-PreClaimEquityAtTerminalGrowth -Outcome $outcome -TerminalGrowth $fundGrowth
    $fundGrowthValue = Get-ClaimAdjustedValue -Id $id -PreClaimEquity $fundGrowthPreClaim
    $baseWeighted += $p * $baseValue
    $rateWeighted += $p * $rateValue
    $midyearWeighted += $p * $midyearValue
    $shareWeighted += $p * $shareValue
    $fundRateWeighted += $p * $fundRateValue
    $fundGrowthWeighted += $p * $fundGrowthValue
    Write-Output ("BRIDGE_OUTCOME|{0}|Base={1:F9}|Rate10={2:F9}|Midyear={3:F9}|SondeClaims={4:F9}" -f $id,$baseValue,$rateValue,$midyearValue,$shareValue)
}
Write-Output ("BRIDGE_WEIGHTED|Base={0:F9}|Rate10={1:F9}|RateEffect={2:F9}|Midyear={3:F9}|MidyearEffect={4:F9}|SondeClaims={5:F9}|ClaimsEffect={6:F9}" -f $baseWeighted,$rateWeighted,($rateWeighted-$baseWeighted),$midyearWeighted,($midyearWeighted-$baseWeighted),$shareWeighted,($shareWeighted-$baseWeighted))
Write-Output ("FUNDAMENTALYTICS_BRIDGE|Base={0:F9}|Rate13.2={1:F9}|RateEffect={2:F9}|Growth2.5={3:F9}|GrowthEffect={4:F9}" -f $baseWeighted,$fundRateWeighted,($fundRateWeighted-$baseWeighted),$fundGrowthWeighted,($fundGrowthWeighted-$baseWeighted))

# Match the calendar-year consensus basis. Period 1 is 2026-10-28 through 2027-10-27.
# Calendar 2027 therefore contains 300/365 of P1 and 65/365 of P2. Calendar 2028 is
# a leap year and contains 301/366 of P2 and 65/366 of P3. Uniform intra-period
# earning is a labeled interpolation, not a company forecast.
$w27p1 = [decimal]300 / [decimal]365
$w27p2 = [decimal]65 / [decimal]365
$w28p2 = [decimal]301 / [decimal]366
$w28p3 = [decimal]65 / [decimal]366
$weightedP1Ni = [decimal]0
$weightedP1Eps = [decimal]0
$weightedP2Ni = [decimal]0
$weightedP2Eps = [decimal]0
$weightedFy27Ni = [decimal]0
$weightedFy27Eps = [decimal]0
$weightedFy27Revenue = [decimal]0
$weightedFy28Ni = [decimal]0
$weightedFy28Eps = [decimal]0
$weightedFy28Revenue = [decimal]0
foreach ($outcome in $all) {
    $id = $outcome.Summary.Id
    $p = $outcome.Summary.Probability
    if ($id -eq 'O1') { $epsShares = [decimal]309.805351 }
    elseif (($id -eq 'O2') -or ($id -eq 'O3')) { $epsShares = [decimal]304.976004 }
    else { $epsShares = [decimal]304.976004 }

    $p1 = $outcome.Rows[0]
    $p2 = $outcome.Rows[1]
    $p3 = $outcome.Rows[2]
    $p1Eps = ($p1.NetIncomeCommon * [decimal]1000) / $epsShares
    $p2Eps = ($p2.NetIncomeCommon * [decimal]1000) / $epsShares
    $fy27Ni = ($p1.NetIncomeCommon * $w27p1) + ($p2.NetIncomeCommon * $w27p2)
    $fy27Revenue = ($p1.Revenue * $w27p1) + ($p2.Revenue * $w27p2)
    $fy27Eps = ($fy27Ni * [decimal]1000) / $epsShares
    $fy28Ni = ($p2.NetIncomeCommon * $w28p2) + ($p3.NetIncomeCommon * $w28p3)
    $fy28Revenue = ($p2.Revenue * $w28p2) + ($p3.Revenue * $w28p3)
    $fy28Eps = ($fy28Ni * [decimal]1000) / $epsShares

    $weightedP1Ni += $p * $p1.NetIncomeCommon
    $weightedP1Eps += $p * $p1Eps
    $weightedP2Ni += $p * $p2.NetIncomeCommon
    $weightedP2Eps += $p * $p2Eps
    $weightedFy27Ni += $p * $fy27Ni
    $weightedFy27Eps += $p * $fy27Eps
    $weightedFy27Revenue += $p * $fy27Revenue
    $weightedFy28Ni += $p * $fy28Ni
    $weightedFy28Eps += $p * $fy28Eps
    $weightedFy28Revenue += $p * $fy28Revenue

    Write-Output ("EARNINGS|{0}|P1NI={1:F6}|P1EPS={2:F6}|P2NI={3:F6}|P2EPS={4:F6}|FY27Revenue={5:F6}|FY27NI={6:F6}|FY27EPS={7:F6}|FY28Revenue={8:F6}|FY28NI={9:F6}|FY28EPS={10:F6}" -f $id,$p1.NetIncomeCommon,$p1Eps,$p2.NetIncomeCommon,$p2Eps,$fy27Revenue,$fy27Ni,$fy27Eps,$fy28Revenue,$fy28Ni,$fy28Eps)
}
Write-Output ("EARNINGS_WEIGHTED|P1NI={0:F6}|P1EPS={1:F6}|P2NI={2:F6}|P2EPS={3:F6}|FY27Revenue={4:F6}|FY27NI={5:F6}|FY27EPS={6:F6}|FY28Revenue={7:F6}|FY28NI={8:F6}|FY28EPS={9:F6}" -f $weightedP1Ni,$weightedP1Eps,$weightedP2Ni,$weightedP2Eps,$weightedFy27Revenue,$weightedFy27Ni,$weightedFy27Eps,$weightedFy28Revenue,$weightedFy28Ni,$weightedFy28Eps)

$consensus27Revenue = [decimal]7.16428
$consensus27Ni = [decimal]1.53657
$consensus27ReportedEps = [decimal]4.46
$consensus28Revenue = [decimal]10.42626
$consensus28Ni = [decimal]2.50051
$consensus28ReportedEps = [decimal]7.25
Write-Output ("CONSENSUS_GAP|FY27Revenue={0:F6}|FY27NI={1:F6}|FY27EPS={2:F6}|FY28Revenue={3:F6}|FY28NI={4:F6}|FY28EPS={5:F6}" -f ($weightedFy27Revenue-$consensus27Revenue),($weightedFy27Ni-$consensus27Ni),($weightedFy27Eps-$consensus27ReportedEps),($weightedFy28Revenue-$consensus28Revenue),($weightedFy28Ni-$consensus28Ni),($weightedFy28Eps-$consensus28ReportedEps))

# Outside fair-value totals are diagnostics only; this subtraction is not an applied change.
$sondeWeightedValue = [decimal]131.33
$fundamentalyticsValue = [decimal]70.00
Write-Output ("OUTSIDE_TOTAL_GAP|Sonde={0:F2}|SondeMinusModel={1:F9}|Fundamentalytics={2:F2}|FundamentalyticsMinusModel={3:F9}" -f $sondeWeightedValue,($sondeWeightedValue-$baseWeighted),$fundamentalyticsValue,($fundamentalyticsValue-$baseWeighted))
