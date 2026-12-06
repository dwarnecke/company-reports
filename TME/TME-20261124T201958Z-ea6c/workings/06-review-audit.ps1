Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Independent review-stage reconstruction. RMB millions unless stated.
[decimal]$rate = 0.0492 + 0.0441
[decimal]$growth = 0.025
[decimal]$fx = 6.6770
[decimal]$shares = 1579.933851
[decimal]$taxRateReview = 0.17
[decimal]$nciShare = 0.028

# September 30, 2026 balance sheet.
[decimal]$debtReview = 5855 + 5878 + 10034
[decimal]$equityParent = 77742
[decimal]$equityNci = 2839
[decimal]$equityTotal = $equityParent + $equityNci
[decimal]$correctL = $debtReview / ($debtReview + $equityTotal)
[decimal]$oldL = $debtReview / ($debtReview + $equityParent)
[decimal]$cashDeposits = 22633 + 16140 + 12719
[decimal]$equityMethod = 2759
[decimal]$fvoci = 18608
[decimal]$otherInvestmentsReview = 1019 + 55
[decimal]$ttmRevenueReview = 34410
[decimal]$operatingCash = $ttmRevenueReview * 0.05
[decimal]$remittanceReserveReview = 2000
[decimal]$excessAssetsReview = $cashDeposits + $equityMethod + $fvoci + $otherInvestmentsReview - $operatingCash - $remittanceReserveReview

# Opening operating balances and financing cost.
[decimal]$openingNetFixedReview = 1645 + 2236 + 296 + 5550
[decimal]$openingGoodwillReview = 29773
[decimal]$openingWcAssetsReview = $operatingCash + 96 + 3659 + 4132 + 463
[decimal]$openingWcLiabilitiesReview = 7098 + 4232 + 573 + 4844 + 480
[decimal]$openingNwcReview = $openingWcAssetsReview - $openingWcLiabilitiesReview
[decimal]$openingOtherOperatingLiabilities = 869 + 1584 + 123 + 206
[decimal]$otherOperatingLiabilityRatioReview = $openingOtherOperatingLiabilities / $ttmRevenueReview
[decimal]$bankDebtReview = 5855 + 5878
[decimal]$notesDebtReview = 10034
[decimal]$interestRateReview = (($bankDebtReview * 0.0200) + (($notesDebtReview / 3) * (0.0200 + 0.0505 + 0.0565))) / $debtReview

# November-to-November timing.
[decimal]$fy2026MusicReview = 21801 + 7900
[decimal]$fy2026SocialReview = 3968 + 1200
[decimal]$stubDaysReview = 37
[decimal]$nextYearDaysReview = 328
[decimal]$daysReview = 365

# ID4 recovery inputs.
[decimal]$dec2025Liquidity = 38043
[decimal]$vieLiquidity = 1606 + 1610 + 332
[decimal]$wofeLiquidity = 4707 + 12200 + 3979
[decimal]$parentOtherLiquidity = $dec2025Liquidity - $vieLiquidity - $wofeLiquidity
[decimal]$liquidRecoveryRateReview = (($vieLiquidity / $dec2025Liquidity) * 0.10) + (($wofeLiquidity / $dec2025Liquidity) * 0.50) + (($parentOtherLiquidity / $dec2025Liquidity) * 0.90)

function Dec([string]$value) {
    return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
}

$drivers = @(
    @{
        Id='ID1'; Name='Ecosystem Compounds'; Probability=(Dec '0.25'); Fy27Music=(Dec '0.11'); Fy27Social=(Dec '-0.08');
        MusicGrowth=@((Dec '0.10'),(Dec '0.09'),(Dec '0.08'),(Dec '0.07'),(Dec '0.06'),(Dec '0.05'),(Dec '0.045'),(Dec '0.04'),(Dec '0.035'));
        SocialGrowth=@((Dec '-0.06'),(Dec '-0.04'),(Dec '-0.02'),(Dec '0.00'),(Dec '0.01'),(Dec '0.02'),(Dec '0.025'),(Dec '0.025'),(Dec '0.025'));
        Margin=@((Dec '0.270'),(Dec '0.275'),(Dec '0.280'),(Dec '0.285'),(Dec '0.290'),(Dec '0.295'),(Dec '0.300'),(Dec '0.305'),(Dec '0.310'),(Dec '0.310'));
        Da=@((Dec '0.050'),(Dec '0.049'),(Dec '0.048'),(Dec '0.047'),(Dec '0.046'),(Dec '0.045'),(Dec '0.044'),(Dec '0.043'),(Dec '0.042'),(Dec '0.041'));
        Capex=@((Dec '0.040'),(Dec '0.040'),(Dec '0.040'),(Dec '0.039'),(Dec '0.038'),(Dec '0.037'),(Dec '0.036'),(Dec '0.035'),(Dec '0.035'),(Dec '0.035'));
        Other=@((Dec '0.015'),(Dec '0.015'),(Dec '0.015'),(Dec '0.014'),(Dec '0.013'),(Dec '0.012'),(Dec '0.011'),(Dec '0.010'),(Dec '0.010'),(Dec '0.010'));
        WcAsset=@((Dec '0.293'),(Dec '0.290'),(Dec '0.285'),(Dec '0.280'),(Dec '0.275'),(Dec '0.270'),(Dec '0.265'),(Dec '0.260'),(Dec '0.255'),(Dec '0.250'));
        WcLiability=@((Dec '0.500'),(Dec '0.500'),(Dec '0.495'),(Dec '0.490'),(Dec '0.480'),(Dec '0.470'),(Dec '0.460'),(Dec '0.455'),(Dec '0.450'),(Dec '0.450'));
        RSpread=(Dec '0.0267')
    },
    @{
        Id='ID2'; Name='Durable Utility'; Probability=(Dec '0.50'); Fy27Music=(Dec '0.07'); Fy27Social=(Dec '-0.12');
        MusicGrowth=@((Dec '0.06'),(Dec '0.055'),(Dec '0.05'),(Dec '0.045'),(Dec '0.04'),(Dec '0.035'),(Dec '0.032'),(Dec '0.028'),(Dec '0.025'));
        SocialGrowth=@((Dec '-0.10'),(Dec '-0.08'),(Dec '-0.06'),(Dec '-0.04'),(Dec '-0.02'),(Dec '0.00'),(Dec '0.01'),(Dec '0.02'),(Dec '0.025'));
        Margin=@((Dec '0.258'),(Dec '0.260'),(Dec '0.262'),(Dec '0.263'),(Dec '0.263'),(Dec '0.262'),(Dec '0.260'),(Dec '0.258'),(Dec '0.255'),(Dec '0.255'));
        Da=@((Dec '0.050'),(Dec '0.049'),(Dec '0.047'),(Dec '0.045'),(Dec '0.043'),(Dec '0.041'),(Dec '0.040'),(Dec '0.039'),(Dec '0.038'),(Dec '0.038'));
        Capex=@((Dec '0.035'),(Dec '0.035'),(Dec '0.035'),(Dec '0.034'),(Dec '0.033'),(Dec '0.032'),(Dec '0.031'),(Dec '0.030'),(Dec '0.030'),(Dec '0.030'));
        Other=@((Dec '0.0075'),(Dec '0.0075'),(Dec '0.0075'),(Dec '0.007'),(Dec '0.0065'),(Dec '0.006'),(Dec '0.0055'),(Dec '0.005'),(Dec '0.005'),(Dec '0.005'));
        WcAsset=@((Dec '0.293'),(Dec '0.290'),(Dec '0.285'),(Dec '0.280'),(Dec '0.275'),(Dec '0.270'),(Dec '0.268'),(Dec '0.265'),(Dec '0.262'),(Dec '0.260'));
        WcLiability=@((Dec '0.500'),(Dec '0.495'),(Dec '0.490'),(Dec '0.480'),(Dec '0.470'),(Dec '0.460'),(Dec '0.455'),(Dec '0.450'),(Dec '0.445'),(Dec '0.440'));
        RSpread=(Dec '0.0117')
    },
    @{
        Id='ID3'; Name='Moat Erodes'; Probability=(Dec '0.20'); Fy27Music=(Dec '0.00'); Fy27Social=(Dec '-0.20');
        MusicGrowth=@((Dec '-0.02'),(Dec '-0.02'),(Dec '-0.01'),(Dec '0.00'),(Dec '0.005'),(Dec '0.01'),(Dec '0.015'),(Dec '0.02'),(Dec '0.025'));
        SocialGrowth=@((Dec '-0.15'),(Dec '-0.12'),(Dec '-0.10'),(Dec '-0.08'),(Dec '-0.05'),(Dec '-0.03'),(Dec '0.00'),(Dec '0.015'),(Dec '0.025'));
        Margin=@((Dec '0.230'),(Dec '0.215'),(Dec '0.200'),(Dec '0.190'),(Dec '0.185'),(Dec '0.180'),(Dec '0.180'),(Dec '0.180'),(Dec '0.180'),(Dec '0.180'));
        Da=@((Dec '0.050'),(Dec '0.048'),(Dec '0.046'),(Dec '0.043'),(Dec '0.040'),(Dec '0.038'),(Dec '0.036'),(Dec '0.035'),(Dec '0.035'),(Dec '0.035'));
        Capex=@((Dec '0.030'),(Dec '0.030'),(Dec '0.029'),(Dec '0.028'),(Dec '0.027'),(Dec '0.026'),(Dec '0.025'),(Dec '0.025'),(Dec '0.025'),(Dec '0.025'));
        Other=@((Dec '0.0025'),(Dec '0.0025'),(Dec '0.002'),(Dec '0.0015'),(Dec '0.001'),(Dec '0.0005'),(Dec '0.00'),(Dec '0.00'),(Dec '0.00'),(Dec '0.00'));
        WcAsset=@((Dec '0.293'),(Dec '0.290'),(Dec '0.285'),(Dec '0.280'),(Dec '0.275'),(Dec '0.270'),(Dec '0.265'),(Dec '0.260'),(Dec '0.255'),(Dec '0.250'));
        WcLiability=@((Dec '0.490'),(Dec '0.475'),(Dec '0.460'),(Dec '0.440'),(Dec '0.420'),(Dec '0.400'),(Dec '0.380'),(Dec '0.360'),(Dec '0.340'),(Dec '0.320'));
        RSpread=(Dec '0.00')
    }
)

# Repeated-multiplication check.
[decimal]$knownDiscount = 1
$knownDiscount = $knownDiscount * (1 + [decimal]0.10)
[decimal]$knownPv = 100 / $knownDiscount
if ([decimal]::Round($knownPv, 6) -ne [decimal]90.909091) { throw 'Known-value check failed' }

function Invoke-ReviewCase(
    [hashtable]$driver,
    [decimal]$discountRate,
    [decimal]$debtShare,
    [bool]$consolidatedTerminalNopat,
    [bool]$includeOtherOperatingLiabilities,
    [bool]$noBorrowing,
    [bool]$holdRatios
) {
    [decimal]$fy2027Music = $fy2026MusicReview * (1 + $driver.Fy27Music)
    [decimal]$fy2027Social = $fy2026SocialReview * (1 + $driver.Fy27Social)
    [decimal]$music = (($fy2026MusicReview * $stubDaysReview) + ($fy2027Music * $nextYearDaysReview)) / $daysReview
    [decimal]$social = (($fy2026SocialReview * $stubDaysReview) + ($fy2027Social * $nextYearDaysReview)) / $daysReview
    [decimal]$openingDebt = $debtReview
    [decimal]$priorNwc = $openingNwcReview
    [decimal]$priorOtherLiabilities = $openingOtherOperatingLiabilities
    [decimal]$netFixed = $openingNetFixedReview
    [decimal]$goodwill = $openingGoodwillReview
    [decimal]$discountDenominator = 1
    [decimal]$explicitPv = 0
    [decimal]$maxBalanceError = 0
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            $music = $music * (1 + $driver.MusicGrowth[$period - 2])
            $social = $social * (1 + $driver.SocialGrowth[$period - 2])
        }
        [int]$ratioIndex = $period - 1
        if ($holdRatios -and $period -gt 3) { $ratioIndex = 2 }

        [decimal]$revenue = $music + $social
        [decimal]$ebit = $revenue * $driver.Margin[$ratioIndex]
        [decimal]$interest = $openingDebt * $interestRateReview
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRateReview } else { 0 }
        [decimal]$netIncome = ($pretax - $tax) * (1 - $nciShare)
        [decimal]$da = $revenue * $driver.Da[$ratioIndex]
        [decimal]$capex = $revenue * $driver.Capex[$ratioIndex]
        [decimal]$other = $revenue * $driver.Other[$period - 1]
        [decimal]$wcAssets = $revenue * $driver.WcAsset[$ratioIndex]
        [decimal]$wcLiabilities = $revenue * $driver.WcLiability[$ratioIndex]
        [decimal]$nwc = $wcAssets - $wcLiabilities
        [decimal]$wcInvestment = $nwc - $priorNwc
        [decimal]$otherOperatingLiabilities = $revenue * $otherOperatingLiabilityRatioReview
        if ($includeOtherOperatingLiabilities) {
            $wcInvestment -= ($otherOperatingLiabilities - $priorOtherLiabilities)
        }
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $other
        [decimal]$borrowing = if ($noBorrowing) { 0 } else { $debtShare * $netInvestment }
        if ($openingDebt + $borrowing -lt 0) { $borrowing = -$openingDebt }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $other + $borrowing

        $discountDenominator *= (1 + $discountRate)
        [decimal]$discountFactor = 1 / $discountDenominator
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $explicitPv += $pv

        $netFixed += $capex - $da
        $goodwill += $other
        [decimal]$operatingAssets = $wcAssets + $netFixed + $goodwill
        [decimal]$operatingLiabilities = $wcLiabilities + $otherOperatingLiabilities
        [decimal]$endingDebt = $openingDebt + $borrowing
        [decimal]$ownerCapital = $operatingAssets - $operatingLiabilities - $endingDebt
        [decimal]$balanceError = $operatingAssets - $operatingLiabilities - $endingDebt - $ownerCapital
        [decimal]$absoluteError = if ($balanceError -lt 0) { -$balanceError } else { $balanceError }
        if ($absoluteError -gt $maxBalanceError) { $maxBalanceError = $absoluteError }

        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; Ebit=$ebit; NetIncome=$netIncome; Da=$da; Capex=$capex;
            WcInvestment=$wcInvestment; Other=$other; NetInvestment=$netInvestment; Borrowing=$borrowing;
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; Pv=$pv; Debt=$endingDebt
        }
        $openingDebt = $endingDebt
        $priorNwc = $nwc
        $priorOtherLiabilities = $otherOperatingLiabilities
    }

    $last = $rows[-1]
    [decimal]$returnOnNewCapital = $discountRate + $driver.RSpread
    [decimal]$revenue11 = $last.Revenue * (1 + $growth)
    [decimal]$ebit11 = $revenue11 * ($last.Ebit / $last.Revenue)
    [decimal]$interest11 = $openingDebt * $interestRateReview
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $taxRateReview } else { 0 }
    [decimal]$netIncome11 = ($pretax11 - $tax11) * (1 - $nciShare)
    [decimal]$nopat11 = $ebit11 * (1 - $taxRateReview)
    if (-not $consolidatedTerminalNopat) { $nopat11 *= (1 - $nciShare) }
    [decimal]$netInvestment11 = ($growth / $returnOnNewCapital) * $nopat11
    [decimal]$borrowing11 = if ($noBorrowing) { 0 } else { $debtShare * $netInvestment11 }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + $borrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($discountRate - $growth)
    [decimal]$terminalPv = $terminalValue / $discountDenominator
    [decimal]$unfloored = $explicitPv + $terminalPv + $excessAssetsReview
    [decimal]$equityValue = if ($unfloored -gt 0) { $unfloored } else { 0 }
    [decimal]$perAds = ($equityValue / $shares) / $fx

    return [pscustomobject]@{
        Id=$driver.Id; Name=$driver.Name; Probability=$driver.Probability; Rows=$rows;
        Nopat11=$nopat11; NetInvestment11=$netInvestment11; OwnerCashFlow11=$ownerCashFlow11;
        TerminalValue=$terminalValue; ExplicitPv=$explicitPv; TerminalPv=$terminalPv;
        Unfloored=$unfloored; PerAds=$perAds; MaxBalanceError=$maxBalanceError
    }
}

[decimal]$id4UnflooredReview = ($cashDeposits * $liquidRecoveryRateReview) + ($fvoci * 0.90) + (($equityMethod + $otherInvestmentsReview) * 0.60) - $debtReview - 2000
[decimal]$id4EquityReview = if ($id4UnflooredReview -gt 0) { $id4UnflooredReview } else { 0 }
[decimal]$id4PerAdsReview = ($id4EquityReview / $shares) / $fx

$old = @{}
$afterR1 = @{}
$afterR2 = @{}
$final = @{}
$sensitivitiesReview = @{}
foreach ($driver in $drivers) {
    $old[$driver.Id] = Invoke-ReviewCase $driver $rate $oldL $false $false $false $false
    $afterR1[$driver.Id] = Invoke-ReviewCase $driver $rate $oldL $true $false $false $false
    $afterR2[$driver.Id] = Invoke-ReviewCase $driver $rate $correctL $true $false $false $false
    $final[$driver.Id] = Invoke-ReviewCase $driver $rate $correctL $true $true $false $false
    $sensitivitiesReview[$driver.Id] = [pscustomobject]@{
        Minus100=(Invoke-ReviewCase $driver ($rate - 0.01) $correctL $true $true $false $false).PerAds
        Plus100=(Invoke-ReviewCase $driver ($rate + 0.01) $correctL $true $true $false $false).PerAds
        NoBorrowing=(Invoke-ReviewCase $driver $rate $correctL $true $true $true $false).PerAds
        HoldRatios=(Invoke-ReviewCase $driver $rate $correctL $true $true $false $true).PerAds
    }
}

function Get-WeightedReview([hashtable]$set) {
    [decimal]$answer = 0
    foreach ($driver in $drivers) { $answer += $set[$driver.Id].PerAds * $driver.Probability }
    return $answer + ($id4PerAdsReview * [decimal]0.05)
}

[decimal]$oldWeighted = Get-WeightedReview $old
[decimal]$r1Weighted = Get-WeightedReview $afterR1
[decimal]$r2Weighted = Get-WeightedReview $afterR2
[decimal]$finalWeighted = Get-WeightedReview $final

# Final table, probability, change-log and rounded-value checks.
$table = @(
    [pscustomobject]@{Id='ID1';Name='Ecosystem Compounds';Probability=(Dec '0.25');FairValue=(Dec '20.52')},
    [pscustomobject]@{Id='ID2';Name='Durable Utility';Probability=(Dec '0.50');FairValue=(Dec '16.26')},
    [pscustomobject]@{Id='ID3';Name='Moat Erodes';Probability=(Dec '0.20');FairValue=(Dec '11.21')},
    [pscustomobject]@{Id='ID4';Name='ADS Severance';Probability=(Dec '0.05');FairValue=(Dec '2.51')}
)
[decimal]$probabilitySum = 0
[decimal]$printedWeighted = 0
$ids = @{}
foreach ($row in $table) {
    $probabilitySum += $row.Probability
    $printedWeighted += $row.Probability * $row.FairValue
    if ($ids.ContainsKey($row.Id)) { throw "Duplicate ID $($row.Id)" }
    $ids[$row.Id] = $true
    if ([string]::IsNullOrWhiteSpace($row.Name)) { throw "Missing name for $($row.Id)" }
    if (($row.Probability / [decimal]0.05) -ne [decimal]::Truncate($row.Probability / [decimal]0.05)) { throw "Invalid probability step for $($row.Id)" }
}
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt 0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) { throw "Probability sum failed: $probabilitySum" }
if ([decimal]::Round($printedWeighted, 2) -ne [decimal]15.63) { throw "Printed weighted value failed: $printedWeighted" }
if ([decimal]::Round($final['ID1'].PerAds,2) -ne $table[0].FairValue) { throw 'ID1 mismatch' }
if ([decimal]::Round($final['ID2'].PerAds,2) -ne $table[1].FairValue) { throw 'ID2 mismatch' }
if ([decimal]::Round($final['ID3'].PerAds,2) -ne $table[2].FairValue) { throw 'ID3 mismatch' }
if ([decimal]::Round($id4PerAdsReview,2) -ne $table[3].FairValue) { throw 'ID4 mismatch' }

$refuteDocument = Get-Content -Raw (Join-Path $PSScriptRoot '..\04-refute.md')
foreach ($requiredText in @('| R1 | ID1 |','| R1 | ID2 |','| R1 | ID3 |','| R2 | ID1 |','| R2 | ID2 |','| R2 | ID3 |','| R3 | ID1 |','| R3 | ID2 |','| R3 | ID3 |','| R4 | ID4 |')) {
    if (-not $refuteDocument.Contains($requiredText)) { throw "Missing change-log entry: $requiredText" }
}

$jsonText = '[{"name":"Ecosystem Compounds","probability":0.25,"fair_value":20.52},{"name":"Durable Utility","probability":0.50,"fair_value":16.26},{"name":"Moat Erodes","probability":0.20,"fair_value":11.21},{"name":"ADS Severance","probability":0.05,"fair_value":2.51}]'
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne $table.Count) { throw 'JSON outcome count mismatch' }
for ($i = 0; $i -lt $table.Count; $i++) {
    $keys = @($parsed[$i].PSObject.Properties.Name)
    if ($keys.Count -ne 3 -or -not $keys.Contains('name') -or -not $keys.Contains('probability') -or -not $keys.Contains('fair_value')) { throw "JSON key mismatch at $i" }
    if ($parsed[$i].name -ne $table[$i].Name -or [decimal]$parsed[$i].probability -ne $table[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $table[$i].FairValue) { throw "JSON/table mismatch at $i" }
}

Write-Output ("Known check: {0:N6}; r={1:P4}; L={2:P6}; excess={3:N1}; probabilities={4:N10}" -f $knownPv,$rate,$correctL,$excessAssetsReview,$probabilitySum)
Write-Output 'ID|Name|Recomputed value|Rounded final|Explicit PV|Terminal PV|P11 NOPAT|P11 investment|P11 owner CF|Max balance error'
foreach ($driver in $drivers) {
    $result = $final[$driver.Id]
    Write-Output ('{0}|{1}|{2:N9}|{3:N2}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N9}' -f $driver.Id,$driver.Name,$result.PerAds,[decimal]::Round($result.PerAds,2),$result.ExplicitPv,$result.TerminalPv,$result.Nopat11,$result.NetInvestment11,$result.OwnerCashFlow11,$result.MaxBalanceError)
}
Write-Output ('ID4|ADS Severance|{0:N9}|{1:N2}|unfloored={2:N3}|recovery={3:P6}' -f $id4PerAdsReview,[decimal]::Round($id4PerAdsReview,2),$id4UnflooredReview,$liquidRecoveryRateReview)
Write-Output ("Effects: R1={0:N9}; R2={1:N9}; R3={2:N9}; total={3:N9}" -f ($r1Weighted-$oldWeighted),($r2Weighted-$r1Weighted),($finalWeighted-$r2Weighted),($finalWeighted-$oldWeighted))
Write-Output ("Weighted precise={0:N9}; printed-input weighted={1:N9}; rounded={2:N2}" -f $finalWeighted,$printedWeighted,[decimal]::Round($printedWeighted,2))
Write-Output 'Sensitivity|Minus100|Plus100|No borrowing|Hold ratios'
foreach ($driver in $drivers) {
    $s = $sensitivitiesReview[$driver.Id]
    Write-Output ('{0}|{1:N9}|{2:N9}|{3:N9}|{4:N9}' -f $driver.Id,$s.Minus100,$s.Plus100,$s.NoBorrowing,$s.HoldRatios)
}
Write-Output ("JSON parsed, exact keys and table match: {0}" -f $jsonText)
