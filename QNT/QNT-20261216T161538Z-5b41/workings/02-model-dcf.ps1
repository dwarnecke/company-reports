[CmdletBinding()]
param([switch] $Detailed, [switch] $Ranges, [string] $InputName, [decimal] $InputValue)

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-16'
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$shareCount = [decimal]271.713028
$settings = @{
    Growth = [decimal]0.030; MinimumCash = [decimal]100; CashBridgeBurn = [decimal]126.355
    DebtCoupon = [decimal]0.09; EarlyCoreCost = [decimal]1; EarlySbc = [decimal]1
    P1CloudResearch = [decimal]1; AVolume = [decimal]0.90; BVolume = [decimal]1; CommercialPrice = [decimal]1
    AMargin = [decimal]0; BMargin = [decimal]0; NicheMargin = [decimal]0
    CapitalCost = [decimal]1; WorkingCapital = [decimal]1; EffectiveTax = [decimal]0.24
    UsLossCapture = [decimal]0.25; UkProfitShare = [decimal]0.20; RetireCapacity = [decimal]1
    AwardUse = [decimal]0; DistressSale = [decimal]45
}

# Ranges are inputs, including genuine non-symmetric evidence bounds.
$bounds = [ordered]@{
    Growth = @(.020,.038); MinimumCash = @(60,155); CashBridgeBurn = @(107,165)
    DebtCoupon = @(.0675,.12); EarlyCoreCost = @(.88,1.22); EarlySbc = @(.74,1.27)
    P1CloudResearch = @(.80,1.12); AVolume = @(.58,1.32); BVolume = @(.63,1.27); CommercialPrice = @(.82,1.13)
    AMargin = @(-.09,.05); BMargin = @(-.085,.045); NicheMargin = @(-.07,.035)
    CapitalCost = @(.72,1.53); WorkingCapital = @(.65,1.60); EffectiveTax = @(.21,.27)
    UsLossCapture = @(0,.45); UkProfitShare = @(.10,.29); RetireCapacity = @(.60,1.15)
    AwardUse = @(0,1); DistressSale = @(15,120)
}

# SEC statements in USDm. P1 recurring CY2027 activity is time weighted.
$filed = @{ Cash = 1936.114; Assets = 3084.876; Equity = 2919.836; LicenseDebt = 59.952
    AccruedInterest = 3.974; Ppe = 162.598; Goodwill = 771.506; Intangibles = 101.027
    Rou = 30.171; OperatingLease = 31.995; CustomerLease = 11.546; OtherOp = 20.373
    WcAssets = 51.541; WcLiabilities = 68.514; Q3CashCapex = 25.528; Q3PpeDep = 5.224
    Q3IntangAmort = 4.184; Q4CashLeaseReceipt = 1.444; NineMonthRev = 22.285
    Fy26Revenue = 32.5; Monarch = 40; UkDeferredNol = 54.546
    Fy25Assets = 1845.625; Fy25Cash = 762.642; Fy25OpLiab = 59.680
    Fy24Assets = 1070.357; Fy24Cash = 172.343; Fy24OpLiab = 36.224
    Fy25Ebit = -199.295; Fy24Ebit = -152.754
}
$historicalQ4RevenueSplit = @([decimal]6.5, [decimal]3.715)
$ukStatutory = [decimal]0.25
$ukLossLimit = [decimal]0.50
$usLossLimit = [decimal]0.80
$cashTaxFloor = [decimal]0.5
$depreciationRate = [decimal]0.145
$intangiblesAmortRate = [decimal]0.17
$netOperatingLeaseChange = [decimal]0
$billableCapacityPerMachine = [decimal]4
$reservedCapacityPerAccount = [decimal]0.07
$ownedCapacityShare = [decimal]0.60
$maintenanceRate = [decimal]0.11
$oldLeaseAnnualReceipt = [decimal]5.773

# Revenue anchors: period; accepted hardware equivalents and USDm each;
# paid committed accounts and USDm each; thousands of metered hours and
# USDm per thousand hours; funded projects and USDm each; active support
# equivalents and USDm each. Intervening drivers are linearly interpolated.
$start = @(1,1,16,42,.45,6,1,12,2,4,1.3)
$volume = @{
    A = @($start, @(2,2,17,65,.55,10,1,17,2.2,6,1.4), @(3,3,18,95,.66,16,1.10,23,2.4,10,1.45),
        @(5,7,20,150,.90,40,1.35,32,2.8,20,1.6), @(10,45,40,360,2.25,280,1.75,60,3,110,2),
        @(15,77,42,650,2.7,700,1.85,90,3,235,2.2), @(19,100,43,850,3,1050,1.85,110,3,325,2.3),
        @(20,104,43,884,3,1092,1.85,114.4,3,338,2.3))
    B = @($start, @(2,2,16,60,.50,9,1,16,2.1,6,1.4), @(3,2.5,16,74,.54,14,1,18,2.2,9,1.3),
        @(5,4,16,100,.62,27,1,22,2.25,14,1.3), @(10,14,24,220,1.2,110,1.2,35,2,70,1.4),
        @(15,32,25,370,1.30,240,1.23,42,2.2,134,1.5), @(19,43,25.5,480,1.4,325,1.25,50,2.2,177,1.5),
        @(20,44.72,25.5,499.2,1.4,338,1.25,52,2.2,184.08,1.5))
    C = @($start, @(2,1.5,15,56,.45,8,.95,15,2.2,6,1.25), @(3,1.5,15,61,.48,12,.9,17,2.3,8,1.2),
        @(5,1,14,63,.45,10,.9,17,2.3,8,1.2), @(8,1,12,80,.45,14,.85,19,2.2,10,1.1),
        @(9,.96,12,81.6,.45,15.36,.85,19.2,2.2,10.56,1.1), @(10,1,12,85,.45,16,.85,20,2.2,11,1.1))
    D = @($start, @(2,1.5,15,55,.46,8,1,16,2,6,1.2), @(3,1.7,14,62,.48,10,1,16,2.05,8,1.1),
        @(5,2,13,75,.48,13,1,17,2,10,1.1), @(8,2.6,14,100,.53,17,1.1,21,2.2,14,1.1),
        @(9,2.88,14,110.4,.55,19.2,1.15,23.04,2.2,16.32,1.1), @(10,3,14,115,.55,20,1.15,24,2.2,17,1.1))
}

# Costs: period; four direct cash cost ratios (systems, access, research,
# support), cash R&D, cash S&M, cash G&A, recurring SBC, lab capex, fleet
# installation cost per owned equivalent, incremental software % of sales.
$costStart = @(1,.64,.40,.52,.40,270,43,57,110,62,16,.003)
$costs = @{
    A = @($costStart, @(2,.62,.37,.53,.40,328,53,66,112,88,18,.003), @(5,.55,.32,.50,.38,485,88,87,80,107,20,.004),
        @(10,.48,.25,.49,.34,565,310,240,195,115,20,.005), @(15,.51,.27,.53,.38,1210,650,420,360,168,18,.006),
        @(20,.57,.32,.58,.41,1645,890,570,500,225,17,.006))
    B = @($costStart, @(2,.65,.40,.54,.41,305,50,62,109,75,16,.003), @(5,.64,.40,.55,.43,285,65,62,65,75,17,.004),
        @(10,.62,.38,.56,.44,180,101,75,59,48,16,.005), @(15,.63,.37,.56,.45,310,172,127,110,68,15,.005),
        @(20,.64,.37,.57,.45,377,232,159,132,86,15,.005))
    C = @($costStart, @(2,.71,.49,.60,.48,185,34,48,68,32,12,.003), @(3,.73,.50,.61,.48,95,20,32,35,15,10,.003),
        @(5,.70,.45,.55,.45,47,13,17,16,8,9,.004), @(8,.65,.38,.52,.41,25,11,12,6,5,8,.004),
        @(10,.60,.34,.49,.37,14.5,8,8.5,4,4,8,.004))
    D = @($costStart, @(2,.68,.43,.57,.43,213,36,49,74,42,13,.003), @(3,.68,.42,.56,.42,117,25,38,45,28,13,.003),
        @(5,.65,.41,.53,.41,65,15,21,17,18,12,.004), @(8,.64,.37,.52,.40,43,17,19,10,12,11,.004),
        @(10,.63,.34,.50,.39,29,15,14,8,10,11,.004))
}

# Retire abandoned prototype capacity at its then-current net book value.
# This is a noncash write-down excluded from normalized earnings and cash flow.
$retirements = @{ A=@{}; B=@{}; C=@{ 3=85; 5=55; 7=20 }; D=@{ 4=75; 6=65; 8=35 } }

$outcomes = [ordered]@{
    A = @{ Name='Platform Leader'; Periods=20; Prefade=15; P5=450; P10=3500; Probability=[decimal]0.20 }
    B = @{ Name='Competitive Utility'; Periods=20; Prefade=15; P5=220; P10=900; Probability=[decimal]0.25 }
    C = @{ Name='Rival Displacement'; Periods=10; Prefade=8; P5=100; P10=120; Probability=[decimal]0.15 }
    D = @{ Name='Research Niche'; Periods=10; Prefade=8; P5=120; P10=200; Probability=[decimal]0.35 }
    E = @{ Name='Financial Distress'; Periods=6; Probability=[decimal]0.05 }
}

# Distress waterfall, at the assumed cash-exhaustion and resolution date.
$resolutionCash = [decimal]42
$resolutionOtherAssets = [decimal]15
$resolutionOtherClaims = [decimal]70
$resolutionWinddown = [decimal]28

function Get-InterpolatedRow($rows, [int] $year) {
    $prior = $rows[0]
    foreach ($next in $rows) {
        if ($year -eq $next[0]) { return ,([decimal[]]$next) }
        if ($year -lt $next[0]) {
            $weight = [decimal]($year - $prior[0]) / [decimal]($next[0] - $prior[0])
            $row = [decimal[]]$prior.Clone()
            for ($column = 1; $column -lt $row.Count; $column++) {
                $row[$column] += ([decimal]$next[$column] - [decimal]$prior[$column]) * $weight
            }
            return ,$row
        }
        $prior = $next
    }
    throw "Missing anchor for period $year"
}

function Get-DiscountFactor([decimal] $rate, [int] $years) {
    $factor = [decimal]1
    for ($year = 1; $year -le $years; $year++) { $factor *= 1 + $rate }
    return (1 / $factor)
}

function Get-Tax([decimal] $pretax, [decimal] $ukLoss, [decimal] $usLoss, $inputs, [switch] $Terminal) {
    $ukShare = $inputs.UkProfitShare
    $ukProfit = $pretax * $ukShare
    $usProfit = $pretax - $ukProfit
    $usRate = ($inputs.EffectiveTax - $ukShare * $ukStatutory) / (1 - $ukShare)
    $usedUk = [decimal]0
    $usedUs = [decimal]0
    if ($pretax -lt 0 -and -not $Terminal) {
        $ukLoss -= $ukProfit
        $usLoss -= $usProfit * $inputs.UsLossCapture
    } elseif ($pretax -gt 0 -and -not $Terminal) {
        $usedUk = [math]::Min($ukLoss, $ukProfit * $ukLossLimit)
        $usedUs = [math]::Min($usLoss, $usProfit * $usLossLimit)
    }
    $tax = [math]::Max($cashTaxFloor, ($ukProfit - $usedUk) * $ukStatutory + ($usProfit - $usedUs) * $usRate)
    [pscustomobject]@{ Cash=$tax; Uk=$ukLoss-$usedUk; Us=$usLoss-$usedUs }
}

function Get-Opening($inputs) {
    $q4Elapsed = [decimal]77 / 92
    $cash = [decimal]$filed.Cash - $inputs.CashBridgeBurn * $q4Elapsed - [decimal]$filed.Monarch
    $licenseAccrual = [decimal]$filed.AccruedInterest + [decimal]$filed.LicenseDebt * $inputs.DebtCoupon * 77 / 365
    $latestLiabilities = [decimal]$filed.Assets - [decimal]$filed.Equity
    $operatingLiabilities = $latestLiabilities - [decimal]$filed.LicenseDebt - [decimal]$filed.AccruedInterest
    $capital = [decimal]$filed.Assets - [decimal]$filed.Cash + $inputs.MinimumCash - $operatingLiabilities
    $latestOtherLiab = [decimal]0.605
    $assets = @{
        Cash=$inputs.MinimumCash; WcAssets=[decimal]$filed.WcAssets; WcLiab=[decimal]$filed.WcLiabilities
        Ppe=[decimal]$filed.Ppe + ([decimal]$filed.Q3CashCapex - [decimal]$filed.Q3PpeDep) * $q4Elapsed
        Intangible=[decimal]$filed.Intangibles - [decimal]$filed.Q3IntangAmort * $q4Elapsed
        Goodwill=[decimal]$filed.Goodwill; Rou=[decimal]$filed.Rou; OperatingLease=[decimal]$filed.OperatingLease
        CustomerLease=[decimal]$filed.CustomerLease - [decimal]$filed.Q4CashLeaseReceipt * $q4Elapsed
        Other=[decimal]$filed.OtherOp + [decimal]$filed.Monarch - $latestOtherLiab; Debt=[decimal]$filed.LicenseDebt
    }
    $assets.NetAssets = $assets.Cash + $assets.WcAssets - $assets.WcLiab + $assets.Ppe + $assets.Intangible + $assets.Goodwill + $assets.Rou - $assets.OperatingLease + $assets.CustomerLease + $assets.Other
    $assets.Equity = $assets.NetAssets - $assets.Debt
    $assets.Excess = $cash - $inputs.MinimumCash - $licenseAccrual
    $assets.CashAtDate = $cash
    $assets.AccruedBeforeDate = $licenseAccrual
    $assets.LatestCapital = $capital
    $assets.L = [decimal]$filed.LicenseDebt / $capital
    return $assets
}

function Get-Scenario([string] $id, $inputs, [decimal] $rate, [switch] $NoNewDebt, [switch] $HoldRatios) {
    $case = $outcomes[$id]
    if ($id -eq 'E') {
        $recovery = $resolutionCash + $resolutionOtherAssets + $inputs.DistressSale - $resolutionOtherClaims - $resolutionWinddown - [decimal]$filed.LicenseDebt
        $rawEquity = $recovery * (Get-DiscountFactor $rate $case.Periods)
        return [pscustomobject]@{ ID=$id; Raw=$rawEquity / $shareCount; Value=[math]::Max([decimal]0,$rawEquity)/$shareCount; Recovery=$recovery; RawEquity=$rawEquity }
    }

    $opening = Get-Opening $inputs
    $state = $opening.Clone()
    $ukLoss = [decimal]$filed.UkDeferredNol / $ukStatutory
    $usLoss = [decimal]0
    $q4Stub = [decimal]15 / 92
    $nextFiscalFraction = [decimal]350 / 365
    $q4Revenue = [decimal]$filed.Fy26Revenue - [decimal]$filed.NineMonthRev
    $rows = [System.Collections.Generic.List[object]]::new()
    $discount = [decimal]1
    $pv = [decimal]0
    $netSupport = [decimal]0
    $maximumSupport = [decimal]0
    $previousRevenue = [decimal]0
    $previousCapacity = [decimal]8
    $p1FullRevenue = [decimal]0

    for ($year = 1; $year -le $case.Periods; $year++) {
        $units = Get-InterpolatedRow $volume[$id] $year
        $cost = Get-InterpolatedRow $costs[$id] $year
        $unitsScale = [decimal]1
        if ($id -in @('A','B') -and $year -gt 10) {
            $unitsScale += ($inputs["${id}Volume"] - 1) * ([math]::Min($year-10,9) / 9)
        }
        $hardware = $units[1] * $units[2] * $unitsScale
        $committed = $units[3] * $units[4] * $unitsScale
        $usage = $units[5] * $units[6] * $unitsScale
        $research = $units[7] * $units[8]
        $support = $units[9] * $units[10] * $unitsScale
        $priceScale = [decimal]1
        if ($id -in @('A','B') -and $year -gt 10) {
            $priceScale = 1 + ($inputs.CommercialPrice - 1) * ([math]::Min([decimal]($year-10),[decimal]9) / 9)
            $hardware *= $priceScale
            $committed *= $priceScale
            $usage *= $priceScale
            $support *= $priceScale
        }
        if ($year -eq 1) {
            $p1FullRevenue = $hardware + ($committed + $usage + $research + $support) * $inputs.P1CloudResearch
            $committed = $committed * $inputs.P1CloudResearch * $nextFiscalFraction + $historicalQ4RevenueSplit[0] * $q4Stub
            $usage *= $inputs.P1CloudResearch * $nextFiscalFraction
            $research = $research * $inputs.P1CloudResearch * $nextFiscalFraction + ($q4Revenue - $historicalQ4RevenueSplit[0]) * $q4Stub
            $support *= $inputs.P1CloudResearch * $nextFiscalFraction
            # Blend 2026 Q4 normalized quarterly expense and 2027 full-year budgets.
            $cost[5] = $cost[5] * $nextFiscalFraction + [decimal]64 * $q4Stub
            $cost[6] = $cost[6] * $nextFiscalFraction + [decimal]10.9 * $q4Stub
            $cost[7] = $cost[7] * $nextFiscalFraction + [decimal]15 * $q4Stub
            $cost[8] = $cost[8] * $nextFiscalFraction + [decimal]37.239 * $q4Stub
        }
        $access = $committed + $usage
        $revenue = $hardware + $access + $research + $support
        $scaleCore = 1 + ($inputs.EarlyCoreCost - 1) * [math]::Max([decimal]0, (6 - $year) / [decimal]5)
        $scaleSbc = 1 + ($inputs.EarlySbc - 1) * [math]::Max([decimal]0, (6 - $year) / [decimal]5)
        # Changing realized prices alone keeps physical quantities and their costs fixed.
        $costOfSales = ($hardware*$cost[1] + $access*$cost[2] + $support*$cost[4]) / $priceScale + $research*$cost[3]
        $rd = $cost[5] * $scaleCore
        $selling = $cost[6] * $scaleCore
        $administration = $cost[7] * $scaleCore
        $sbc = $cost[8] * $scaleSbc
        if ($id -in @('A','B') -and $year -gt 10) {
            # Flexible R&D, sales, admin and SBC follow half the commercial unit change.
            $capacityStaffFactor = 1 + ($unitsScale - 1) / 2
            $rd *= $capacityStaffFactor
            $selling *= $capacityStaffFactor
            $administration *= $capacityStaffFactor
            $sbc *= $capacityStaffFactor
        }
        $marginShift = $inputs.NicheMargin
        if ($id -in @('A','B')) { $marginShift = $inputs["${id}Margin"] }
        $costOfSales -= $revenue * $marginShift * [math]::Max([decimal]0,($year-3)/[decimal]($case.Periods-3))
        $capacity = ($units[5] + $units[3] * $reservedCapacityPerAccount) * $unitsScale
        $newFleet = [math]::Max([decimal]0,$capacity - $previousCapacity) / $billableCapacityPerMachine * $ownedCapacityShare * $cost[10]
        $capex = ($cost[9] + $state.Ppe * $maintenanceRate + $newFleet) * $inputs.CapitalCost
        $software = $revenue * $cost[11]
        $tangibleDep = $state.Ppe * $depreciationRate + $capex * $depreciationRate / 2
        $amort = $state.Intangible * $intangiblesAmortRate + $software * $intangiblesAmortRate / 2
        $da = $tangibleDep + $amort
        $wcAssets = ($hardware * [decimal]0.29 + $access * [decimal]0.12 + ($research+$support) * [decimal]0.17 + $rd * [decimal]0.10) * $inputs.WorkingCapital
        $wcLiab = ($hardware * [decimal]0.17 + $access * [decimal]0.16 + ($research+$support) * [decimal]0.14 + ($rd+$selling+$administration) * [decimal]0.13) * $inputs.WorkingCapital
        $ebit = $revenue - $costOfSales - $rd - $selling - $administration - $sbc - $da

        if ($HoldRatios -and $year -gt $case.Prefade) {
            $anchor = $rows[$case.Prefade-1]
            $capex = $revenue * $anchor.Capex / $anchor.Revenue
            $da = $revenue * $anchor.DA / $anchor.Revenue
            $amort = [math]::Min($amort,$da)
            $tangibleDep = $da - $amort
            $wcAssets = $revenue * $anchor.WcAssets / $anchor.Revenue
            $wcLiab = $revenue * $anchor.WcLiab / $anchor.Revenue
            $ebit = $revenue * $anchor.Margin
            $costOfSales = $revenue - $rd - $selling - $administration - $sbc - $da - $ebit
        }

        $leaseCollection = [math]::Min($oldLeaseAnnualReceipt,$state.CustomerLease)
        $newWc = $wcAssets - $wcLiab
        $deltaWc = $newWc - ($state.WcAssets - $state.WcLiab) - $leaseCollection
        $supplyInvestment = [decimal]0
        if ($id -eq 'A' -and $year -eq 2) { $supplyInvestment = [decimal]20 }
        $otherInvestment = $software + $supplyInvestment + $netOperatingLeaseChange
        $netInvestment = $capex - $da + $deltaWc + $otherInvestment
        $interest = $state.Debt * $inputs.DebtCoupon
        $borrow = $opening.L * $netInvestment
        if ($NoNewDebt) { $borrow = [decimal]0 }
        $borrow = [math]::Max(-$state.Debt,$borrow)
        $pretax = $ebit - $interest
        $tax = Get-Tax $pretax $ukLoss $usLoss $inputs
        $ukLoss = $tax.Uk
        $usLoss = $tax.Us
        $ni = $pretax - $tax.Cash
        $cashFlow = $ni - $netInvestment + $borrow

        $state.Ppe += $capex - $tangibleDep
        $writeDown = [math]::Min($state.Ppe,[decimal]$retirements[$id][$year] * $inputs.RetireCapacity)
        $state.Ppe -= $writeDown
        $state.Intangible += $software - $amort
        $state.WcAssets = $wcAssets
        $state.WcLiab = $wcLiab
        $state.CustomerLease -= $leaseCollection
        $state.Other += $supplyInvestment + $netOperatingLeaseChange
        $state.Debt += $borrow
        $state.Equity += $ni - $cashFlow - $writeDown
        $grossAssets = $state.Cash + $wcAssets + $state.Ppe + $state.Intangible + $state.Goodwill + $state.Rou + $state.CustomerLease + $state.Other
        $liabilities = $wcLiab + $state.OperatingLease + $state.Debt
        if ([math]::Abs($grossAssets - $liabilities - $state.Equity) -gt [decimal]0.000001) {
            throw "Unbalanced scenario $id period $year"
        }
        $discount /= 1 + $rate
        $pv += $cashFlow * $discount
        $netSupport -= $cashFlow
        $maximumSupport = [math]::Max($maximumSupport,$netSupport)
        $growth = if ($year -gt 1) { $revenue / $previousRevenue - 1 } else { [decimal]0 }
        $rows.Add([pscustomobject][ordered]@{
            ID=$id; Period=$year; Year=$valuationDate.Year+$year; Hardware=$hardware; Committed=$committed; Usage=$usage
            Research=$research; Support=$support; Revenue=$revenue; Growth=$growth; Direct=$costOfSales; RD=$rd
            Sales=$selling; Admin=$administration; SBC=$sbc; DA=$da; EBIT=$ebit; Margin=$ebit/$revenue
            Interest=$interest; Tax=$tax.Cash; NI=$ni; Capex=$capex; WCInvestment=$deltaWc; OtherInvestment=$otherInvestment; WriteDown=$writeDown
            NetInvestment=$netInvestment; Borrow=$borrow; OwnerCF=$cashFlow; PV=$cashFlow*$discount; Cash=$state.Cash
            WcAssets=$wcAssets; WcLiab=$wcLiab; NetWC=$newWc; Ppe=$state.Ppe; Intangibles=$state.Intangible
            Goodwill=$state.Goodwill; Rou=$state.Rou; OperatingLease=$state.OperatingLease
            CustomerLease=$state.CustomerLease; OtherAssets=$state.Other; Debt=$state.Debt; Equity=$state.Equity
            Assets=$grossAssets; Liabilities=$liabilities; UsNol=$usLoss; UkNol=$ukLoss
        })
        $previousCapacity = $capacity
        $previousRevenue = $revenue
    }

    $last = $rows[$rows.Count-1]
    $g = $inputs.Growth
    $R = $rate
    $terminalRevenue = $last.Revenue * (1+$g)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalInterest = $last.Debt * $inputs.DebtCoupon
    $terminalTax = Get-Tax ($terminalEbit-$terminalInterest) 0 0 $inputs -Terminal
    $terminalNopat = $terminalEbit - (Get-Tax $terminalEbit 0 0 $inputs -Terminal).Cash
    $terminalNi = $terminalEbit - $terminalInterest - $terminalTax.Cash
    $terminalInvestment = $g / $R * $terminalNopat
    $terminalBorrow = $opening.L * $terminalInvestment
    if ($NoNewDebt) { $terminalBorrow = [decimal]0 }
    $terminalBorrow = [math]::Max(-$last.Debt,$terminalBorrow)
    $terminalCashFlow = $terminalNi - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCashFlow / ($rate-$g)
    $terminalCapex = $terminalInvestment + $last.DA * (1+$g) - $last.NetWC * $g - $last.OtherInvestment * (1+$g)
    $pvTerminal = $terminalValue * $discount
    # Value the pre-existing contingent right separately if a stress case credits it.
    # DOC shares are already in the denominator. Only eligible-use cash enters this PV.
    $awardPv = [decimal]0
    if ($inputs.AwardUse -gt 0) {
        $awardPv = [decimal]56 * (Get-DiscountFactor $rate 1)
        if ($id -in @('A','B')) {
            $awardPv += [decimal]32 * (Get-DiscountFactor $rate 2) + [decimal]12 * (Get-DiscountFactor $rate 3)
        }
        $awardPv *= $inputs.AwardUse
    }
    $rawEquity = $opening.Excess + $pv + $pvTerminal + $awardPv
    [pscustomobject]@{
        ID=$id; Raw=$rawEquity/$shareCount; Value=[math]::Max([decimal]0,$rawEquity)/$shareCount; RawEquity=$rawEquity
        Rows=$rows; PvPeriods=$pv; PvTerminal=$pvTerminal; Last=$last; TerminalRevenue=$terminalRevenue
        TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalNI=$terminalNi; TerminalInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalCF=$terminalCashFlow; TerminalCapex=$terminalCapex; TV=$terminalValue
        P1CY27=$p1FullRevenue; PeakCumulativeNeed=$maximumSupport; R=$R; ReinvestmentRate=$g/$R
    }
}

function Get-Weighted($inputs, [decimal] $rate) {
    $value = [decimal]0
    foreach ($id in $outcomes.Keys) {
        $value += $outcomes[$id].Probability * (Get-Scenario $id $inputs $rate).Value
    }
    return $value
}

if ([decimal]::Round(100 * (Get-DiscountFactor ([decimal]0.1) 2),6) -ne [decimal]82.644628) { throw 'Discount check failed' }
if ($PSBoundParameters.ContainsKey('InputName')) {
    if (-not $settings.Contains($InputName)) { throw "Unknown input $InputName" }
    $settings[$InputName] = $InputValue
}
$rate = $treasury + $erp
$opening = Get-Opening $settings
$capital25 = [decimal]$filed.Fy25Assets - [decimal]$filed.Fy25Cash + $settings.MinimumCash - [decimal]$filed.Fy25OpLiab
$capital24 = [decimal]$filed.Fy24Assets - [decimal]$filed.Fy24Cash + $settings.MinimumCash - [decimal]$filed.Fy24OpLiab
Write-Output ('Decimal check=82.644628; r={0:P2}; L={1:P6}; excess={2:F3}; cash={3:F3}; predate interest={4:F3}; latest IC={5:F3}; 2024/2025 IC={6:F3}/{7:F3}; 2024/2025 historical end-IC ROIC={8:P2}/{9:P2}' -f $rate,$opening.L,$opening.Excess,$opening.CashAtDate,$opening.AccruedBeforeDate,$opening.LatestCapital,$capital24,$capital25,([decimal]$filed.Fy24Ebit/$capital24),([decimal]$filed.Fy25Ebit/$capital25))
Write-Output ('Opening | Cash {0:F3} | WC assets {1:F3} | WC liabilities {2:F3} | PPE {3:F3} | Intangibles {4:F3} | Goodwill {5:F3} | ROU {6:F3} | Operating lease {7:F3} | Customer lease {8:F3} | Other {9:F3} | Debt {10:F3} | Equity {11:F3}' -f $opening.Cash,$opening.WcAssets,$opening.WcLiab,$opening.Ppe,$opening.Intangible,$opening.Goodwill,$opening.Rou,$opening.OperatingLease,$opening.CustomerLease,$opening.Other,$opening.Debt,$opening.Equity)

$total = [decimal]0
$probability = [decimal]0
foreach ($id in $outcomes.Keys) {
    $scenario = Get-Scenario $id $settings $rate
    $probability += $outcomes[$id].Probability
    $total += $scenario.Value * $outcomes[$id].Probability
    $lower = Get-Scenario $id $settings ($rate-[decimal]0.01)
    $higher = Get-Scenario $id $settings ($rate+[decimal]0.01)
    $unleveredNew = Get-Scenario $id $settings $rate -NoNewDebt
    $held = Get-Scenario $id $settings $rate -HoldRatios
    Write-Output ('{0} | Pr={1:P0} | raw equity={2:F3} | raw per share={3:F3} | floored={4:F3} | minus={5:F3} | plus={6:F3} | no new debt={7:F3} | pre-fade held={8:F3}' -f $id,$outcomes[$id].Probability,$scenario.RawEquity,$scenario.Raw,$scenario.Value,$lower.Value,$higher.Value,$unleveredNew.Value,$held.Value)
    if ($id -eq 'E') {
        Write-Output ('E recovery residual undiscounted={0:F3}' -f $scenario.Recovery)
        continue
    }
    Write-Output ('{0} | P1={1:F3} | CY27={2:F3} | P5={3:F3} | P10={4:F3} | last revenue={5:F3} | last growth={6:P2} | last margin={7:P2} | peak nominal owner need={8:F3} | PV periods={9:F3} | PV terminal={10:F3}' -f $id,$scenario.Rows[0].Revenue,$scenario.P1CY27,$scenario.Rows[4].Revenue,$scenario.Rows[9].Revenue,$scenario.Last.Revenue,$scenario.Last.Growth,$scenario.Last.Margin,$scenario.PeakCumulativeNeed,$scenario.PvPeriods,$scenario.PvTerminal)
    Write-Output ('{0} | P5 deviation={1:P3} | P10 deviation={2:P3} | peak need above opening excess={3:F3} | net cash before terminal={4:F3} | ending NOLs UK/US={5:F3}/{6:F3} | sensitivities raw per share={7:F3}/{8:F3}/{9:F3}/{10:F3}' -f $id,($scenario.Rows[4].Revenue/[decimal]$outcomes[$id].P5-1),($scenario.Rows[9].Revenue/[decimal]$outcomes[$id].P10-1),([math]::Max([decimal]0,$scenario.PeakCumulativeNeed-$opening.Excess)),($scenario.PvPeriods+$opening.Excess),$scenario.Last.UkNol,$scenario.Last.UsNol,$lower.Raw,$higher.Raw,$unleveredNew.Raw,$held.Raw)
    Write-Output ('{0} TV | R={1:P2} | RI={2:P4} | revenue={3:F3} | EBIT={4:F3} | NOPAT={5:F3} | NI={6:F3} | investment={7:F3} | borrow={8:F3} | CF={9:F3} | TV={10:F3} | implied capex={11:F3}' -f $id,$scenario.R,$scenario.ReinvestmentRate,$scenario.TerminalRevenue,$scenario.TerminalEbit,$scenario.TerminalNopat,$scenario.TerminalNI,$scenario.TerminalInvestment,$scenario.TerminalBorrow,$scenario.TerminalCF,$scenario.TV,$scenario.TerminalCapex)
    if ($Detailed) {
        $scenario.Rows | ConvertTo-Csv -NoTypeInformation | Write-Output
    }
}
if ($probability -ne 1) { throw 'Probabilities must sum to 1' }
Write-Output ('Weighted value={0:F4}' -f $total)

if ($Ranges) {
    $results = foreach ($name in $bounds.Keys) {
        $low = [decimal]$bounds[$name][0]
        $high = [decimal]$bounds[$name][1]
        $test = $settings.Clone()
        $test[$name] = $low
        $lowValue = Get-Weighted $test $rate
        $test[$name] = $high
        $highValue = Get-Weighted $test $rate
        [pscustomobject]@{ Name=$name; Low=$low; High=$high; LowValue=$lowValue; HighValue=$highValue; Spread=[math]::Abs($lowValue-$highValue) }
    }
    foreach ($result in ($results | Sort-Object Spread -Descending)) {
        Write-Output ('{0} | {1} to {2} | {3:F4} to {4:F4} | spread {5:F4}' -f $result.Name,$result.Low,$result.High,$result.LowValue,$result.HighValue,$result.Spread)
    }
}
