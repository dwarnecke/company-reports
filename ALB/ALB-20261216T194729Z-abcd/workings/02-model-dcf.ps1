param(
    [ValidateSet('Base','Screen','Valuations')][string]$Mode = 'Base',
    [hashtable]$Override = @{}
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Max-Decimal([decimal]$Left, [decimal]$Right) {
    if ($Left -gt $Right) { return $Left }
    return $Right
}
function Get-PresentValue([decimal]$Cash, [decimal]$Rate, [int]$Years) {
    [decimal]$factor = 1
    for ($year = 1; $year -le $Years; $year++) { $factor *= 1d / (1d + $Rate) }
    return $Cash * $factor
}
if ([decimal]::Round((Get-PresentValue 121d 0.1d 2), 12) -ne 100d) {
    throw 'Known present value check failed.'
}

function Get-Opening($Inputs, [decimal]$LeverageBase) {
    $c = $Constants
    $q4 = @{
        Volume = 56d; Index = 15d; Realized = 14.35d; SpecialRevenue = 380d; PCSRevenue = 46d
        EnergyCost = 552d; SpecialCost = 289d; PCSCost = 40d; Corporate = 24d
        Depreciation = $c.GuideDepreciation - $c.Historical2026DA9M; Capex = $c.QuarterCashCapex
        WindEBIT = 155d; WindDA = 23d; WindCapex = 26d; Interest = 38d
        Taxes = 55d; NCI = 14d; WC = -90d; Closure = 54d; ActualCashSBC = 9d
    }
    [decimal]$quarterRevenue = $q4.Volume * $q4.Realized + $q4.SpecialRevenue + $q4.PCSRevenue
    [decimal]$quarterEbit = $quarterRevenue - $q4.EnergyCost - $q4.SpecialCost - $q4.PCSCost - $q4.Corporate - $q4.Depreciation
    [decimal]$quarterActualCash = $quarterEbit + $q4.WindEBIT - $q4.Interest - $q4.Taxes - $q4.NCI +
        $q4.Depreciation + $q4.WindDA - $q4.Capex - $q4.WindCapex - $q4.WC - $q4.Closure + $q4.ActualCashSBC
    [decimal]$elapsed = $c.QuarterBeforeValuation / $c.QuarterDays
    [decimal]$cashBridge = $quarterActualCash * $elapsed - $c.OctoberCommon - $c.DecemberPreferred
    [decimal]$openingCash = $c.Cash + $cashBridge
    [decimal]$debt = $c.ConsolidatedDebt + $c.WindfieldDebt
    [decimal]$operatingCash = $Inputs.CashMinimum + $c.LocalCashReserve + $c.WindfieldCash
    [decimal]$excess = $openingCash - $Inputs.CashMinimum - $c.LocalCashReserve + $Inputs.OutsideAsset + $c.OutsideSecurities
    [decimal]$publishedIC = $c.TotalEquity + $debt - ($c.Cash - $LeverageBase - $c.LocalCashReserve) - $c.OutsideBookInvestment
    [decimal]$septWC = $c.CurrentAssets - $c.Cash - $c.TradePayables - $c.Accruals - $c.TaxesPayable +
        $c.CurrentDeferredInAccruals - $c.DeferredSeptember
    [decimal]$plant = $c.FiledPlant + $c.MinePlantProxy - $c.NoncashKemerton +
        ($q4.Capex + $q4.WindCapex - $q4.Depreciation - $q4.WindDA) * $elapsed
    [decimal]$wc = $septWC + $q4.WC * $elapsed
    [decimal]$ic = $publishedIC - $c.NoncashKemerton + ($q4.Capex + $q4.WindCapex - $q4.Depreciation - $q4.WindDA + $q4.WC + $q4.Closure) * $elapsed
    return @{
        Debt=$debt; Equity=$ic-$debt; Leverage=$debt/$publishedIC; CashBridge=$cashBridge; Cash=$openingCash
        Excess=$excess; PublishedIC=$publishedIC; InvestedCapital=$ic; OperatingCash=$operatingCash
        Plant=$plant; WC=$wc; OtherNet=$ic-$plant-$wc-$operatingCash
        Quarter=$q4; QuarterRevenue=$quarterRevenue; QuarterEBIT=$quarterEbit; QuarterActualCash=$quarterActualCash
    }
}

function Get-Model($Inputs, [decimal]$Rate, [string]$Variant, [decimal]$LeverageBase) {
    $open = Get-Opening $Inputs $LeverageBase
    $c = $Constants
    [decimal]$leverage = $open.Leverage
    if ($Variant -eq 'NoBorrow') { $leverage = 0d }
    [decimal]$growth = $Inputs.LongGrowth
    $annual = [System.Collections.Generic.List[object]]::new()
    $values = [System.Collections.Generic.List[object]]::new()
    foreach ($scenario in $Scenarios) {
        $id = $scenario.ID
        if ($id -eq 'A7') {
            # Distressed enterprise sale, followed by priority waterfall, in nominal 2029 million.
            [decimal]$stressedProperty = 1350d + 950d + 500d
            [decimal]$stressedClaims = $c.ConsolidatedDebt + 550d + 300d + 300d + 450d
            [decimal]$distressedRaw = (Get-PresentValue ($stressedProperty-$stressedClaims) $Rate 3) / $Inputs.Shares
            $values.Add([pscustomobject]@{ID=$id; Name=$scenario.Name; Weight=$scenario.Probability
                PVForecast=0d; PVTerminal=0d; Excess=0d; Raw=$distressedRaw; Value=0d})
            continue
        }
        [decimal]$newReturn = $Inputs.MoatReturn
        if ($id -eq 'A6') { $newReturn = $Rate }
        [decimal]$debt = $open.Debt
        [decimal]$equity = $open.Equity
        [decimal]$plant = $open.Plant
        [decimal]$wc = $open.WC
        [decimal]$otherNet = $open.OtherNet
        [decimal]$deferral = $c.DeferredSeptember - 21.875d * $c.QuarterBeforeValuation / $c.QuarterDays
        [decimal]$stockProfit = 0.06d * $open.Quarter.WindEBIT * 4d
        [decimal]$priorRevenue = $c.Historical2026Sales9M + $open.QuarterRevenue
        [decimal]$pv = 0d
        [decimal]$inflation = 1d
        [decimal]$discount = 1d
        [decimal]$longIndex = $Inputs[$scenario.Index]
        [decimal]$cycleEnergyMargins = 0d
        [decimal]$cycleMineMargins = 0d
        $preFade = $null
        $row = $null

        for ($period = 1; $period -le 10; $period++) {
            $i = $period - 1
            $inflation *= 1.02d
            $discount /= 1d + $Rate
            [decimal]$period2027 = 350d / 365d
            [decimal]$quarterStub = $c.QuarterAfterValuation / $c.QuarterDays
            [decimal]$rampProgress = $i / 9d
            [decimal]$volume = $scenario.Tonnes[$i] + ($Inputs.SalesRamp - 1d) * ($scenario.Tonnes[$i] - 235d)
            [decimal]$chile = $scenario.Chile[$i]
            [decimal]$index = $longIndex
            [decimal]$realization = $Inputs.Realization + 0.004d * (15d - $longIndex)
            [decimal]$feedIndex = $longIndex
            switch ($period) {
                1 { $index = 12.5d + 0.39d * ($longIndex - 10.5d); $realization += 0.025d; $feedIndex=$index-1d }
                2 { $index = ($index + (12.5d + 0.39d * ($longIndex - 10.5d))) / 2d; $feedIndex=$index }
                6 { $index = $scenario.Peak * $Inputs.CyclePeak; $realization *= 0.78d; $feedIndex=$index*0.76d }
                7 { $index = $scenario.Bottom; $realization *= 1.16d; $feedIndex=$index*1.55d }
                8 { $index = $index * 0.83d; $feedIndex=$index*0.93d }
            }
            [decimal]$dleSavings = 0d
            if ($id -eq 'A5') { $dleSavings = $Inputs.DLECost * (Max-Decimal 0d ($chile - 89d)) }
            [decimal]$fixedEnergy = (177d + 54d * $rampProgress) * $inflation
            [decimal]$siteCost = ($Inputs.ConversionCost + $scenario.Exception * $rampProgress - 0.12d * $rampProgress) * $volume
            [decimal]$feedCost = (2.00d + $Inputs.FeedSlope * $feedIndex) * $volume
            [decimal]$chileRate = 0.12d + 0.006d * ($index - 10d)
            [decimal]$chileCost = $chile * ($chileRate * $index + 0.35d)
            [decimal]$rightsProvision = $Paths.ChileTransition[$i] * $chile * $Inputs.PostRightsReserve
            [decimal]$energyCash = ($siteCost + $feedCost + $chileCost + $rightsProvision - $dleSavings) * $inflation + $fixedEnergy
            [decimal]$saltShare = 0.83d + 0.05d * $rampProgress
            [decimal]$carbonateShare = 0.60d + 0.05d * $rampProgress
            [decimal]$concentrateVolume = $volume * (1d - $saltShare)
            [decimal]$carbonateVolume = $volume * $saltShare * $carbonateShare
            [decimal]$hydroxideVolume = $volume * $saltShare * (1d - $carbonateShare)
            [decimal]$carbonatePrice = ($realization - 0.12d * 0.67d) / (0.88d * (0.65d + 0.35d * 0.98d)) * $index * $inflation
            [decimal]$hydroxidePrice = 0.98d * $carbonatePrice
            [decimal]$concentratePrice = 0.67d * $index * $inflation
            [decimal]$energyRevenue = $carbonateVolume * $carbonatePrice + $hydroxideVolume * $hydroxidePrice +
                $concentrateVolume * $concentratePrice
            [decimal]$specialRevenue = 1490d * $Paths.SpecialUnits[$i] / 100d * $inflation
            [decimal]$pcsRevenue = 180d * $Paths.PCSUnits[$i] / 100d * $inflation
            [decimal]$specialCash = $specialRevenue * (1d - $Inputs.SpecialCash)
            [decimal]$pcsCash = $pcsRevenue * 0.84d
            [decimal]$corporateCash = (94d + 13d * $rampProgress) * $inflation
            [decimal]$sbc = (35d + 7d * $rampProgress) * $inflation
            [decimal]$da = $Paths.ConsolidatedDA[$i] * $inflation + ($volume - 244d) * 0.22d
            [decimal]$specialDA = (102d + 12d * $rampProgress) * $inflation
            [decimal]$pcsDA = 11d * $inflation
            [decimal]$corpDA = 16d * $inflation
            [decimal]$mineShockScale = 1d - $scenario.MineShock * $rampProgress
            [decimal]$mineOutput = $Paths.MineOutput[$i] * $mineShockScale
            [decimal]$minePrice = $index * $Inputs.MineLink * 1000d * $inflation
            if ($period -eq 6) { $minePrice *= 0.79d }
            if ($period -eq 7) { $minePrice *= 1.2d }
            [decimal]$mineCashUnit = (($Inputs.GreenCost + 28d * $rampProgress + $scenario.MineShock * $rampProgress * 105d) * $inflation + 0.055d * $minePrice)
            [decimal]$mineSales = $mineOutput * $minePrice * $c.WindfieldOwnership / 1000d
            [decimal]$mineDA = $Paths.MineDA[$i] * $inflation * $mineShockScale
            [decimal]$mineEbit = $mineSales - $mineCashUnit * $mineOutput * $c.WindfieldOwnership / 1000d - $mineDA
            [decimal]$sustaining = $Paths.MinimumCapex[$i] * $Inputs.SustainingCapital * $inflation
            [decimal]$organicScale = ($scenario.Tonnes[9] - 235d) * $Inputs.SalesRamp / 9d
            [decimal]$dleCapex = 0d
            if ($id -eq 'A5') {
                $organicScale -= 80d / 9d
                $dleCapex = $Paths.DLEPhasing[$i] * $Inputs.DLECapital * $inflation
            }
            [decimal]$growthCapex = (Max-Decimal 0d ($organicScale-7d)) * $Inputs.GrowthCapital * $Paths.CapacitySpend[$i] * $inflation
            [decimal]$mineCapex = $Paths.MineCapital[$i] * $inflation * (0.35d + 0.65d * $mineShockScale)
            [decimal]$closure = $Paths.Closure[$i]
            [decimal]$otherReinvest = (9d + 8d * $rampProgress) * $inflation
            [decimal]$prepaidUse = 0d
            if ($period -le 3) { $prepaidUse = 87.5d }
            if ($period -eq 4) { $prepaidUse = $deferral }
            if ($period -eq 1) {
                $q = $open.Quarter
                $volume = $volume * $period2027 + $q.Volume * $quarterStub
                $carbonateVolume = $volume * $saltShare * $carbonateShare
                $hydroxideVolume = $volume * $saltShare * (1d - $carbonateShare)
                $concentrateVolume = $volume * (1d - $saltShare)
                $energyRevenue = $energyRevenue * $period2027 + $q.Volume * $q.Realized * $quarterStub
                $carbonatePrice = ($energyRevenue - $concentrateVolume * $concentratePrice) /
                    ($carbonateVolume + 0.98d * $hydroxideVolume)
                $hydroxidePrice = 0.98d * $carbonatePrice
                $specialRevenue = $specialRevenue * $period2027 + $q.SpecialRevenue * $quarterStub
                $pcsRevenue = $pcsRevenue * $period2027 + $q.PCSRevenue * $quarterStub
                $energyCash = $energyCash * $period2027 + $q.EnergyCost * $quarterStub
                $specialCash = $specialCash * $period2027 + $q.SpecialCost * $quarterStub
                $pcsCash = $pcsCash * $period2027 + $q.PCSCost * $quarterStub
                $corporateCash = $corporateCash * $period2027 + ($q.Corporate - $q.ActualCashSBC) * $quarterStub
                $sbc = $sbc * $period2027 + $q.ActualCashSBC * $quarterStub
                $da = $da * $period2027 + $q.Depreciation * $quarterStub
                $mineEbit = $mineEbit * $period2027 + $q.WindEBIT * $quarterStub
                $mineDA = $mineDA * $period2027 + $q.WindDA * $quarterStub
                $mineCapex = $mineCapex * $period2027 + $q.WindCapex * $quarterStub
                $sustaining = $sustaining * $period2027 + $q.Capex * $quarterStub
                $growthCapex *= $period2027
                $prepaidUse = 87.5d * $period2027 + 21.875d * $quarterStub
            }
            $deferral = Max-Decimal 0d ($deferral - $prepaidUse)
            [decimal]$revenue = $energyRevenue + $specialRevenue + $pcsRevenue
            [decimal]$ebitEnergy = $energyRevenue - $energyCash - ($da - $specialDA - $pcsDA - $corpDA)
            [decimal]$ebitSpecial = $specialRevenue - $specialCash - $specialDA
            [decimal]$ebitPCS = $pcsRevenue - $pcsCash - $pcsDA
            [decimal]$ebitCorp = -$corporateCash - $sbc - $corpDA
            [decimal]$ebitCon = $ebitEnergy + $ebitSpecial + $ebitPCS + $ebitCorp
            [decimal]$totalDA = $da + $mineDA
            [decimal]$grossCapex = $sustaining + $growthCapex + $dleCapex + $mineCapex
            [decimal]$wcTarget = (0.13d * $revenue + 0.16d * ($energyCash + $specialCash + $pcsCash)) * $Inputs.WorkingCapital - $deferral
            # Higher prices raise affiliate inventory markup. Apply the deferral to economic EBIT only.
            # Inventory carrying value here is already net of this unrealized margin.
            [decimal]$markup = 0.06d * $mineEbit
            [decimal]$affiliateEbit = $mineEbit - ($markup - $stockProfit)
            $stockProfit = $markup
            if ($period -ge 6 -and $period -le 8) {
                $cycleEnergyMargins += $ebitEnergy / $revenue
                $cycleMineMargins += $affiliateEbit / $revenue
            }
            if ($period -ge 9 -and $Variant -ne 'PreFade') {
                [decimal]$cycleWeight = 0.05d * ($period - 8)
                [decimal]$energyCycleAdjust = $cycleWeight * ($cycleEnergyMargins * $revenue - 3d * $ebitEnergy)
                $ebitEnergy += $energyCycleAdjust
                $ebitCon += $energyCycleAdjust
                $affiliateEbit += $cycleWeight * ($cycleMineMargins * $revenue - 3d * $affiliateEbit)
            }
            [decimal]$ebit = $ebitCon + $affiliateEbit
            [decimal]$wcChange = $wcTarget - $wc
            if ($Variant -eq 'PreFade' -and $period -ge 9) {
                $ebitCon = $revenue * $preFade.ConsolidatedMargin
                $affiliateEbit = $revenue * $preFade.MineMargin
                $ebit = $ebitCon + $affiliateEbit
                $totalDA = $revenue * $preFade.DARatio
                $grossCapex = $revenue * $preFade.CapexRatio
                $wcTarget = $revenue * $preFade.WCRatio
                $wcChange = $wcTarget - $wc
            }
            if ($period -eq 5) {
                $preFade = @{
                    ConsolidatedMargin=$ebitCon/$revenue; MineMargin=$affiliateEbit/$revenue
                    DARatio=$totalDA/$revenue; CapexRatio=$grossCapex/$revenue; WCRatio=$wcTarget/$revenue
                }
            }
            [decimal]$taxRate = $Inputs.EconomicTax * $Paths.TaxPhase[$i]
            [decimal]$otherOperatingEbit = $ebitSpecial + $ebitPCS + $ebitCorp
            [decimal]$consTaxable = (Max-Decimal 0d ($ebitCon - $otherOperatingEbit)) + (Max-Decimal 0d $otherOperatingEbit)
            [decimal]$minority = $specialRevenue * 0.039d
            [decimal]$nopat = $ebit - $consTaxable * $taxRate - (Max-Decimal 0d $affiliateEbit) * 0.30d - $minority
            if ($period -ge 9 -and $Variant -ne 'PreFade') {
                [decimal]$steadyCapex = $totalDA + (Max-Decimal 0d ($growth / $newReturn * $nopat)) - $wcChange - $otherReinvest
                $steadyCapex = Max-Decimal $sustaining $steadyCapex
                [decimal]$fade = 0.18d
                if ($period -eq 10) { $fade=0.85d }
                $grossCapex = $grossCapex * (1d-$fade) + $steadyCapex * $fade
            }
            [decimal]$interest = $debt * $Inputs.DebtRate
            [decimal]$mineInterest = $interest * $c.WindfieldDebt / $open.Debt
            [decimal]$tax = (Max-Decimal 0d ($consTaxable - ($interest - $mineInterest))) * $taxRate +
                (Max-Decimal 0d ($affiliateEbit - $mineInterest)) * 0.30d
            [decimal]$pref = 0d
            if ($period -eq 1) { $pref = $c.MarchPreferred }
            [decimal]$netIncome = $ebit - $interest - $tax - $minority - $pref
            [decimal]$otherCash = $closure + $otherReinvest
            [decimal]$investment = $grossCapex - $totalDA + $wcChange + $otherCash
            [decimal]$netDebt = $leverage * $investment
            [decimal]$owner = $netIncome - $investment + $netDebt
            $plant += $grossCapex - $totalDA
            $wc = $wcTarget
            $otherNet += $otherCash
            $equity += $netIncome - $owner
            $debt += $netDebt
            [decimal]$assets = $plant + $wc + $otherNet + $open.OperatingCash
            [decimal]$balanceError = $assets - $equity - $debt
            if ([math]::Abs($balanceError) -gt 0.00000001d) { throw "$id P$period balance error $balanceError" }

            $pv += $owner * $discount
            $row = [pscustomobject]@{
                ID=$id; P=$period; End=$c.Date.AddYears($period).ToString('yyyy-MM-dd'); IndexReal=$index
                Tonnes=$volume; Chile=$chile; Realized=$energyRevenue/$volume; EnergySales=$energyRevenue
                CarbonateTonnes=$carbonateVolume; HydroxideTonnes=$hydroxideVolume; ConcentrateTonnes=$concentrateVolume
                CarbonatePrice=$carbonatePrice; HydroxidePrice=$hydroxidePrice; ConcentratePrice=$concentratePrice
                SpecialVolumeIndex=$Paths.SpecialUnits[$i]; SpecialPriceIndex=$inflation*100d
                PCSVolumeIndex=$Paths.PCSUnits[$i]; PCSPriceIndex=$inflation*100d
                SpecialSales=$specialRevenue; PCSSales=$pcsRevenue; Sales=$revenue; RealSales=$revenue/$inflation
                SalesGrowth=$revenue/$priorRevenue-1d; ES_EBIT=$ebitEnergy; SP_EBIT=$ebitSpecial; PCS_EBIT=$ebitPCS
                Corp_EBIT=$ebitCorp; ConsEBIT=$ebitCon; WindEBIT=$affiliateEbit; EconomicEBIT=$ebit
                EBITMargin=$ebit/$revenue; NOPAT=$nopat; SBC=$sbc; Interest=$interest; Tax=$tax; NCI=$minority
                Preferred=$pref; IncomeCommon=$netIncome; DA=$totalDA; Capex=$grossCapex; WCInvestment=$wcChange
                OtherInvestment=$otherCash; Closure=$closure; NetInvestment=$investment; NetBorrowing=$netDebt; Owner=$owner
                Discount=$discount; PV=$owner*$discount; OperatingCash=$open.OperatingCash; OWC=$wc; PPandE=$plant
                OtherNet=$otherNet; Assets=$assets; Debt=$debt; Equity=$equity; Balance=$balanceError
                MineTonnes=$mineOutput; MinePrice=$minePrice; MineCost=$mineCashUnit; Rate=$taxRate
                ResearchSize=0d; SizeGap=0d
            }
            if ($period -eq 5 -or $period -eq 10) {
                $key = "Real$period"
                $row.ResearchSize = $scenario[$key]
                $row.SizeGap = $row.RealSales/$scenario[$key]-1d
            }
            $annual.Add($row)
            $priorRevenue = $revenue
        }
        [decimal]$terminalSales = $row.Sales * (1d + $growth)
        [decimal]$terminalEbit = $row.EconomicEBIT * (1d + $growth)
        [decimal]$termNopat = $row.NOPAT * (1d + $growth)
        [decimal]$termInterest = $debt * $Inputs.DebtRate
        [decimal]$termMineInterest = $termInterest * $c.WindfieldDebt / $open.Debt
        [decimal]$termMine = $row.WindEBIT * (1d + $growth)
        [decimal]$termTax = (Max-Decimal 0d (($row.ConsEBIT-$otherOperatingEbit) * (1d+$growth))) +
            (Max-Decimal 0d ($otherOperatingEbit * (1d+$growth)))
        $termTax = (Max-Decimal 0d ($termTax - ($termInterest - $termMineInterest))) * $row.Rate +
            (Max-Decimal 0d ($termMine - $termMineInterest)) * 0.30d
        [decimal]$termNI = $terminalEbit - $termInterest - $termTax - $row.NCI * (1d + $growth)
        [decimal]$termInvestment = $growth / $newReturn * $termNopat
        [decimal]$termOwner = $termNI - (1d - $leverage) * $termInvestment
        [decimal]$termValue = $termOwner / ($Rate - $growth)
        [decimal]$raw = ($pv + $termValue * $row.Discount + $open.Excess) / $Inputs.Shares
        $values.Add([pscustomobject]@{
            ID=$id; Name=$scenario.Name; Weight=$scenario.Probability; PVForecast=$pv
            PVTerminal=$termValue*$row.Discount; Excess=$open.Excess; Raw=$raw; Value=(Max-Decimal 0d $raw)
            Margin=$row.EBITMargin; Return=$newReturn; ReinvestRate=$growth/$newReturn
            TerminalSales=$terminalSales; TerminalNOPAT=$termNopat; TerminalIncome=$termNI
            TerminalInterest=$termInterest; TerminalTax=$termTax; TerminalInvestment=$termInvestment
            TerminalBorrow=$termInvestment*$leverage; TerminalOwner=$termOwner; TerminalValue=$termValue
        })
    }
    [decimal]$total = 0d
    [decimal]$weights = 0d
    foreach ($valuation in $values) { $total += $valuation.Weight * $valuation.Value; $weights += $valuation.Weight }
    if ($weights -ne 1d) { throw "Probabilities sum to $weights." }
    return @{Annual=$annual; Values=$values; Weighted=$total; Opening=$open}
}

$inputs = $Assumptions.Clone()
foreach ($key in $Override.Keys) {
    if (-not $inputs.Contains($key)) { throw "Unknown assumption $key" }
    $inputs[$key] = [decimal]$Override[$key]
}
[decimal]$rate = $Constants.Treasury + $Constants.Premium
$result = Get-Model $inputs $rate 'Base' $Assumptions.CashMinimum
if ($Mode -eq 'Valuations') {
    $result.Values | Select-Object ID, Weight, @{Name='Value'; Expression={ [math]::Round($_.Value, 2) }} |
        Format-Table -AutoSize
    "Weighted value: $([math]::Round($result.Weighted, 2))"
    return
}
if ($Mode -eq 'Screen') {
    . (Join-Path $PSScriptRoot '02-model-ranges.ps1')
    $screen = foreach ($bound in $Ranges) {
        $lowInputs = $inputs.Clone()
        $highInputs = $inputs.Clone()
        $lowInputs[$bound.K] = $bound.Low
        $highInputs[$bound.K] = $bound.High
        $low = (Get-Model $lowInputs $rate 'Base' $Assumptions.CashMinimum).Weighted
        $high = (Get-Model $highInputs $rate 'Base' $Assumptions.CashMinimum).Weighted
        [pscustomobject]@{ Assumption=$bound.K; Low=$bound.Low; Base=$inputs[$bound.K]; High=$bound.High
            ValueLow=$low; WeightedBase=$result.Weighted; ValueHigh=$high; Spread=[math]::Abs($high-$low)}
    }
    $screen | Sort-Object Spread -Descending | Export-Csv (Join-Path $PSScriptRoot '02-model-screen.csv') -NoTypeInformation
    $screen | Sort-Object Spread -Descending | Format-Table -AutoSize
    return
}
$down = Get-Model $inputs ($rate - 0.01d) 'Base' $Assumptions.CashMinimum
$up = Get-Model $inputs ($rate + 0.01d) 'Base' $Assumptions.CashMinimum
$noBorrow = Get-Model $inputs $rate 'NoBorrow' $Assumptions.CashMinimum
$preFade = Get-Model $inputs $rate 'PreFade' $Assumptions.CashMinimum
$sensitivities = for ($j=0; $j -lt $result.Values.Count; $j++) {
    [pscustomobject]@{ID=$result.Values[$j].ID; Down=$down.Values[$j].Value; Up=$up.Values[$j].Value
        NoBorrow=$noBorrow.Values[$j].Value; PreFade=$preFade.Values[$j].Value}
}
$result.Annual | Export-Csv (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation
$result.Values | Sort-Object ID | Select-Object ID,Name,Weight,PVForecast,PVTerminal,Excess,Raw,Value,Margin,Return,ReinvestRate,TerminalSales,TerminalNOPAT,TerminalIncome,TerminalInterest,TerminalTax,TerminalInvestment,TerminalBorrow,TerminalOwner,TerminalValue |
    Export-Csv (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
$sensitivities | Export-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv') -NoTypeInformation
'Known decimal PV case: $121 in two years at 10% = $100.'
[pscustomobject]$result.Opening | Select-Object Cash, CashBridge, QuarterRevenue, QuarterEBIT, QuarterActualCash, Excess, PublishedIC, InvestedCapital, OperatingCash, Debt, Equity, Leverage, Plant, WC, OtherNet | Format-List
$result.Values | Select-Object ID, Weight, PVForecast, PVTerminal, Raw, Value, Margin, Return, ReinvestRate | Format-Table -AutoSize
$sensitivities | Format-Table -AutoSize
"r = $rate ; weighted equity per share = $($result.Weighted)"


