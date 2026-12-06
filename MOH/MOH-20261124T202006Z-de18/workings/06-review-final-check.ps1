# Molina Healthcare final review of the corrected outcome valuation
# Valuation date: 2026-11-24
# Units: USD millions except per-share values and ratios.
# Arithmetic: [decimal]; discount factors are built by repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Published values and change log to be checked. Forecast drivers and constants
# are the unchanged inputs at the top of 03-model-dcf.ps1; that file is loaded
# only for those inputs. None of its valuation functions or result objects are used.
$published = @(
    [pscustomobject]@{Id='O1';Name='Rate Reset';Probability=0.40d;FairValue=263.73d},
    [pscustomobject]@{Id='O2';Name='Dual Flywheel';Probability=0.15d;FairValue=352.77d},
    [pscustomobject]@{Id='O3';Name='Policy Retreat';Probability=0.15d;FairValue=88.70d},
    [pscustomobject]@{Id='O4';Name='Contract Erosion';Probability=0.10d;FairValue=160.46d},
    [pscustomobject]@{Id='O5';Name='Cost Trap';Probability=0.15d;FairValue=0.00d},
    [pscustomobject]@{Id='O6';Name='Capital Break';Probability=0.05d;FairValue=0.00d}
)
$publishedChanges = @(
    [pscustomobject]@{Finding='R1';Id='O1';Before=320.55d;After=263.73d},
    [pscustomobject]@{Finding='R1';Id='O2';Before=445.61d;After=369.78d},
    [pscustomobject]@{Finding='R1';Id='O3';Before=106.00d;After=88.70d},
    [pscustomobject]@{Finding='R1';Id='O4';Before=184.34d;After=160.46d},
    [pscustomobject]@{Finding='R1';Id='O5';Before=34.54d;After=0.00d},
    [pscustomobject]@{Finding='R2';Id='O2';Before=369.78d;After=352.77d}
)
$publishedSensitivities = @(
    [pscustomobject]@{Id='O1';Minus=317.01d;Plus=225.25d;NoBorrow=204.56d;Held=217.13d},
    [pscustomobject]@{Id='O2';Minus=428.29d;Plus=298.43d;NoBorrow=266.86d;Held=261.76d},
    [pscustomobject]@{Id='O3';Minus=107.64d;Plus=74.92d;NoBorrow=61.19d;Held=17.13d},
    [pscustomobject]@{Id='O4';Minus=192.84d;Plus=137.02d;NoBorrow=122.60d;Held=86.21d},
    [pscustomobject]@{Id='O5';Minus=0.00d;Plus=0.00d;NoBorrow=0.00d;Held=0.00d}
)
[decimal]$publishedWeighted = 187.76d

$null = . .\03-model-dcf.ps1

function Round2([decimal]$Value) {
    [decimal]::Round($Value,2,[System.MidpointRounding]::AwayFromZero)
}

function F2([decimal]$Value) { $Value.ToString('0.00') }

function Get-ReviewTax([decimal]$Ebt,[decimal]$OpeningNol) {
    [decimal]$closingNol = $OpeningNol
    [decimal]$tax = 0d
    if ($Ebt -lt 0d) {
        $closingNol += -$Ebt
    } else {
        [decimal]$taxable = $Ebt
        [decimal]$nolUsed = if ($closingNol -lt $taxable) { $closingNol } else { $taxable }
        $taxable -= $nolUsed
        $closingNol -= $nolUsed
        $tax = $taxable*$taxRate
    }
    [pscustomobject]@{Tax=$tax;ClosingNol=$closingNol}
}

function Invoke-ReviewPath(
    $Outcome,
    [decimal]$DiscountRate,
    [bool]$IncludeAllOperatingCapital,
    [bool]$UseO2MoatReturn,
    [bool]$AllowBorrowing,
    [bool]$HoldPreFadeRatios
) {
    $segment = [ordered]@{}
    foreach ($segmentName in @('Medicaid','Medicare','Marketplace','Other')) {
        $segment[$segmentName] =
            ($days2026*[decimal]$fy2026[$segmentName]+$days2027*[decimal]$Outcome.FY2027[$segmentName])/$daysInPeriod
    }

    [decimal]$debt = $openingDebt
    [decimal]$fixedAssets = $openingFixedAndIntangible
    [decimal]$currentNwc = $openingNwc
    [decimal]$operatingCapital =
        $openingOperatingCashInvestments+$openingCurrentOperatingAssets+$openingOtherOperatingAssets-
        $openingCurrentOperatingLiabilities-$openingOtherOperatingLiabilities
    [decimal]$nol = 0d
    [decimal]$discountFactor = 1d
    [decimal]$cashFlowPv = 0d
    [decimal]$preFadeMargin = 0d
    $rows = @()

    for ($periodIndex=0; $periodIndex -lt 10; $periodIndex++) {
        if ($periodIndex -gt 0) {
            foreach ($segmentName in @('Medicaid','Medicare','Marketplace','Other')) {
                $segment[$segmentName] *= 1d+[decimal]$Outcome.Growth[$segmentName][$periodIndex]
            }
        }
        [int]$ratioIndex = if ($HoldPreFadeRatios -and $periodIndex -ge 3) { 2 } else { $periodIndex }
        [decimal]$premium = $segment.Medicaid+$segment.Medicare+$segment.Marketplace+$segment.Other
        [decimal]$premiumTax = $premium*$premiumTaxRatio
        [decimal]$investmentIncome = $premium*$operatingInvestmentIncomeRatio
        [decimal]$otherRevenue = $premium*$otherRevenueRatio
        [decimal]$revenue = $premium+$premiumTax+$investmentIncome+$otherRevenue

        [decimal]$medicalCost = 0d
        foreach ($segmentName in @('Medicaid','Medicare','Marketplace','Other')) {
            $medicalCost += $segment[$segmentName]*[decimal]$Outcome.Mcr[$segmentName][$ratioIndex]
        }
        [decimal]$da = $revenue*[decimal]$Outcome.Da[$ratioIndex]
        [decimal]$capex = $revenue*[decimal]$Outcome.Capex[$ratioIndex]
        [decimal]$gna = $revenue*[decimal]$Outcome.Gna[$ratioIndex]
        [decimal]$operatingIncome =
            $revenue-$medicalCost-$premiumTax-$gna-$da-$revenue*$otherOperatingExpenseRatio
        if ($periodIndex -eq 2) { $preFadeMargin = $operatingIncome/$revenue }
        if ($HoldPreFadeRatios -and $periodIndex -ge 3) {
            $operatingIncome = $revenue*$preFadeMargin
        }

        [decimal]$ebt = $operatingIncome-$debt*$debtRate
        $taxResult = Get-ReviewTax $ebt $nol
        $nol = $taxResult.ClosingNol
        [decimal]$netIncome = $ebt-$taxResult.Tax

        [decimal]$targetNwc = $premium*[decimal]$Outcome.Nwc[$ratioIndex]
        [decimal]$operatingCash = $premium*$operatingCashInvestmentRatio
        [decimal]$currentAssets = $premium*$currentOperatingAssetRatio
        [decimal]$otherAssets = $premium*$otherOperatingAssetRatio
        [decimal]$currentLiabilities = $currentAssets-$targetNwc
        [decimal]$otherLiabilities = $premium*$otherOperatingLiabilityRatio
        [decimal]$targetOperatingCapital =
            $operatingCash+$currentAssets+$otherAssets-$currentLiabilities-$otherLiabilities
        [decimal]$workingCapitalInvestment = if ($IncludeAllOperatingCapital) {
            $targetOperatingCapital-$operatingCapital
        } else {
            $targetNwc-$currentNwc
        }
        [decimal]$otherReinvestment = $revenue*[decimal]$Outcome.OtherReinvestment[$periodIndex]
        [decimal]$netInvestment = $capex-$da+$workingCapitalInvestment+$otherReinvestment
        [decimal]$netBorrowing = if ($AllowBorrowing) { $L*$netInvestment } else { 0d }
        if ($debt+$netBorrowing -lt 0d) { $netBorrowing = -$debt }
        $debt += $netBorrowing
        [decimal]$ownerCashFlow =
            $netIncome+$da-$capex-$workingCapitalInvestment-$otherReinvestment+$netBorrowing

        $fixedAssets += $capex+$otherReinvestment-$da
        [decimal]$assets = $operatingCash+$currentAssets+$fixedAssets+$otherAssets
        [decimal]$equity = $assets-$currentLiabilities-$otherLiabilities-$debt
        [decimal]$balanceCheck = $assets-($currentLiabilities+$otherLiabilities+$debt+$equity)
        if (($balanceCheck -gt 0.000001d) -or ($balanceCheck -lt -0.000001d)) {
            throw "Balance sheet failure for $($Outcome.Id), period $($periodIndex+1)."
        }

        $discountFactor /= 1d+$DiscountRate
        [decimal]$presentValue = $ownerCashFlow*$discountFactor
        $cashFlowPv += $presentValue
        $rows += [pscustomobject]@{
            Period=$periodIndex+1;Revenue=$revenue;OperatingIncome=$operatingIncome;NetIncome=$netIncome
            WorkingCapitalInvestment=$workingCapitalInvestment;NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing;OwnerCashFlow=$ownerCashFlow;Debt=$debt
            DiscountFactor=$discountFactor;PresentValue=$presentValue;BalanceCheck=$balanceCheck
        }
        $currentNwc = $targetNwc
        $operatingCapital = $targetOperatingCapital
    }

    $p10 = $rows[9]
    [decimal]$p10Margin = $p10.OperatingIncome/$p10.Revenue
    [decimal]$p11Revenue = $p10.Revenue*(1d+$g)
    [decimal]$p11OperatingIncome = $p11Revenue*$p10Margin
    [decimal]$p11Ebt = $p11OperatingIncome-$p10.Debt*$debtRate
    $p11TaxResult = Get-ReviewTax $p11Ebt $nol
    [decimal]$p11NetIncome = $p11Ebt-$p11TaxResult.Tax
    [decimal]$p11Nopat = if ($p11OperatingIncome -gt 0d) {
        $p11OperatingIncome*(1d-$taxRate)
    } else {
        $p11OperatingIncome
    }
    [decimal]$terminalReturn = if ($UseO2MoatReturn -and $Outcome.Id -eq 'O2') { 0.12d } else { $DiscountRate }
    [decimal]$p11NetInvestment = ($g/$terminalReturn)*$p11Nopat
    [decimal]$terminalDebtShare = if ($AllowBorrowing) { $L } else { 0d }
    [decimal]$p11OwnerCashFlow = $p11NetIncome-$p11NetInvestment+$terminalDebtShare*$p11NetInvestment
    [decimal]$terminalValue = $p11OwnerCashFlow/($DiscountRate-$g)
    [decimal]$terminalPv = $terminalValue*$p10.DiscountFactor
    [decimal]$equityValue = $cashFlowPv+$terminalPv+$excessAssets
    [decimal]$unfloored = $equityValue/$shares
    [decimal]$fairValue = if ($unfloored -gt 0d) { $unfloored } else { 0d }
    [pscustomobject]@{
        Id=$Outcome.Id;Rows=$rows;CashFlowPv=$cashFlowPv;TerminalPv=$terminalPv
        EquityValue=$equityValue;Unfloored=$unfloored;FairValue=$fairValue
        TerminalReturn=$terminalReturn;P11Nopat=$p11Nopat;P11NetInvestment=$p11NetInvestment
        P11OwnerCashFlow=$p11OwnerCashFlow;TerminalValue=$terminalValue
    }
}

function Get-ReviewSet(
    [bool]$IncludeAllOperatingCapital,
    [bool]$UseO2MoatReturn,
    [decimal]$DiscountRate,
    [bool]$AllowBorrowing,
    [bool]$HoldPreFadeRatios
) {
    $set = @{}
    foreach ($outcome in $outcomes) {
        $set[$outcome.Id] = Invoke-ReviewPath $outcome $DiscountRate $IncludeAllOperatingCapital $UseO2MoatReturn $AllowBorrowing $HoldPreFadeRatios
    }
    $set
}

function Get-ReviewWeighted($Set) {
    [decimal]$weighted = 0d
    foreach ($outcome in $outcomes) {
        $weighted += [decimal]$outcome.Probability*[decimal]$Set[$outcome.Id].FairValue
    }
    # O6 has a 0.05 probability and zero recovery.
    $weighted
}

[decimal]$knownDiscount = 1d
$knownDiscount /= 1.10d
$knownDiscount /= 1.10d
if ([decimal]::Round($knownDiscount,12) -ne 0.826446280992d) {
    throw 'Known repeated-division discount check failed.'
}

$beforeR1 = Get-ReviewSet $false $true $r $true $false
$afterR1 = Get-ReviewSet $true $true $r $true $false
$final = Get-ReviewSet $true $false $r $true $false
$minus = Get-ReviewSet $true $false ($r-0.01d) $true $false
$plus = Get-ReviewSet $true $false ($r+0.01d) $true $false
$noBorrow = Get-ReviewSet $true $false $r $false $false
$held = Get-ReviewSet $true $false $r $true $true

# Recompute the unchanged restructuring outcome from its stated recovery inputs.
[decimal]$o6StartingEquity = 4155d
[decimal]$o6GoodwillAndIntangibles = 2073d
[decimal]$o6OtherAssetHaircut = (15652d-2073d)*0.15d
[decimal]$o6RestructuringCost = 500d
[decimal]$o6Unfloored =
    ($o6StartingEquity-$o6GoodwillAndIntangibles-$o6OtherAssetHaircut-$o6RestructuringCost)/$shares
[decimal]$o6FairValue = if ($o6Unfloored -gt 0d) { $o6Unfloored } else { 0d }
if ((Round2 $o6FairValue) -ne 0d) { throw 'O6 no longer floors to zero.' }

# Outcome and table checks.
[decimal]$probabilitySum = 0d
$seenIds = @{}
foreach ($row in $published) {
    if ([string]::IsNullOrWhiteSpace($row.Id) -or [string]::IsNullOrWhiteSpace($row.Name)) {
        throw 'Outcome table contains a blank ID or name.'
    }
    if ($seenIds.ContainsKey($row.Id)) { throw "Duplicate outcome ID $($row.Id)." }
    $seenIds[$row.Id] = $true
    $probabilitySum += [decimal]$row.Probability
    if (([decimal]$row.Probability % 0.05d) -ne 0d) {
        throw "Outcome $($row.Id) violates the weigh-stage probability step."
    }
}
if ((($probabilitySum-1d) -gt 0.000000001d) -or (($probabilitySum-1d) -lt -0.000000001d)) {
    throw "Probability sum is $probabilitySum."
}

foreach ($outcome in $outcomes) {
    $tableRow = @($published | Where-Object Id -eq $outcome.Id)
    if ($tableRow.Count -ne 1) { throw "Outcome $($outcome.Id) is missing from the final table." }
    if ((Round2 $final[$outcome.Id].FairValue) -ne [decimal]$tableRow[0].FairValue) {
        throw "Published value mismatch for $($outcome.Id): recomputed $(F2 $final[$outcome.Id].FairValue), published $(F2 $tableRow[0].FairValue)."
    }
    $r1Row = @($publishedChanges | Where-Object { $_.Finding -eq 'R1' -and $_.Id -eq $outcome.Id })
    if ($r1Row.Count -ne 1) { throw "R1 change log is missing $($outcome.Id)." }
    if (((Round2 $beforeR1[$outcome.Id].FairValue) -ne [decimal]$r1Row[0].Before) -or
        ((Round2 $afterR1[$outcome.Id].FairValue) -ne [decimal]$r1Row[0].After)) {
        throw "R1 change log mismatch for $($outcome.Id)."
    }
}
$r2Row = @($publishedChanges | Where-Object { $_.Finding -eq 'R2' -and $_.Id -eq 'O2' })
if ($r2Row.Count -ne 1 -or
    ((Round2 $afterR1.O2.FairValue) -ne [decimal]$r2Row[0].Before) -or
    ((Round2 $final.O2.FairValue) -ne [decimal]$r2Row[0].After)) {
    throw 'R2 change log mismatch for O2.'
}

foreach ($expected in $publishedSensitivities) {
    if (((Round2 $minus[$expected.Id].FairValue) -ne [decimal]$expected.Minus) -or
        ((Round2 $plus[$expected.Id].FairValue) -ne [decimal]$expected.Plus) -or
        ((Round2 $noBorrow[$expected.Id].FairValue) -ne [decimal]$expected.NoBorrow) -or
        ((Round2 $held[$expected.Id].FairValue) -ne [decimal]$expected.Held)) {
        throw "Sensitivity mismatch for $($expected.Id)."
    }
}

[decimal]$weightedFromPrintedTable = 0d
foreach ($row in $published) {
    $weightedFromPrintedTable += [decimal]$row.Probability*[decimal]$row.FairValue
}
if ((Round2 $weightedFromPrintedTable) -ne $publishedWeighted) {
    throw 'Printed outcome table does not reproduce the published weighted value.'
}

[decimal]$weightedBeforeR1 = Get-ReviewWeighted $beforeR1
[decimal]$weightedAfterR1 = Get-ReviewWeighted $afterR1
[decimal]$weightedFinal = Get-ReviewWeighted $final
[decimal]$r1Effect = $weightedAfterR1-$weightedBeforeR1
[decimal]$r2Effect = $weightedFinal-$weightedAfterR1
if (((Round2 $r1Effect) -ne -44.27d) -or ((Round2 $r2Effect) -ne -2.55d)) {
    throw 'Applied finding effect does not reproduce.'
}

# The literal final JSON is parsed and checked for exactly the required fields.
$jsonText = @'
[
  {"name": "Rate Reset", "probability": 0.40, "fair_value": 263.73},
  {"name": "Dual Flywheel", "probability": 0.15, "fair_value": 352.77},
  {"name": "Policy Retreat", "probability": 0.15, "fair_value": 88.70},
  {"name": "Contract Erosion", "probability": 0.10, "fair_value": 160.46},
  {"name": "Cost Trap", "probability": 0.15, "fair_value": 0.00},
  {"name": "Capital Break", "probability": 0.05, "fair_value": 0.00}
]
'@
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne $published.Count) { throw "JSON outcome count mismatch: parsed $($parsed.Count), expected $($published.Count)." }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name)
    if (($propertyNames -join '|') -ne 'name|probability|fair_value') {
        throw "JSON object $i has the wrong fields."
    }
    if (($parsed[$i].name -ne $published[$i].Name) -or
        ([decimal]$parsed[$i].probability -ne [decimal]$published[$i].Probability) -or
        ([decimal]$parsed[$i].fair_value -ne [decimal]$published[$i].FairValue)) {
        throw "JSON object $i does not match the final table."
    }
}

Write-Output ('CHECK|2-year DF at 10%=' + $knownDiscount.ToString('0.000000000000'))
Write-Output ('CHECK|probability sum=' + $probabilitySum.ToString('0.0000000000') + '|steps=pass|IDs=pass|change log=pass|JSON=pass')
Write-Output ('EFFECT|R1=' + (F2 $r1Effect) + '|R2=' + (F2 $r2Effect))
foreach ($outcome in $outcomes) {
    $id = $outcome.Id
    $result = $final[$id]
    Write-Output ('VALUE|' + $id + '|before R1=' + (F2 $beforeR1[$id].FairValue) +
        '|after R1=' + (F2 $afterR1[$id].FairValue) + '|final=' + (F2 $result.FairValue) +
        '|unfloored=' + (F2 $result.Unfloored) + '|PV P1-P10=' + (F2 $result.CashFlowPv) +
        '|PV terminal=' + (F2 $result.TerminalPv) + '|equity=' + (F2 $result.EquityValue))
    Write-Output ('TERMINAL|' + $id + '|R=' + (F2 (100d*$result.TerminalReturn)) +
        '%|NOPAT=' + (F2 $result.P11Nopat) + '|investment=' + (F2 $result.P11NetInvestment) +
        '|owner CF=' + (F2 $result.P11OwnerCashFlow) + '|TV=' + (F2 $result.TerminalValue))
    Write-Output ('SENS|' + $id + '|minus=' + (F2 $minus[$id].FairValue) +
        '|plus=' + (F2 $plus[$id].FairValue) + '|no borrowing=' + (F2 $noBorrow[$id].FairValue) +
        '|held=' + (F2 $held[$id].FairValue))
}
Write-Output ('VALUE|O6|unfloored=' + (F2 $o6Unfloored) + '|final=' + (F2 $o6FairValue))
Write-Output ('WEIGHTED|exact schedules=' + (F2 $weightedFinal) + '|printed inputs=' +
    $weightedFromPrintedTable.ToString('0.0000') + '|published=' + (F2 $publishedWeighted))
