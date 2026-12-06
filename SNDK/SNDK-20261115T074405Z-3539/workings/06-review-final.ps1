$ErrorActionPreference = 'Stop'

# SNDK stage 06 review. Monetary amounts are USD millions and per-share values
# use 151 million diluted shares. The stage-04 file supplies only the published
# driver arrays and constants; this script independently rebuilds every changed
# outcome without calling its Build function or using its calculated schedules.
$null = . .\04-refute-recompute.ps1

function Dec([string]$text) {
    [decimal]::Parse($text, [Globalization.CultureInfo]::InvariantCulture)
}
function F6([decimal]$value) { '{0:F6}' -f $value }
function F2([decimal]$value) { '{0:F2}' -f $value }

# Known decimal checks before valuation arithmetic.
$known = Dec '1'
1..3 | ForEach-Object { $known *= Dec '1.10' }
if ($known -ne (Dec '1.331')) { throw 'Repeated decimal multiplication failed.' }
if ((Dec '100') / (Dec '4') -ne (Dec '25')) { throw 'Decimal division failed.' }

$reviewRate = (Dec '0.0515') + (Dec '0.0441')
$reviewGrowth = Dec '0.02'
$reviewShares = Dec '151'
$reviewExcessAssets = (Dec '2109') + (Dec '2289')
$reviewOpeningPPE = Dec '705'
$reviewOpeningIC = (Dec '18134') - $reviewExcessAssets
$reviewQ2Fraction = (Dec '47') / (Dec '91')
$reviewAnnualFee = (Dec '1500') * (Dec '0.00175')
$reviewPartialFeeDays = [decimal](((Get-Date '2031-09-09') - (Get-Date '2030-11-15')).Days)
$reviewPartialFee = $reviewAnnualFee * $reviewPartialFeeDays / (Dec '365')

function Get-ReviewValue {
    param(
        [Parameter(Mandatory)] [object] $Outcome,
        [Parameter(Mandatory)] [decimal] $FinalStubDays,
        [Parameter(Mandatory)] [bool] $IncludeRevolverFee,
        [Parameter(Mandatory)] [decimal] $OpeningNWC
    )

    $stubFraction = $FinalStubDays / (Dec '91')
    $periodOneRevenue =
        $Outcome.Components[0] * $reviewQ2Fraction +
        $Outcome.Components[1] +
        $Outcome.Components[2] +
        $Outcome.Components[3] +
        $Outcome.Components[4] * $stubFraction

    $dataCenter = (Dec '19208') * ((Dec '1') + $Outcome.VDC[0]) * ((Dec '1') + $Outcome.PDC[0])
    $edge = (Dec '23328') * ((Dec '1') + $Outcome.VE[0]) * ((Dec '1') + $Outcome.PE[0])
    $consumer = (Dec '1588') * ((Dec '1') + $Outcome.VC[0]) * ((Dec '1') + $Outcome.PC[0])
    $calibration = $periodOneRevenue / ($dataCenter + $edge + $consumer)
    $dataCenter *= $calibration
    $edge *= $calibration
    $consumer *= $calibration

    $nwc = $OpeningNWC
    $ppe = $reviewOpeningPPE
    $otherCapital = $reviewOpeningIC - $nwc - $ppe
    $discountFactor = Dec '1'
    $explicitPV = Dec '0'
    $rows = @()

    for ($year = 0; $year -lt 10; $year++) {
        if ($year -gt 0) {
            $dataCenter *= ((Dec '1') + $Outcome.VDC[$year]) * ((Dec '1') + $Outcome.PDC[$year])
            $edge *= ((Dec '1') + $Outcome.VE[$year]) * ((Dec '1') + $Outcome.PE[$year])
            $consumer *= ((Dec '1') + $Outcome.VC[$year]) * ((Dec '1') + $Outcome.PC[$year])
        }

        $revenue = $dataCenter + $edge + $consumer
        $operatingIncome = $revenue * ($Outcome.GM[$year] - $Outcome.Opex[$year])
        $fee = Dec '0'
        if ($IncludeRevolverFee) {
            if ($year -lt 4) { $fee = $reviewAnnualFee }
            elseif ($year -eq 4) { $fee = $reviewPartialFee }
        }
        $pretaxIncome = $operatingIncome - $fee
        $tax = $pretaxIncome * $Outcome.Tax[$year]
        $netIncome = $pretaxIncome - $tax
        $da = $revenue * $Outcome.DA[$year]
        $capex = $revenue * $Outcome.Capex[$year]
        $workingCapitalInvestment = $revenue * $Outcome.WC[$year]
        $otherInvestment = $revenue * $Outcome.Other[$year]
        $ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherInvestment

        $nwc += $workingCapitalInvestment
        $ppe += $capex - $da
        $otherCapital += $otherInvestment
        $investedCapital = $nwc + $ppe + $otherCapital

        $discountFactor *= (Dec '1') + $reviewRate
        $presentValue = $ownerCash / $discountFactor
        $explicitPV += $presentValue
        $rows += [pscustomobject]@{
            Year = $year + 1; Revenue = $revenue; NetIncome = $netIncome
            OwnerCash = $ownerCash; NWC = $nwc; InvestedCapital = $investedCapital
            DiscountFactor = $discountFactor; PresentValue = $presentValue
        }
    }

    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ((Dec '1') + $reviewGrowth)
    $terminalNOPAT = $terminalRevenue * ($Outcome.GM[9] - $Outcome.Opex[9]) * ((Dec '1') - $Outcome.Tax[9])
    $terminalDA = $terminalRevenue * $Outcome.DA[9]
    $terminalCapex = $terminalRevenue * $Outcome.Capex[9]
    $terminalNWC = $last.NWC * ((Dec '1') + $reviewGrowth)
    $terminalWorkingCapitalInvestment = $terminalNWC - $last.NWC
    $terminalOtherInvestment = $terminalRevenue * $Outcome.Other[9]
    $terminalOwnerCash =
        $terminalNOPAT + $terminalDA - $terminalCapex -
        $terminalWorkingCapitalInvestment - $terminalOtherInvestment
    $terminalValue = $terminalOwnerCash / ($reviewRate - $reviewGrowth)
    $terminalPV = $terminalValue / $last.DiscountFactor
    $equityValue = $explicitPV + $terminalPV + $reviewExcessAssets

    [pscustomobject]@{
        ID = $Outcome.ID
        Name = $Outcome.Name
        Probability = $Outcome.P
        Rows = $rows
        ExplicitPV = $explicitPV
        TerminalValue = $terminalValue
        TerminalPV = $terminalPV
        PerShare = $equityValue / $reviewShares
    }
}

$variants = [ordered]@{
    Modeled = @{ StubDays = Dec '44'; IncludeFee = $false; OpeningNWC = Dec '6585' }
    R1Timing = @{ StubDays = Dec '45'; IncludeFee = $false; OpeningNWC = Dec '6585' }
    R2Fee = @{ StubDays = Dec '45'; IncludeFee = $true; OpeningNWC = Dec '6585' }
    R3Deposit = @{ StubDays = Dec '45'; IncludeFee = $true; OpeningNWC = Dec '6515' }
}

$review = [ordered]@{}
foreach ($variantName in $variants.Keys) {
    $variant = $variants[$variantName]
    $review[$variantName] = @($outcomes | ForEach-Object {
        Get-ReviewValue -Outcome $_ -FinalStubDays $variant.StubDays `
            -IncludeRevolverFee $variant.IncludeFee -OpeningNWC $variant.OpeningNWC
    })
}

Write-Output ("CONSTANTS|r={0}|g={1}|shares={2}|excess_assets={3}|annual_fee={4}|partial_fee_days={5}|partial_fee={6}" -f
    $reviewRate, $reviewGrowth, $reviewShares, $reviewExcessAssets,
    $reviewAnnualFee, $reviewPartialFeeDays, (F6 $reviewPartialFee))

$sequence = @('Modeled', 'R1Timing', 'R2Fee', 'R3Deposit')
foreach ($variantName in $sequence) {
    $weighted = Dec '0'
    foreach ($result in $review[$variantName]) {
        $weighted += $result.Probability * $result.PerShare
        Write-Output ("VALUE|{0}|{1}|per_share={2}|explicit_pv={3}|terminal_pv={4}|terminal_value={5}" -f
            $variantName, $result.ID, (F6 $result.PerShare), (F6 $result.ExplicitPV),
            (F6 $result.TerminalPV), (F6 $result.TerminalValue))
    }
    Write-Output ("WEIGHTED|{0}|{1}" -f $variantName, (F6 $weighted))
}

for ($stage = 1; $stage -lt $sequence.Count; $stage++) {
    $before = $review[$sequence[$stage - 1]]
    $after = $review[$sequence[$stage]]
    $weightedEffect = Dec '0'
    for ($i = 0; $i -lt $after.Count; $i++) {
        $effect = $after[$i].PerShare - $before[$i].PerShare
        $weightedEffect += $after[$i].Probability * $effect
        Write-Output ("EFFECT|{0}|{1}|{2}" -f $sequence[$stage], $after[$i].ID, (F6 $effect))
    }
    Write-Output ("EFFECT_WEIGHTED|{0}|{1}" -f $sequence[$stage], (F6 $weightedEffect))
}

$final = $review['R3Deposit']
$probabilitySum = Dec '0'
$weightedExact = Dec '0'
$weightedDisplayed = Dec '0'
$jsonRows = @()
foreach ($result in $final) {
    $probabilitySum += $result.Probability
    $weightedExact += $result.Probability * $result.PerShare
    $displayedValue = [decimal](F2 $result.PerShare)
    $weightedDisplayed += $result.Probability * $displayedValue
    $jsonRows += [ordered]@{
        name = $result.Name
        probability = $result.Probability
        fair_value = $displayedValue
    }
}

if ([math]::Abs([double]($probabilitySum - (Dec '1'))) -gt 1e-9) {
    throw "Probability sum failed: $probabilitySum"
}

$jsonText = $jsonRows | ConvertTo-Json -Depth 3
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne $final.Count) { throw 'JSON row count does not match the outcome table.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name | Sort-Object)
    if (($propertyNames -join ',') -ne 'fair_value,name,probability') {
        throw "JSON schema failed in row $i."
    }
    if ($parsed[$i].name -ne $final[$i].Name -or
        [decimal]$parsed[$i].probability -ne $final[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne [decimal](F2 $final[$i].PerShare)) {
        throw "JSON value mismatch in row $i."
    }
}

Write-Output ("CHECK|probability_sum={0}|weighted_exact={1}|weighted_from_displayed_values={2}|weighted_displayed_rounded={3}|json_rows={4}|json_schema=pass" -f
    (F6 $probabilitySum), (F6 $weightedExact), (F6 $weightedDisplayed),
    (F2 $weightedDisplayed), $parsed.Count)

