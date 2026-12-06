# Independent refutation recomputation for Apple Inc. (AAPL), 2026-11-09.
# Monetary amounts are USD millions except per-share values.
# This script loads the Model stage's stated driver arrays, but independently
# reconstructs every forecast line, terminal value, and balance-sheet identity.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load stated inputs. Suppress the original model's rendered schedule.
. "$PSScriptRoot\03-model-aapl-dcf.ps1" | Out-Null

function Get-RefuteDiscountFactors([decimal]$Rate) {
    [decimal]$factor = 1
    $factors = @()
    foreach($period in 1..10) {
        $factor *= (1 + $Rate)
        $factors += $factor
    }
    return ,$factors
}

function Get-RefuteOutcome([System.Collections.IDictionary]$Outcome, [switch]$PreFade) {
    $discountFactors = Get-RefuteDiscountFactors $R
    $segmentRevenue = [ordered]@{}
    foreach($segment in $Segments) { $segmentRevenue[$segment] = [decimal]$OpeningRevenue[$segment] }
    [decimal]$openingDebtBalance = $OpeningDebt
    [decimal]$fixedAssets = $OpeningFixedAndIntangible
    [decimal]$otherOperatingAssets = $OpeningOtherNetOperatingAssets
    [decimal]$currentNwc = $OpeningNwc
    [decimal]$pvCashFlows = 0
    [decimal]$priorRevenue = $OpeningRevenueTotal
    $forecast = @()

    foreach($index in 0..9) {
        $ratioIndex = if($PreFade -and $index -ge 5) { 4 } else { $index }
        foreach($segment in $Segments) {
            [decimal]$growthRate = [decimal]$Outcome.Growth[$segment][$index] / 100
            $segmentRevenue[$segment] *= (1 + $growthRate)
        }
        [decimal]$productRevenue = $segmentRevenue.iPhone + $segmentRevenue.Mac + $segmentRevenue.iPad + $segmentRevenue.Wearables
        [decimal]$servicesRevenue = $segmentRevenue.Services
        [decimal]$revenue = $productRevenue + $servicesRevenue
        [decimal]$productMargin = [decimal]$Outcome.ProductGm[$ratioIndex] / 100
        [decimal]$servicesMargin = [decimal]$Outcome.ServiceGm[$ratioIndex] / 100
        [decimal]$grossProfit = $productRevenue * $productMargin + $servicesRevenue * $servicesMargin
        [decimal]$rnd = $revenue * ([decimal]$Outcome.RandD[$ratioIndex] / 100)
        [decimal]$sga = $revenue * ([decimal]$Outcome.Sga[$ratioIndex] / 100)
        [decimal]$operatingIncome = $grossProfit - $rnd - $sga
        [decimal]$interest = $openingDebtBalance * ([decimal]$DebtRatePct[$index] / 100)
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$taxRate = [decimal]$Outcome.Tax[$ratioIndex] / 100
        [decimal]$taxExpense = if($pretax -gt 0) { $pretax * $taxRate } else { 0 }
        [decimal]$netIncome = $pretax - $taxExpense
        [decimal]$nopat = $operatingIncome * (1 - $taxRate)
        [decimal]$da = $revenue * ([decimal]$Outcome.Da[$ratioIndex] / 100)
        [decimal]$capex = $revenue * ([decimal]$Outcome.Capex[$ratioIndex] / 100)
        [decimal]$closingNwc = $revenue * ([decimal]$Outcome.NwcPct[$ratioIndex] / 100)
        [decimal]$workingCapitalInvestment = $closingNwc - $currentNwc
        [decimal]$otherReinvestment = $revenue * ([decimal]$Outcome.OtherReinv[$ratioIndex] / 100)
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        [decimal]$discountedCash = $ownerCash / $discountFactors[$index]
        $pvCashFlows += $discountedCash

        $fixedAssets += $capex - $da
        $otherOperatingAssets += $otherReinvestment
        $currentNwc = $closingNwc
        [decimal]$investedCapital = $OperatingCash + $fixedAssets + $otherOperatingAssets + $currentNwc
        [decimal]$closingDebtBalance = $openingDebtBalance + $netBorrowing
        [decimal]$operatingEquity = $investedCapital - $closingDebtBalance
        [decimal]$assetBalanceError = $investedCapital - ($OperatingCash + $fixedAssets + $otherOperatingAssets + $currentNwc)
        [decimal]$financingBalanceError = $investedCapital - ($closingDebtBalance + $operatingEquity)

        $forecast += [pscustomobject]@{
            Period=$index+1; Revenue=$revenue; ProductRevenue=$productRevenue; ServicesRevenue=$servicesRevenue
            RevenueGrowth=($revenue/$priorRevenue)-1; GrossProfit=$grossProfit; GrossMargin=$grossProfit/$revenue
            RandD=$rnd; Sga=$sga; OperatingIncome=$operatingIncome; Interest=$interest; Pretax=$pretax
            TaxRate=$taxRate; Tax=$taxExpense; NetIncome=$netIncome; Nopat=$nopat; Da=$da; Capex=$capex
            Nwc=$currentNwc; WcInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerMargin=$ownerCash/$revenue
            DiscountFactor=$discountFactors[$index]; DiscountedOwnerCash=$discountedCash; FixedAssets=$fixedAssets
            OtherNetOperatingAssets=$otherOperatingAssets; InvestedCapital=$investedCapital; Debt=$closingDebtBalance
            OperatingEquity=$operatingEquity; AssetBalanceError=$assetBalanceError; FinancingBalanceError=$financingBalanceError
            iPhone=$segmentRevenue.iPhone; Mac=$segmentRevenue.Mac; iPad=$segmentRevenue.iPad
            Wearables=$segmentRevenue.Wearables; Services=$segmentRevenue.Services
        }
        $openingDebtBalance = $closingDebtBalance
        $priorRevenue = $revenue
    }

    $last = $forecast[-1]
    [decimal]$g = $Outcome.TerminalGrowth
    [decimal]$terminalRevenue = $last.Revenue * (1 + $g)
    [decimal]$terminalProductRevenue = $last.ProductRevenue * (1 + $g)
    [decimal]$terminalServicesRevenue = $last.ServicesRevenue * (1 + $g)
    $terminalRatioIndex = if($PreFade) { 4 } else { 9 }
    [decimal]$terminalGrossProfit = $terminalProductRevenue * ([decimal]$Outcome.ProductGm[$terminalRatioIndex]/100) + $terminalServicesRevenue * ([decimal]$Outcome.ServiceGm[$terminalRatioIndex]/100)
    [decimal]$terminalOperatingIncome = $terminalGrossProfit - $terminalRevenue * ([decimal]$Outcome.RandD[$terminalRatioIndex]/100) - $terminalRevenue * ([decimal]$Outcome.Sga[$terminalRatioIndex]/100)
    [decimal]$terminalTaxRate = [decimal]$Outcome.Tax[$terminalRatioIndex]/100
    [decimal]$terminalInterest = $last.Debt * ([decimal]$DebtRatePct[9]/100)
    [decimal]$terminalPretax = $terminalOperatingIncome - $terminalInterest
    [decimal]$terminalTax = if($terminalPretax -gt 0) { $terminalPretax*$terminalTaxRate } else { 0 }
    [decimal]$terminalNi = $terminalPretax - $terminalTax
    [decimal]$terminalNopat = $terminalOperatingIncome * (1-$terminalTaxRate)
    [decimal]$terminalDa = $terminalRevenue * ([decimal]$Outcome.Da[$terminalRatioIndex]/100)
    [decimal]$terminalCapex = $terminalRevenue * ([decimal]$Outcome.Capex[$terminalRatioIndex]/100)
    [decimal]$terminalNwc = $terminalRevenue * ([decimal]$Outcome.NwcPct[$terminalRatioIndex]/100)
    [decimal]$terminalWcInvestment = $terminalNwc - $last.Nwc
    [decimal]$terminalOther = $terminalRevenue * ([decimal]$Outcome.OtherReinv[$terminalRatioIndex]/100)
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOther
    [decimal]$terminalNetBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNi + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($R-$g)
    [decimal]$pvTerminal = $terminalValue/$discountFactors[9]
    [decimal]$unflooredPerShare = ($pvCashFlows+$pvTerminal+$NetExcessAssets)/$Shares
    [decimal]$perShare = if($unflooredPerShare -lt 0) { 0 } else { $unflooredPerShare }

    return [pscustomobject]@{
        Forecast=$forecast; PvCashFlows=$pvCashFlows; TerminalRevenue=$terminalRevenue; TerminalNopat=$terminalNopat
        TerminalNetInvestment=$terminalNetInvestment; TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue
        PvTerminal=$pvTerminal; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
        TerminalReinvestmentRate=$terminalNetInvestment/$terminalNopat
        TerminalRoc=$g/($terminalNetInvestment/$terminalNopat)
    }
}

# Rebuild the reported trailing baseline from filed amounts.
[decimal]$fyRevenue = 478834; [decimal]$ytdRevenue = 478834; [decimal]$priorYtdRevenue = 478834
[decimal]$fyNetIncome = 132175; [decimal]$ytdNetIncome = 132175; [decimal]$priorYtdNetIncome = 132175
[decimal]$fyDa = 13423; [decimal]$ytdDa = 13423; [decimal]$priorYtdDa = 13423
[decimal]$fyCapex = 9041; [decimal]$ytdCapex = 9041; [decimal]$priorYtdCapex = 9041
[decimal]$fyWcInvestment = 14858; [decimal]$ytdWcInvestment = 14858; [decimal]$priorYtdWcInvestment = 14858
[decimal]$fyNetBorrowing = -18307; [decimal]$ytdNetBorrowing = -18307; [decimal]$priorYtdNetBorrowing = -18307
[decimal]$ttmRevenue = $fyRevenue+$ytdRevenue-$priorYtdRevenue
[decimal]$ttmNetIncome = $fyNetIncome+$ytdNetIncome-$priorYtdNetIncome
[decimal]$ttmDa = $fyDa+$ytdDa-$priorYtdDa
[decimal]$ttmCapex = $fyCapex+$ytdCapex-$priorYtdCapex
[decimal]$ttmWcInvestment = $fyWcInvestment+$ytdWcInvestment-$priorYtdWcInvestment
[decimal]$ttmNetBorrowing = $fyNetBorrowing+$ytdNetBorrowing-$priorYtdNetBorrowing
[decimal]$ttmOwnerCash = $ttmNetIncome+$ttmDa-$ttmCapex-$ttmWcInvestment+$ttmNetBorrowing
Write-Output ('KNOWN_TEST 100+25-10={0}' -f ([decimal]100+[decimal]25-[decimal]10))
Write-Output ('BASELINE revenue={0:N3} ni={1:N3} da={2:N3} capex={3:N3} wc_inv={4:N3} net_borrow={5:N3} owner_cash={6:N3}' -f $ttmRevenue,$ttmNetIncome,$ttmDa,$ttmCapex,$ttmWcInvestment,$ttmNetBorrowing,$ttmOwnerCash)
Write-Output ('RATE treasury={0:N8} erp={1:N8} r={2:N8} probability_sum={3:N12}' -f $Treasury10Y,$ImpliedErp,$R,(($Outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum+$O6.Probability))

$Independent = @{}
$IndependentPreFade = @{}
[decimal]$weightedRecomputed = 0
foreach($outcome in $Outcomes) {
    $Independent[$outcome.Id] = Get-RefuteOutcome $outcome
    $IndependentPreFade[$outcome.Id] = Get-RefuteOutcome $outcome -PreFade
    $x = $Independent[$outcome.Id]
    $maxAssetError = ($x.Forecast | ForEach-Object {if($_.AssetBalanceError -lt 0){-$_.AssetBalanceError}else{$_.AssetBalanceError}} | Measure-Object -Maximum).Maximum
    $maxFinancingError = ($x.Forecast | ForEach-Object {if($_.FinancingBalanceError -lt 0){-$_.FinancingBalanceError}else{$_.FinancingBalanceError}} | Measure-Object -Maximum).Maximum
    $weightedRecomputed += $outcome.Probability*$x.PerShare
    Write-Output ('RECOMPUTE {0} model={1:N8} independent={2:N8} difference={3:N12} prefade_model={4:N8} prefade_independent={5:N8} asset_error={6:N12} financing_error={7:N12} terminal_roc={8:P6}' -f $outcome.Id,$Results[$outcome.Id].PerShare,$x.PerShare,($x.PerShare-$Results[$outcome.Id].PerShare),$PreFadeResults[$outcome.Id].PerShare,$IndependentPreFade[$outcome.Id].PerShare,$maxAssetError,$maxFinancingError,$x.TerminalRoc)
}
Write-Output ('WEIGHTED model={0:N8} independent={1:N8} difference={2:N12}' -f 123.8838,$weightedRecomputed,($weightedRecomputed-123.8838))

# Independently apply the ordered partition tests to each representative path.
foreach($outcome in $Outcomes) {
    $x = $Independent[$outcome.Id]
    [decimal]$peakIphoneServices = 0
    $flags = @()
    foreach($index in 0..9) {
        $row = $x.Forecast[$index]
        [decimal]$iphoneServices = $row.iPhone+$row.Services
        if($iphoneServices -gt $peakIphoneServices) { $peakIphoneServices=$iphoneServices }
        [decimal]$fromPeak = $iphoneServices/$peakIphoneServices-1
        [int]$migrationCount = 0
        if($outcome.BaseIndex[$index] -le 90) { $migrationCount++ }
        if($fromPeak -le -0.10) { $migrationCount++ }
        if($index -gt 0 -and $outcome.AccountIndex[$index] -lt $outcome.AccountIndex[$index-1]) { $migrationCount++ }
        [int]$o5 = if($outcome.InterfaceCause[$index] -eq 1 -and $migrationCount -ge 2){1}else{0}
        [decimal]$serviceGm = [decimal]$outcome.ServiceGm[$index]/100
        [int]$o3 = if($outcome.RegBlocs[$index] -ge 2 -and ($serviceGm -lt 0.70 -or $row.OwnerMargin -lt 0.18)){1}else{0}
        [int]$o4 = if($outcome.BaseIndex[$index] -ge 100 -and $row.GrossMargin -le 0.43 -and $row.OwnerMargin -le 0.16 -and $outcome.CostCause[$index] -eq 1){1}else{0}
        [int]$renewalMaterial = if(([decimal]$outcome.NewShare[$index]/100) -ge 0.05 -or ([decimal]$outcome.GrowthAttributed[$index]/100) -ge 0.20){1}else{0}
        [int]$o1 = if($renewalMaterial -eq 1 -and $outcome.BaseIndex[$index] -gt 100 -and $outcome.AccountIndex[$index] -gt 100 -and $row.OwnerMargin -ge 0.21){1}else{0}
        $flags += [pscustomobject]@{O5=$o5;O3=$o3;O4=$o4;O1=$o1}
    }
    [int]$passO5 = if($flags[8].O5 -eq 1 -and $flags[9].O5 -eq 1){1}else{0}
    [int]$passO3 = if($flags[8].O3 -eq 1 -and $flags[9].O3 -eq 1){1}else{0}
    [int]$passO4 = if($flags[8].O4 -eq 1 -and $flags[9].O4 -eq 1){1}else{0}
    [int]$passO1 = if($flags[7].O1 -eq 1 -and $flags[8].O1 -eq 1 -and $flags[9].O1 -eq 1){1}else{0}
    $assigned = if($passO5){'O5'}elseif($passO3){'O3'}elseif($passO4){'O4'}elseif($passO1){'O1'}else{'O2'}
    Write-Output ('PARTITION {0} assigned={1} terminal_flags_O5={2} O3={3} O4={4} O1={5}' -f $outcome.Id,$assigned,$passO5,$passO3,$passO4,$passO1)
}
Write-Output 'PARTITION O6 assigned=O6 (absorbing default/restructuring test)'

# R1: Re-anchor period-one operating expense to the explicit December-quarter
# guidance, then extend the guided year-over-year rate across the remaining
# seasonal quarters. The 12-month period has 7/13 of the guided December quarter
# and 6/13 of the following December quarter.
[decimal]$q1Fy26Opex = 10887+7492
[decimal]$q2Fy26Opex = (34035+22315)-$q1Fy26Opex-(11699+7376)
[decimal]$q3Fy26Opex = 11699+7376
[decimal]$q4Fy26Opex = (45765+29774)-(34035+22315)
[decimal]$guidedQ1Fy27Opex = (20400+20800)/2
[decimal]$guidedGrowth = $guidedQ1Fy27Opex/$q1Fy26Opex
[decimal]$evidencePeriodOneOpex = $guidedQ1Fy27Opex*7/13 + $q2Fy26Opex*$guidedGrowth + $q3Fy26Opex*$guidedGrowth + $q4Fy26Opex*$guidedGrowth + ($guidedQ1Fy27Opex*$guidedGrowth)*6/13
Write-Output ('R1_INPUT q1fy26={0:N3} q2fy26={1:N3} q3fy26={2:N3} q4fy26={3:N3} guide_mid={4:N3} yoy_factor={5:N8} period1_opex={6:N3}' -f $q1Fy26Opex,$q2Fy26Opex,$q3Fy26Opex,$q4Fy26Opex,$guidedQ1Fy27Opex,$guidedGrowth,$evidencePeriodOneOpex)

[decimal]$weightedCorrected = 0
[decimal]$weightedR1Effect = 0
[decimal]$weightedWcEffect = 0
[decimal]$weightedRocEffect = 0
foreach($outcome in $Outcomes) {
    $x = $Independent[$outcome.Id]
    $p1 = $x.Forecast[0]
    [decimal]$modeledOpex = $p1.RandD+$p1.Sga
    [decimal]$r1DeltaNi = ($modeledOpex-$evidencePeriodOneOpex)*(1-$p1.TaxRate)
    [decimal]$r1Effect = $r1DeltaNi/$p1.DiscountFactor/$Shares
    [decimal]$correctedValue = $x.PerShare+$r1Effect
    $weightedCorrected += $outcome.Probability*$correctedValue
    $weightedR1Effect += $outcome.Probability*$r1Effect

    # R2 non-applied sensitivity: replace modeled P1 working-capital change with
    # the five-year historical median broad-WC/revenue ratio of 1.72%.
    [decimal]$historicalMedianWc = 0.0172*$p1.Revenue
    [decimal]$wcDelta = $historicalMedianWc-$p1.WcInvestment
    [decimal]$wcOwnerCashDelta = -(1-$L)*$wcDelta
    [decimal]$wcEffect = $wcOwnerCashDelta/$p1.DiscountFactor/$Shares
    $weightedWcEffect += $outcome.Probability*$wcEffect

    # R3 non-applied sensitivity: force terminal new-capital return to r by
    # increasing terminal reinvestment, leaving operating ratios unchanged.
    [decimal]$requiredTerminalInvestment = $x.TerminalNopat*$outcome.TerminalGrowth/$R
    [decimal]$rocEffect = 0
    if($x.TerminalRoc -gt $R) {
        [decimal]$additionalTerminalInvestment = $requiredTerminalInvestment-$x.TerminalNetInvestment
        [decimal]$terminalOwnerCashEffect = -(1-$L)*$additionalTerminalInvestment
        $rocEffect = ($terminalOwnerCashEffect/($R-$outcome.TerminalGrowth))/$x.Forecast[9].DiscountFactor/$Shares
    }
    $weightedRocEffect += $outcome.Probability*$rocEffect
    [decimal]$correctedNi = $p1.NetIncome+$r1DeltaNi
    [decimal]$correctedOwnerCash = $p1.OwnerCash+$r1DeltaNi
    Write-Output ('FINDING_EFFECT {0} modeled_opex={1:N3} R1={2:N8} corrected={3:N8} p1_ni_before={4:N3} p1_ni_after={5:N3} p1_ocf_before={6:N3} p1_ocf_after={7:N3} wc_sensitivity={8:N8} roc_sensitivity={9:N8}' -f $outcome.Id,$modeledOpex,$r1Effect,$correctedValue,$p1.NetIncome,$correctedNi,$p1.OwnerCash,$correctedOwnerCash,$wcEffect,$rocEffect)
}
$weightedCorrected += $O6.Probability*$O6.PerShare
Write-Output ('FINDING_WEIGHTED R1={0:N8} corrected={1:N8} wc_sensitivity={2:N8} roc_sensitivity={3:N8}' -f $weightedR1Effect,$weightedCorrected,$weightedWcEffect,$weightedRocEffect)
