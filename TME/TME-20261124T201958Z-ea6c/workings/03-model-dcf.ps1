Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# TME outcome DCF. Monetary inputs and outputs are RMB millions unless noted.
# Market/filing inputs are at the top so later stages can change and rerun them.

# Valuation and market inputs
[decimal]$treasury10Year = 0.0492       # U.S. Treasury, 2026-11-23 nominal 10-year par yield
[decimal]$impliedErp = 0.0441           # Damodaran, 2026-11-01 TTM adjusted-payout implied ERP
[decimal]$discountRate = $treasury10Year + $impliedErp
[decimal]$terminalGrowth = 0.025
[decimal]$rmbPerUsd = 6.6770             # Federal Reserve H.10, 2026-11-20
[decimal]$dilutedAdsMillions = 1579.933851

# September 30, 2026 capital and non-operating assets
[decimal]$openingDebt = 5855 + 5878 + 10034
[decimal]$bookEquityAttributable = 77742
[decimal]$bookTotalEquity = 80581
[decimal]$cashAndDeposits = 51492
[decimal]$equityMethodInvestments = 2759
[decimal]$fvociInvestments = 18608
[decimal]$otherInvestments = 1019 + 55
[decimal]$ttmRevenue = 34410
[decimal]$minimumCashRatio = 0.05
[decimal]$minimumOperatingCash = $ttmRevenue * $minimumCashRatio
[decimal]$remittanceTaxReserve = 2000    # Judgment: 5% reserve on RMB40bn potentially remitted from PRC
[decimal]$grossNonOperatingAssets = $cashAndDeposits + $equityMethodInvestments + $fvociInvestments + $otherInvestments
[decimal]$excessAssets = $grossNonOperatingAssets - $minimumOperatingCash - $remittanceTaxReserve
[decimal]$debtShare = $openingDebt / ($openingDebt + $bookEquityAttributable)

# Operating inputs
[decimal]$taxRate = 0.17
[decimal]$nciShare = 0.028
# Debt cost: June bank facilities were 1.70%-2.30% (use 2.00% midpoint).
# Sep notes comprise equal USD principal tranches at 2.00%, 5.05%, and 5.65%.
[decimal]$bankDebt = 5855 + 5878
[decimal]$notesDebt = 10034
[decimal]$bankDebtRate = 0.0200
[decimal]$interestRate = (($bankDebt * $bankDebtRate) + (($notesDebt / 3) * (0.0200 + 0.0505 + 0.0565))) / $openingDebt
[decimal]$openingNetFixedAndIntangible = 1645 + 2236 + 296 + 5550
[decimal]$openingGoodwill = 29773
[decimal]$openingWcAssets = $minimumOperatingCash + 96 + 3659 + 4132 + 463
[decimal]$openingWcLiabilities = 7098 + 4232 + 573 + 4844 + 480
[decimal]$openingNwc = $openingWcAssets - $openingWcLiabilities
[decimal]$openingOtherOperatingLiabilities = 869 + 1584 + 123 + 206
[decimal]$otherOperatingLiabilityRatio = $openingOtherOperatingLiabilities / $ttmRevenue

# Period 1 is 37 days of estimated FY2026 plus 328 days of FY2027.
[decimal]$fy2026Music = 21801 + 7900
[decimal]$fy2026Social = 3968 + 1200
[decimal]$stub2026Days = 37
[decimal]$fy2027Days = 328
[decimal]$daysInPeriod = 365

# Historical ROIC benchmark: TTM core EBIT after tax / average Dec-25 and Sep-26 invested capital.
[decimal]$fy2025GrossNonOperatingAssets = 38043 + 1659 + 26231 + 386
[decimal]$fy2025MinimumCash = 32902 * $minimumCashRatio
[decimal]$fy2025InvestedCapital = 83050 + 3497 - ($fy2025GrossNonOperatingAssets - $fy2025MinimumCash)
[decimal]$sep2026InvestedCapital = $bookTotalEquity + $openingDebt - ($grossNonOperatingAssets - $minimumOperatingCash)
[decimal]$averageInvestedCapital = ($fy2025InvestedCapital + $sep2026InvestedCapital) / 2
[decimal]$historicalCoreEbit = 9895
[decimal]$historicalRoic = ($historicalCoreEbit * (1 - $taxRate)) / $averageInvestedCapital

# Required known decimal check.
[decimal]$knownPrincipal = 100
[decimal]$knownRate = 0.10
[decimal]$knownDenominator = 1
$knownDenominator = $knownDenominator * (1 + $knownRate)
[decimal]$knownPresentValue = $knownPrincipal / $knownDenominator
if ([decimal]::Round($knownPresentValue, 6) -ne [decimal]90.909091) {
    throw "Repeated-multiplication discount check failed: $knownPresentValue"
}

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }

$outcomes = @(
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

function Get-PeriodOneRevenue([hashtable]$cfg) {
    [decimal]$fy2027Music = $fy2026Music * (1 + $cfg.Fy27Music)
    [decimal]$fy2027Social = $fy2026Social * (1 + $cfg.Fy27Social)
    return @{
        Music = (($fy2026Music * $stub2026Days) + ($fy2027Music * $fy2027Days)) / $daysInPeriod
        Social = (($fy2026Social * $stub2026Days) + ($fy2027Social * $fy2027Days)) / $daysInPeriod
    }
}

function Get-Valuation([hashtable]$cfg, [decimal]$rate, [bool]$noBorrowing, [bool]$holdPreFadeRatios) {
    $periodOne = Get-PeriodOneRevenue $cfg
    [decimal]$music = $periodOne.Music
    [decimal]$social = $periodOne.Social
    [decimal]$debt = $openingDebt
    [decimal]$previousNwc = $openingNwc
    [decimal]$netFixed = $openingNetFixedAndIntangible
    [decimal]$goodwillAndOther = $openingGoodwill
    [decimal]$denominator = 1
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            $music = $music * (1 + $cfg.MusicGrowth[$period - 2])
            $social = $social * (1 + $cfg.SocialGrowth[$period - 2])
        }
        [int]$ratioIndex = $period - 1
        if ($holdPreFadeRatios -and $period -gt 3) { $ratioIndex = 2 }

        [decimal]$revenue = $music + $social
        [decimal]$margin = $cfg.Margin[$ratioIndex]
        [decimal]$daRatio = $cfg.Da[$ratioIndex]
        [decimal]$capexRatio = $cfg.Capex[$ratioIndex]
        [decimal]$wcAssetRatio = $cfg.WcAsset[$ratioIndex]
        [decimal]$wcLiabilityRatio = $cfg.WcLiability[$ratioIndex]
        [decimal]$otherRatio = $cfg.Other[$period - 1]

        [decimal]$ebit = $revenue * $margin
        [decimal]$interest = $debt * $interestRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { 0 }
        [decimal]$profitAfterTax = $pretax - $tax
        [decimal]$nci = $profitAfterTax * $nciShare
        [decimal]$netIncomeCommon = $profitAfterTax - $nci
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$otherReinvestment = $revenue * $otherRatio
        [decimal]$wcAssets = $revenue * $wcAssetRatio
        [decimal]$wcLiabilities = $revenue * $wcLiabilityRatio
        [decimal]$nwc = $wcAssets - $wcLiabilities
        [decimal]$wcInvestment = $nwc - $previousNwc
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($noBorrowing) { 0 } else { $debtShare * $netInvestment }
        if (($debt + $netBorrowing) -lt 0) { $netBorrowing = -$debt }
        [decimal]$ownerCashFlow = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $denominator = $denominator * (1 + $rate)
        [decimal]$discountFactor = 1 / $denominator
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvExplicit += $presentValue

        $netFixed = $netFixed + $capex - $da
        $goodwillAndOther = $goodwillAndOther + $otherReinvestment
        [decimal]$otherOperatingLiabilities = $revenue * $otherOperatingLiabilityRatio
        [decimal]$operatingAssets = $wcAssets + $netFixed + $goodwillAndOther
        [decimal]$operatingLiabilities = $wcLiabilities + $otherOperatingLiabilities
        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$ownerCapital = $operatingAssets - $operatingLiabilities - $endingDebt

        $rows += [pscustomobject]@{
            Period=$period; Music=$music; Social=$social; Revenue=$revenue; Margin=$margin; EBIT=$ebit;
            Interest=$interest; Tax=$tax; NCI=$nci; NetIncomeCommon=$netIncomeCommon; DA=$da; Capex=$capex;
            WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing;
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; PresentValue=$presentValue;
            WcAssets=$wcAssets; NetFixed=$netFixed; GoodwillAndOther=$goodwillAndOther;
            OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities;
            Debt=$endingDebt; OwnerCapital=$ownerCapital
        }
        $previousNwc = $nwc
        $debt = $endingDebt
    }

    $last = $rows[-1]
    [decimal]$rOnNewCapital = $rate + $cfg.RSpread
    [decimal]$revenue11 = $last.Revenue * (1 + $terminalGrowth)
    [decimal]$ebit11 = $revenue11 * $last.Margin
    [decimal]$interest11 = $debt * $interestRate
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $taxRate } else { 0 }
    [decimal]$profitAfterTax11 = $pretax11 - $tax11
    [decimal]$netIncomeCommon11 = $profitAfterTax11 * (1 - $nciShare)
    [decimal]$nopatCommon11 = $ebit11 * (1 - $taxRate) * (1 - $nciShare)
    [decimal]$netInvestment11 = ($terminalGrowth / $rOnNewCapital) * $nopatCommon11
    [decimal]$netBorrowing11 = if ($noBorrowing) { 0 } else { $debtShare * $netInvestment11 }
    [decimal]$ownerCashFlow11 = $netIncomeCommon11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($rate - $terminalGrowth)
    [decimal]$pvTerminal = $terminalValue / $denominator
    [decimal]$unflooredEquityValue = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$equityValue = if ($unflooredEquityValue -gt 0) { $unflooredEquityValue } else { 0 }
    [decimal]$rmbPerAds = $equityValue / $dilutedAdsMillions
    [decimal]$usdPerAds = $rmbPerAds / $rmbPerUsd

    return [pscustomobject]@{
        Id=$cfg.Id; Name=$cfg.Name; Rows=$rows; DiscountRate=$rate; R=$rOnNewCapital;
        TerminalReinvestmentShare=($terminalGrowth / $rOnNewCapital); NopatCommon11=$nopatCommon11;
        NetInvestment11=$netInvestment11; OwnerCashFlow11=$ownerCashFlow11; TerminalValue=$terminalValue;
        PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; ExcessAssets=$excessAssets;
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue;
        RmbPerAds=$rmbPerAds; UsdPerAds=$usdPerAds
    }
}

$results = @{}
$sensitivities = @{}
foreach ($cfg in $outcomes) {
    $base = Get-Valuation $cfg $discountRate $false $false
    $lowRate = Get-Valuation $cfg ($discountRate - (D '0.01')) $false $false
    $highRate = Get-Valuation $cfg ($discountRate + (D '0.01')) $false $false
    $noBorrowing = Get-Valuation $cfg $discountRate $true $false
    $holdRatios = Get-Valuation $cfg $discountRate $false $true
    $results[$cfg.Id] = $base
    $sensitivities[$cfg.Id] = [pscustomobject]@{
        Minus100=$lowRate.UsdPerAds; Plus100=$highRate.UsdPerAds;
        NoBorrowing=$noBorrowing.UsdPerAds; HoldRatios=$holdRatios.UsdPerAds
    }
}

# ID4 recovery, not a going-concern DCF. Dec-25 geography provides recovery weights.
[decimal]$dec2025Liquid = 38043
[decimal]$vieLiquid = 1606 + 1610 + 332
[decimal]$wofeLiquid = 4707 + 12200 + 3979
[decimal]$parentAndOtherLiquid = $dec2025Liquid - $vieLiquid - $wofeLiquid
[decimal]$liquidRecoveryRate = (($vieLiquid / $dec2025Liquid) * (D '0.10')) + (($wofeLiquid / $dec2025Liquid) * (D '0.50')) + (($parentAndOtherLiquid / $dec2025Liquid) * (D '0.90'))
[decimal]$recoveredLiquid = $cashAndDeposits * $liquidRecoveryRate
[decimal]$recoveredFvoci = $fvociInvestments * (D '0.90')
[decimal]$recoveredOtherInvestments = ($equityMethodInvestments + $otherInvestments) * (D '0.60')
[decimal]$windDownCosts = 2000
[decimal]$id4UnflooredRecovery = $recoveredLiquid + $recoveredFvoci + $recoveredOtherInvestments - $openingDebt - $windDownCosts
[decimal]$id4Recovery = if ($id4UnflooredRecovery -gt 0) { $id4UnflooredRecovery } else { 0 }
[decimal]$id4UsdPerAds = ($id4Recovery / $dilutedAdsMillions) / $rmbPerUsd

[decimal]$probabilityWeightedUsdPerAds =
    ($results['ID1'].UsdPerAds * (D '0.25')) +
    ($results['ID2'].UsdPerAds * (D '0.50')) +
    ($results['ID3'].UsdPerAds * (D '0.20')) +
    ($id4UsdPerAds * (D '0.05'))

Write-Output ("Known check: RMB100 / 1.10 = {0:N6}" -f $knownPresentValue)
Write-Output ("r={0:P4}; Treasury={1:P4}; ERP={2:P4}; g={3:P2}; FX={4:N4}" -f $discountRate,$treasury10Year,$impliedErp,$terminalGrowth,$rmbPerUsd)
Write-Output ("Gross non-operating assets={0:N1}; minimum cash={1:N1}; remittance reserve={2:N1}; excess assets={3:N1}" -f $grossNonOperatingAssets,$minimumOperatingCash,$remittanceTaxReserve,$excessAssets)
Write-Output ("Debt={0:N1}; attributable equity={1:N1}; L={2:P4}; annualized interest rate={3:P4}" -f $openingDebt,$bookEquityAttributable,$debtShare,$interestRate)
Write-Output ("Historical ROIC={0:P2}; Dec-25 IC={1:N1}; Sep-26 IC={2:N1}; average IC={3:N1}" -f $historicalRoic,$fy2025InvestedCapital,$sep2026InvestedCapital,$averageInvestedCapital)

foreach ($cfg in $outcomes) {
    $result = $results[$cfg.Id]
    Write-Output ""
    Write-Output ("{0} {1}: R={2:P2}; terminal reinvestment/NOPAT={3:P2}; P11 NOPAT={4:N1}; P11 net investment={5:N1}; P11 owner CF={6:N1}; terminal value={7:N1}; explicit PV={8:N1}; terminal PV={9:N1}; equity={10:N1}; RMB/ADS={11:N2}; USD/ADS={12:N2}" -f $cfg.Id,$cfg.Name,$result.R,$result.TerminalReinvestmentShare,$result.NopatCommon11,$result.NetInvestment11,$result.OwnerCashFlow11,$result.TerminalValue,$result.PvExplicit,$result.PvTerminal,$result.EquityValue,$result.RmbPerAds,$result.UsdPerAds)
    Write-Output 'P|Music|Social|Revenue|EBIT margin|EBIT|Interest|Tax|NCI|NI common|D&A|Capex|WC investment|Other reinvestment|Net borrowing|Owner CF|DF|PV'
    foreach ($row in $result.Rows) {
        Write-Output ('{0}|{1:N1}|{2:N1}|{3:N1}|{4:P1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}|{13:N1}|{14:N1}|{15:N1}|{16:N4}|{17:N1}' -f $row.Period,$row.Music,$row.Social,$row.Revenue,$row.Margin,$row.EBIT,$row.Interest,$row.Tax,$row.NCI,$row.NetIncomeCommon,$row.DA,$row.Capex,$row.WcInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.DiscountFactor,$row.PresentValue)
    }
    Write-Output 'Operating balance sheet roll-forward:'
    Write-Output 'P|WC assets|Net fixed/intangible|Goodwill/other|Operating assets|Operating liabilities|Debt|Owner capital|Liabilities+debt+capital'
    foreach ($row in $result.Rows) {
        [decimal]$balanceCheck = $row.OperatingLiabilities + $row.Debt + $row.OwnerCapital
        Write-Output ('{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}' -f $row.Period,$row.WcAssets,$row.NetFixed,$row.GoodwillAndOther,$row.OperatingAssets,$row.OperatingLiabilities,$row.Debt,$row.OwnerCapital,$balanceCheck)
    }
    $s = $sensitivities[$cfg.Id]
    Write-Output ("Sensitivities USD/ADS: r-100bp={0:N2}; r+100bp={1:N2}; no borrowing={2:N2}; pre-fade ratios held={3:N2}" -f $s.Minus100,$s.Plus100,$s.NoBorrowing,$s.HoldRatios)
}

Write-Output ""
Write-Output ("ID4 recovery: liquid recovery rate={0:P2}; recovered liquid={1:N1}; FVOCI={2:N1}; other investments={3:N1}; debt={4:N1}; costs={5:N1}; unfloored={6:N1}; USD/ADS={7:N2}" -f $liquidRecoveryRate,$recoveredLiquid,$recoveredFvoci,$recoveredOtherInvestments,$openingDebt,$windDownCosts,$id4UnflooredRecovery,$id4UsdPerAds)
Write-Output ("Probability-weighted fair value: USD {0:N2} per ADS" -f $probabilityWeightedUsdPerAds)
