param([switch]$Export)
$ErrorActionPreference = 'Stop'

# QDD Research, PNFP, Consensus estimates and implied multiples, retrieved 2026-12-15.
$streetRevenue = @{2026=5.099d; 2027=5.553d; 2028=5.987d}
$streetAdjustedEps = @{2026=10.27d; 2027=11.63d; 2028=13.03d}
# S&P Global Market Intelligence via Simply Wall St, forecasts as of 2026-12-14.
$vendorIncome = @{2026=1.2d; 2027=1.7d; 2028=1.9d}
$runShares = .151726528d
$observations = [ordered]@{ A='Franchise Compounds'; B='Franchise Leakage'; C='BHG Funding Break'; D='Regulatory Resolution' }
$periodDays = @{ 2026=365d; 2027=365d; 2028=366d }
$modelAcquisitionCost = @((.085d * (349d/365d)),0d)
$modelMarginalTax = @((.205d * (349d/365d) + .225d * (16d/365d)),.214d)
$rate = .0946d
$growth = .038d
$leverage = 1.757d / 16.367d
$resolutionAssets = 126.202d + .5944d
$resolutionClaimsAndCosts = 116.075d + .600d + .775d + .003d + .850d
$resolutionRecoveryRate = .915d

if ((6d/12d)*.4d + (6d/12d)*.6d -ne .5d) { throw 'Consensus date arithmetic check failed.' }
$changes = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-change-stages.csv'))
$terms = @(Import-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv'))
$paths = @{}
$weights = @{}
foreach ($line in $changes) {
    $id = $line.ID
    $weights[$id] = [decimal]$line.P
    if ($id -eq 'D') {
        $resolutionPv = ($resolutionAssets * $resolutionRecoveryRate - $resolutionClaimsAndCosts) / $runShares
        for ($yearOfPayment=1; $yearOfPayment -le 3; $yearOfPayment++) { $resolutionPv /= 1d + $rate }
        if ([math]::Abs($resolutionPv - [decimal]$line.Unfloored) -gt 1e-12d -or [decimal]$line.Final -ne [math]::Max(0d,$resolutionPv)) {
            throw 'Resolution waterfall recheck failed.'
        }
        continue
    }
    $paths[$id] = @(Import-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedules.csv"))
    $term = $terms | Where-Object ID -eq $id
    $discount = 1d
    $presentValue = 0d
    foreach ($year in $paths[$id]) {
        $discount *= 1d + $rate
        $taxTiming = 0d
        if ([int]$year.Period -le 5) { $taxTiming=.005d }
        $directOwnerCash = [decimal]$year.CommonIncome + [decimal]$year.Da - [decimal]$year.Capex -
            [decimal]$year.WorkingCapital - [decimal]$year.OtherInvestment + $taxTiming + [decimal]$year.NetBorrow
        if ([math]::Abs($directOwnerCash - [decimal]$year.OwnerCash) -gt 1e-12d) { throw "Owner cash differs for $id year $($year.Period)." }
        $presentValue += $directOwnerCash / $discount
    }
    $invest = ($growth/$rate)*[decimal]$term.Nopat
    $terminalPv = ([decimal]$term.TerminalIncome - (1d-$leverage)*$invest)/($rate-$growth)/$discount - [decimal]$term.CouponStubPv
    if ([math]::Abs(($presentValue+$terminalPv)/$runShares - [decimal]$line.Final) -gt 1e-12d) { throw "Final valuation recheck failed for $id." }
}

function Get-Rebased($series, [int]$period) {
    $year = 2025 + $period
    $laterYear = $year + 1
    $daysInPriorYear = 16d
    $daysInLaterYear = $periodDays[$laterYear] - 16d
    $series[$year] * $daysInPriorYear / $periodDays[$year] + $series[$laterYear] * $daysInLaterYear / $periodDays[$laterYear]
}

$comparison = @()
$gapDetails = @()
for ($period=1; $period -le 2; $period++) {
    $streetSales = Get-Rebased $streetRevenue $period
    $streetEps = Get-Rebased $streetAdjustedEps $period
    $streetIncome = $streetEps * $runShares
    $reportedIncome = Get-Rebased $vendorIncome $period
    $a = $paths.A[$period-1]
    $aSales = [decimal]$a.Revenue
    $aIncome = [decimal]$a.CommonIncome
    $weightedSales=0d; $weightedIncome=0d
    foreach ($id in $paths.Keys) {
        $weightedSales += $weights[$id] * [decimal]$paths[$id][$period-1].Revenue
        $weightedIncome += $weights[$id] * [decimal]$paths[$id][$period-1].CommonIncome
    }
    $comparison += [pscustomobject]@{ Period=$period; Series='Consensus, standardized adjusted'; Revenue=$streetSales; NetIncome=$streetIncome; EPS=$streetEps }
    $comparison += [pscustomobject]@{ Period=$period; Series='Probability-weighted model'; Revenue=$weightedSales; NetIncome=$weightedIncome; EPS=$weightedIncome/$runShares }
    $comparison += [pscustomobject]@{ Period=$period; Series='A, Franchise Compounds'; Revenue=$aSales; NetIncome=$aIncome; EPS=$aIncome/$runShares }
    $basis = $modelAcquisitionCost[$period-1] * (1d - $modelMarginalTax[$period-1])
    $scale = ($streetSales-$aSales) * ($aIncome/$aSales)
    $gap = $streetIncome - $aIncome
    $margin = $gap-$basis-$scale
    if ($gap -ne ($basis+$scale+$margin)) { throw 'Consensus gap does not add up.' }
    $gapDetails += [pscustomobject]@{ Period=$period; Gap=$gap; IdentifiedBasis=$basis; Scale=$scale; Residual=$margin;
        SeparateVendorNIApprox=$reportedIncome; EPSOnRunSharesApprox=$reportedIncome/$runShares }
}

$jsonLines = @()
$probability = 0d
$printedWeighted = 0d
$culture = [System.Globalization.CultureInfo]::InvariantCulture
foreach ($line in $changes) {
    $p = [decimal]$line.P
    $price = [math]::Round([decimal]$line.Final,2)
    $precision = .05d
    if ($p -lt .10d) { $precision = .01d }
    if ($p % $precision -ne 0d -or -not $observations[$line.ID]) { throw 'Invalid probability or outcome name.' }
    $probability += $p
    $printedWeighted += $p * $price
    $jsonLines += '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $observations[$line.ID],$p.ToString('F2',$culture),$price.ToString('F2',$culture)
}
$outcomeJson = "[`n" + ($jsonLines -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $outcomeJson
$parsedWeighted = 0d
for ($i=0; $i -lt $changes.Count; $i++) {
    $object = $parsed[$i]
    if (($object.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $object.name -ne $observations[$changes[$i].ID] -or [decimal]$object.probability -ne [decimal]$changes[$i].P -or
        [decimal]$object.fair_value -ne [math]::Round([decimal]$changes[$i].Final,2)) { throw 'JSON outcome differs from final table.' }
    $parsedWeighted += [decimal]$object.probability * [decimal]$object.fair_value
}
if ($parsed.Count -ne 4 -or [math]::Abs(1d - $probability) -gt 0.000000001d -or $parsedWeighted -ne $printedWeighted) {
    throw 'Outcome completeness check failed.'
}

$comparison | Format-Table Period,Series,@{L='Revenue';E={'{0:F4}'-f $_.Revenue}},@{L='NetIncome';E={'{0:F4}'-f $_.NetIncome}},@{L='EPS';E={'{0:F4}'-f $_.EPS}}
$gapDetails | Format-List
foreach ($id in @('A','B','C')) {
    $year5 = $paths[$id][4]
    $year10 = $paths[$id][9]
    $revenue5 = [decimal]$year5.Revenue
    $revenue10 = [decimal]$year10.Revenue
    $incrementalOperatingMargin = ($revenue10*[decimal]$year10.Margin - $revenue5*[decimal]$year5.Margin) / ($revenue10-$revenue5)
    '{0} years 5 to 10: incremental operating margin {1:P2}; loans {2:F3} to {3:F3}; CET1 {4:P2} to {5:P2}' -f
        $id,$incrementalOperatingMargin,([decimal]$year5.Loans),([decimal]$year10.Loans),([decimal]$year5.Cet1),([decimal]$year10.Cet1)
}
"Weighted per published share results: $printedWeighted, rounded to $([math]::Round($printedWeighted,2))."
"Resolution zero-recovery haircut threshold: $(1d-$resolutionClaimsAndCosts/$resolutionAssets)."
$outcomeJson
if ($Export) {
    $comparison | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $gapDetails | Export-Csv (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json') -Value $outcomeJson -Encoding utf8
}
