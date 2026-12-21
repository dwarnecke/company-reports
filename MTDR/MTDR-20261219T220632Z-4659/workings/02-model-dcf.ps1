param(
    [ValidateSet('Summary','Data','Screen')] [string]$Mode = 'Summary',
    [hashtable]$Overrides = @{},
    [switch]$Final
)
$ErrorActionPreference = 'Stop'

# All dollars in millions except prices and per-share values. Flow volumes are net.
# Latest Form 10-Q, Dec. 17 8-K/A and Nov. 19 San Mateo refinancing; see model notes.
$Inputs = @{
    Treasury = [decimal]0.0498; ERP = [decimal]0.0462; Shares = [decimal]123.827774
    Inflation = [decimal]0.020; Growth = [decimal]0.020; ExcessAssets = [decimal]0
    ReportedDebt = [decimal]5003; SaleLeaseback = [decimal]23.316; FiledEquity = [decimal]6415.262
    OpeningParentDebt = [decimal]4673.316; OpeningJVDebt = [decimal]1692
    PreValuationDividend = [decimal]54.14; OpeningNetPPE = [decimal]14136.384
    OpeningWC = ([decimal]1238.275-11.756-58.357-6.815)-([decimal]2322.390-647.266-198.376-180.994-27.804-80.386-69.242-4.470)
    OpeningJVWC = [decimal]16; OpeningARO = [decimal]268.221
    ParentRefi = [decimal]0.064; JVRefi = [decimal]0.071
    Federal = [decimal]0.21; State = [decimal]0.04; OpeningNOL = [decimal]75
    OpeningCredit = [decimal]10.4; NOLUseLimit = [decimal]0.80
    OpeningOil = [decimal]137; OpeningGas = [decimal]618
    Year2027Oil = [decimal]140.5; Year2027Gas = [decimal]645; Year2027WTI = [decimal]78.85
    Year2027HH = [decimal]2.91; DecemberTailWTI = [decimal]78; DecemberTailHH = [decimal]3.29
    NearTermGasConversion = [decimal]1.03; NearTermNGLLessBasis = [decimal]0.05
    BaseWTI = [decimal]68; LowWTI = [decimal]52; HighWTI = [decimal]86; BaseHH = [decimal]4
    HighHH = [decimal]5.50; OilBasis = [decimal]-2; ResidueBasisShock = [decimal]0
    NGLEnergyShare = [decimal]0.35; NGLWTIRatio = [decimal]0.30
    TroughOil = [decimal]0.49; TroughGas = [decimal]0.54; RecoveryOil = [decimal]0.86
    StressHedgeFraction = [decimal]0.40; SpareCapacityHedgeFraction = [decimal]0.55
    CoreFirstOil = [decimal]0.333; CoreFirstGas = [decimal]1.32; GasFirstGas = [decimal]3.5
    CoreYieldMultiplier = [decimal]1; DepletionRate = [decimal]15.02
    MatureOilDeclineFactor = [decimal]0.81; MatureGasDeclineFactor = [decimal]0.83
    YoungOilDeclineFactor = [decimal]0.68; YoungGasDeclineFactor = [decimal]0.70
    LongRunOilScale = [decimal]1; DrillCost = [decimal]8.42; DCEFacilities = [decimal]1.35
    WorkoverCapex = [decimal]1.85; DevelopmentOverhead = [decimal]83
    NearTermTieIns = [decimal]95; SustainDCEPerBOE = [decimal]16.8
    LeaseRefresh = [decimal]1.90; AbandonCash = [decimal]14; AccretionRate = [decimal]0.037
    LOE = [decimal]5.58; ExternalTransport = [decimal]0.98; ProdTax = [decimal]0.073
    CorporateFixed = [decimal]78; FieldGandA = [decimal]0.60; SBC = [decimal]30
    GasFee = [decimal]1.57; OilFee = [decimal]0.93; WaterFee = [decimal]0.62
    MidFixed = [decimal]87; MidGasCost = [decimal]0.345; MidWaterCost = [decimal]0.185
    MidOilCost = [decimal]0.20; MidDA = [decimal]79; MidSustaining = [decimal]0.083
    FeeExternalShare = [decimal]0.38; JointVentureFraction = [decimal]0.49
    JVThroughputShare = [decimal]0.85; JVPurchasedMarginShare = [decimal]0.78
    MarketingMargin = [decimal]0.224; WorkingCapitalRatio = [decimal]0.020
    JVWorkingCapitalRatio = [decimal]0.018; FranchiseTax = [decimal]0.015
    DistressedParentPDP = [decimal]3950; DistressedOwnedMidstream = [decimal]300
    DistressedParentOther = [decimal]100; DistressedClaimsAndCosts = [decimal]375
    DistressedJVAssets = [decimal]1450
    ParentCovenant = [decimal]3.5; TroughAmendedCovenant = [decimal]4
    TroughAmendmentFee = [decimal]0.005; JVLeverageCovenant = [decimal]5; JVInterestCovenant = [decimal]2.5
}

# Shocks are deliberately applied one at a time when screening.
$Ranges = [ordered]@{
    BaseWTI = @(62,74); LowWTI = @(48,57); HighWTI = @(78,93)
    BaseHH = @(3.30,4.75); HighHH = @(4.75,6)
    CoreYieldMultiplier = @(0.82,1.17); DrillCost = @(7.65,9.35)
    MatureOilDeclineFactor = @(0.76,0.86); LOE = @(5.05,6.65)
    LongRunOilScale = @(0.87,1.10); LeaseRefresh = @(1.15,3.25)
    GasFee = @(1.35,1.78); MarketingMargin = @(0.15,0.32)
    TroughOil = @(0.42,0.58); Growth = @(0.010,0.025)
    ParentRefi = @(0.058,0.075); WorkingCapitalRatio = @(0,0.041)
    DepletionRate = @(13.60,17.10); State = @(0.030,0.050); SustainDCEPerBOE = @(14.5,19.5)
    StressHedgeFraction = @(0.15,0.55)
    TroughAmendedCovenant = @(3.50,4.25); SpareCapacityHedgeFraction = @(0.40,0.70)
    OilBasis = @(-3.5,-0.75); JVRefi = @(0.065,0.082)
    ResidueBasisShock = @(-0.35,0.30); NGLEnergyShare = @(0.25,0.46); NGLWTIRatio = @(0.24,0.35)
}

# Annual oil (thousand b/d), gas (MMcf/d) and total midstream gas throughput targets (MMcf/d).
# Column order: periods 1 through 10. Oil/gas volume targets determine necessary well counts
# using depreciating cohorts. San Mateo throughput drives the income of both midstream owners.
$Cases = @(
    @{ID='A'; Name='Shale Replacement'; Prob=0.30; Regime='Base'; Oil=@(140,145,132,139,151,153,151,146,138,137); Gas=@(644,685,642,690,740,750,760,760,760,760); Through=@(810,945,835,950,1020,1060,1090,1110,1120,1125); Productivity=@(1,1,1,1,.99,.98,.97,.96,.95,.95); OilGasRate=1; NewPlant=1; External=1; Lease=1; Market=1; UnitOpex=1},
    @{ID='B'; Name='Spare Capacity'; Prob=0.20; Regime='Low'; Oil=@(140,135,111,113,124,119,112,103,95,94); Gas=@(644,656,595,610,640,610,585,550,522,520); Through=@(810,875,730,830,905,900,885,850,830,825); Productivity=@(1,1,1.03,1.03,1,.99,.99,.99,.98,.98); OilGasRate=.93; NewPlant=.82; External=.99; Lease=.71; Market=.91; UnitOpex=.98},
    @{ID='C'; Name='Scarce Barrels'; Prob=0.15; Regime='High'; Oil=@(140,153,140,153,172,175,178,174,170,169); Gas=@(644,733,675,735,800,827,848,865,878,880); Through=@(810,1015,890,1050,1155,1195,1230,1245,1255,1260); Productivity=@(1,1,.98,.98,.96,.95,.94,.94,.94,.94); OilGasRate=1.03; NewPlant=1.12; External=1.07; Lease=1.14; Market=1.12; UnitOpex=1.08},
    @{ID='D'; Name='Woodford Repeatability'; Prob=0.05; Regime='Base'; Oil=@(140,150,137,155,174,187,200,207,209,210); Gas=@(644,729,673,784,900,975,1050,1090,1110,1120); Through=@(810,980,870,1060,1170,1240,1280,1320,1330,1340); Productivity=@(1,1,1,1.01,1.06,1.10,1.13,1.15,1.15,1.15); OilGasRate=1.12; NewPlant=1.25; External=1.02; Lease=1.10; Market=1.08; UnitOpex=1.02},
    @{ID='E'; Name='Inventory Erosion'; Prob=0.10; Regime='Base'; Oil=@(140,134,115,113,119,111,102,92,85,84); Gas=@(644,675,619,645,670,630,590,550,522,520); Through=@(810,905,765,850,910,890,865,850,835,830); Productivity=@(1,.98,.91,.88,.85,.82,.81,.81,.81,.81); OilGasRate=1.04; NewPlant=.83; External=.96; Lease=.88; Market=.90; UnitOpex=1.10},
    @{ID='F'; Name='Gathering Bypass'; Prob=0.04; Regime='Base'; Oil=@(140,145,132,138,150,151,149,141,133,132); Gas=@(644,684,640,675,730,735,730,717,711,710); Through=@(810,900,780,840,875,860,820,790,755,750); Productivity=@(1,1,1,1,.99,.98,.97,.96,.95,.95); OilGasRate=1; NewPlant=.70; External=.72; Lease=.99; Market=.74; UnitOpex=1.05},
    @{ID='H'; Name='Federal Bottleneck'; Prob=0.05; Regime='Base'; Oil=@(140,130,111,116,120,118,115,112,110,109); Gas=@(644,651,595,634,670,664,661,656,651,650); Through=@(810,875,760,840,895,910,925,935,940,945); Productivity=@(1,.97,.93,.90,.89,.90,.91,.92,.92,.92); OilGasRate=1.02; NewPlant=.83; External=.93; Lease=1.05; Market=.94; UnitOpex=1.08},
    @{ID='J'; Name='LNG Tightness'; Prob=0.10; Regime='Base'; Oil=@(140,146,132,139,151,153,151,146,138,137); Gas=@(644,741,682,785,860,902,943,974,1010,1020); Through=@(810,997,885,1045,1150,1200,1240,1270,1290,1300); Productivity=@(1,1,1,1,.99,.98,.97,.96,.95,.95); OilGasRate=1.08; NewPlant=1.16; External=1.04; Lease=1.10; Market=1.12; UnitOpex=1.06},
    @{ID='G'; Name='Credit Restructuring'; Prob=0.01}
)

if ($Final) {
    # Nov. 30 Sabine Pass Phase 1 FID, committed capital and firm long-term sales;
    # see 02-model-evidence.md for the offsetting dry-gas supply evidence.
    $Inputs.BaseHH = [decimal]4.15
}
foreach ($key in $Overrides.Keys) {
    if (-not $Inputs.ContainsKey($key)) { throw "Unknown model input: $key" }
    $Inputs[$key] = [decimal]$Overrides[$key]
}

function Get-Max([decimal]$a, [decimal]$b) { if ($a -gt $b) { return $a }; return $b }
function Get-Min([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function Get-DiscountFactor([decimal]$rate, [int]$years) {
    [decimal]$factor = 1
    for ($i = 0; $i -lt $years; $i++) { $factor /= 1 + $rate }
    return $factor
}
function Get-Collar([decimal]$price, [decimal]$floor, [decimal]$ceiling, [decimal]$volume) {
    return ((Get-Max 0 ($floor - $price)) - (Get-Max 0 ($price - $ceiling))) * $volume
}
if ([decimal]::Round(121 * (Get-DiscountFactor .10 2), 10) -ne 100) { throw 'Discount check failed.' }
if ((Get-Collar 80 55 76 3.65) -ne [decimal]-14.60) { throw 'Collar check failed.' }

$Rate = $Inputs.Treasury + $Inputs.ERP
$BalanceDebt = $Inputs.ReportedDebt + $Inputs.SaleLeaseback
$Leverage = $BalanceDebt / ($BalanceDebt + $Inputs.FiledEquity)
$TaxRate = $Inputs.Federal + $Inputs.State
$OpeningDebt = $Inputs.OpeningParentDebt + $Inputs.OpeningJVDebt
$OpeningEquity = $Inputs.FiledEquity - $Inputs.PreValuationDividend
$OpeningOtherNet = $OpeningDebt + $OpeningEquity - $Inputs.OpeningNetPPE - $Inputs.OpeningWC + $Inputs.OpeningARO
$ParentOpeningRate = (900*[decimal]0.065 + 750*[decimal]0.0625 + 750*[decimal]0.06 + 2250*[decimal]0.0575 + $Inputs.SaleLeaseback*[decimal]0.065) / $Inputs.OpeningParentDebt
$JVOpeningRate = (842*[decimal]0.0691 + 850*[decimal]0.07125) / $Inputs.OpeningJVDebt
$Days = @(365,366,365,365,365,366,365,365,365,366)
$TaxTiming = @(0.25,0.22,0.18,0.14,0.10,0.07,0.04,0.02,0,0)
$YearEnd = [datetime]'2026-12-19'

function Get-Prices($case, [int]$period, [decimal]$inflationFactor) {
    [decimal]$oil = switch ($case.Regime) { 'Low' {$Inputs.LowWTI} 'High' {$Inputs.HighWTI} default {$Inputs.BaseWTI} }
    [decimal]$hub = if ($case.ID -eq 'J') {$Inputs.HighHH} else {$Inputs.BaseHH}
    [decimal]$nglShare = if ($case.ID -eq 'J' -and $period -gt 1) {
        $Inputs.NGLEnergyShare - [decimal]0.05
    } else { $Inputs.NGLEnergyShare }
    [decimal]$oilBasis = $Inputs.OilBasis
    [decimal]$gasBasis = switch ($case.ID) {
        'B' {[decimal]-1.17}
        'C' {[decimal]-0.62}
        'J' {[decimal]-0.10}
        default {[decimal]-0.75}
    }
    [decimal]$gas = (1-$nglShare)*($hub+$gasBasis+$Inputs.ResidueBasisShock) +
        $nglShare*$oil*$Inputs.NGLWTIRatio/6
    if ($period -eq 1) {
        $oil = ($Inputs.DecemberTailWTI * 12 + $Inputs.Year2027WTI * 353) / 365
        $hub = ($Inputs.DecemberTailHH * 12 + $Inputs.Year2027HH * 353) / 365
        $gas = $hub * $Inputs.NearTermGasConversion + $Inputs.NearTermNGLLessBasis
        $oilBasis = [decimal]-1
        $inflationFactor = 1
    }
    elseif ($period -eq 2) {
        $oil = $oil * [decimal]0.75 + $Inputs.Year2027WTI * [decimal]0.25
        $gas = $gas * [decimal]0.80 + [decimal]3.05 * [decimal]0.20
    }
    elseif ($period -eq 3) {
        $oil = ($oil * [decimal]0.75 + $Inputs.Year2027WTI * [decimal]0.25) * $Inputs.TroughOil
        $gas = ($gas * [decimal]0.80 + [decimal]3.05 * [decimal]0.20) * $Inputs.TroughGas
        $oilBasis = [decimal]-2
    }
    elseif ($period -eq 4) {
        $oil *= $Inputs.RecoveryOil
        $gas *= [decimal]0.87
    }
    [decimal]$nglPrice = $oil*$Inputs.NGLWTIRatio
    [decimal]$residuePrice = ($gas-$nglShare*$nglPrice/6)/(1-$nglShare)
    return @{
        WTI=$oil*$inflationFactor; Oil=($oil+$oilBasis)*$inflationFactor
        Residue=$residuePrice*$inflationFactor; NGL=$nglPrice*$inflationFactor; NGLEnergyShare=$nglShare
        Gas=$gas*$inflationFactor
    }
}

function Get-Outcome($case, [decimal]$discount, [bool]$noBorrow, [bool]$freeze) {
    if ($case.ID -eq 'G') {
        $jvResidual = Get-Max 0 ($Inputs.DistressedJVAssets - $Inputs.OpeningJVDebt)
        $residual = $Inputs.DistressedParentPDP + $Inputs.DistressedOwnedMidstream + $Inputs.DistressedParentOther +
            (1 - $Inputs.JointVentureFraction) * $jvResidual - $Inputs.DistressedClaimsAndCosts - $Inputs.OpeningParentDebt
        $raw = $residual * (Get-DiscountFactor $discount 3) / $Inputs.Shares
        return [pscustomobject]@{ ID=$case.ID; Name=$case.Name; Prob=[decimal]$case.Prob; Value=(Get-Max 0 $raw); Raw=$raw; Rows=@(); DefaultWaterfall=$residual }
    }

    $rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$oil = $Inputs.OpeningOil
    [decimal]$gas = $Inputs.OpeningGas
    [decimal]$youngOil = 28
    [decimal]$youngGas = 116
    [decimal]$parentDebt = $Inputs.OpeningParentDebt
    [decimal]$jvDebt = $Inputs.OpeningJVDebt
    [decimal]$ppe = $Inputs.OpeningNetPPE
    [decimal]$wc = $Inputs.OpeningWC
    [decimal]$jvWC = $Inputs.OpeningJVWC
    [decimal]$aro = $Inputs.OpeningARO
    [decimal]$otherNet = $OpeningOtherNet
    [decimal]$parentEquity = $OpeningEquity - [decimal]364.854
    [decimal]$minorityEquity = 364.854
    [decimal]$nol = $Inputs.OpeningNOL
    [decimal]$credit = $Inputs.OpeningCredit
    [decimal]$factor = 1
    [decimal]$pvFlows = 0
    $frozen = $null

    for ($year = 1; $year -le 10; $year++) {
        $idx = $year - 1
        $operatingCase = if ($year -eq 1) { $Cases[0] } else { $case }
        $day = [decimal]$Days[$idx]
        $prices = Get-Prices $case $year $factor
        $openingParentDebt = $parentDebt
        $openingJVDebt = $jvDebt
        $oilTarget = [decimal]$case.Oil[$idx]
        $gasTarget = [decimal]$case.Gas[$idx]
        if ($year -eq 1) {
            $oilTarget = ($Inputs.OpeningOil * 12 + $Inputs.Year2027Oil * 353) / 365
            $gasTarget = ($Inputs.OpeningGas * 12 + $Inputs.Year2027Gas * 353) / 365
        }
        if ($year -ge 5) {
            $oilTarget *= 1 + ($Inputs.LongRunOilScale - 1) * ($year - 4) / 6
        }

        # Mature and last year's cohorts decline separately. A gas-focused cohort fills the
        # incremental gas requirement. Reduce gas-rich oil-well participation when oil leads.
        $oldOil = ($oil - $youngOil) * $Inputs.MatureOilDeclineFactor + $youngOil * $Inputs.YoungOilDeclineFactor
        $oldGas = ($gas - $youngGas) * $Inputs.MatureGasDeclineFactor + $youngGas * $Inputs.YoungGasDeclineFactor
        $wellYield = $Inputs.CoreYieldMultiplier * [decimal]$operatingCase.Productivity[$idx]
        $oilWells = (Get-Max 0 ($oilTarget - $oldOil)) / ($Inputs.CoreFirstOil * $wellYield)
        $wellGas = Get-Min (Get-Max 0 ($gasTarget - $oldGas)) ($oilWells * $Inputs.CoreFirstGas * $wellYield * [decimal]$operatingCase.OilGasRate)
        $gasWells = (Get-Max 0 ($gasTarget - $oldGas - $wellGas)) / ($Inputs.GasFirstGas * $Inputs.CoreYieldMultiplier)
        $youngOil = $oilWells * $Inputs.CoreFirstOil * $wellYield
        $youngGas = $wellGas + $gasWells * $Inputs.GasFirstGas * $Inputs.CoreYieldMultiplier
        $oil = $oldOil + $youngOil
        $gas = $oldGas + $youngGas
        $boe = ($oil + $gas / 6) * $day / 1000
        $oilSales = $oil * $day * $prices.Oil / 1000
        $ngl = $gas*$prices.NGLEnergyShare/6
        $residue = $gas*(1-$prices.NGLEnergyShare)
        $nglSales = $ngl*$day*$prices.NGL/1000
        $residueSales = $residue*$day*$prices.Residue/1000
        $gasSales = $nglSales + $residueSales

        $water = ([decimal]412 + ($gas - [decimal]590.7) * [decimal]0.24) * [decimal]$operatingCase.External
        $midOil = [decimal]38.3 + ($oil - [decimal]132.019) * [decimal]0.20
        $midGas = [decimal]$case.Through[$idx]
        $feePressure = if ($case.ID -eq 'F' -and $year -gt 3) { 1 - [decimal]0.026 * ($year - 3) } else { [decimal]1 }
        # Combined gathering, processing and related gas fee equivalent, calibrated
        # to Note 11 gross service fees and the two earnings-release EBITDA bridges.
        $rawFees = $day / 1000 * ($midGas * $Inputs.GasFee + $midOil * $Inputs.OilFee + $water * $Inputs.WaterFee) * $factor
        $externalFees = $rawFees * $Inputs.FeeExternalShare * [decimal]$operatingCase.External * $feePressure
        $internalFees = $rawFees * (1 - $Inputs.FeeExternalShare)
        $allFees = $externalFees + $internalFees
        $marketingSales = ([decimal]245 + ($midGas - 695) * [decimal]0.13) * $factor * [decimal]$operatingCase.Market
        if ($year -eq 3) { $marketingSales *= [decimal]0.68 }
        $marketingCost = $marketingSales * (1 - $Inputs.MarketingMargin)
        $midCost = $factor * ($Inputs.MidFixed + $day / 1000 * ($midGas*$Inputs.MidGasCost + $midOil*$Inputs.MidOilCost + $water*$Inputs.MidWaterCost))
        $sbc = $Inputs.SBC*$factor
        $upCashCost = $boe*$factor*($Inputs.LOE*[decimal]$operatingCase.UnitOpex+$Inputs.ExternalTransport+$Inputs.FieldGandA)
        $productionTaxes = ($oilSales + $gasSales)*$Inputs.ProdTax
        $corporate = $Inputs.CorporateFixed*$factor + $sbc

        $upSales = $oilSales + $gasSales + [decimal]0.35*$marketingSales
        $midSales = $allFees + [decimal]0.65*$marketingSales
        $sales = $upSales + $midSales - $internalFees
        $serviceMultiplier = switch ($case.Regime) {'High' {1.07} 'Low' {.95} default {1}}
        if ($year -eq 1) { $serviceMultiplier = 1 }
        if ($year -eq 3) { $serviceMultiplier *= [decimal]0.91 }
        $work = $boe * $Inputs.WorkoverCapex + $Inputs.DevelopmentOverhead
        $upCapex = $factor * (($oilWells + [decimal]0.90*$gasWells)*($Inputs.DrillCost*$serviceMultiplier+$Inputs.DCEFacilities) + $work)
        if ($year -eq 1) { $upCapex += $Inputs.NearTermTieIns }
        if ($year -gt 6) {
            # Re-establish a full-cycle reserve replacement program as the spot well-start
            # sequence approaches the terminal year. Includes development of future cohorts.
            $replacementIntensity = switch ($case.ID) {
                'B' {[decimal]0.94} 'C' {[decimal]1.08} 'D' {[decimal]0.98} 'E' {[decimal]0.96} default {[decimal]1}
            }
            $sustaining = $boe*$Inputs.SustainDCEPerBOE*$replacementIntensity*$factor
            $upCapex += (Get-Max 0 ($sustaining-$upCapex))*($year-6)/4
        }
        $midGrowth = switch ($year) {1 {130} 2 {110} 3 {35} 4 {45} 5 {40} 6 {30} 7 {24} 8 {20} 9 {17} default {15}}
        $midCapex = $allFees * $Inputs.MidSustaining + $factor*[decimal]$midGrowth*[decimal]$operatingCase.NewPlant
        $corpCapex = 6*$factor
        $capex = $upCapex + $midCapex + $corpCapex
        $land = $boe * $Inputs.LeaseRefresh * $factor * [decimal]$operatingCase.Lease
        $abandon = $Inputs.AbandonCash*$factor
        $accretion = $aro*$Inputs.AccretionRate
        $midDA = $Inputs.MidDA * $factor * (1 + [decimal]0.033 * $idx) * (1 + ([decimal]$operatingCase.NewPlant-1)*[decimal]0.60)
        $corpDA = [decimal]4 * $factor
        $bookDepletion = $Inputs.DepletionRate * $boe * $factor * (1 + [decimal]0.008 * $idx)
        $da = $bookDepletion + $midDA + $corpDA
        $wcEnd = $sales*$Inputs.WorkingCapitalRatio
        $jvWCEnd = $midSales*$Inputs.JVWorkingCapitalRatio
        $jvCapex = $midCapex*$Inputs.JVThroughputShare
        $jvDA = $midDA*$Inputs.JVThroughputShare
        $upEBIT = $upSales - $upCashCost - $productionTaxes - $internalFees - [decimal]0.35*$marketingCost - $bookDepletion - $accretion
        $midEBIT = $midSales - $midCost - [decimal]0.65*$marketingCost - $midDA
        $corpEBIT = -$corporate - $corpDA
        $ebit = $upEBIT + $midEBIT + $corpEBIT
        $jvEBIT = ($allFees - $midCost) * $Inputs.JVThroughputShare + $marketingSales*$Inputs.MarketingMargin*[decimal]0.65*$Inputs.JVPurchasedMarginShare - $jvDA

        if ($freeze -and $year -gt 5) {
            $capex = $sales*$frozen.Capex
            $da = $sales*$frozen.DA
            $wcEnd = $sales*$frozen.WC
            $jvWCEnd = $midSales*$frozen.JVWC
            $jvCapex = $capex*$frozen.JVCapexShare
            $jvDA = $da*$frozen.JVDAShare
            $upEBIT = $sales*$frozen.UpMargin
            $midEBIT = $sales*$frozen.MidMargin
            $corpEBIT = $sales*$frozen.CorpMargin
            $ebit = $upEBIT + $midEBIT + $corpEBIT
            $jvEBIT = $sales*$frozen.JVMargin
        }
        if ($year -eq 5) {
            $frozen = @{Capex=$capex/$sales; DA=$da/$sales; WC=$wcEnd/$sales; JVWC=$jvWCEnd/$midSales;
                JVCapexShare=$jvCapex/$capex; JVDAShare=$jvDA/$da; UpMargin=$upEBIT/$sales;
                MidMargin=$midEBIT/$sales; CorpMargin=$corpEBIT/$sales; JVMargin=$jvEBIT/$sales}
        }

        $hedge = [decimal]0
        if ($year -eq 1) {
            $hedge = (Get-Collar $Inputs.DecemberTailWTI 52.75 66.36 ([decimal]6.164*12/92)) +
                (Get-Collar $Inputs.Year2027WTI 55 76 ([decimal]3.65*353/365)) + (Get-Collar $Inputs.DecemberTailHH 3.5 6.7 ([decimal]13.8*12/92))
            $hedge += ([decimal]13.8*12/92)*([decimal]-2.52 - [decimal]-0.95) - [decimal]20.884*12/92
        }
        if ($year -eq 3) {
            # Replacement collars are modeled judgments, struck on the pre-downturn deck in
            # P2. Their cap and floor apply to the same fixed notional in every draw of P3.
            $deck = Get-Prices $case 2 ($factor/(1+$Inputs.Inflation))
            $hedgeFraction = if ($case.ID -eq 'B') { $Inputs.SpareCapacityHedgeFraction } else { $Inputs.StressHedgeFraction }
            $notional = [decimal]$case.Oil[1]*$day/1000*$hedgeFraction
            $hedge += Get-Collar $prices.WTI ($deck.WTI*[decimal]0.86) ($deck.WTI*[decimal]1.16) $notional
        }
        if ($year -le 3) {
            # 124.944m MMBtu Houston Ship Channel basis swap to 9/30/29, uniform notional.
            $hedgeDays = if ($year -eq 3) {284} else {$day}
            $hedge += ([decimal]124.944/1096) * $hedgeDays * ([decimal]-0.37 + [decimal]0.34)
        }
        $parentRate = if ($year -eq 1) {$ParentOpeningRate} else {$Inputs.ParentRefi}
        $jvRate = if ($year -eq 1) {$JVOpeningRate} else {$Inputs.JVRefi}
        $parentInterest = $parentDebt*$parentRate
        $jvInterest = $jvDebt*$jvRate
        $parentCovenant = $Inputs.ParentCovenant
        if ($case.ID -eq 'B' -and $year -eq 3) {
            # The surviving B branch renews the bank line with a temporary covenant
            # amendment. Matador's bank group accepted 4.0x into the 2020 downturn.
            # Charge the assumed renewal fee with financing costs and retain the cash sweep.
            $parentCovenant = $Inputs.TroughAmendedCovenant
            if ($parentCovenant -gt $Inputs.ParentCovenant) {
                $parentInterest += $parentDebt * $Inputs.TroughAmendmentFee
            }
        }
        $totalInterest = $parentInterest + $jvInterest
        $jvEntityTax = (Get-Max 0 ($jvEBIT-$jvInterest))*$Inputs.FranchiseTax
        $jvNI = $jvEBIT-$jvInterest-$jvEntityTax
        $minorityNI = $jvNI*$Inputs.JointVentureFraction
        $pretaxToCommon = $ebit + $hedge - $totalInterest - $jvEntityTax - $minorityNI
        $taxDeduction = $upCapex*[decimal]$TaxTiming[$idx]
        $taxBase = $pretaxToCommon - $taxDeduction
        $usedNOL = Get-Min $nol (Get-Max 0 ($taxBase*$Inputs.NOLUseLimit))
        $nol = $nol - $usedNOL + (Get-Max 0 (-$taxBase))
        $fedCashTax = (Get-Max 0 ($taxBase-$usedNOL))*$Inputs.Federal
        $usedCredit = Get-Min $credit $fedCashTax
        $credit -= $usedCredit
        $cashTax = $fedCashTax - $usedCredit + (Get-Max 0 $taxBase)*$Inputs.State
        $niCommon = $pretaxToCommon - $cashTax

        $wcInvest = $wcEnd - $wc
        $jvWCInvest = $jvWCEnd - $jvWC
        # Accretion already charged in earnings. The change in the ARO liability bridges
        # from accrual expense to actual plugging payments in owner cash flow.
        $aroChange = $accretion - $abandon
        $otherInvestment = $land - $aroChange
        $netInvestment = $capex - $da + $wcInvest + $otherInvestment
        $jvInvestment = $jvCapex - $jvDA + $jvWCInvest
        $commonInvestment = $netInvestment - $Inputs.JointVentureFraction*$jvInvestment
        [decimal]$parentBorrow = 0
        [decimal]$jvBorrow = 0
        if (-not $noBorrow) {
            $parentBorrow = Get-Max (-$parentDebt) (($netInvestment-$jvInvestment)*$Leverage)
            $jvBorrow = Get-Max (-$jvDebt) ($jvInvestment*$Leverage)
        }
        # Bank covenant limits are external funding ceilings, including on the no-new-debt run.
        # Use modeled annual EBITDA as a proxy for covenant EBITDAX before any private adjustments.
        $jvCovenantEBITDA = Get-Max 0 ($jvEBIT+$jvDA)
        $parentCovenantEBITDA = Get-Max 0 ($ebit+$da+$hedge+$sbc+$accretion-$jvCovenantEBITDA)
        $parentDebtCeiling = $parentCovenant*$parentCovenantEBITDA
        $jvDebtCeiling = Get-Min ($jvCovenantEBITDA*$Inputs.JVLeverageCovenant) ($jvCovenantEBITDA/($Inputs.JVInterestCovenant*$jvRate))
        $parentBorrow = Get-Min $parentBorrow ($parentDebtCeiling-$parentDebt)
        $jvBorrow = Get-Min $jvBorrow ($jvDebtCeiling-$jvDebt)
        $commonBorrow = $parentBorrow + (1-$Inputs.JointVentureFraction)*$jvBorrow
        $commonOCF = $niCommon - $commonInvestment + $commonBorrow
        $minorityOCF = $minorityNI - $Inputs.JointVentureFraction*($jvInvestment-$jvBorrow)
        $cashCheck = $niCommon + ($da-$Inputs.JointVentureFraction*$jvDA) -
            ($capex-$Inputs.JointVentureFraction*$jvCapex) - ($wcInvest-$Inputs.JointVentureFraction*$jvWCInvest) -
            $otherInvestment + $commonBorrow
        if ([math]::Abs([decimal]($cashCheck-$commonOCF)) -gt [decimal]0.000001) { throw 'Owner cash flow does not reconcile.' }

        $ppe = $ppe + $capex - $da + $land
        $wc = $wcEnd
        $jvWC = $jvWCEnd
        $aro += $aroChange
        $parentDebt += $parentBorrow
        $jvDebt += $jvBorrow
        $parentEquity += $niCommon - $commonOCF
        $minorityEquity += $minorityNI - $minorityOCF
        $assets = $ppe + $wc + $otherNet - $aro
        $claims = $parentDebt + $jvDebt + $parentEquity + $minorityEquity
        if ([math]::Abs([decimal]($assets-$claims)) -gt [decimal]0.000001) { throw "Unbalanced $($case.ID) period $year" }
        $pv = $commonOCF*(Get-DiscountFactor $discount $year)
        $pvFlows += $pv
        $rows.Add([pscustomobject]@{
            ID=$case.ID; P=$year; End=$YearEnd.AddYears($year).ToString('yyyy-MM-dd'); Sales=$sales; RealSales=$sales/$factor;
            Oil=$oil; Gas=$gas; OilWells=$oilWells; GasWells=$gasWells; BOE=$boe; WTI=$prices.WTI; OilPrice=$prices.Oil; GasPrice=$prices.Gas;
            ResidueGas=$residue; NGL=$ngl; ResiduePrice=$prices.Residue; NGLPrice=$prices.NGL;
            OilSales=$oilSales; ResidueSales=$residueSales; NGLSales=$nglSales;
            UpSales=$upSales; MidSales=$midSales; Elim=$internalFees; UpEBIT=$upEBIT; MidEBIT=$midEBIT; CorpEBIT=$corpEBIT; JVEBIT=$jvEBIT; EBIT=$ebit;
            Hedge=$hedge; Interest=$totalInterest; MinorityNI=$minorityNI; CashTax=$cashTax+$jvEntityTax;
            ParentCashTax=$cashTax; JVCashTax=$jvEntityTax; NI=$niCommon; SBC=$sbc;
            DA=$da-$Inputs.JointVentureFraction*$jvDA; Capex=$capex-$Inputs.JointVentureFraction*$jvCapex;
            WCInv=$wcInvest-$Inputs.JointVentureFraction*$jvWCInvest; Other=$otherInvestment; Borrow=$commonBorrow; Flow=$commonOCF; PV=$pv;
            PPE=$ppe; WC=$wc; OtherNet=$otherNet; ARO=$aro; Assets=$assets; ParentDebt=$parentDebt; JVDebt=$jvDebt;
            ParentEquity=$parentEquity; MinorityEquity=$minorityEquity; Claims=$claims; NOL=$nol; NOLUse=$usedNOL;
            CreditUse=$usedCredit; GasThrough=$midGas; ExternalFees=$externalFees; MarketingSales=$marketingSales;
            GrossDA=$da; GrossCapex=$capex; Land=$land; JVCashFlow=$minorityOCF/$Inputs.JointVentureFraction;
            OpeningParentDebt=$openingParentDebt; OpeningJVDebt=$openingJVDebt;
            ParentDebtCeiling=$parentDebtCeiling; JVDebtCeiling=$jvDebtCeiling;
            NormalizedNOPAT=($ebit-$Inputs.JointVentureFraction*$jvEBIT)*(1-$TaxRate)
        })
        $factor *= 1 + $Inputs.Inflation
    }

    $last = $rows[9]
    $g = $Inputs.Growth
    if ($g -ge $discount) { throw 'Terminal growth must be below discount rate.' }
    # The post-period-10 Pronto contract protects a limited set of midstream flows.
    # It is insufficient to support company-wide excess returns on new capital.
    $terminalReturn = $discount
    $terminalSales = $last.Sales*(1+$g)
    $terminalEbit = $last.EBIT*(1+$g)
    $terminalJVEbit = $last.JVEBIT*(1+$g)
    $terminalParentInterest = $parentDebt*$Inputs.ParentRefi
    $terminalJVInterest = $jvDebt*$Inputs.JVRefi
    $terminalJVTax = (Get-Max 0 ($terminalJVEbit-$terminalJVInterest))*$Inputs.FranchiseTax
    $terminalMinority = ($terminalJVEbit-$terminalJVInterest-$terminalJVTax)*$Inputs.JointVentureFraction
    $terminalNI = ($terminalEbit-$terminalParentInterest-$terminalJVInterest-$terminalJVTax-$terminalMinority)*(1-$TaxRate)
    $terminalNOPAT = $last.NormalizedNOPAT*(1+$g)
    $terminalInvestment = $g/$terminalReturn*$terminalNOPAT
    if ($freeze) {
        $terminalInvestment = ($last.Capex-$last.DA+$last.Land)*(1+$g) +
            ($last.WC-$Inputs.JointVentureFraction*$last.MidSales*$frozen.JVWC)*$g + ($last.Other-$last.Land)*(1+$g)
    }
    $terminalBorrow = if ($noBorrow) {[decimal]0} else {$Leverage*$terminalInvestment}
    $terminalOCF = $terminalNI-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalOCF/($discount-$g)
    $pvTerminal = $terminalValue*(Get-DiscountFactor $discount 10)
    $raw = ($pvFlows+$pvTerminal+$Inputs.ExcessAssets)/$Inputs.Shares
    return [pscustomobject]@{ID=$case.ID; Name=$case.Name; Prob=[decimal]$case.Prob; Value=(Get-Max 0 $raw); Raw=$raw;
        Rows=$rows.ToArray(); PVFlow=$pvFlows; PVTerminal=$pvTerminal; TV=$terminalValue; TSales=$terminalSales;
        TEBIT=$terminalEbit; TNI=$terminalNI; TNOPAT=$terminalNOPAT; TInvestment=$terminalInvestment;
        TBorrow=$terminalBorrow; TFlow=$terminalOCF; R=$terminalReturn; G=$g; TReinvestmentRate=$terminalInvestment/$terminalNOPAT }
}

function Get-Weighted($outcomes) {
    [decimal]$value = 0
    foreach ($outcome in $outcomes) { $value += $outcome.Prob*$outcome.Value }
    return $value
}

$base = @($Cases | ForEach-Object { Get-Outcome $_ $Rate $false $false })
[decimal]$probability = 0
foreach ($outcome in $base) { $probability += $outcome.Prob }
if ($probability -ne 1) { throw 'Probabilities must sum to one.' }

if ($Mode -eq 'Screen') {
    # Invoke the model independently at one endpoint at a time, restoring all inputs between runs.
    $screen = foreach ($key in $Ranges.Keys) {
        $prior = $Inputs[$key]
        $endpoints = foreach ($end in $Ranges[$key]) {
            $Inputs[$key] = [decimal]$end
            Get-Weighted @($Cases | ForEach-Object { Get-Outcome $_ $Rate $false $false })
        }
        $Inputs[$key] = $prior
        [pscustomobject]@{Input=$key; Base=$prior; Low=$Ranges[$key][0]; High=$Ranges[$key][1]; LowValue=$endpoints[0]; HighValue=$endpoints[1]; Swing=[math]::Abs([decimal]($endpoints[1]-$endpoints[0]))}
    }
    $screen | Sort-Object Swing -Descending
    return
}

$sensitivity = @($Cases | ForEach-Object {
    $case = $_
    [pscustomobject]@{ID=$case.ID; Minus100=(Get-Outcome $case ($Rate-.01) $false $false).Value;
        Plus100=(Get-Outcome $case ($Rate+.01) $false $false).Value;
        NoNewBorrowing=(Get-Outcome $case $Rate $true $false).Value;
        PreFadeRatios=(Get-Outcome $case $Rate $false $true).Value}
})
$result = [pscustomobject]@{Rate=$Rate; Treasury=$Inputs.Treasury; ERP=$Inputs.ERP; Growth=$Inputs.Growth;
    Shares=$Inputs.Shares; ExcessAssets=$Inputs.ExcessAssets; L=$Leverage; OpeningDebt=$OpeningDebt;
    BalanceDebt=$BalanceDebt; OpeningEquity=$OpeningEquity; OpeningOtherNet=$OpeningOtherNet;
    Weighted=(Get-Weighted $base); Outcomes=$base; Sensitivities=$sensitivity}

if ($Mode -eq 'Data') { return $result }
'r = {0:P2}, L = {1:P5}, g = {2:P2}, shares (m) = {3}, weighted value = ${4:N2}' -f $result.Rate,$result.L,$result.Growth,$result.Shares,$result.Weighted
$base | Select-Object ID,Name,Prob,Value,Raw,PVFlow,PVTerminal,TInvestment,TFlow | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
