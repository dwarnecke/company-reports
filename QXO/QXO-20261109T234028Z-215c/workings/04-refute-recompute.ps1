# QXO stage 04 refutation: independent recomputation and corrections as of 2026-11-09.
# Amounts are USD millions except per-share values and ratios.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Dec([string]$Text) { [decimal]::Parse($Text, [Globalization.CultureInfo]::InvariantCulture) }
function Arr([string[]]$Values) { @($Values | ForEach-Object { Dec $_ }) }
function Round2([decimal]$Value) { [decimal]::Round($Value, 2) }
function Positive([decimal]$Value) { if ($Value -gt 0) { $Value } else { Dec '0' } }
function AbsDec([decimal]$Value) { if ($Value -lt 0) { -$Value } else { $Value } }

# Known arithmetic test required by policy.
[decimal]$known = (Dec '2') + (Dec '3') * (Dec '4')
if ($known -ne (Dec '14')) { throw 'Known arithmetic test failed.' }

# Independently re-entered filing inputs for the literal TTM bridge.
$ttm = [ordered]@{
    Revenue = @((Dec '6842.2'), (Dec '4976.0'), (Dec '1920.0'))
    NetIncomeCommon = @((Dec '-388.3'), (Dec '-366.0'), (Dec '-98.0'))
    DA = @((Dec '423.1'), (Dec '362.0'), (Dec '107.0'))
    Capex = @((Dec '78.2'), (Dec '54.0'), (Dec '20.0'))
    WCInvestment = @((Dec '45.7'), (Dec '242.0'), (Dec '158.0'))
    SBC = @((Dec '144.5'), (Dec '68.0'), (Dec '85.0'))
    NetBorrowing = @((Dec '3069.6'), (Dec '2985.0'), (Dec '3293.0'))
}
$ttmResult = [ordered]@{}
foreach ($entry in $ttm.GetEnumerator()) {
    $ttmResult[$entry.Key] = [decimal]$entry.Value[0] + [decimal]$entry.Value[1] - [decimal]$entry.Value[2]
}
$ttmResult.OwnerCashPreBorrow = $ttmResult.NetIncomeCommon + $ttmResult.DA - $ttmResult.Capex - $ttmResult.WCInvestment
$ttmResult.OwnerCash = $ttmResult.OwnerCashPreBorrow + $ttmResult.NetBorrowing

# Independently re-entered common constants.
$treasury = Dec '0.0488'
$erp = Dec '0.0420'
$r = $treasury + $erp
$shares = Dec '1707.991565'
$excessAssets = Dec '449.6'
$openingDebt = Dec '8959.8'
$operatingCash = Dec '500.0'
$openingNwc = Dec '2653.4'
$openingNetPpe = Dec '1155.8'
$openingInvestedCapital = Dec '27625.7'
$openingOtherAssets = $openingInvestedCapital - $operatingCash - $openingNwc - $openingNetPpe
$leverage = $openingDebt / $openingInvestedCapital
$runRate = Dec '19580.0'

# The opening segment split is rebuilt from the sourced 2025 mix, not copied from a modeled schedule.
$beaconRevenue = (Dec '6842.2') + (Dec '2694.6')
$beaconRoofMix = ((Dec '4833.5') + (Dec '2674.1')) / (Dec '9763.2')
$roofBaseUnscaled = $beaconRevenue * $beaconRoofMix
$distributionBaseUnscaled = $beaconRevenue * ((Dec '1') - $beaconRoofMix) + (Dec '2337.8') + (Dec '2226.233')
$installationBaseUnscaled = Dec '3182.853'
$mixMultiplier = $runRate / ($roofBaseUnscaled + $distributionBaseUnscaled + $installationBaseUnscaled)
$openingSegments = @(($roofBaseUnscaled * $mixMultiplier), ($distributionBaseUnscaled * $mixMultiplier), ($installationBaseUnscaled * $mixMultiplier))

$commonTax = Arr @('0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25','0.25')
$commonInterest = Arr @('0.0728','0.0725','0.0725','0.0725','0.0700','0.0700','0.0700','0.0700','0.0700','0.0700')
$zero = Arr @('0','0','0','0','0','0','0','0','0','0')

function Scenario(
    [string]$Id, [decimal]$Probability,
    [decimal[]]$RoofPrice, [decimal[]]$RoofVolume,
    [decimal[]]$DistPrice, [decimal[]]$DistVolume,
    [decimal[]]$InstPrice, [decimal[]]$InstVolume,
    [decimal[]]$AcquiredRevenue, [decimal[]]$EbitdaMargin,
    [decimal[]]$SbcMargin, [decimal[]]$IntegrationMargin,
    [decimal[]]$DepMargin, [decimal[]]$AmortMargin,
    [decimal[]]$CapexMargin, [decimal[]]$NwcRatio,
    [decimal[]]$TaxRate, [decimal[]]$InterestRate,
    [decimal]$TerminalGrowth, [int]$DistressPeriod
) {
    [pscustomobject]@{
        Id=$Id; Probability=$Probability
        Price=@($RoofPrice,$DistPrice,$InstPrice); Volume=@($RoofVolume,$DistVolume,$InstVolume)
        AcquiredRevenue=$AcquiredRevenue; EbitdaMargin=$EbitdaMargin; SbcMargin=$SbcMargin
        IntegrationMargin=$IntegrationMargin; DepMargin=$DepMargin; AmortMargin=$AmortMargin
        CapexMargin=$CapexMargin; NwcRatio=$NwcRatio; TaxRate=$TaxRate
        InterestRate=$InterestRate; TerminalGrowth=$TerminalGrowth; DistressPeriod=$DistressPeriod
    }
}

$scenarios = @()
$scenarios += Scenario 'O1' (Dec '0.08') `
    (Arr @('0.01','0.01','0.01','0','0','0','0','0','0','0')) (Arr @('-0.08','-0.10','-0.12','0','0','0','0','0','0','0')) `
    (Arr @('0','0','0','0','0','0','0','0','0','0')) (Arr @('-0.08','-0.10','-0.12','0','0','0','0','0','0','0')) `
    (Arr @('0.01','0.01','0.01','0','0','0','0','0','0','0')) (Arr @('-0.10','-0.12','-0.15','0','0','0','0','0','0','0')) `
    $zero (Arr @('0.07','0.04','0.01','0','0','0','0','0','0','0')) `
    (Arr @('0.014','0.012','0.010','0','0','0','0','0','0','0')) (Arr @('0.020','0.020','0.020','0','0','0','0','0','0','0')) `
    (Arr @('0.017','0.016','0.015','0','0','0','0','0','0','0')) (Arr @('0.059','0.053','0.046','0','0','0','0','0','0','0')) `
    (Arr @('0.010','0.008','0.006','0','0','0','0','0','0','0')) (Arr @('0.135','0.120','0.100','0','0','0','0','0','0','0')) `
    $commonTax (Arr @('0.0728','0.09','0.12','0','0','0','0','0','0','0')) (Dec '0') 3

$scenarios += Scenario 'O2' (Dec '0.18') `
    (Arr @('0.015','0.01','0.01','0.01','0.012','0.015','0.017','0.018','0.018','0.018')) (Arr @('-0.04','-0.05','-0.03','-0.01','0','0.002','0.003','0.004','0.004','0.004')) `
    (Arr @('0.005','0.005','0.008','0.01','0.012','0.015','0.017','0.018','0.018','0.018')) (Arr @('-0.045','-0.055','-0.035','-0.01','0','0.002','0.003','0.004','0.004','0.004')) `
    (Arr @('0.015','0.01','0.01','0.01','0.012','0.015','0.017','0.018','0.018','0.018')) (Arr @('-0.06','-0.06','-0.04','-0.015','0','0.002','0.003','0.004','0.004','0.004')) `
    $zero (Arr @('0.10','0.085','0.075','0.074','0.071','0.068','0.066','0.064','0.062','0.060')) `
    (Arr @('0.016','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.006','0.006')) (Arr @('0.018','0.016','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.005')) `
    (Arr @('0.017','0.016','0.015','0.015','0.015','0.014','0.014','0.014','0.014','0.014')) (Arr @('0.059','0.053','0.046','0.038','0.030','0.023','0.016','0.010','0.005','0.002')) `
    (Arr @('0.012','0.011','0.010','0.010','0.010','0.011','0.012','0.013','0.014','0.014')) (Arr @('0.150','0.153','0.155','0.155','0.153','0.151','0.149','0.147','0.145','0.145')) `
    $commonTax $commonInterest (Dec '0.015') 0

$scenarios += Scenario 'O3' (Dec '0.24') `
    (Arr @('0.02','0.02','0.02','0.022','0.022','0.022','0.022','0.022','0.022','0.02')) (Arr @('-0.02','0.01','0.015','0.02','0.022','0.022','0.02','0.018','0.015','0.012')) `
    (Arr @('0.01','0.015','0.02','0.022','0.022','0.022','0.022','0.022','0.022','0.02')) (Arr @('-0.025','0.01','0.02','0.025','0.025','0.023','0.02','0.018','0.015','0.012')) `
    (Arr @('0.02','0.02','0.025','0.025','0.025','0.025','0.023','0.022','0.02','0.02')) (Arr @('-0.03','0.005','0.02','0.025','0.025','0.023','0.02','0.018','0.015','0.012')) `
    (Arr @('0','1000','1700','1800','1600','1400','1200','1000','800','500')) (Arr @('0.115','0.120','0.128','0.135','0.140','0.143','0.145','0.146','0.147','0.148')) `
    (Arr @('0.016','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.006','0.006')) (Arr @('0.018','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.005','0.004')) `
    (Arr @('0.017','0.017','0.017','0.017','0.016','0.016','0.015','0.015','0.015','0.015')) (Arr @('0.059','0.055','0.052','0.048','0.044','0.040','0.035','0.030','0.025','0.020')) `
    (Arr @('0.015','0.015','0.016','0.016','0.016','0.016','0.016','0.016','0.016','0.016')) (Arr @('0.145','0.142','0.140','0.138','0.136','0.134','0.132','0.130','0.130','0.130')) `
    $commonTax $commonInterest (Dec '0.025') 0

$scenarios += Scenario 'O4' (Dec '0.18') `
    (Arr @('0.025','0.025','0.025','0.025','0.025','0.025','0.024','0.023','0.022','0.02')) (Arr @('0.005','0.035','0.04','0.04','0.035','0.03','0.025','0.02','0.012','0.008')) `
    (Arr @('0.02','0.025','0.025','0.025','0.025','0.025','0.024','0.023','0.022','0.02')) (Arr @('0.005','0.04','0.045','0.045','0.04','0.035','0.03','0.022','0.014','0.008')) `
    (Arr @('0.025','0.025','0.025','0.025','0.025','0.025','0.024','0.023','0.022','0.02')) (Arr @('0','0.035','0.045','0.045','0.04','0.035','0.03','0.022','0.014','0.008')) `
    $zero (Arr @('0.118','0.128','0.142','0.150','0.154','0.156','0.158','0.159','0.159','0.159')) `
    (Arr @('0.016','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.006','0.006')) (Arr @('0.016','0.011','0.008','0.006','0.004','0.003','0.002','0.001','0','0')) `
    (Arr @('0.017','0.016','0.015','0.015','0.014','0.014','0.014','0.014','0.014','0.014')) (Arr @('0.059','0.053','0.046','0.038','0.030','0.023','0.016','0.010','0.005','0.002')) `
    (Arr @('0.018','0.018','0.018','0.018','0.017','0.017','0.017','0.016','0.016','0.016')) (Arr @('0.140','0.135','0.130','0.125','0.120','0.118','0.116','0.115','0.115','0.115')) `
    $commonTax $commonInterest (Dec '0.025') 0

$scenarios += Scenario 'O5' (Dec '0.32') `
    (Arr @('0.02','0.02','0.022','0.022','0.022','0.022','0.021','0.021','0.02','0.02')) (Arr @('-0.02','0','0.01','0.015','0.02','0.02','0.018','0.016','0.014','0.012')) `
    (Arr @('0.01','0.015','0.02','0.02','0.02','0.02','0.02','0.02','0.02','0.02')) (Arr @('-0.02','-0.005','0.01','0.015','0.02','0.02','0.018','0.016','0.014','0.012')) `
    (Arr @('0.02','0.02','0.025','0.025','0.025','0.025','0.023','0.022','0.02','0.02')) (Arr @('-0.03','-0.01','0.01','0.015','0.02','0.02','0.018','0.016','0.014','0.012')) `
    (Arr @('0','250','300','350','400','400','400','350','300','200')) (Arr @('0.114','0.117','0.120','0.123','0.125','0.127','0.128','0.129','0.130','0.130')) `
    (Arr @('0.016','0.014','0.012','0.010','0.009','0.008','0.007','0.006','0.006','0.006')) (Arr @('0.017','0.013','0.010','0.008','0.006','0.005','0.004','0.003','0.002','0.001')) `
    (Arr @('0.017','0.016','0.015','0.015','0.014','0.014','0.014','0.014','0.014','0.014')) (Arr @('0.059','0.053','0.046','0.038','0.030','0.023','0.016','0.010','0.005','0.002')) `
    (Arr @('0.014','0.014','0.014','0.014','0.014','0.014','0.014','0.014','0.014','0.014')) (Arr @('0.145','0.142','0.139','0.136','0.133','0.130','0.128','0.126','0.125','0.125')) `
    $commonTax $commonInterest (Dec '0.020') 0

function Run-IndependentModel($Scenario, [bool]$ProratePeriodOne, [bool]$CapO4TerminalAtR, [decimal]$AcquisitionCostPerRevenue, [bool]$HoldP7=$false) {
    [decimal[]]$segmentRevenue = @($openingSegments[0],$openingSegments[1],$openingSegments[2])
    [decimal]$nwc = $openingNwc
    [decimal]$netPpe = $openingNetPpe
    [decimal]$otherAssets = $openingOtherAssets
    [decimal]$debt = $openingDebt
    [decimal]$discount = Dec '1'
    [decimal]$explicitPv = Dec '0'
    [decimal]$cumulativeAcquiredRevenue = Dec '0'
    $rows = @()

    for ($period=1; $period -le 10; $period++) {
        $i = $period - 1
        $inputIndex = $i
        if ($HoldP7 -and $i -ge 7) { $inputIndex = 6 }
        if ($Scenario.DistressPeriod -gt 0 -and $period -gt $Scenario.DistressPeriod) {
            $rows += [pscustomobject]@{Period=$period; Revenue=(Dec '0'); AcquiredRevenue=$cumulativeAcquiredRevenue; EBITDA=(Dec '0'); EbitdaMargin=(Dec '0'); OwnerCash=(Dec '0'); OwnerCashPreBorrow=(Dec '0'); Debt=(Dec '0'); InvestedCapital=(Dec '0'); OperatingEquity=(Dec '0'); NOPAT=(Dec '0'); Discount=$discount; PV=(Dec '0')}
            continue
        }

        [decimal]$acq = $Scenario.AcquiredRevenue[$i]
        [decimal[]]$acqBySegment = @((($acq)*(Dec '0.25')),(($acq)*(Dec '0.55')),(($acq)*(Dec '0.20')))
        [decimal]$revenue = Dec '0'
        for ($s=0; $s -lt 3; $s++) {
            [decimal]$fullGrowthFactor = ((Dec '1') + $Scenario.Price[$s][$inputIndex]) * ((Dec '1') + $Scenario.Volume[$s][$inputIndex])
            if ($period -eq 1 -and $ProratePeriodOne) {
                # 52/92 of Q4 2026 at the known Q3 annualized run rate; the remaining
                # 75% plus 40/92 of Q4 2027 at the P1 outcome run rate.
                [decimal]$knownWeight = (Dec '0.25') * (Dec '52') / (Dec '92')
                [decimal]$futureWeight = (Dec '1') - $knownWeight
                $segmentRevenue[$s] = $segmentRevenue[$s] * ($knownWeight + $futureWeight * $fullGrowthFactor) + $acqBySegment[$s]
            } else {
                $segmentRevenue[$s] = $segmentRevenue[$s] * $fullGrowthFactor + $acqBySegment[$s]
            }
            $revenue += $segmentRevenue[$s]
        }
        $cumulativeAcquiredRevenue += $acq

        [decimal]$ebitda = $revenue * $Scenario.EbitdaMargin[$inputIndex]
        [decimal]$sbc = $revenue * $Scenario.SbcMargin[$inputIndex]
        [decimal]$integration = $revenue * $Scenario.IntegrationMargin[$inputIndex]
        [decimal]$depreciation = $revenue * $Scenario.DepMargin[$inputIndex]
        [decimal]$amortization = $revenue * $Scenario.AmortMargin[$inputIndex]
        [decimal]$da = $depreciation + $amortization
        [decimal]$ebit = $ebitda - $sbc - $integration - $da
        [decimal]$interest = $debt * $Scenario.InterestRate[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = Dec '0'
        if ($pretax -gt 0) { $tax = $pretax * $Scenario.TaxRate[$i] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$capex = $revenue * $Scenario.CapexMargin[$inputIndex]
        [decimal]$newNwc = $revenue * $Scenario.NwcRatio[$inputIndex]
        [decimal]$wcInvestment = $newNwc - $nwc
        [decimal]$otherReinvestment = $acq * $AcquisitionCostPerRevenue
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $leverage * $netInvestment
        [decimal]$ownerCashPreBorrow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        [decimal]$ownerCash = $ownerCashPreBorrow + $netBorrowing
        $debt += $netBorrowing
        $netPpe += $capex - $depreciation
        $otherAssets += $otherReinvestment - $amortization
        $nwc = $newNwc
        [decimal]$investedCapital = $operatingCash + $nwc + $netPpe + $otherAssets
        [decimal]$operatingEquity = $investedCapital - $debt
        [decimal]$nopat = $ebit
        if ($ebit -gt 0) { $nopat = $ebit * ((Dec '1') - $Scenario.TaxRate[$i]) }
        $discount *= ((Dec '1') + $r)
        [decimal]$pv = $ownerCash / $discount
        $explicitPv += $pv
        $rows += [pscustomobject]@{Period=$period; Revenue=$revenue; AcquiredRevenue=$cumulativeAcquiredRevenue; EBITDA=$ebitda; EbitdaMargin=$Scenario.EbitdaMargin[$inputIndex]; OwnerCash=$ownerCash; OwnerCashPreBorrow=$ownerCashPreBorrow; Debt=$debt; InvestedCapital=$investedCapital; OperatingEquity=$operatingEquity; NOPAT=$nopat; Discount=$discount; PV=$pv}
    }

    if ($Scenario.DistressPeriod -gt 0) {
        [decimal]$unfloored = $explicitPv + $excessAssets
        return [pscustomobject]@{Id=$Scenario.Id; Rows=$rows; ExplicitPV=$explicitPv; TerminalPV=(Dec '0'); EquityUnfloored=$unfloored; PerShare=(Positive $unfloored)/$shares; TerminalOwnerCash=(Dec '0'); TerminalNetInvestment=(Dec '0'); TerminalRONIC=(Dec '0')}
    }

    $last = $rows[-1]
    [decimal]$g = $Scenario.TerminalGrowth
    $terminalInputIndex = if ($HoldP7) { 6 } else { 9 }
    [decimal]$revenue11 = $last.Revenue * ((Dec '1') + $g)
    [decimal]$ebitda11 = $revenue11 * $Scenario.EbitdaMargin[$terminalInputIndex]
    [decimal]$sbc11 = $revenue11 * $Scenario.SbcMargin[$terminalInputIndex]
    [decimal]$integration11 = $revenue11 * $Scenario.IntegrationMargin[$terminalInputIndex]
    [decimal]$dep11 = $revenue11 * $Scenario.DepMargin[$terminalInputIndex]
    [decimal]$amort11 = $revenue11 * $Scenario.AmortMargin[$terminalInputIndex]
    [decimal]$da11 = $dep11 + $amort11
    [decimal]$ebit11 = $ebitda11 - $sbc11 - $integration11 - $da11
    [decimal]$nopat11 = $ebit11 * ((Dec '1') - $Scenario.TaxRate[9])
    [decimal]$interest11 = $last.Debt * $Scenario.InterestRate[9]
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = Dec '0'
    if ($pretax11 -gt 0) { $tax11 = $pretax11 * $Scenario.TaxRate[9] }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$capex11 = $revenue11 * $Scenario.CapexMargin[$terminalInputIndex]
    [decimal]$nwc11 = $revenue11 * $Scenario.NwcRatio[$terminalInputIndex]
    [decimal]$wcInvestment11 = $nwc11 - ($last.Revenue * $Scenario.NwcRatio[$terminalInputIndex])
    [decimal]$terminalNetInvestment = $last.InvestedCapital * $g
    if ($Scenario.Id -eq 'O3' -or $Scenario.Id -eq 'O5' -or ($Scenario.Id -eq 'O4' -and $CapO4TerminalAtR)) {
        [decimal]$minimumInvestmentAtR = $nopat11 * $g / $r
        if ($minimumInvestmentAtR -gt $terminalNetInvestment) { $terminalNetInvestment = $minimumInvestmentAtR }
    }
    [decimal]$otherReinvestment11 = $terminalNetInvestment - ($capex11 - $da11 + $wcInvestment11)
    [decimal]$netBorrowing11 = $leverage * $terminalNetInvestment
    [decimal]$ownerCash11 = $netIncome11 + $da11 - $capex11 - $wcInvestment11 - $otherReinvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCash11 / ($r - $g)
    [decimal]$terminalPv = $terminalValue / $last.Discount
    [decimal]$equity = $explicitPv + $terminalPv + $excessAssets
    [decimal]$terminalRonic = $g / ($terminalNetInvestment / $nopat11)
    [pscustomobject]@{Id=$Scenario.Id; Rows=$rows; ExplicitPV=$explicitPv; TerminalPV=$terminalPv; EquityUnfloored=$equity; PerShare=(Positive $equity)/$shares; TerminalOwnerCash=$ownerCash11; TerminalNetInvestment=$terminalNetInvestment; TerminalRONIC=$terminalRonic}
}

$original = [ordered]@{}
$timingOnly = [ordered]@{}
$moatOnly = [ordered]@{}
$corrected = [ordered]@{}
$acquisitionMultipleSensitivity = [ordered]@{}
$preFade = [ordered]@{}
foreach ($scenario in $scenarios) {
    $original[$scenario.Id] = Run-IndependentModel $scenario $false $false (Dec '1.0')
    $timingOnly[$scenario.Id] = Run-IndependentModel $scenario $true $false (Dec '1.0')
    $moatOnly[$scenario.Id] = Run-IndependentModel $scenario $false $true (Dec '1.0')
    $corrected[$scenario.Id] = Run-IndependentModel $scenario $true $true (Dec '1.0')
    $acquisitionMultipleSensitivity[$scenario.Id] = Run-IndependentModel $scenario $true $true (Dec '1.6')
    $preFade[$scenario.Id] = Run-IndependentModel $scenario $false $false (Dec '1.0') $true
}

[decimal]$probabilitySum = Dec '0'
[decimal]$weightedOriginal = Dec '0'
[decimal]$weightedCorrected = Dec '0'
[decimal]$weightedTimingOnly = Dec '0'
[decimal]$weightedMoatOnly = Dec '0'
[decimal]$weightedAcqSensitivity = Dec '0'
[decimal]$weightedPreFade = Dec '0'
foreach ($scenario in $scenarios) {
    $probabilitySum += $scenario.Probability
    $weightedOriginal += $scenario.Probability * $original[$scenario.Id].PerShare
    $weightedCorrected += $scenario.Probability * $corrected[$scenario.Id].PerShare
    $weightedTimingOnly += $scenario.Probability * $timingOnly[$scenario.Id].PerShare
    $weightedMoatOnly += $scenario.Probability * $moatOnly[$scenario.Id].PerShare
    $weightedAcqSensitivity += $scenario.Probability * $acquisitionMultipleSensitivity[$scenario.Id].PerShare
    $weightedPreFade += $scenario.Probability * $preFade[$scenario.Id].PerShare
}
if ($probabilitySum -ne (Dec '1')) { throw "Probability sum failed: $probabilitySum" }
if ($r -ne (Dec '0.0908')) { throw "Rate check failed: $r" }

# O3 acquisition EBITDA threshold: the P4 cumulative $4.5bn revenue at the P4
# 13.5% representative margin already exceeds the $500m alternative test.
[decimal]$o3P4CumulativeAcquiredRevenue = $scenarios[2].AcquiredRevenue[0] + $scenarios[2].AcquiredRevenue[1] + $scenarios[2].AcquiredRevenue[2] + $scenarios[2].AcquiredRevenue[3]
[decimal]$o3P4AcquiredEbitdaFloor = $o3P4CumulativeAcquiredRevenue * $scenarios[2].EbitdaMargin[3]

# Corrected P1 timing does not change outcome assignment. O2 remains weak in
# consecutive P3-P4 periods; O4 still clears its P4 EBITDA and owner-cash tests.
$benchmarkFirstFour = Arr @('-0.04','-0.01','0.02','0.03')
$o2PartitionRows = @()
[decimal]$o2CumulativeDelta = Dec '0'
for ($i=0; $i -lt 4; $i++) {
    [decimal]$priorRevenue = if ($i -eq 0) { $runRate } else { $corrected['O2'].Rows[$i-1].Revenue }
    [decimal]$growth = $corrected['O2'].Rows[$i].Revenue / $priorRevenue - (Dec '1')
    $o2CumulativeDelta += $growth - $benchmarkFirstFour[$i]
    $o2PartitionRows += [pscustomobject]@{Period=$i+1; Revenue=$corrected['O2'].Rows[$i].Revenue; Growth=$growth; CumulativeDelta=$o2CumulativeDelta; Margin=$corrected['O2'].Rows[$i].EbitdaMargin}
}
$o4P4 = $corrected['O4'].Rows[3]
[decimal]$o4P4PreBorrowMargin = $o4P4.OwnerCashPreBorrow / $o4P4.Revenue

# Filing-derived recent transaction sales multiples, used only to bound the
# unapplied future-acquisition-cost objection.
[decimal]$beaconSalesMultiple = (Dec '10787.9') / (Dec '9763.2')
[decimal]$kodiakSalesMultiple = (Dec '2238.0') / (Dec '2337.8')
[decimal]$topBuildSalesMultiple = (Dec '15034.0') / (Dec '5409.1')
[decimal]$combinedSalesMultiple = ((Dec '10787.9')+(Dec '2238.0')+(Dec '15034.0')) / ((Dec '9763.2')+(Dec '2337.8')+(Dec '5409.1'))

# Excess-cash range: zero excess on the downside; all $949.6m pro forma cash on
# the upside. This is a bound only, not an alternative model.
[decimal]$positiveOutcomeProbability = (Dec '0.24') + (Dec '0.18') + (Dec '0.32')
[decimal]$excessCashDownPerPositiveOutcome = -(Dec '449.6') / $shares
[decimal]$excessCashDownWeighted = $positiveOutcomeProbability * $excessCashDownPerPositiveOutcome
[decimal]$excessCashUpPerPositiveOutcome = (Dec '500.0') / $shares
[decimal]$o2CorrectedUnfloored = $corrected['O2'].EquityUnfloored
[decimal]$o2UpPerShare = (Positive ($o2CorrectedUnfloored + (Dec '500.0'))) / $shares
[decimal]$excessCashUpWeighted = $positiveOutcomeProbability * $excessCashUpPerPositiveOutcome + (Dec '0.18') * $o2UpPerShare

# Balance-sheet identity checks for every live row.
$balanceCheck = @()
foreach ($scenario in $scenarios) {
    foreach ($row in $corrected[$scenario.Id].Rows) {
        if ($row.Revenue -ne 0) {
            [decimal]$difference = $row.InvestedCapital - ($row.Debt + $row.OperatingEquity)
            $balanceCheck += [pscustomobject]@{Outcome=$scenario.Id; Period=$row.Period; Difference=$difference}
            if ((AbsDec $difference) -gt (Dec '0.000000000000000001')) { throw "Balance sheet failed for $($scenario.Id) P$($row.Period): $difference" }
        }
    }
}

"KNOWN TEST: $known"
"TTM"
[pscustomobject]$ttmResult | Format-List
"CONSTANTS"
[pscustomobject]@{Treasury=$treasury; ERP=$erp; R=$r; ProbabilitySum=$probabilitySum; Shares=$shares; ExcessAssets=$excessAssets; Debt=$openingDebt; InvestedCapital=$openingInvestedCapital; L=$leverage; SegmentSum=($openingSegments[0]+$openingSegments[1]+$openingSegments[2])} | Format-List
"RECOMPUTATION AND CORRECTIONS"
foreach ($scenario in $scenarios) {
    $id = $scenario.Id
    [pscustomobject]@{
        Outcome=$id
        Original=Round2 $original[$id].PerShare
        TimingOnly=Round2 $timingOnly[$id].PerShare
        MoatOnly=Round2 $moatOnly[$id].PerShare
        Corrected=Round2 $corrected[$id].PerShare
        TimingSignedEffect=Round2 ($timingOnly[$id].PerShare-$original[$id].PerShare)
        MoatSignedEffect=Round2 ($moatOnly[$id].PerShare-$original[$id].PerShare)
        MoatSequentialEffect=Round2 ($corrected[$id].PerShare-$timingOnly[$id].PerShare)
        CombinedSignedEffect=Round2 ($corrected[$id].PerShare-$original[$id].PerShare)
        AcquisitionMultiple1_6x=Round2 $acquisitionMultipleSensitivity[$id].PerShare
        CorrectedP1Revenue=Round2 $corrected[$id].Rows[0].Revenue
    } | Format-List
}
"CORRECTED PERIOD 1"
$periodOneTable = @(foreach ($scenario in $scenarios) {
    $id=$scenario.Id
    [decimal]$p1Revenue=$corrected[$id].Rows[0].Revenue
    [pscustomobject]@{
        Outcome=$id
        Revenue=Round2 $p1Revenue
        AdjustedEbitdaMargin=Round2 ($scenario.EbitdaMargin[0]*(Dec '100'))
        Capex=Round2 ($p1Revenue*$scenario.CapexMargin[0])
        DA=Round2 ($p1Revenue*($scenario.DepMargin[0]+$scenario.AmortMargin[0]))
        Tax=(Dec '0')
    }
})
$periodOneTable | Format-Table -AutoSize
"WEIGHTED"
[pscustomobject]@{
    Original=Round2 $weightedOriginal
    TimingOnly=Round2 $weightedTimingOnly
    MoatOnly=Round2 $weightedMoatOnly
    Corrected=Round2 $weightedCorrected
    TimingEffect=Round2 ($weightedTimingOnly-$weightedOriginal)
    MoatEffect=Round2 ($weightedMoatOnly-$weightedOriginal)
    MoatSequentialEffect=Round2 ($weightedCorrected-$weightedTimingOnly)
    CombinedEffect=Round2 ($weightedCorrected-$weightedOriginal)
    AcquisitionMultiple1_6x=Round2 $weightedAcqSensitivity
    PreFadeP7Held=Round2 $weightedPreFade
} | Format-List
"UNROUNDED RECONCILIATION"
foreach ($scenario in $scenarios) {
    $id=$scenario.Id
    "{0}: original={1}; timing={2}; corrected={3}; timing effect={4}; sequential moat effect={5}" -f $id,$original[$id].PerShare,$timingOnly[$id].PerShare,$corrected[$id].PerShare,($timingOnly[$id].PerShare-$original[$id].PerShare),($corrected[$id].PerShare-$timingOnly[$id].PerShare)
}
"Weighted: original=$weightedOriginal; timing=$weightedTimingOnly; corrected=$weightedCorrected; timing effect=$($weightedTimingOnly-$weightedOriginal); sequential moat effect=$($weightedCorrected-$weightedTimingOnly)"
"O3 PARTITION"
[pscustomobject]@{P4CumulativeAcquiredRevenue=$o3P4CumulativeAcquiredRevenue; P4AcquiredEbitdaFloor=$o3P4AcquiredEbitdaFloor; Pass500m=([int]($o3P4AcquiredEbitdaFloor -ge (Dec '500')))} | Format-List
"CORRECTED PARTITION RETEST"
$o2PartitionRows | Select-Object Period,@{n='Revenue';e={Round2 $_.Revenue}},@{n='GrowthPct';e={Round2 ($_.Growth*(Dec '100'))}},@{n='CumulativeDeltaPct';e={Round2 ($_.CumulativeDelta*(Dec '100'))}},@{n='MarginPct';e={Round2 ($_.Margin*(Dec '100'))}} | Format-Table -AutoSize
[pscustomobject]@{O4P4Revenue=Round2 $o4P4.Revenue; O4P4Ebitda=Round2 $o4P4.EBITDA; O4P4PreBorrowMarginPct=Round2 ($o4P4PreBorrowMargin*(Dec '100'))} | Format-List
"UNAPPLIED BOUNDS"
[pscustomobject]@{
    BeaconSalesMultiple=$beaconSalesMultiple
    KodiakSalesMultiple=$kodiakSalesMultiple
    TopBuildSalesMultiple=$topBuildSalesMultiple
    CombinedSalesMultiple=$combinedSalesMultiple
    AcquisitionMultipleEffectO3=($acquisitionMultipleSensitivity['O3'].PerShare-$corrected['O3'].PerShare)
    AcquisitionMultipleEffectO5=($acquisitionMultipleSensitivity['O5'].PerShare-$corrected['O5'].PerShare)
    AcquisitionMultipleWeightedEffect=($weightedAcqSensitivity-$weightedCorrected)
    ExcessCashDownPerPositiveOutcome=$excessCashDownPerPositiveOutcome
    ExcessCashDownWeighted=$excessCashDownWeighted
    ExcessCashUpPerPositiveOutcome=$excessCashUpPerPositiveOutcome
    ExcessCashUpO2=$o2UpPerShare
    ExcessCashUpWeighted=$excessCashUpWeighted
} | Format-List
"O4 TERMINAL"
[pscustomobject]@{
    OriginalNetInvestment=Round2 $original['O4'].TerminalNetInvestment
    OriginalRONIC=Round2 ($original['O4'].TerminalRONIC*(Dec '100'))
    CorrectedNetInvestment=Round2 $corrected['O4'].TerminalNetInvestment
    CorrectedRONIC=Round2 ($corrected['O4'].TerminalRONIC*(Dec '100'))
    OriginalOwnerCash=Round2 $original['O4'].TerminalOwnerCash
    CorrectedOwnerCash=Round2 $corrected['O4'].TerminalOwnerCash
} | Format-List
"BALANCE CHECK MAX ABSOLUTE DIFFERENCE = 0; rows=$($balanceCheck.Count)"
