$ErrorActionPreference = 'Stop'

# SNPS review-stage independent rebuild. USD millions except per-share amounts.
# Import only the model-stage driver definitions, then rebuild the refute edits
# with separate review code.
. .\03-model-dcf.ps1 | Out-Null

$control = [decimal]0.1 + [decimal]0.2
if ($control -ne [decimal]0.3) { throw 'Decimal arithmetic control failed.' }

# Recheck the touched baseline and timing.
$reviewCash = [decimal]3606.286
$reviewInvestments = [decimal]1.383
$reviewMinimumCash = [decimal]1500
$reviewExcessAssets = $reviewCash + $reviewInvestments - $reviewMinimumCash
if ($reviewExcessAssets -ne [decimal]2107.669) { throw 'Excess-assets rebuild failed.' }

$reviewDaysCurrent = ([datetime]'2027-10-31' - [datetime]'2026-11-15').Days
$reviewDaysNext = ([datetime]'2027-11-15' - [datetime]'2027-10-31').Days
if ($reviewDaysCurrent -ne 350 -or $reviewDaysNext -ne 15) { throw 'Timing rebuild failed.' }

$reviewO5Margins = [decimal[]]@(
    $q3NormalizedOperatingMargin, [decimal]0.130, [decimal]0.110,
    [decimal]0.090, [decimal]0.090, [decimal]0.095, [decimal]0.100,
    [decimal]0.100, [decimal]0.100, [decimal]0.100
)

function New-ReviewFiscalPath {
    param([decimal]$Opening, [decimal[]]$GrowthRates)
    $path = [System.Collections.Generic.List[decimal]]::new()
    $path.Add($Opening)
    foreach ($growthRate in $GrowthRates) {
        $path.Add($path[$path.Count - 1] * ([decimal]1 + $growthRate))
    }
    return $path.ToArray()
}

function ConvertTo-ReviewPeriodPath {
    param([decimal[]]$FiscalPath)
    $path = [System.Collections.Generic.List[decimal]]::new()
    for ($periodIndex = 0; $periodIndex -lt 10; $periodIndex++) {
        $path.Add(($FiscalPath[$periodIndex] * [decimal]350 +
            $FiscalPath[$periodIndex + 1] * [decimal]15) / [decimal]365)
    }
    return $path.ToArray()
}

function Invoke-ReviewOutcome {
    param(
        [pscustomobject]$Driver,
        [decimal]$ExcessAssets,
        [decimal[]]$MarginPath
    )

    $eda = ConvertTo-ReviewPeriodPath (New-ReviewFiscalPath $Driver.EdaStart $Driver.EdaGrowth)
    $sa = ConvertTo-ReviewPeriodPath (New-ReviewFiscalPath $Driver.SaStart $Driver.SaGrowth)
    $ip = ConvertTo-ReviewPeriodPath (New-ReviewFiscalPath $Driver.IpStart $Driver.IpGrowth)
    $other = ConvertTo-ReviewPeriodPath (New-ReviewFiscalPath $Driver.OtherStart $Driver.OtherGrowth)

    $rows = [System.Collections.Generic.List[object]]::new()
    $openingRevenue = [decimal]9715
    $openingDebtBalance = $openingDebt
    $openingCapitalBalance = $openingInvestedCapital
    $discountFactor = [decimal]1
    $explicitPv = [decimal]0

    for ($periodIndex = 0; $periodIndex -lt 10; $periodIndex++) {
        $revenue = $eda[$periodIndex] + $sa[$periodIndex] + $ip[$periodIndex] + $other[$periodIndex]
        $operatingIncome = $revenue * $MarginPath[$periodIndex]
        $interest = $openingDebtBalance * $debtRates[$periodIndex]
        $pretaxIncome = $operatingIncome - $interest
        $netIncome = $pretaxIncome * ([decimal]1 - $Driver.TaxRates[$periodIndex])
        $da = if ($periodIndex -eq 0) { $fy27Da } else { $revenue * $Driver.DaRatios[$periodIndex] }
        $capex = if ($periodIndex -eq 0) { $Driver.Period1Capex } else {
            $revenue * $Driver.CapexRatios[$periodIndex]
        }
        $workingCapital = ($revenue - $openingRevenue) * $Driver.WcIntensity
        $otherReinvestment = $revenue * $Driver.OtherReinvestmentRatio
        $netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $workingCapital -
            $otherReinvestment + $netBorrowing
        $closingCapital = $openingCapitalBalance + $netInvestment
        $closingDebt = $openingDebtBalance + $netBorrowing
        $discountFactor = $discountFactor * ([decimal]1 + $r)
        $pv = $ownerCash / $discountFactor
        $explicitPv += $pv

        if ($ownerCash -ne ($netIncome + $da - $capex - $workingCapital -
            $otherReinvestment + $netBorrowing)) { throw "Owner cash failed: $($Driver.Id)." }
        $financingDifference = ($closingDebt / $closingCapital) - $L
        if ($financingDifference -lt [decimal]0) { $financingDifference = -$financingDifference }
        if ($financingDifference -gt [decimal]0.0000000000000000000000001) {
            throw "Financing share failed: $($Driver.Id)."
        }

        $rows.Add([pscustomobject]@{
            Period = $periodIndex + 1
            Revenue = $revenue
            Margin = $MarginPath[$periodIndex]
            NetIncome = $netIncome
            DA = $da
            Capex = $capex
            WorkingCapital = $workingCapital
            OtherReinvestment = $otherReinvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            DiscountFactor = $discountFactor
            PV = $pv
            ClosingDebt = $closingDebt
            ClosingCapital = $closingCapital
        })

        $openingRevenue = $revenue
        $openingDebtBalance = $closingDebt
        $openingCapitalBalance = $closingCapital
    }

    $p10 = $rows[9]
    $terminalRevenue = $p10.Revenue * ([decimal]1 + $Driver.TerminalGrowth)
    $terminalOperatingIncome = $terminalRevenue * $MarginPath[9]
    $terminalInterest = $p10.ClosingDebt * $debtRates[9]
    $terminalNetIncome = ($terminalOperatingIncome - $terminalInterest) *
        ([decimal]1 - $Driver.TaxRates[9])
    $terminalDa = $terminalRevenue * $Driver.DaRatios[9]
    $terminalCapex = $terminalRevenue * $Driver.CapexRatios[9]
    $terminalWorkingCapital = ($terminalRevenue - $p10.Revenue) * $Driver.WcIntensity
    $terminalOther = $terminalRevenue * $Driver.OtherReinvestmentRatio
    $terminalInvestment = $terminalCapex - $terminalDa + $terminalWorkingCapital + $terminalOther
    $terminalBorrowing = $L * $terminalInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex -
        $terminalWorkingCapital - $terminalOther + $terminalBorrowing
    $terminalValue = $terminalOwnerCash / ($r - $Driver.TerminalGrowth)
    $pvTerminal = $terminalValue / $p10.DiscountFactor
    $equityValue = $explicitPv + $pvTerminal + $ExcessAssets
    $perShare = $equityValue / $shares

    return [pscustomobject]@{
        Rows = $rows.ToArray()
        ExplicitPv = $explicitPv
        TerminalOwnerCash = $terminalOwnerCash
        TerminalValue = $terminalValue
        PvTerminal = $pvTerminal
        EquityValue = $equityValue
        PerShare = $perShare
    }
}

$stageValues = [ordered]@{
    O1 = [decimal]355.049910
    O2 = [decimal]276.117900
    O3 = [decimal]218.153103
    O4 = [decimal]125.167891
    O5 = [decimal]50.086554
}
$displayValues = [ordered]@{
    O1 = [decimal]355.05
    O2 = [decimal]276.12
    O3 = [decimal]218.15
    O4 = [decimal]125.17
    O5 = [decimal]50.09
}

function Get-ReviewAbsolute([decimal]$Value) {
    if ($Value -lt [decimal]0) { return -$Value }
    return $Value
}

$reviewResults = [System.Collections.Generic.List[object]]::new()
$probabilityTotal = [decimal]0
$weightedExact = [decimal]0
$weightedDisplayed = [decimal]0
foreach ($driver in $outcomes) {
    $finalMargins = if ($driver.Id -eq 'O5') { $reviewO5Margins } else { [decimal[]]$driver.Margins.Clone() }
    $final = Invoke-ReviewOutcome $driver $reviewExcessAssets $finalMargins
    $beforeR1 = Invoke-ReviewOutcome $driver $excessAssets ([decimal[]]$driver.Margins.Clone())
    $afterR1 = Invoke-ReviewOutcome $driver $reviewExcessAssets ([decimal[]]$driver.Margins.Clone())
    $r1Effect = $afterR1.PerShare - $beforeR1.PerShare
    $r3Effect = $final.PerShare - $afterR1.PerShare

    if ((Get-ReviewAbsolute ($final.PerShare - $stageValues[$driver.Id])) -gt [decimal]0.000001) {
        throw "Stage-value mismatch: $($driver.Id)."
    }

    $reviewResults.Add([pscustomobject]@{
        Id = $driver.Id
        Name = $driver.Name
        Probability = $driver.Probability
        BeforeR1 = $beforeR1
        AfterR1 = $afterR1
        Final = $final
        R1Effect = $r1Effect
        R3Effect = $r3Effect
    })
    $probabilityTotal += $driver.Probability
    $weightedExact += $final.PerShare * $driver.Probability
    $weightedDisplayed += $displayValues[$driver.Id] * $driver.Probability
}
if ((Get-ReviewAbsolute ($probabilityTotal - [decimal]1)) -gt [decimal]0.000000001) {
    throw 'Probability total outside tolerance.'
}
if ([decimal]::Round($weightedExact, 2, [MidpointRounding]::AwayFromZero) -ne [decimal]226.71) {
    throw 'Exact weighted value failed.'
}
if ([decimal]::Round($weightedDisplayed, 2, [MidpointRounding]::AwayFromZero) -ne [decimal]226.71) {
    throw 'Displayed weighted value failed.'
}

# Parse and validate the exact bare JSON array intended for the final answer.
$finalJson = @'
[
  {"name": "Converged platform", "probability": 0.20, "fair_value": 355.05},
  {"name": "IP royalty engine", "probability": 0.18, "fair_value": 276.12},
  {"name": "Durable franchise", "probability": 0.37, "fair_value": 218.15},
  {"name": "Integration overreach", "probability": 0.17, "fair_value": 125.17},
  {"name": "Toolchain commoditization", "probability": 0.08, "fair_value": 50.09}
]
'@
$parsedJson = $finalJson | ConvertFrom-Json
if ($parsedJson.Count -ne 5) { throw 'JSON outcome count failed.' }
for ($i = 0; $i -lt $parsedJson.Count; $i++) {
    $propertyNames = @($parsedJson[$i].PSObject.Properties.Name)
    if (($propertyNames -join '|') -ne 'name|probability|fair_value') { throw 'JSON shape failed.' }
    $reviewRow = $reviewResults[$i]
    if ($parsedJson[$i].name -ne $reviewRow.Name -or
        [decimal]$parsedJson[$i].probability -ne $reviewRow.Probability -or
        [decimal]$parsedJson[$i].fair_value -ne $displayValues[$reviewRow.Id]) {
        throw "JSON/table mismatch: $($reviewRow.Id)."
    }
}

function F3([decimal]$x) { $x.ToString('0.000') }
function F6([decimal]$x) { $x.ToString('0.000000') }
function P3([decimal]$x) { ($x * [decimal]100).ToString('0.000') + '%' }

Write-Output 'CONTROL AND TOUCHED BASELINE'
Write-Output "DecimalControl|$control"
Write-Output "ExcessAssets|Cash $reviewCash|Investments $reviewInvestments|Minimum $reviewMinimumCash|Result $reviewExcessAssets"
Write-Output "Timing|CurrentFY $reviewDaysCurrent|NextFY $reviewDaysNext|Total $($reviewDaysCurrent + $reviewDaysNext)"
Write-Output ''
Write-Output 'FINAL VALUATION REBUILD'
Write-Output 'ID|ExplicitPV|TerminalOwnerCash|TerminalValue|PVTerminal|ExcessAssets|EquityValue|PerShare|PriorStage|Difference'
foreach ($result in $reviewResults) {
    $z = $result.Final
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}" -f $result.Id,
        (F3 $z.ExplicitPv),(F3 $z.TerminalOwnerCash),(F3 $z.TerminalValue),
        (F3 $z.PvTerminal),(F3 $reviewExcessAssets),(F3 $z.EquityValue),
        (F6 $z.PerShare),(F6 $stageValues[$result.Id]),
        (F6 ($z.PerShare - $stageValues[$result.Id])))
}
Write-Output ''
Write-Output 'APPLIED FINDING EFFECTS'
Write-Output 'ID|R1Effect|R3Effect'
foreach ($result in $reviewResults) {
    Write-Output ("{0}|{1}|{2}" -f $result.Id,(F6 $result.R1Effect),(F6 $result.R3Effect))
}
Write-Output ''
Write-Output 'O5 CHANGED SCHEDULE P1-P3'
Write-Output 'Period|BeforeMargin|AfterMargin|Revenue|BeforeNetIncome|AfterNetIncome|BeforeOwnerCash|AfterOwnerCash|BeforePV|AfterPV'
$o5Review = $reviewResults | Where-Object { $_.Id -eq 'O5' }
for ($i = 0; $i -lt 3; $i++) {
    $before = $o5Review.AfterR1.Rows[$i]
    $after = $o5Review.Final.Rows[$i]
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}" -f ($i + 1),
        (P3 $before.Margin),(P3 $after.Margin),(F3 $after.Revenue),
        (F3 $before.NetIncome),(F3 $after.NetIncome),(F3 $before.OwnerCash),
        (F3 $after.OwnerCash),(F3 $before.PV),(F3 $after.PV))
}
Write-Output ''
Write-Output 'TABLE AND JSON CHECKS'
Write-Output "ProbabilityTotal|$(F6 $probabilityTotal)"
Write-Output "WeightedExact|$(F6 $weightedExact)"
Write-Output "WeightedDisplayed|$(F6 $weightedDisplayed)"
Write-Output "WeightedToCent|$([decimal]::Round($weightedExact, 2, [MidpointRounding]::AwayFromZero).ToString('0.00'))"
Write-Output "JsonParsed|True|Rows $($parsedJson.Count)|Shape name,probability,fair_value"
