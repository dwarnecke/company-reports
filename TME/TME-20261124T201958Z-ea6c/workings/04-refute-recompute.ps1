Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Independent refutation-stage reconstruction of the TME model.
# Monetary inputs and outputs are RMB millions unless stated otherwise.

# Market and valuation inputs
[decimal]$treasury10Year = 0.0492
[decimal]$equityRiskPremium = 0.0441
[decimal]$discountRate = $treasury10Year + $equityRiskPremium
[decimal]$terminalGrowth = 0.025
[decimal]$rmbPerUsd = 6.6770
[decimal]$adsMillions = 1579.933851

# September 30, 2026 balance-sheet inputs
[decimal]$debt = 5855 + 5878 + 10034
[decimal]$equityAttributable = 77742
[decimal]$nonControllingInterest = 2839
[decimal]$totalEquity = $equityAttributable + $nonControllingInterest
[decimal]$cashAndDeposits = 22633 + 16140 + 12719
[decimal]$equityMethodInvestments = 2759
[decimal]$fvociInvestments = 18608
[decimal]$otherInvestments = 1019 + 55
[decimal]$ttmRevenueReported = 34410
[decimal]$minimumOperatingCash = $ttmRevenueReported * 0.05
[decimal]$remittanceReserve = 2000
[decimal]$excessAssets = $cashAndDeposits + $equityMethodInvestments + $fvociInvestments + $otherInvestments - $minimumOperatingCash - $remittanceReserve

# The model used attributable equity.  The correction uses consolidated total
# equity because terminal NOPAT and reinvestment are consolidated amounts.
[decimal]$modelDebtShare = $debt / ($debt + $equityAttributable)
[decimal]$correctedDebtShare = $debt / ($debt + $totalEquity)

# Operating inputs
[decimal]$taxRate = 0.17
[decimal]$nciProfitShare = 0.028
[decimal]$bankDebt = 5855 + 5878
[decimal]$notesDebt = 10034
[decimal]$interestRate = (($bankDebt * 0.0200) + (($notesDebt / 3) * (0.0200 + 0.0505 + 0.0565))) / $debt
[decimal]$openingNetFixed = 1645 + 2236 + 296 + 5550
[decimal]$openingGoodwill = 29773
[decimal]$openingWorkingCapitalAssets = $minimumOperatingCash + 96 + 3659 + 4132 + 463
[decimal]$openingWorkingCapitalLiabilities = 7098 + 4232 + 573 + 4844 + 480
[decimal]$openingNetWorkingCapital = $openingWorkingCapitalAssets - $openingWorkingCapitalLiabilities
[decimal]$otherOperatingLiabilities = 869 + 1584 + 123 + 206
[decimal]$otherOperatingLiabilityRatio = $otherOperatingLiabilities / $ttmRevenueReported

# Period 1: November 25, 2026 through November 24, 2027.
[decimal]$fy2026Music = 21801 + 7900
[decimal]$fy2026Social = 3968 + 1200
[decimal]$stubDays2026 = 37
[decimal]$days2027 = 328
[decimal]$daysPerPeriod = 365

# Rebuild the reported trailing baseline from FY2025 - 9M2025 + 9M2026.
[decimal]$ttmRevenue = 32902 - 24261 + 25769
[decimal]$ttmCoreEbit = (14535 - 941 - 3916) - (10673 - 675 - 2935) + (11318 - 802 - 3236)
[decimal]$ttmNetIncomeCommon = 11056 - 8853 + 6716

# Required repeated-multiplication smoke test.
[decimal]$checkDenominator = 1
$checkDenominator = $checkDenominator * (1 + [decimal]0.10)
[decimal]$checkPresentValue = 100 / $checkDenominator
if ([decimal]::Round($checkPresentValue, 6) -ne [decimal]90.909091) {
    throw "Repeated-multiplication check failed: $checkPresentValue"
}

function D([string]$value) {
    return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
}

$cases = @(
    @{
        Id='ID1'; Name='Ecosystem Compounds'; Probability=(D '0.25'); Fy27Music=(D '0.11'); Fy27Social=(D '-0.08');
        MusicGrowth=@((D '0.10'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.05'),(D '0.045'),(D '0.04'),(D '0.035'));
        SocialGrowth=@((D '-0.06'),(D '-0.04'),(D '-0.02'),(D '0.00'),(D '0.01'),(D '0.02'),(D '0.025'),(D '0.025'),(D '0.025'));
        Margin=@((D '0.270'),(D '0.275'),(D '0.280'),(D '0.285'),(D '0.290'),(D '0.295'),(D '0.300'),(D '0.305'),(D '0.310'),(D '0.310'));
        Da=@((D '0.050'),(D '0.049'),(D '0.048'),(D '0.047'),(D '0.046'),(D '0.045'),(D '0.044'),(D '0.043'),(D '0.042'),(D '0.041'));
        Capex=@((D '0.040'),(D '0.040'),(D '0.040'),(D '0.039'),(D '0.038'),(D '0.037'),(D '0.036'),(D '0.035'),(D '0.035'),(D '0.035'));
        Other=@((D '0.015'),(D '0.015'),(D '0.015'),(D '0.014'),(D '0.013'),(D '0.012'),(D '0.011'),(D '0.010'),(D '0.010'),(D '0.010'));
        WcAsset=@((D '0.293'),(D '0.290'),(D '0.285'),(D '0.280'),(D '0.275'),(D '0.270'),(D '0.265'),(D '0.260'),(D '0.255'),(D '0.250'));
        WcLiability=@((D '0.500'),(D '0.500'),(D '0.495'),(D '0.490'),(D '0.480'),(D '0.470'),(D '0.460'),(D '0.455'),(D '0.450'),(D '0.450'));
        RSpread=(D '0.0267')
    },
    @{
        Id='ID2'; Name='Durable Utility'; Probability=(D '0.50'); Fy27Music=(D '0.07'); Fy27Social=(D '-0.12');
        MusicGrowth=@((D '0.06'),(D '0.055'),(D '0.05'),(D '0.045'),(D '0.04'),(D '0.035'),(D '0.032'),(D '0.028'),(D '0.025'));
        SocialGrowth=@((D '-0.10'),(D '-0.08'),(D '-0.06'),(D '-0.04'),(D '-0.02'),(D '0.00'),(D '0.01'),(D '0.02'),(D '0.025'));
        Margin=@((D '0.258'),(D '0.260'),(D '0.262'),(D '0.263'),(D '0.263'),(D '0.262'),(D '0.260'),(D '0.258'),(D '0.255'),(D '0.255'));
        Da=@((D '0.050'),(D '0.049'),(D '0.047'),(D '0.045'),(D '0.043'),(D '0.041'),(D '0.040'),(D '0.039'),(D '0.038'),(D '0.038'));
        Capex=@((D '0.035'),(D '0.035'),(D '0.035'),(D '0.034'),(D '0.033'),(D '0.032'),(D '0.031'),(D '0.030'),(D '0.030'),(D '0.030'));
        Other=@((D '0.0075'),(D '0.0075'),(D '0.0075'),(D '0.007'),(D '0.0065'),(D '0.006'),(D '0.0055'),(D '0.005'),(D '0.005'),(D '0.005'));
        WcAsset=@((D '0.293'),(D '0.290'),(D '0.285'),(D '0.280'),(D '0.275'),(D '0.270'),(D '0.268'),(D '0.265'),(D '0.262'),(D '0.260'));
        WcLiability=@((D '0.500'),(D '0.495'),(D '0.490'),(D '0.480'),(D '0.470'),(D '0.460'),(D '0.455'),(D '0.450'),(D '0.445'),(D '0.440'));
        RSpread=(D '0.0117')
    },
    @{
        Id='ID3'; Name='Moat Erodes'; Probability=(D '0.20'); Fy27Music=(D '0.00'); Fy27Social=(D '-0.20');
        MusicGrowth=@((D '-0.02'),(D '-0.02'),(D '-0.01'),(D '0.00'),(D '0.005'),(D '0.01'),(D '0.015'),(D '0.02'),(D '0.025'));
        SocialGrowth=@((D '-0.15'),(D '-0.12'),(D '-0.10'),(D '-0.08'),(D '-0.05'),(D '-0.03'),(D '0.00'),(D '0.015'),(D '0.025'));
        Margin=@((D '0.230'),(D '0.215'),(D '0.200'),(D '0.190'),(D '0.185'),(D '0.180'),(D '0.180'),(D '0.180'),(D '0.180'),(D '0.180'));
        Da=@((D '0.050'),(D '0.048'),(D '0.046'),(D '0.043'),(D '0.040'),(D '0.038'),(D '0.036'),(D '0.035'),(D '0.035'),(D '0.035'));
        Capex=@((D '0.030'),(D '0.030'),(D '0.029'),(D '0.028'),(D '0.027'),(D '0.026'),(D '0.025'),(D '0.025'),(D '0.025'),(D '0.025'));
        Other=@((D '0.0025'),(D '0.0025'),(D '0.002'),(D '0.0015'),(D '0.001'),(D '0.0005'),(D '0.00'),(D '0.00'),(D '0.00'),(D '0.00'));
        WcAsset=@((D '0.293'),(D '0.290'),(D '0.285'),(D '0.280'),(D '0.275'),(D '0.270'),(D '0.265'),(D '0.260'),(D '0.255'),(D '0.250'));
        WcLiability=@((D '0.490'),(D '0.475'),(D '0.460'),(D '0.440'),(D '0.420'),(D '0.400'),(D '0.380'),(D '0.360'),(D '0.340'),(D '0.320'));
        RSpread=(D '0.00')
    }
)

function Invoke-Reconstruction(
    [hashtable]$case,
    [decimal]$rate,
    [decimal]$debtShare,
    [bool]$useConsolidatedNopat,
    [bool]$includeOtherOperatingLiabilityChange,
    [bool]$noNewBorrowing,
    [bool]$holdPreFadeRatios
) {
    [decimal]$fy2027Music = $fy2026Music * (1 + $case.Fy27Music)
    [decimal]$fy2027Social = $fy2026Social * (1 + $case.Fy27Social)
    [decimal]$music = (($fy2026Music * $stubDays2026) + ($fy2027Music * $days2027)) / $daysPerPeriod
    [decimal]$social = (($fy2026Social * $stubDays2026) + ($fy2027Social * $days2027)) / $daysPerPeriod
    [decimal]$openingDebtForPeriod = $debt
    [decimal]$priorNwc = $openingNetWorkingCapital
    [decimal]$priorOtherOperatingLiabilities = $otherOperatingLiabilities
    [decimal]$netFixed = $openingNetFixed
    [decimal]$goodwill = $openingGoodwill
    [decimal]$discountDenominator = 1
    [decimal]$explicitPv = 0
    [decimal]$maximumBalanceError = 0
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            $music = $music * (1 + $case.MusicGrowth[$period - 2])
            $social = $social * (1 + $case.SocialGrowth[$period - 2])
        }
        [int]$ratioIndex = $period - 1
        if ($holdPreFadeRatios -and $period -gt 3) { $ratioIndex = 2 }

        [decimal]$revenue = $music + $social
        [decimal]$ebit = $revenue * $case.Margin[$ratioIndex]
        [decimal]$interest = $openingDebtForPeriod * $interestRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { 0 }
        [decimal]$netIncomeCommon = ($pretax - $tax) * (1 - $nciProfitShare)
        [decimal]$da = $revenue * $case.Da[$ratioIndex]
        [decimal]$capex = $revenue * $case.Capex[$ratioIndex]
        [decimal]$otherReinvestment = $revenue * $case.Other[$period - 1]
        [decimal]$wcAssets = $revenue * $case.WcAsset[$ratioIndex]
        [decimal]$wcLiabilities = $revenue * $case.WcLiability[$ratioIndex]
        [decimal]$nwc = $wcAssets - $wcLiabilities
        [decimal]$wcInvestment = $nwc - $priorNwc
        [decimal]$currentOtherOperatingLiabilities = $revenue * $otherOperatingLiabilityRatio
        if ($includeOtherOperatingLiabilityChange) {
            $wcInvestment = $wcInvestment - ($currentOtherOperatingLiabilities - $priorOtherOperatingLiabilities)
        }
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($noNewBorrowing) { 0 } else { $debtShare * $netInvestment }
        if ($openingDebtForPeriod + $netBorrowing -lt 0) { $netBorrowing = -$openingDebtForPeriod }
        [decimal]$ownerCashFlow = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $discountDenominator = $discountDenominator * (1 + $rate)
        [decimal]$discountFactor = 1 / $discountDenominator
        $explicitPv += $ownerCashFlow * $discountFactor

        $netFixed = $netFixed + $capex - $da
        $goodwill = $goodwill + $otherReinvestment
        [decimal]$operatingAssets = $wcAssets + $netFixed + $goodwill
        [decimal]$operatingLiabilities = $wcLiabilities + $currentOtherOperatingLiabilities
        [decimal]$endingDebt = $openingDebtForPeriod + $netBorrowing
        [decimal]$ownerCapital = $operatingAssets - $operatingLiabilities - $endingDebt
        [decimal]$balanceError = $operatingAssets - ($operatingLiabilities + $endingDebt + $ownerCapital)
        [decimal]$absoluteBalanceError = if ($balanceError -lt 0) { -$balanceError } else { $balanceError }
        if ($absoluteBalanceError -gt $maximumBalanceError) { $maximumBalanceError = $absoluteBalanceError }

        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; Ebit=$ebit; NetIncomeCommon=$netIncomeCommon;
            Da=$da; Capex=$capex; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment;
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow;
            DiscountFactor=$discountFactor; PresentValue=($ownerCashFlow * $discountFactor);
            OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities;
            Debt=$endingDebt; OwnerCapital=$ownerCapital
        }

        $priorNwc = $nwc
        $priorOtherOperatingLiabilities = $currentOtherOperatingLiabilities
        $openingDebtForPeriod = $endingDebt
    }

    $last = $rows[-1]
    [decimal]$returnOnNewCapital = $rate + $case.RSpread
    [decimal]$revenue11 = $last.Revenue * (1 + $terminalGrowth)
    [decimal]$ebit11 = $revenue11 * $last.Ebit / $last.Revenue
    [decimal]$interest11 = $openingDebtForPeriod * $interestRate
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $taxRate } else { 0 }
    [decimal]$netIncomeCommon11 = ($pretax11 - $tax11) * (1 - $nciProfitShare)
    [decimal]$nopat11 = $ebit11 * (1 - $taxRate)
    if (-not $useConsolidatedNopat) { $nopat11 = $nopat11 * (1 - $nciProfitShare) }
    [decimal]$netInvestment11 = ($terminalGrowth / $returnOnNewCapital) * $nopat11
    [decimal]$netBorrowing11 = if ($noNewBorrowing) { 0 } else { $debtShare * $netInvestment11 }
    [decimal]$ownerCashFlow11 = $netIncomeCommon11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($rate - $terminalGrowth)
    [decimal]$terminalPv = $terminalValue / $discountDenominator
    [decimal]$unflooredEquity = $explicitPv + $terminalPv + $excessAssets
    [decimal]$equity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { 0 }
    [decimal]$usdPerAds = (($equity / $adsMillions) / $rmbPerUsd)

    return [pscustomobject]@{
        Id=$case.Id; Name=$case.Name; Rows=$rows; R=$returnOnNewCapital; Nopat11=$nopat11;
        NetInvestment11=$netInvestment11; OwnerCashFlow11=$ownerCashFlow11; TerminalValue=$terminalValue;
        ExplicitPv=$explicitPv; TerminalPv=$terminalPv; UnflooredEquity=$unflooredEquity;
        Equity=$equity; UsdPerAds=$usdPerAds; MaximumBalanceError=$maximumBalanceError
    }
}

function Get-WeightedValue([hashtable]$values, [decimal]$id4Value) {
    [decimal]$answer = 0
    foreach ($case in $cases) { $answer += $values[$case.Id].UsdPerAds * $case.Probability }
    return $answer + ($id4Value * (D '0.05'))
}

# Recompute ID4 exactly as modeled.
[decimal]$dec2025Liquid = 38043
[decimal]$vieLiquid = 1606 + 1610 + 332
[decimal]$wofeLiquid = 4707 + 12200 + 3979
[decimal]$parentAndOtherLiquid = $dec2025Liquid - $vieLiquid - $wofeLiquid
[decimal]$liquidRecoveryRate = (($vieLiquid / $dec2025Liquid) * 0.10) + (($wofeLiquid / $dec2025Liquid) * 0.50) + (($parentAndOtherLiquid / $dec2025Liquid) * 0.90)
[decimal]$id4Unfloored = ($cashAndDeposits * $liquidRecoveryRate) + ($fvociInvestments * 0.90) + (($equityMethodInvestments + $otherInvestments) * 0.60) - $debt - 2000
[decimal]$id4Equity = if ($id4Unfloored -gt 0) { $id4Unfloored } else { 0 }
[decimal]$id4UsdPerAds = ($id4Equity / $adsMillions) / $rmbPerUsd

$original = @{}
$afterNopat = @{}
$afterDebtShare = @{}
$corrected = @{}
$sensitivities = @{}
foreach ($case in $cases) {
    $original[$case.Id] = Invoke-Reconstruction $case $discountRate $modelDebtShare $false $false $false $false
    $afterNopat[$case.Id] = Invoke-Reconstruction $case $discountRate $modelDebtShare $true $false $false $false
    $afterDebtShare[$case.Id] = Invoke-Reconstruction $case $discountRate $correctedDebtShare $true $false $false $false
    $corrected[$case.Id] = Invoke-Reconstruction $case $discountRate $correctedDebtShare $true $true $false $false
    $sensitivities[$case.Id] = [pscustomobject]@{
        Minus100=(Invoke-Reconstruction $case ($discountRate - 0.01) $correctedDebtShare $true $true $false $false).UsdPerAds
        Plus100=(Invoke-Reconstruction $case ($discountRate + 0.01) $correctedDebtShare $true $true $false $false).UsdPerAds
        NoBorrowing=(Invoke-Reconstruction $case $discountRate $correctedDebtShare $true $true $true $false).UsdPerAds
        HoldRatios=(Invoke-Reconstruction $case $discountRate $correctedDebtShare $true $true $false $true).UsdPerAds
    }
}

[decimal]$probabilitySum = 0.05
foreach ($case in $cases) { $probabilitySum += $case.Probability }
if ($probabilitySum -ne 1.00) { throw "Probabilities do not sum to one: $probabilitySum" }

[decimal]$weightedOriginal = Get-WeightedValue $original $id4UsdPerAds
[decimal]$weightedAfterNopat = Get-WeightedValue $afterNopat $id4UsdPerAds
[decimal]$weightedAfterDebtShare = Get-WeightedValue $afterDebtShare $id4UsdPerAds
[decimal]$weightedCorrected = Get-WeightedValue $corrected $id4UsdPerAds

Write-Output ("Known check: 100 / 1.10 = {0:N6}" -f $checkPresentValue)
Write-Output ("TTM baseline: revenue={0:N1}; core EBIT={1:N1}; net income common={2:N1}" -f $ttmRevenue,$ttmCoreEbit,$ttmNetIncomeCommon)
Write-Output ("r={0:P4}; probabilities={1:N2}; excess assets={2:N1}; model L={3:P6}; corrected L={4:P6}" -f $discountRate,$probabilitySum,$excessAssets,$modelDebtShare,$correctedDebtShare)
Write-Output 'ID|Original USD/ADS|After consolidated NOPAT|After corrected L|Corrected USD/ADS|P11 NOPAT|P11 net investment|P11 owner CF|Explicit PV|Terminal PV|Max balance error'
foreach ($case in $cases) {
    $a = $original[$case.Id]
    $b = $afterNopat[$case.Id]
    $d = $afterDebtShare[$case.Id]
    $c = $corrected[$case.Id]
    Write-Output ('{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N6}' -f $case.Id,$a.UsdPerAds,$b.UsdPerAds,$d.UsdPerAds,$c.UsdPerAds,$c.Nopat11,$c.NetInvestment11,$c.OwnerCashFlow11,$c.ExplicitPv,$c.TerminalPv,$c.MaximumBalanceError)
    Write-Output 'P|Revenue|NI common|D&A|Capex|WC investment|Other reinvestment|Net borrowing|Owner CF|DF|PV|Assets|Liabilities|Debt|Owner capital'
    foreach ($row in $c.Rows) {
        Write-Output ('{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N6}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}' -f $row.Period,$row.Revenue,$row.NetIncomeCommon,$row.Da,$row.Capex,$row.WcInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.DiscountFactor,$row.PresentValue,$row.OperatingAssets,$row.OperatingLiabilities,$row.Debt,$row.OwnerCapital)
    }
    $s = $sensitivities[$case.Id]
    Write-Output ('Sensitivity {0}: minus100={1:N6}; plus100={2:N6}; no borrowing={3:N6}; hold ratios={4:N6}' -f $case.Id,$s.Minus100,$s.Plus100,$s.NoBorrowing,$s.HoldRatios)
}
Write-Output ("ID4: liquid recovery={0:P6}; unfloored={1:N1}; USD/ADS={2:N6}" -f $liquidRecoveryRate,$id4Unfloored,$id4UsdPerAds)
Write-Output ("Weighted: original={0:N6}; after NOPAT={1:N6}; after L={2:N6}; corrected={3:N6}; R1 effect={4:N6}; R2 effect={5:N6}; R3 effect={6:N6}; total effect={7:N6}" -f $weightedOriginal,$weightedAfterNopat,$weightedAfterDebtShare,$weightedCorrected,($weightedAfterNopat-$weightedOriginal),($weightedAfterDebtShare-$weightedAfterNopat),($weightedCorrected-$weightedAfterDebtShare),($weightedCorrected-$weightedOriginal))
