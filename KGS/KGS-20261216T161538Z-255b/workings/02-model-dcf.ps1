param([switch]$Export, [switch]$SkipScreen, [switch]$EvidenceReruns)
$ErrorActionPreference = 'Stop'

# USD millions, millions of shares and compressor HP, MW for power, decimals for rates.
$cfg = @{
    Treasury = 0.0484; ERP = 0.0462; ValuationDate = '2026-12-16'; Shares = 102.295475
    G = 0.030; MinCash = 40; FederalTax = 0.21; StateCashTax = 0.035; BookTax = 0.25
    OpeningNol = 1700; OpeningInterestCarry = 375; StateNolProxy = 125; BonusTiming = 0.35
    DebtRateEarly = 0.063; DebtRateRefi = 0.068; DebtRateDisplacement = 0.072
    CompressionPriceShift = 0; CompressionUnitOpex = 72; CompressionBuild = 1175
    CompressionReplacement = 0.023; OverhaulPerHp = 18.5
    PowerBuild = 1.40; PowerOpexPerActiveMw = 0.125; PermanentPowerGrowth = 1.00
    PowerReplacement = 0.043; WorkingCapitalDaysShift = 0
    DepreciationRate = 0.063; FixedOverhead = 82; BridgePowerGrowth = 1.00
    PayoutRate = 0.51; CommonSharesBasic = 101.377475
    Q4CFO = 170; Q4CashCapex = 215; Q4DA = 76; Q4Amortization = 4.994
    Q4Compression = 325; Q4Power = 37; Q4Other = 31
    Q4NetBorrowingMax = 100; Q4Days = 92; ElapsedQ4Days = 77
    OpeningCapitalDeposits = 65; Settlement = 2.400016
    OtherOperatingReserve = 14.804; ExistingHedge = 19.155
    DefaultPlantRecovery = 0.54; BorrowingCeiling = 4.75
}
$reported = @{
    Cash = 86.949; Debt = 2817.476; FinanceLeaseDebt = 47.386; Equity = 2198.558
    AR = 291.946; Inventory = 113.033; ContractAssets = 14.197; Prepaids = 20.887
    AP = 128.944; Accrued = 161.744; AccruedInterest = 77.998
    ContractLiabilities = 110.879; CurrentLeases = 7.605; CapexPayable = 58.7
    PPENet = 4049.228; FinanceROU = 46.362; Intangibles = 184.746; Goodwill = 747.507
    OperatingROU = 24.214; OpLeaseDebt = 31.751; DeferredTax = 178.899; OtherLiabilities = 1.977
}
$probabilities = [ordered]@{ A = 0.45; B = 0.30; C = 0.15; D = 0.08; E = 0.02 }
$names = @{ A = 'Grid Handoff'; B = 'Lasting Baseload'; C = 'Compression Displacement'; D = 'Baseload Amid Displacement'; E = 'Funding Restructuring' }
$revenueAnchors = @{ A = @(2100,2650); B = @(2750,4050); C = @(1650,1850); D = @(2300,3250) }

# Calendar 2027–2036 drivers. Valuation years contain the last 15 days of the preceding calendar year.
$path = @{
    CompressionHP = @(4.69,4.79,4.81,4.95,5.25,5.55,5.95,6.40,6.74,6.87)
    CompressionUse = @(.977,.978,.885,.914,.959,.959,.950,.945,.943,.940)
    CompressionFee = @(24.55,25.35,23.50,24.80,26.50,27.10,27.40,27.50,27.00,27.10)
    DisplacedHP = @(4.69,4.79,4.81,4.88,4.90,4.95,5.03,5.16,5.38,5.44)
    DisplacedUse = @(.977,.978,.885,.861,.840,.840,.850,.860,.874,.878)
    DisplacedFee = @(24.55,25.35,23.50,23.10,23.20,23.27,23.37,23.51,23.55,23.62)
    BridgeMW = @(630,875,1110,1170,860,805,800,805,820,840)
    BridgeUse = @(.89,.89,.88,.83,.73,.75,.77,.80,.82,.83)
    BridgeFee = @(442,450,453,447,417,415,414,415,418,421)
    BaseloadMW = @(630,1030,1510,1920,2190,2650,3080,3470,3810,4000)
    BaseloadUse = @(.89,.90,.90,.90,.91,.91,.90,.90,.89,.91)
    BaseloadFee = @(442,460,465,467,466,461,454,450,444,442)
    OtherJobs = @(360,370,330,345,352,375,405,423,438,453)
    DisplacedJobs = @(360,370,330,335,342,343,345,347,349,351)
    OtherFee = @(.420,.427,.427,.430,.430,.431,.433,.435,.436,.440)
    CalendarAmortization = @(19.976,19.976,18.685,16.714,15.7,15.5,15.3,15.2,14.9,14.5)
}

# Ex ante bounds, with evidence and directions documented in 02-model-evidence-plan.md.
$initialInputs = @{ CompressionBuild=1125; PowerBuild=1.50; PowerOpexPerActiveMw=0.113 }
$bounds = [ordered]@{
    CompressionPriceShift = @(-1.80, 1.25); CompressionUnitOpex = @(66, 84)
    CompressionBuild = @(900, 1450); CompressionReplacement = @(.017,.031)
    PowerBuild = @(1.05, 2.20); PowerOpexPerActiveMw = @(.096,.158)
    PermanentPowerGrowth = @(.72, 1.18); G = @(.022,.037)
    DebtRateRefi = @(.060,.082); WorkingCapitalDaysShift = @(-8, 16)
    OpeningNol = @(1250,1780); MinCash = @(15,65); DefaultPlantRecovery = @(.42,.75)
    DepreciationRate = @(.058,.070); FixedOverhead = @(73,99); BookTax = @(.235,.273)
    OverhaulPerHp = @(16,23); PowerReplacement = @(.035,.053); BridgePowerGrowth = @(.72,1.22)
}

function Mix([decimal]$previous, [decimal]$current) {
    return ($previous * 15 + $current * 350) / 365
}

function Positive([decimal]$number) {
    if ($number -gt 0) { return $number }
    return [decimal]0
}

function Smaller([decimal]$left, [decimal]$right) {
    if ($left -lt $right) { return $left }
    return $right
}

function Get-ValuationOpening($c) {
    $elapsed = [decimal]$c.ElapsedQ4Days / [decimal]$c.Q4Days
    $preDateDividend = [decimal]$c.PayoutRate * [decimal]$c.CommonSharesBasic
    $cashBeforeFinancing = [decimal]$reported.Cash + $elapsed * ([decimal]$c.Q4CFO - [decimal]$c.Q4CashCapex) - $preDateDividend
    $draw = Smaller $c.Q4NetBorrowingMax (Positive ([decimal]$c.MinCash - $cashBeforeFinancing))
    $cash = $cashBeforeFinancing + $draw
    $excess = Positive ($cash - [decimal]$c.MinCash)
    $reportedDebt = [decimal]$reported.Debt + [decimal]$reported.FinanceLeaseDebt
    $reportedCapital = $reportedDebt + [decimal]$reported.Equity - (Positive ([decimal]$reported.Cash - [decimal]$c.MinCash))
    $operatingPayables = [decimal]$reported.AP + [decimal]$reported.Accrued - [decimal]$reported.AccruedInterest - [decimal]$reported.CurrentLeases - [decimal]$reported.CapexPayable
    $currentAssets = [decimal]$reported.AR + [decimal]$reported.Inventory + [decimal]$reported.ContractAssets + [decimal]$reported.Prepaids
    $workingCapital = $currentAssets - $operatingPayables - [decimal]$reported.ContractLiabilities
    # No pretended December balance sheet. Net Q4 cash applied before the date, with a hold on undocumented WC movements.
    $openingPlant = [decimal]$reported.PPENet + [decimal]$reported.FinanceROU - [decimal]$c.OpeningCapitalDeposits + $elapsed * ([decimal]$c.Q4CashCapex - [decimal]$c.Q4DA + [decimal]$c.Q4Amortization)
    $openingIntangibles = [decimal]$reported.Intangibles - $elapsed * [decimal]$c.Q4Amortization
    $financeAndOtherAssets = [decimal]$c.ExistingHedge + [decimal]$c.OtherOperatingReserve
    $financeAndOtherLiabs = [decimal]$reported.AccruedInterest + [decimal]$reported.OtherLiabilities
    return @{
        L = $reportedDebt / $reportedCapital; Capital = $reportedCapital; Debt = $reportedDebt + $draw
        Cash = $cash - $excess; Excess = $excess; Draw = $draw; Dividend = $preDateDividend
        Plant = $openingPlant; Intangibles = $openingIntangibles; WC = $workingCapital; CapPay = [decimal]$reported.CapexPayable
        Dep = [decimal]$c.OpeningCapitalDeposits; DTL = [decimal]$reported.DeferredTax
        FixedAssets = [decimal]$reported.Goodwill + [decimal]$reported.OperatingROU + $financeAndOtherAssets
        FixedLiabs = [decimal]$reported.OpLeaseDebt + $financeAndOtherLiabs
    }
}

function Get-CalendarDrivers([string]$id, $c) {
    $displacement = $id -in 'C','D'
    $baseload = $id -in 'B','D'
    $hp = $path.CompressionHP; $compUse = $path.CompressionUse; $compFee = $path.CompressionFee; $jobs = $path.OtherJobs
    $mw = $path.BridgeMW; $powerUse = $path.BridgeUse; $powerFee = $path.BridgeFee
    if ($displacement) { $hp = $path.DisplacedHP; $compUse = $path.DisplacedUse; $compFee = $path.DisplacedFee; $jobs = $path.DisplacedJobs }
    if ($baseload) { $mw = $path.BaseloadMW; $powerUse = $path.BaseloadUse; $powerFee = $path.BaseloadFee }
    for ($i = 0; $i -lt 10; $i++) {
        $installed = [decimal]$hp[$i]
        $active = $installed * [decimal]$compUse[$i]
        $fee = [decimal]$compFee[$i] + [decimal]$c.CompressionPriceShift * ([decimal]$i / 9)
        $billedMw = [decimal]$mw[$i]
        if ($baseload) {
            $billedMw = [decimal]630 + ($billedMw - 630) * [decimal]$c.PermanentPowerGrowth
        } else {
            $billedMw = [decimal]630 + ($billedMw - 630) * [decimal]$c.BridgePowerGrowth
        }
        $powerFeePerMw = [decimal]$powerFee[$i]
        [pscustomobject]@{
            HP = $installed; ActiveHP = $active; CompFee = $fee; Compression = $active * $fee * 12
            ActiveMW = $billedMw; PowerFee = $powerFeePerMw; InstalledMW = $billedMw / [decimal]$powerUse[$i]
            Power = $billedMw * $powerFeePerMw / 1000
            Jobs = [decimal]$jobs[$i]; Other = [decimal]$jobs[$i] * [decimal]$path.OtherFee[$i]
        }
    }
}

function Get-OperatingForecast([string]$id, $c, $opening, [bool]$holdRatios, [bool]$noBorrowing) {
    $d = @(Get-CalendarDrivers $id $c)
    $displacement = $id -in 'C','D'
    $baseload = $id -in 'B','D'
    $debt = $opening.Debt; $plant = $opening.Plant; $intangible = $opening.Intangibles
    $wc = $opening.WC; $capitalDeposit = $opening.Dep; $capPay = $opening.CapPay; $dtl = $opening.DTL
    $equity = $opening.Cash + $plant + $intangible + $wc + $capitalDeposit + $opening.FixedAssets - $debt - $capPay - $dtl - $opening.FixedLiabs
    $nol = [decimal]$c.OpeningNol; $interestCarry = [decimal]$c.OpeningInterestCarry; $stateNol = [decimal]$c.StateNolProxy
    $priorHp = [decimal]4.63; $priorMw = [decimal]425
    $compInflation = [decimal]1; $capitalInflation = [decimal]1; $priorRevenue = [decimal]0
    $baseRatios = $null
    for ($i = 0; $i -lt 10; $i++) {
        $y = $i + 1
        $current = $d[$i]
        if ($i -eq 0) {
            $compression = [decimal]$c.Q4Compression * 15 / 92 + $current.Compression * 350 / 365
            $power = [decimal]$c.Q4Power * 15 / 92 + $current.Power * 350 / 365
            $other = [decimal]$c.Q4Other * 15 / 92 + $current.Other * 350 / 365
            $activeHP = Mix 4.54 $current.ActiveHP
            $activeMW = Mix 390 $current.ActiveMW
        } else {
            $previous = $d[$i - 1]
            $compression = Mix $previous.Compression $current.Compression
            $power = Mix $previous.Power $current.Power
            $other = Mix $previous.Other $current.Other
            $activeHP = Mix $previous.ActiveHP $current.ActiveHP
            $activeMW = Mix $previous.ActiveMW $current.ActiveMW
        }
        $revenue = $compression + $power + $other
        $compInflation *= [decimal]1.018
        $capitalInflation *= [decimal]1.020
        $compLabor = $activeHP * [decimal]$c.CompressionUnitOpex * [decimal]0.54 * $compInflation
        $compParts = $activeHP * [decimal]$c.CompressionUnitOpex * [decimal]0.46 * $compInflation
        $unbilledHP = Positive ($current.HP - $activeHP)
        $compNetwork = (56 + $unbilledHP * 26 + (Positive ($current.HP - [decimal]4.6)) * 12) * $compInflation
        $utilizationPressure = [decimal]0
        if ($i -ge 5) { $utilizationPressure = [decimal]($i-4) * [decimal]1.25 * $activeHP }
        if ($displacement -and $i -ge 3) { $utilizationPressure += [decimal]5.5 * $activeHP }
        $compDirect = $compLabor + $compParts + $compNetwork + $utilizationPressure
        $powerDirect = $activeMW * [decimal]$c.PowerOpexPerActiveMw * $compInflation + (Positive ($current.InstalledMW - $activeMW)) * [decimal]0.125 + 5 + $power * [decimal]0.030
        $jobMargin = [decimal]0.13
        if ($y -eq 3 -or ($displacement -and $y -ge 4)) { $jobMargin = [decimal]0.115 }
        $otherDirect = $other * (1 - $jobMargin)
        $sbc = 14 * $compInflation + $revenue * [decimal]0.010
        $cashOverhead = [decimal]$c.FixedOverhead * $compInflation + [decimal]0.030 * $revenue
        $overhaul = $current.HP * [decimal]$c.OverhaulPerHp * $capitalInflation
        $compGrowth = (Positive ($current.HP - $priorHp)) * [decimal]$c.CompressionBuild * $capitalInflation
        $compReplacement = $priorHp * [decimal]$c.CompressionReplacement * [decimal]$c.CompressionBuild * $capitalInflation
        $powerGrowth = (Positive ($current.InstalledMW - $priorMw)) * [decimal]$c.PowerBuild * $capitalInflation
        $powerSustain = $priorMw * ([decimal]$c.PowerReplacement * [decimal]$c.PowerBuild + [decimal]0.026) * $capitalInflation
        $otherCapex = 27 * $capitalInflation + $revenue * [decimal]0.008
        $grossCapex = $overhaul + $compGrowth + $compReplacement + $powerGrowth + $powerSustain + $otherCapex
        # Fifteen days of remaining FY26 physical investment precede the bulk of FY27 and stay in period 1.
        if ($i -eq 0) { $grossCapex = $grossCapex * 350 / 365 + [decimal]$c.Q4CashCapex * 15 / 92 }
        $nextCapPay = $grossCapex * [decimal]0.075
        $capex = $grossCapex - ($nextCapPay - $capPay)
        $calendarAmortization = [decimal]$path.CalendarAmortization[$i]
        if ($i -eq 0) {
            $amortization = Smaller $intangible ([decimal]$c.Q4Amortization*15/92 + $calendarAmortization*350/365)
        } else {
            $amortization = Smaller $intangible (Mix $path.CalendarAmortization[$i-1] $calendarAmortization)
        }
        $assetDepreciation = $plant * [decimal]$c.DepreciationRate + $grossCapex * [decimal]0.021
        $da = $assetDepreciation + $amortization
        $ebit = $revenue - $compDirect - $powerDirect - $otherDirect - $cashOverhead - $sbc - $da
        $ar = ($compression*59 + $power*66 + $other*72 + $revenue*[decimal]$c.WorkingCapitalDaysShift)/365
        $inventory = $current.HP * [decimal]20.5 * $capitalInflation + $current.InstalledMW * [decimal]0.039 * $capitalInflation
        $contractAssets = $other * [decimal]0.09 + $power * [decimal]0.03
        $prepaids = $revenue * [decimal]0.014
        $suppliersAndAccrued = ($compDirect + $powerDirect + $otherDirect) * [decimal]0.175 + $cashOverhead * [decimal]0.19
        $customerAdvances = $compression * [decimal]0.058 + $power * [decimal]0.065 + $other * [decimal]0.055
        $nextWc = $ar + $inventory + $contractAssets + $prepaids - $suppliersAndAccrued - $customerAdvances
        if ($i -lt 9) { $nextMw = $d[$i+1].InstalledMW } else { $nextMw = $current.InstalledMW * (1 + [decimal]$c.G) }
        $nextDeposit = (Positive ($nextMw - $current.InstalledMW)) * [decimal]$c.PowerBuild * $capitalInflation * [decimal]0.23 + 16
        if ($y -eq 2) { $baseRatios = @{ EBIT = $ebit/$revenue; CAPEX = $capex/$revenue; DA = $da/$revenue; WC = $nextWc/$revenue } }
        if ($holdRatios -and $y -gt 2) {
            $ebit = $revenue * $baseRatios.EBIT
            $da = $revenue * $baseRatios.DA
            $assetDepreciation = $da - $amortization
            $capex = $revenue * $baseRatios.CAPEX
            $grossCapex = $capex + $nextCapPay - $capPay
            $fixedWc = $revenue * $baseRatios.WC
            $ar += $fixedWc - $nextWc
            $nextWc = $fixedWc
        }
        $rate = [decimal]$c.DebtRateEarly
        if ($y -ge 5) {
            $rate = [decimal]$c.DebtRateRefi
            if ($displacement) { $rate += [decimal]$c.DebtRateDisplacement - [decimal]0.068 }
        }
        $interest = $debt * $rate
        $oneTime = [decimal]0
        if ($y -eq 1) { $oneTime = [decimal]$c.Settlement }
        $pretax = $ebit - $interest
        $limit = Positive (($ebit + $da) * [decimal]0.30)
        $allowedInterest = Smaller $interest $limit
        $carryUsed = Smaller $interestCarry (Positive ($limit - $allowedInterest))
        $interestCarry += $interest - $allowedInterest - $carryUsed
        $taxTiming = [decimal]$c.BonusTiming * ($grossCapex - $assetDepreciation)
        $federalBase = $ebit - $allowedInterest - $carryUsed - $taxTiming
        $nolUsed = Smaller $nol ((Positive $federalBase) * [decimal]0.80)
        $nol = $nol - $nolUsed + (Positive (-$federalBase))
        $stateBase = Positive $pretax
        $stateNolUsed = Smaller $stateNol ($stateBase * [decimal]0.5)
        $stateNol -= $stateNolUsed
        $cashTax = (Positive ($federalBase - $nolUsed)) * [decimal]$c.FederalTax + ($stateBase-$stateNolUsed) * [decimal]$c.StateCashTax
        $bookTax = $pretax * [decimal]$c.BookTax
        $bookNet = $pretax - $bookTax
        $ownerNet = $pretax - $cashTax
        $deltaWC = $nextWc - $wc
        $deltaOther = $nextDeposit - $capitalDeposit
        $netInvestment = $capex - $da + $deltaWC + $deltaOther
        $netBorrowing = Smaller ($opening.L * $netInvestment) ([decimal]$c.BorrowingCeiling * ($ebit + $da) - $debt)
        if ($noBorrowing) { $netBorrowing = [decimal]0 }
        $ownerCash = $ownerNet - $netInvestment + $netBorrowing - $oneTime
        $openingDebt = $debt
        $debt += $netBorrowing
        $plant += $grossCapex - $assetDepreciation
        $intangible -= $amortization
        $dtl += $bookTax - $cashTax
        $equity += $bookNet - $oneTime - $ownerCash
        $workingLiabilities = $suppliersAndAccrued + $customerAdvances
        $assets = $opening.Cash + $plant + $intangible + $nextWc + $workingLiabilities + $nextDeposit + $opening.FixedAssets
        $liabAndEquity = $debt + $nextCapPay + $dtl + $opening.FixedLiabs + $workingLiabilities + $equity
        if ($assets - $liabAndEquity -gt [decimal]0.000001 -or $liabAndEquity - $assets -gt [decimal]0.000001) { throw "Balance sheet does not balance for $id period $y" }
        $growth = [decimal]0
        if ($priorRevenue -gt 0) { $growth = $revenue / $priorRevenue - 1 }
        [pscustomobject]@{
            ID=$id; Period=$y; Compression=$compression; Power=$power; Other=$other; Revenue=$revenue; Growth=$growth
            ActiveHP=$activeHP; CompFee=$current.CompFee; ActiveMW=$activeMW; PowerFeePerMWYear=$current.PowerFee; Jobs=$current.Jobs
            CompLabor=$compLabor; CompParts=$compParts; CompNetworkAndPressure=$compNetwork+$utilizationPressure; CompDirect=$compDirect
            PowerDirect=$powerDirect; OtherDirect=$otherDirect; Overhead=$cashOverhead; SBC=$sbc; DA=$da; EBIT=$ebit; Margin=$ebit/$revenue
            OpeningDebt=$openingDebt; Interest=$interest; Pretax=$pretax; BookTax=$bookTax; CashTax=$cashTax; BookNet=$bookNet; OwnerNet=$ownerNet
            CompGrowth=$compGrowth; CompReplacement=$compReplacement; Overhaul=$overhaul; PowerGrowth=$powerGrowth; PowerSustain=$powerSustain
            GrossCapex=$grossCapex; Capex=$capex; WCInvestment=$deltaWC; OtherInvestment=$deltaOther; NetInvestment=$netInvestment; Borrowing=$netBorrowing; OneTime=$oneTime; OwnerCash=$ownerCash
            Cash=$opening.Cash; Plant=$plant; Intangibles=$intangible; WC=$nextWc; Deposits=$nextDeposit; FixedAssets=$opening.FixedAssets
            Debt=$debt; CapPay=$nextCapPay; DTL=$dtl; FixedLiabs=$opening.FixedLiabs; Equity=$equity; Assets=$assets; LiabAndEquity=$liabAndEquity
            AR=$ar; Inventory=$inventory; ContractAssets=$contractAssets; Prepaids=$prepaids; SupplierAccrual=$suppliersAndAccrued; CustomerAdvances=$customerAdvances
            FederalNol=$nol; StateNol=$stateNol; InterestCarry=$interestCarry; DebtRate=$rate
        }
        $wc = $nextWc; $capitalDeposit = $nextDeposit; $capPay = $nextCapPay
        $priorHp = $current.HP; $priorMw = $current.InstalledMW; $priorRevenue = $revenue
    }
}

function Get-Value([string]$id, $c, [decimal]$rateShift = 0, [bool]$noBorrowing = $false, [bool]$holdRatios = $false) {
    $opening = Get-ValuationOpening $c
    $rate = [decimal]$c.Treasury + [decimal]$c.ERP + $rateShift
    if ($id -eq 'E') {
        # Onset in period 4. Disposition value and liabilities expressed at the resolution date.
        $fleetValue = [decimal]4800 * [decimal]$c.DefaultPlantRecovery
        $recoveries = $fleetValue + 180 + 40
        $claims = [decimal]3500 + 160
        [decimal]$discount = 1
        for ($i = 0; $i -lt 4; $i++) { $discount *= 1 + $rate }
        $raw = ($recoveries - $claims) / $discount / [decimal]$c.Shares
        return [pscustomobject]@{ ID=$id; Rate=$rate; Value=(Positive $raw); Raw=$raw; Recoveries=$recoveries; Claims=$claims; Rows=@() }
    }
    $rows = @(Get-OperatingForecast $id $c $opening $holdRatios $noBorrowing)
    $last = $rows[-1]
    $g = [decimal]$c.G
    $returnOnNewCapital = $rate
    $terminalSales = $last.Revenue * (1 + $g)
    $terminalEbit = $terminalSales * $last.Margin
    $nopat = $terminalEbit * (1 - [decimal]$c.BookTax)
    $terminalInterest = $last.Debt * $last.DebtRate
    $terminalNet = ($terminalEbit - $terminalInterest) * (1 - [decimal]$c.BookTax)
    $terminalReinvest = $g / $returnOnNewCapital * $nopat
    $terminalBorrow = $opening.L * $terminalReinvest
    if ($noBorrowing) { $terminalBorrow = [decimal]0 }
    $terminalCash = $terminalNet - $terminalReinvest + $terminalBorrow
    $terminalValue = $terminalCash / ($rate - $g)
    # Dated finite carryforwards surviving the explicit periods. Keep the growing perpetuity on fully taxed cash.
    [decimal]$tailNol = $last.FederalNol
    [decimal]$tailInterestCarry = $last.InterestCarry
    [decimal]$tailFactor = 1
    [decimal]$tailShield = 0
    [decimal]$tailEbit = $terminalEbit
    [decimal]$tailDA = $last.DA * (1 + $g)
    [decimal]$tailInterest = $terminalInterest
    for ($year = 1; $year -le 20 -and ($tailNol -gt 0 -or $tailInterestCarry -gt 0); $year++) {
        $tailFactor *= 1 + $rate
        $useCarry = Smaller $tailInterestCarry (Positive (($tailEbit + $tailDA) * [decimal]0.30 - $tailInterest))
        $taxable = Positive ($tailEbit - $tailInterest - $useCarry)
        $useNol = Smaller $tailNol ($taxable * [decimal]0.80)
        $tailNol -= $useNol
        $tailInterestCarry -= $useCarry
        $tailShield += ($useCarry + $useNol) * [decimal]$c.FederalTax / $tailFactor
        $tailEbit *= 1 + $g
        $tailDA *= 1 + $g
        $tailInterest *= 1 + $g
    }
    [decimal]$discount = 1
    [decimal]$pvCash = 0
    foreach ($row in $rows) {
        $discount *= 1 + $rate
        $row | Add-Member -NotePropertyName DiscountDivisor -NotePropertyValue $discount
        $row | Add-Member -NotePropertyName PVCash -NotePropertyValue ($row.OwnerCash / $discount)
        $pvCash += $row.PVCash
    }
    $pvTerminal = $terminalValue / $discount
    $pvTailShield = $tailShield / $discount
    $raw = ($pvCash + $pvTerminal + $pvTailShield + $opening.Excess) / [decimal]$c.Shares
    return [pscustomobject]@{
        ID=$id; Rate=$rate; R=$returnOnNewCapital; Value=(Positive $raw); Raw=$raw; Rows=$rows
        TerminalSales=$terminalSales; TerminalEBIT=$terminalEbit; NOPAT=$nopat; TerminalInterest=$terminalInterest; TerminalNet=$terminalNet
        TerminalInvestment=$terminalReinvest; TerminalBorrowing=$terminalBorrow; TerminalCash=$terminalCash
        TerminalValue=$terminalValue; PvCash=$pvCash; PvTerminal=$pvTerminal; PvTailTaxShield=$pvTailShield; RemainingTailNol=$tailNol
        EquityValue=(Positive ($raw*[decimal]$c.Shares))
    }
}

function Get-Weighted($c) {
    [decimal]$weighted = 0
    foreach ($id in $probabilities.Keys) { $weighted += (Get-Value $id $c).Value * [decimal]$probabilities[$id] }
    return $weighted
}

if (([decimal]0.10 + [decimal]0.20) -ne [decimal]0.30) { throw 'Decimal arithmetic check failed' }
$knownFactor = [decimal]1.10 * [decimal]1.10
if ([decimal]121 / $knownFactor -ne 100) { throw 'Discount factor check failed' }
[decimal]$probabilityCheck = 0
foreach ($p in $probabilities.Values) { $probabilityCheck += [decimal]$p }
if ($probabilityCheck -ne 1) { throw 'Probabilities must add to one' }

$opening = Get-ValuationOpening $cfg
$base = @($probabilities.Keys | ForEach-Object { Get-Value $_ $cfg })
$sizeCheck = foreach ($outcome in $base | Where-Object ID -ne 'E') {
    $anchors = $revenueAnchors[$outcome.ID]
    $deviation5 = $outcome.Rows[4].Revenue/[decimal]$anchors[0] - 1
    $deviation10 = $outcome.Rows[9].Revenue/[decimal]$anchors[1] - 1
    if ($deviation5 -lt -0.25 -or $deviation5 -gt 0.25 -or $deviation10 -lt -0.25 -or $deviation10 -gt 0.25) { throw "Research revenue anchor exceeded for $($outcome.ID)" }
    $lastGrowth = $outcome.Rows[9].Growth
    if ($lastGrowth -lt [decimal]$cfg.G-[decimal]0.02 -or $lastGrowth -gt [decimal]$cfg.G+[decimal]0.02) { throw "Last-year growth does not converge for $($outcome.ID)" }
    [pscustomobject]@{ ID=$outcome.ID; P5Deviation=$deviation5; P10Deviation=$deviation10; P10Growth=$lastGrowth }
}
"Opening: $(($opening | ConvertTo-Json -Compress))"
"Weighted base: $(Get-Weighted $cfg)"
$sizeCheck | Format-Table -AutoSize
$valuation = foreach ($v in $base) {
    $id = $v.ID
    [pscustomobject]@{
        ID=$id; Name=$names[$id]; Probability=$probabilities[$id]; Base=$v.Value; Raw=$v.Raw
        Minus100=(Get-Value $id $cfg ([decimal]-0.01)).Value; Plus100=(Get-Value $id $cfg ([decimal]0.01)).Value
        NoBorrowing=(Get-Value $id $cfg 0 $true).Value; NoFade=(Get-Value $id $cfg 0 $false $true).Value
    }
}
$valuation | Format-Table -AutoSize

$screen = if (!$SkipScreen) {
    foreach ($key in $bounds.Keys) {
        $ends = $bounds[$key]
        $lo = $cfg.Clone(); $lo[$key] = $ends[0]
        $hi = $cfg.Clone(); $hi[$key] = $ends[1]
        $loVal = Get-Weighted $lo; $hiVal = Get-Weighted $hi
        [pscustomobject]@{ Name=$key; Base=$cfg[$key]; Low=$ends[0]; High=$ends[1]; ValueLow=$loVal; ValueHigh=$hiVal; Span=(Positive ($hiVal-$loVal))+(Positive ($loVal-$hiVal)) }
    }
}
$screen = @($screen | Sort-Object Span -Descending)
if (!$SkipScreen) { $screen | Format-Table -AutoSize }

if ($EvidenceReruns) {
    $prior = $cfg.Clone()
    foreach ($key in $initialInputs.Keys) { $prior[$key] = $initialInputs[$key] }
    'Pre-evidence assumptions under the final forecast mechanics:'
    foreach ($id in $probabilities.Keys) {
        $priorVal = Get-Value $id $prior
        [pscustomobject]@{ ID=$id; Before=$priorVal.Value; After=($base | Where-Object ID -eq $id).Value }
    }
    "Before weighted: $(Get-Weighted $prior)"
}

if ($Export) {
    $base.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '02-model-schedules.csv')
    $valuation | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '02-model-values.csv')
    $base | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '02-model-terminal.csv')
    if (!$SkipScreen) { $screen | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '02-model-screen.csv') }
}
