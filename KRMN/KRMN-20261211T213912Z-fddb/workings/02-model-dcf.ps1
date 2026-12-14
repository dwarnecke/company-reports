param(
    [ValidateSet('Initial','Aligned','Final')][string]$Stage = 'Final',
    [switch]$WriteFiles
)
$ErrorActionPreference = 'Stop'

# USD millions, except shares in millions and ratios as decimals.
# Karman FY25 10-K and September 2026 10-Q, balance sheet and Notes 2, 5-8, 11-14.
$valuationDate = [datetime]'2026-12-11'
$treasury = 0.0493d
$erp = 0.0462d
$discountRate = $treasury + $erp
$shares = 132.828708d
$minimumCash = 45d
$filedCash = 68.168d
$grossLoan = 866.223d
$financeLeaseDebt = 130.771d
$bookEquity = 441.760d
$debtCost = 7.416d
$openingPpe = 148.359d + 110.147d
$openingIntangibles = 354.019d
$goodwill = 550.638d
$otherNetOperating = 18.673d + 8.832d - 19.470d - 13.288d - 48.485d
$wcFiled = [decimal[]]@(122.613d,208.275d,32.660d,20.820d,59.916d,18.595d,42.495d,9.617d)

$nineMonthRevenue = 534.896d
$nineMonthAdjustedEbitda = 159.875d
$fy26GuideRevenue = 757.5d
$fy26GuideEbitda = 226d
$q4Markets = [decimal[]]@(54d,77d,44d,47.604d)
$q4Amort = 10d
$q4PhysicalDa = 7.5d
$q4CashCapex = 12d
$q4WcInvestment = 4d
$q4Sbc = 2d
$q4RecurringDealCosts = 2d
$q4DebtRate = 0.065d
$scheduledQuarterlyTermAmortization = 2.16d
$q4BridgeShare = 72d / 92d
$fy26StubFraction = 20d / 92d
$fy27StubFraction = 345d / 365d
$refinanceSpread = 0.001d
$federalTaxRate = 0.21d
$interestLimit = 0.30d
$initialInterestTaxAsset = 13.208d

# Cohort order: strategic, tactical, space and maritime.
# Inputs are earned-lot equivalents with FY27 set to 1, not disclosed physical lot counts.
# Pricing is a separate content realization index. Development is a milestone revenue stream.
$developmentShares = [decimal[]]@(0.25d,0.12d,0.12d,0.10d)
$baseLabor = [decimal[]]@(0.247d,0.221d,0.244d,0.274d)
$baseMaterials = [decimal[]]@(0.260d,0.298d,0.274d,0.245d)
$baseDirectOverhead = [decimal[]]@(0.061d,0.053d,0.067d,0.064d)
$industryPath = [decimal[]]@(1d,1d,1d,1d,1d,0.82d,0.6373d,0.84d,1d,1d)
$spacePath = [decimal[]]@(1d,1d,1d,1d,1d,0.93d,0.8576d,0.94d,1d,1d)
$cycleCost = [decimal[]]@(0d,0d,0d,0d,0d,0.012d,0.024d,0.012d,0.003d,0d)
$intangAmortPlan = [decimal[]]@(40d,38d,36d,34d,32d,30d,28d,26d,24d,22d)
$apRatio = 0.080d
$payrollRatio = 0.025d
$prepaidRatio = 0.025d
$otherCurrentRatio = 0.013d

$cases = [ordered]@{
    A = @{
        Name='Incumbent Production'; P=0.40d; Fy27=@(242d,330d,190d,173d)
        Strategic=@(1d,1.12d,1.25d,1.37d,1.49d,1.57d,1.63d,1.79d,2.12d,2.18d)
        Tactical=@(1d,1.15d,1.31d,1.47d,1.63d,1.71d,1.78d,1.97d,2.22d,2.28d)
        Space=@(1d,1.09d,1.18d,1.28d,1.38d,1.45d,1.49d,1.62d,1.86d,1.91d)
        Maritime=@(1d,1.08d,1.15d,1.22d,1.29d,1.36d,1.43d,1.50d,1.64d,1.68d)
        Development=@(1d,1.05d,1.10d,1.15d,1.20d,1.23d,1.26d,1.32d,1.46d,1.52d)
        Exposure=@(0.65d,0.85d,0.80d,0d); Price=0.020d; GnaVariable=0.064d; GnaFixed=76d; GnaCapacity=0.057d
        Labor=@(1d,0.989d,0.978d,0.969d,0.960d,0.970d,0.986d,0.976d,0.963d,0.960d)
        Supply=@(1d,1d,0.996d,0.991d,0.989d,1.006d,1.020d,1.009d,1.003d,1.003d)
        PriceConcession=@(0d,0d,0.001d,0.001d,0.003d,0.005d,0.007d,0.009d,0.012d,0.014d)
        Capex=@(0.078d,0.076d,0.073d,0.069d,0.065d,0.062d,0.058d,0.062d,0.058d,0.057d)
        ContractAssets=@(0.27d,0.264d,0.257d,0.249d,0.242d,0.248d,0.255d,0.247d,0.236d,0.232d)
        ContractLiabilities=0.075d; Receivables=0.154d; Inventory=0.051d; EndCoupon=0.065d
    }
    B = @{
        Name='New Platform Wins'; P=0.20d; Fy27=@(267d,355d,196d,180d)
        Strategic=@(1d,1.23d,1.48d,1.77d,2.08d,2.17d,2.29d,2.74d,3.70d,3.81d)
        Tactical=@(1d,1.26d,1.57d,1.92d,2.30d,2.41d,2.51d,3.03d,4.02d,4.14d)
        Space=@(1d,1.19d,1.41d,1.65d,1.91d,2.02d,2.14d,2.48d,3.31d,3.41d)
        Maritime=@(1d,1.17d,1.36d,1.55d,1.76d,1.93d,2.08d,2.31d,2.85d,2.93d)
        Development=@(1d,1.25d,1.48d,1.73d,1.95d,2.02d,2.10d,2.26d,2.57d,2.67d)
        Exposure=@(0.70d,0.90d,0.85d,0d); Price=0.022d; GnaVariable=0.063d; GnaFixed=81d; GnaCapacity=0.055d
        Labor=@(1.012d,1.009d,0.990d,0.970d,0.955d,0.963d,0.990d,0.972d,0.953d,0.951d)
        Supply=@(1.008d,1.010d,1.001d,0.994d,0.987d,1.009d,1.027d,1.009d,0.997d,0.995d)
        PriceConcession=@(0d,0d,0.001d,0.002d,0.002d,0.004d,0.007d,0.010d,0.014d,0.016d)
        Capex=@(0.094d,0.101d,0.098d,0.092d,0.086d,0.083d,0.070d,0.081d,0.074d,0.068d)
        ContractAssets=@(0.283d,0.285d,0.281d,0.276d,0.264d,0.270d,0.278d,0.263d,0.249d,0.240d)
        ContractLiabilities=0.082d; Receivables=0.156d; Inventory=0.060d; EndCoupon=0.067d
    }
    C = @{
        Name='Incumbency Erodes'; P=0.20d; Fy27=@(232d,310d,184d,170d)
        Strategic=@(1d,1.05d,1.07d,1.06d,1.08d,1.11d,1.14d,1.19d,1.31d,1.35d)
        Tactical=@(1d,1.08d,1.08d,1.05d,1.06d,1.10d,1.13d,1.17d,1.28d,1.32d)
        Space=@(1d,1.04d,1.07d,1.10d,1.13d,1.17d,1.20d,1.25d,1.31d,1.35d)
        Maritime=@(1d,1.04d,1.08d,1.12d,1.16d,1.20d,1.23d,1.26d,1.30d,1.33d)
        Development=@(1d,1.03d,1.04d,1.05d,1.05d,1.06d,1.07d,1.10d,1.15d,1.19d)
        Exposure=@(0.70d,0.85d,0.80d,0d); Price=0.005d; GnaVariable=0.068d; GnaFixed=76d; GnaCapacity=0.046d
        Labor=@(1.009d,1.025d,1.050d,1.065d,1.067d,1.083d,1.105d,1.094d,1.074d,1.070d)
        Supply=@(1.002d,1.008d,1.018d,1.028d,1.033d,1.045d,1.060d,1.050d,1.035d,1.032d)
        PriceConcession=@(0d,0.002d,0.005d,0.008d,0.009d,0.011d,0.013d,0.014d,0.014d,0.014d)
        Capex=@(0.075d,0.069d,0.061d,0.059d,0.055d,0.053d,0.047d,0.052d,0.053d,0.053d)
        ContractAssets=@(0.278d,0.278d,0.279d,0.276d,0.274d,0.282d,0.287d,0.275d,0.255d,0.251d)
        ContractLiabilities=0.066d; Receivables=0.163d; Inventory=0.057d; EndCoupon=0.075d
    }
    E = @{
        Name='Procurement Reset'; P=0.15d; Fy27=@(235d,318d,181d,172d)
        Strategic=@(1d,1.09d,1.10d,1.12d,1.15d,1.18d,1.21d,1.27d,1.39d,1.42d)
        Tactical=@(1d,1.11d,1.12d,1.10d,1.12d,1.16d,1.18d,1.23d,1.33d,1.36d)
        Space=@(1d,1.07d,1.10d,1.14d,1.18d,1.24d,1.29d,1.34d,1.43d,1.46d)
        Maritime=@(1d,1.05d,1.09d,1.13d,1.17d,1.21d,1.24d,1.28d,1.35d,1.38d)
        Development=@(1d,1.04d,1.05d,1.02d,1d,0.99d,0.99d,1.01d,1.06d,1.10d)
        Exposure=@(0.55d,0.75d,0.80d,0d); Price=0.018d; GnaVariable=0.066d; GnaFixed=75d; GnaCapacity=0.048d
        Labor=@(1d,1.006d,1.020d,1.036d,1.044d,1.058d,1.079d,1.064d,1.047d,1.043d)
        Supply=@(1d,1.003d,1.008d,1.013d,1.019d,1.028d,1.044d,1.035d,1.021d,1.019d)
        PriceConcession=@(0d,0.001d,0.003d,0.005d,0.007d,0.009d,0.011d,0.011d,0.012d,0.012d)
        Capex=@(0.073d,0.068d,0.063d,0.058d,0.055d,0.052d,0.047d,0.053d,0.054d,0.054d)
        ContractAssets=@(0.272d,0.267d,0.261d,0.256d,0.251d,0.255d,0.260d,0.249d,0.235d,0.232d)
        ContractLiabilities=0.071d; Receivables=0.158d; Inventory=0.053d; EndCoupon=0.070d
    }
}
$defaultP = 0.05d
$recoveryYear = 4
$distressedEbitda = 120d
$distressCosts = 30d

# Low/high are evidence-led bounds selected before running the ranking.
$ranges = [ordered]@{
    TerminalGrowth       = @(0.035d,0.025d,0.042d)
    CohortActivity        = @(1d,0.86d,1.17d)
    LateMargin            = @(0d,-0.032d,0.025d)
    CapexLoad             = @(0d,-0.014d,0.027d)
    ContractWcLoad        = @(0d,-0.065d,0.090d)
    TaxRate               = @(0.26d,0.22d,0.30d)
    CouponShift           = @(0d,-0.009d,0.021d)
    GrowthDebtAccess      = @(1d,0.60d,1d)
    TerminalMoatSpread    = @(0.0245d,0.010d,0.0445d)
    PriceRealization      = @(0d,-0.014d,0.012d)
    CycleExposure         = @(1d,0.65d,1.16d)
    DevelopmentAdvance    = @(1d,0.78d,1.22d)
    StartingCashBridge    = @(0d,-15d,15d)
    RecoveryMultiple      = @(6d,4d,8.75d)
    SbcRate               = @(0.008d,0.0045d,0.014d)
    PhysicalDepRate       = @(0.112d,0.085d,0.14d)
    InterestTaxAsset      = @($initialInterestTaxAsset,0d,16d)
    Fy27OrderRealization  = @(1d,0.94d,1.07d)
    DefaultEbitda         = @($distressedEbitda,85d,155d)
}
if ($Stage -eq 'Final') {
    # Army and industry evidence supports more qualified capacity and some late execution cost.
    $ranges.LateMargin[0] = -0.005d
    $ranges.CapexLoad[0] = 0.005d
}

function Get-Total([decimal[]]$Values) {
    $total = 0d
    foreach ($value in $Values) { $total += $value }
    $total
}

function Get-Wc([decimal[]]$Balances) {
    ($Balances[0]+$Balances[1]+$Balances[2]+$Balances[3]) -
        ($Balances[4]+$Balances[5]+$Balances[6]+$Balances[7])
}

function New-Inputs {
    $inputs = @{}
    foreach ($key in $ranges.Keys) { $inputs[$key] = [decimal]$ranges[$key][0] }
    $inputs
}

$checkFactor = 1d
for ($i=0; $i -lt 2; $i++) { $checkFactor *= 1.1d }
if ([decimal]::Round(100d/$checkFactor,4) -ne 82.6446d) { throw 'Discount check failed' }

$openDebt = $grossLoan + $financeLeaseDebt
$openWc = Get-Wc $wcFiled
$investedCapital = $minimumCash + $openWc + $openingPpe + $openingIntangibles + $goodwill + $otherNetOperating
$reconciledCapital = $openDebt + $bookEquity - $debtCost - ($filedCash-$minimumCash)
if ($investedCapital -ne $reconciledCapital) { throw "Filed B/S failed to reconcile: $investedCapital, $reconciledCapital" }
$debtShare = $openDebt / $investedCapital
$q4Revenue = $fy26GuideRevenue - $nineMonthRevenue
if ($q4Revenue -ne (Get-Total $q4Markets)) { throw 'Q4 revenues do not reconcile' }
$q4Ebit = $fy26GuideEbitda - $nineMonthAdjustedEbitda - $q4Amort - $q4PhysicalDa - $q4Sbc - $q4RecurringDealCosts

function Get-Bridge([hashtable]$Inputs) {
    $cashAtDate = $filedCash + $q4BridgeShare * (
        ($q4Ebit - $openDebt*$q4DebtRate/4d)*(1d-$Inputs.TaxRate) +
        $q4Amort + $q4PhysicalDa + $q4Sbc - $q4CashCapex - $q4WcInvestment
    ) + $Inputs.StartingCashBridge
    [pscustomobject]@{
        Cash=$cashAtDate
        Excess=$cashAtDate-$minimumCash
        Wc=$openWc+$q4BridgeShare*$q4WcInvestment
        Ppe=$openingPpe+$q4BridgeShare*($q4CashCapex-$q4PhysicalDa)
        Intangibles=$openingIntangibles-$q4BridgeShare*$q4Amort
    }
}

function Get-Outcome(
    [string]$Id, [hashtable]$Inputs, [decimal]$Rate,
    [bool]$NoBorrow, [bool]$HoldRatios
) {
    $bridge = Get-Bridge $Inputs
    if ($Id -eq 'D') {
        $saleValue = $Inputs.DefaultEbitda * $Inputs.RecoveryMultiple
        $residual = $saleValue - $openDebt - $distressCosts
        $recoveryDiscount = 1d
        for ($i=0; $i -lt $recoveryYear; $i++) { $recoveryDiscount *= 1d+$Rate }
        $unfloored = $residual / $recoveryDiscount / $shares
        return [pscustomobject]@{ Id='D'; Price=[math]::Max(0d,$unfloored); Raw=$unfloored; Sale=$saleValue; Residual=$residual; Probability=$defaultP }
    }
    $case = $cases[$Id]
    $activity = @($case.Strategic,$case.Tactical,$case.Space,$case.Maritime)
    $debt = $openDebt
    $ppe = [decimal]$bridge.Ppe
    $intas = [decimal]$bridge.Intangibles
    $wc = [decimal]$bridge.Wc
    $min = $minimumCash
    $equity = $min+$wc+$ppe+$intas+$goodwill+$otherNetOperating-$debt
    $beginEquity = $equity
    $fixed = [decimal]$case.GnaFixed
    $baseTaxAsset = [decimal]$Inputs.InterestTaxAsset
    $taxAsset = $baseTaxAsset
    $sustainableR = $discountRate
    if ($Id -eq 'B') { $sustainableR += $Inputs.TerminalMoatSpread }
    $prevUncycled = 0d
    $priceIndex = 1d
    $discountDenom = 1d
    $periodPv = 0d
    $cycleMarginDrag = 0d
    $lastRevenue = $fy26GuideRevenue
    $held = $null
    $rows = [System.Collections.Generic.List[object]]::new()
    $lendingShare = $debtShare * $Inputs.GrowthDebtAccess
    if ($NoBorrow) { $lendingShare = 0d }

    for ($p=0; $p -lt 10; $p++) {
        $year = $p+1
        $lifeRamp = [decimal]$p / 9d
        $fade = [math]::Max(0d,([decimal]$year-5d)/5d)
        $priceShift = [decimal]$Inputs.PriceRealization
        $devScale = 1d + ($Inputs.DevelopmentAdvance-1d) * $lifeRamp
        $marketScale = 1d + ($Inputs.CohortActivity-1d) * $lifeRamp
        $nearTermDemand = 1d + ($Inputs.Fy27OrderRealization-1d)*[math]::Max(0d,1d-[decimal]$p/3d)
        $segment = [decimal[]]@(0d,0d,0d,0d)
        $lostProduction = [decimal[]]@(0d,0d,0d,0d)
        $devAmounts = [decimal[]]@(0d,0d,0d,0d)
        $uncycled = 0d
        $priceIndex *= 1d + [decimal]$case.Price + $priceShift
        for ($m=0; $m -lt 4; $m++) {
            $development = [decimal]$case.Fy27[$m]*$developmentShares[$m]
            $production = [decimal]$case.Fy27[$m]-$development
            if ($p -eq 0) {
                $segment[$m] = [decimal]$case.Fy27[$m]*$fy27StubFraction*$nearTermDemand+$q4Markets[$m]*$fy26StubFraction
                $devAmounts[$m] = $development*$fy27StubFraction*$nearTermDemand+$q4Markets[$m]*$developmentShares[$m]*$fy26StubFraction
                $uncycled += $segment[$m]
            } else {
                $development *= [decimal]$case.Development[$p]*$devScale*$nearTermDemand
                $production *= [decimal]$activity[$m][$p]*($priceIndex/(1d+[decimal]$case.Price+$priceShift))*$marketScale*$nearTermDemand
                $market = [decimal]$industryPath[$p]
                if ($m -eq 2) { $market = $spacePath[$p] }
                $loss = (1d-$market)*[decimal]$case.Exposure[$m]*$Inputs.CycleExposure
                $lostProduction[$m] = $production*$loss
                $segment[$m] = $production-$lostProduction[$m]+$development
                $devAmounts[$m] = $development
                $uncycled += $production+$development
            }
        }
        $rev = Get-Total $segment
        $dev = Get-Total $devAmounts
        $labor = 0d
        $materials = 0d
        $direct = 0d
        $avoidedCost = 0d
        for ($m=0; $m -lt 4; $m++) {
            $laborRate = $baseLabor[$m]*[decimal]$case.Labor[$p]
            $materialsRate = $baseMaterials[$m]*[decimal]$case.Supply[$p]
            $labor += $segment[$m]*$laborRate
            $materials += $segment[$m]*$materialsRate
            $direct += $segment[$m]*$baseDirectOverhead[$m]
            $avoidedCost += $lostProduction[$m]*($laborRate+$materialsRate+$baseDirectOverhead[$m])
        }
        # Development test and design burden, competitive realization and idle capacity.
        $direct += $dev*0.032d + $rev*(
            [decimal]$case.PriceConcession[$p]+$cycleCost[$p]*$Inputs.CycleExposure-$Inputs.LateMargin*$fade
        )
        if ($p -gt 0) {
            $fixed = $fixed*1.028d + ($uncycled-$prevUncycled)*[decimal]$case.GnaCapacity
        }
        $central = $fixed + $rev*[decimal]$case.GnaVariable
        $integration = $rev*0.006d
        $sbc = $rev*$Inputs.SbcRate
        $opexCash = $labor+$materials+$direct+$central+$integration+$sbc
        $physicalDa = $ppe*$Inputs.PhysicalDepRate
        $amort = [math]::Min($intas,$intangAmortPlan[$p])
        $da = $physicalDa+$amort
        $normalizedCycleDrag = 0d
        if ($Stage -ne 'Initial' -and !$HoldRatios) {
            if ($year -ge 5 -and $year -le 9) {
                $salesLost = $uncycled-$rev
                $avoidedCost += $salesLost*([decimal]$case.GnaVariable+0.006d+$Inputs.SbcRate+
                    [decimal]$case.PriceConcession[$p]-$Inputs.LateMargin*$fade)
                $idleCost = $rev*$cycleCost[$p]*$Inputs.CycleExposure
                $uncycledEbit = $uncycled-$opexCash-$avoidedCost+$idleCost-$da
                $cycleMarginDrag += $uncycledEbit/$uncycled-($rev-$opexCash-$da)/$rev
            }
            if ($year -eq 10) {
                # P5-P9 is one complete peak, trough and recovery at the modeled cost structure.
                $normalizedCycleDrag = $cycleMarginDrag/5d
                $direct += $normalizedCycleDrag*$rev
                $opexCash += $normalizedCycleDrag*$rev
            }
        }
        $capRate = [decimal]$case.Capex[$p]+$Inputs.CapexLoad
        $capex = $rev*$capRate
        $newMin = $minimumCash + [math]::Max(0d,$rev-$fy26GuideRevenue)*0.035d
        $balances = [decimal[]]@(
            ($rev*[decimal]$case.Receivables)
            ($rev*([decimal]$case.ContractAssets[$p]+$Inputs.ContractWcLoad))
            ($rev*[decimal]$case.Inventory)
            ($rev*$prepaidRatio)
            ($rev*$apRatio)
            ($rev*$payrollRatio)
            ($rev*[decimal]$case.ContractLiabilities)
            ($rev*$otherCurrentRatio)
        )
        if ($HoldRatios -and $year -gt 5) {
            $workingRatio = Get-Wc $balances
            $balances[1] += $rev*$held.WcRatio-$workingRatio
            $capex = $rev*$held.CapRate
            $da = $rev*$held.DaRate
            $physicalDa = $da-$amort
            $newCashCosts = $rev*(1d-$held.Margin)-$da
            $direct += $newCashCosts-$opexCash
            $opexCash = $newCashCosts
        }
        $newWc = Get-Wc $balances
        $wcInvestment = $newWc-$wc+$newMin-$min
        $ebit = $rev-$opexCash-$da
        $margin = $ebit/$rev
        if ($Stage -ne 'Initial' -and !$HoldRatios -and $year -ge 8) {
            # Match the horizon to the perpetual net investment required by growth and R.
            # Hold the income statement and operating-capital ratios at the exit year.
            $g = [decimal]$Inputs.TerminalGrowth
            $steadyNetInvestment = ($g/$sustainableR)*$ebit*(1d-$Inputs.TaxRate)
            $steadyCapex = $da+$steadyNetInvestment-$g*($newWc+$newMin)/(1d+$g)
            $transition = ([decimal]$year-7d)/3d
            $capex = $capex*(1d-$transition)+$steadyCapex*$transition
        }
        if ($year -eq 5) {
            $held = @{ WcRatio=$newWc/$rev; CapRate=$capex/$rev; DaRate=$da/$rev; Margin=$margin }
        }
        $coupon = 0.065d + ([decimal]$case.EndCoupon-0.065d)*[math]::Min(1d,$lifeRamp*1.8d) + $Inputs.CouponShift
        if ($year -ge 6) { $coupon += $refinanceSpread }
        $interest = $debt*$coupon
        $pretax = $ebit-$interest
        $tax = [math]::Max(0d,$pretax*$Inputs.TaxRate)
        $taxAssetMovement = 0d
        if ($Stage -ne 'Initial') {
            $deductionLimit = [math]::Max(0d,($ebit+$da)*$interestLimit)
            $disallowed = [math]::Max(0d,$interest-$deductionLimit)
            $availableDeduction = [math]::Max(0d,$deductionLimit-$interest)
            $federalTax = [math]::Max(0d,($pretax+$disallowed)*$federalTaxRate)
            $otherTax = [math]::Max(0d,$pretax*($Inputs.TaxRate-$federalTaxRate))
            $releasedTaxAsset = [math]::Min($taxAsset,[math]::Min($availableDeduction*$federalTaxRate,$federalTax))
            $taxAssetMovement = $disallowed*$federalTaxRate-$releasedTaxAsset
            $tax = $federalTax+$otherTax-$releasedTaxAsset
            $taxAsset += $taxAssetMovement
        }
        $net = $pretax-$tax
        $otherInvestment = 0d
        $netInvestment = $capex-$da+$wcInvestment+$otherInvestment
        $borrowing = [math]::Max(-$debt,$lendingShare*$netInvestment)
        $owner = $net+$da-$capex-$wcInvestment-$otherInvestment+$borrowing
        $debtClose = $debt+$borrowing
        $ppe += $capex-$physicalDa
        $intas -= $amort
        $bookNet = $net+$taxAssetMovement
        $equity += $bookNet-$owner
        $netOther = $otherNetOperating+$taxAsset-$baseTaxAsset
        $assetCapital = $newMin+$newWc+$ppe+$intas+$goodwill+$netOther
        $check = $assetCapital-$debtClose-$equity
        if ([math]::Abs($check) -gt 0.000001d) { throw "$Id year $year balance error $check" }
        $discountDenom *= 1d+$Rate
        $pv = $owner/$discountDenom
        $periodPv += $pv
        $rows.Add([pscustomobject][ordered]@{
            ID=$Id; Period=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Strategic=$segment[0]; Tactical=$segment[1]; Space=$segment[2]; Maritime=$segment[3]; Revenue=$rev
            Growth=$rev/$lastRevenue-1d; Development=$dev; Labor=$labor; Materials=$materials; Direct=$direct
            Central=$central; Integration=$integration; SBC=$sbc; DA=$da; PhysicalDA=$physicalDa; Amort=$amort
            EBIT=$ebit; Margin=$margin; NormalizedCycleDrag=$normalizedCycleDrag; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$net
            BookNetIncome=$bookNet; TaxAsset=$taxAsset; TaxAssetMovement=$taxAssetMovement
            Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment
            NetBorrowing=$borrowing; OwnerCF=$owner; PV=$pv; MinCash=$newMin; AR=$balances[0]
            ContractAssets=$balances[1]; Inventory=$balances[2]; Prepaids=$balances[3]; AP=$balances[4]
            AccruedPayroll=$balances[5]; ContractLiabilities=$balances[6]; OtherCurrent=$balances[7]
            NWC=$newWc; NetPPE=$ppe; Intangibles=$intas; Goodwill=$goodwill; OtherOperatingNet=$netOther
            Capital=$assetCapital; OpenDebt=$debt; CloseDebt=$debtClose; CommonEquity=$equity; BalanceCheck=$check
            DiscountFactor=1d/$discountDenom; MarketIndex=$industryPath[$p]; SpaceIndex=$spacePath[$p]
        })
        $debt = $debtClose
        $wc = $newWc
        $min = $newMin
        $prevUncycled = $uncycled
        $lastRevenue = $rev
    }
    $final = $rows[9]
    $g = [decimal]$Inputs.TerminalGrowth
    $terminalR = $Rate
    if ($Id -eq 'B') {
        $terminalR = $sustainableR
        if ($Stage -eq 'Initial') { $terminalR = $Rate + $Inputs.TerminalMoatSpread }
    }
    $terminalRevenue = $final.Revenue*(1d+$g)
    $terminalEbit = $final.Margin*$terminalRevenue
    $terminalNopat = $terminalEbit*(1d-$Inputs.TaxRate)
    $terminalInterest = $debt*($case.EndCoupon+$refinanceSpread+$Inputs.CouponShift)
    $terminalTax = [math]::Max(0d,($terminalEbit-$terminalInterest)*$Inputs.TaxRate)
    if ($Stage -ne 'Initial') {
        $limit = [math]::Max(0d,($terminalEbit+$final.DA*(1d+$g))*$interestLimit)
        $terminalPretax = $terminalEbit-$terminalInterest
        $disallowed = [math]::Max(0d,$terminalInterest-$limit)
        $terminalTax = [math]::Max(0d,($terminalPretax+$disallowed)*$federalTaxRate) +
            [math]::Max(0d,$terminalPretax*($Inputs.TaxRate-$federalTaxRate))
    }
    $terminalNi = $terminalEbit-$terminalInterest-$terminalTax
    $terminalReinvest = ($g/$terminalR)*$terminalNopat
    $terminalBorrow = $lendingShare*$terminalReinvest
    $terminalDa = $final.DA*(1d+$g)
    $terminalWc = ($final.NWC+$final.MinCash)*$g
    $terminalCapex = $terminalReinvest+$terminalDa-$terminalWc
    $terminalCf = $terminalNi-$terminalReinvest+$terminalBorrow
    if ($Rate -le $g) { throw 'Discount rate must exceed perpetual growth' }
    $terminalValue = $terminalCf/($Rate-$g)
    $terminalPv = $terminalValue/$discountDenom
    $raw = ($periodPv+$terminalPv+$bridge.Excess)/$shares
    [pscustomobject]@{
        Id=$Id; Name=$case.Name; Probability=$case.P; Raw=$raw; Price=[math]::Max(0d,$raw); Rows=$rows
        OpeningEquity=$beginEquity; PVExplicit=$periodPv; PVTerminal=$terminalPv; Excess=$bridge.Excess
        TerminalValue=$terminalValue; TerminalRevenue=$terminalRevenue; TerminalEbit=$terminalEbit
        TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax
        TerminalNI=$terminalNi; TerminalRI=$terminalReinvest; TerminalNewDebt=$terminalBorrow
        TerminalDA=$terminalDa; TerminalWC=$terminalWc; TerminalCapex=$terminalCapex
        TerminalCF=$terminalCf; R=$terminalR; ReinvestmentRate=$g/$terminalR; G=$g
    }
}

function Get-Portfolio([hashtable]$Inputs, [decimal]$Rate, [bool]$NoBorrow, [bool]$HoldRatios) {
    $outcomes = [System.Collections.Generic.List[object]]::new()
    $weighted = 0d
    $probability = 0d
    foreach ($id in @('A','B','C','E','D')) {
        $outcome = Get-Outcome $id $Inputs $Rate $NoBorrow $HoldRatios
        $outcomes.Add($outcome)
        $weighted += $outcome.Probability*$outcome.Price
        $probability += $outcome.Probability
    }
    if ($probability -ne 1d) { throw 'Probabilities do not sum to one' }
    [pscustomobject]@{ Weighted=$weighted; Outcomes=$outcomes }
}

$baseInputs = New-Inputs
$base = Get-Portfolio $baseInputs $discountRate $false $false
$bridge = Get-Bridge $baseInputs
$sens = @(
    (Get-Portfolio $baseInputs ($discountRate-0.01d) $false $false),
    (Get-Portfolio $baseInputs ($discountRate+0.01d) $false $false),
    (Get-Portfolio $baseInputs $discountRate $true $false),
    (Get-Portfolio $baseInputs $discountRate $false $true)
)
$ranked = foreach ($key in $ranges.Keys) {
    $lowInputs = $baseInputs.Clone()
    $highInputs = $baseInputs.Clone()
    $lowInputs[$key] = [decimal]$ranges[$key][1]
    $highInputs[$key] = [decimal]$ranges[$key][2]
    $lowCase = Get-Portfolio $lowInputs $discountRate $false $false
    $highCase = Get-Portfolio $highInputs $discountRate $false $false
    [pscustomobject][ordered]@{
        Assumption=$key; Base=$baseInputs[$key]; Low=$lowInputs[$key]; High=$highInputs[$key]
        LowValue=$lowCase.Weighted; HighValue=$highCase.Weighted
        Spread=[math]::Abs($highCase.Weighted-$lowCase.Weighted)
    }
}
$ranked = @($ranked | Sort-Object Spread -Descending)
Write-Output ('{0} r={1:P4}; L={2:P6}; IC={3:F3}; opening cash={4:F3}; excess={5:F3}; weighted={6:F6}' -f $Stage,$discountRate,$debtShare,$investedCapital,$bridge.Cash,$bridge.Excess,$base.Weighted)
Write-Output ('Q4 EBIT={0:F3}; pre-valuation WC={1:F3}; pre-valuation PPE={2:F3}; pre-valuation intangibles={3:F3}' -f $q4Ebit,$bridge.Wc,$bridge.Ppe,$bridge.Intangibles)
Write-Output ('P1 scheduled term amortization {0:F3}, included in gross refinancing' -f (4d*$scheduledQuarterlyTermAmortization))
for ($i=0; $i -lt $base.Outcomes.Count; $i++) {
    $res = $base.Outcomes[$i]
    Write-Output ('{0} price {1:F6}; raw {2:F6}; sensitivities {3:F4}/{4:F4}/{5:F4}/{6:F4}' -f $res.Id,$res.Price,$res.Raw,$sens[0].Outcomes[$i].Price,$sens[1].Outcomes[$i].Price,$sens[2].Outcomes[$i].Price,$sens[3].Outcomes[$i].Price)
    if ($res.Id -eq 'D') {
        Write-Output ('D sale {0:F3}; residual {1:F3}' -f $res.Sale,$res.Residual)
        continue
    }
    $r5,$r7,$r10 = $res.Rows[4],$res.Rows[6],$res.Rows[9]
    Write-Output ('P5/P7/P10 revenue {0:F2}/{1:F2}/{2:F2}; P10 margin {3:P4}; growth {4:P3}; debt {5:F2}; EBIT/interest {6:F2}x' -f $r5.Revenue,$r7.Revenue,$r10.Revenue,$r10.Margin,$r10.Growth,$r10.CloseDebt,($r10.EBIT/$r10.Interest))
    Write-Output ('P11 Revenue {0:F3}; EBIT {1:F3}; NOPAT {2:F3}; interest {3:F3}; tax {4:F3}; NI {5:F3}; reinv {6:F3}; debt added {7:F3}; CF {8:F3}; terminal {9:F3}; explicit PV {10:F3}; terminal PV {11:F3}; R {12:P3}; reinvestment {13:P3}' -f $res.TerminalRevenue,$res.TerminalEbit,$res.TerminalNopat,$res.TerminalInterest,$res.TerminalTax,$res.TerminalNI,$res.TerminalRI,$res.TerminalNewDebt,$res.TerminalCF,$res.TerminalValue,$res.PVExplicit,$res.PVTerminal,$res.R,$res.ReinvestmentRate)
    if ($Stage -ne 'Initial') {
        $capexRatioError = $r10.Capex/$r10.Revenue-$res.TerminalCapex/$res.TerminalRevenue
        if ([math]::Abs($capexRatioError) -gt 0.00000001d) { throw "$($res.Id) terminal capex continuity error $capexRatioError" }
    }
}
$ranked | Format-Table -AutoSize | Out-String | Write-Output

if ($WriteFiles) {
    $directory = $PSScriptRoot
    $allRows = foreach ($outcome in $base.Outcomes) {
        if ($outcome.Id -ne 'D') { $outcome.Rows }
    }
    $allRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $directory "02-model-$Stage-schedules.csv")
    $ranked | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $directory "02-model-$Stage-assumption-tests.csv")
    $cards = foreach ($outcome in $base.Outcomes) {
        $outcome | Select-Object -Property * -ExcludeProperty Rows
    }
    $cards | ConvertTo-Json -Depth 4 | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $directory "02-model-$Stage-values.json")
}

