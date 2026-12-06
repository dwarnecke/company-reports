$ErrorActionPreference = 'Stop'

# Sources: Treasury daily par curve, Damodaran November ERP, SARO FY2025 10-K,
# Q3 2026 10-Q, Q3 earnings release, November 16/24 8-Ks, and Model's
# stated driver assumptions. No model schedule or earlier script is imported.
# USD millions and millions of shares. Driver paths are percentages.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$r = $treasury + $erp
$shares = [decimal]319.762148
$weights = [ordered]@{ A = [decimal]0.55; B = [decimal]0.15; C = [decimal]0.25; D = [decimal]0.05 }
$weightsTotal = [decimal]0
foreach ($weight in $weights.Values) { $weightsTotal += $weight }
if ($weightsTotal -ne [decimal]1) { throw 'Probability weights do not sum to one.' }

$cashFloorRate = [decimal]0.02
$cashReserve = [decimal]25
$taxRate = [decimal]0.25
$usFederalTax = [decimal]0.21
$deductibleShare = [decimal]0.30
$usEbitdaShare = [decimal]0.65
$usInterestShare = [decimal]0.80
$maxOldDeduction = [decimal]25
$oldShieldPool = [decimal]50
$preRefiRate = [decimal]0.06
$preRefiFee = [decimal]4

$filed = @{
    SepCash = [decimal]191.329; AR = [decimal]912.770; ContractAssets = [decimal]1335.587
    Inventory = [decimal]752.715; Prepaids = [decimal]34.251; Payables = [decimal]802.342
    Accrued = [decimal]97.470; AccruedEmployees = [decimal]90.511; CustomerAdvances = [decimal]375.485
    PPE = [decimal]604.920; Intangibles = [decimal]1249.521; Goodwill = [decimal]1710.684
    LeaseAsset = [decimal]233.558; OtherAsset = [decimal]7.768; CurrentTaxAR = [decimal]25.173
    DeferredTaxAsset = [decimal]2.832; LeaseLiabilities = [decimal]247.099
    DeferredTaxLiability = [decimal]147.020; CurrentTaxAP = [decimal]16.419
    LongTermTaxAP = [decimal]6.915; OtherLongTermLiability = [decimal]5.851
    Equity = [decimal]2801.163; CarryingDebt = [decimal]2470.833; PrincipalDebt = [decimal]2499.233
    RoundedEarnout = [decimal]5.300; ExactEarnout = [decimal]5.250; SepCapLiability = [decimal]1.727
    NineMonthCFO = [decimal]81.671; NineMonthCapex = [decimal]67.343; NineMonthDisposals = [decimal]1.799
    NineMonthEngine = [decimal]4220.985; NineMonthComp = [decimal]563.014; NineMonthAdjEBITDA = [decimal]657.977
}
$stubInputs = @{
    GuideEngineLow = [decimal]5770; GuideEngineHigh = [decimal]5870
    GuideCompLow = [decimal]755; GuideCompHigh = [decimal]775
    GuideEBITDALow = [decimal]905; GuideEBITDAHigh = [decimal]920
    GuideFCFLow = [decimal]270; GuideFCFHigh = [decimal]300
    PPECharge = [decimal]19; RightsCharge = [decimal]12.1; OtherIntangiblesCharge = [decimal]24.9
    SBC = [decimal]6; RecurringExcluded = [decimal]4; SGA = [decimal]87; Interest = [decimal]41
    Capex = [decimal]30; CfoBeforeValuation = [decimal]0.35
    TermProceeds = [decimal]600; OldRevolverRepaid = [decimal]250
    ASR = [decimal]350; OtherBuybacks = [decimal]10; ClosingFees = [decimal]5
}
$defaultInputs = @{
    Period = 3; AR = [decimal]0.80; ContractAssets = [decimal]0.60
    Inventory = [decimal]0.65; PPE = [decimal]0.60; Intangibles = [decimal]0.30; Costs = [decimal]100
}

$caseInputs = [ordered]@{
    A = @{
        Growth = [decimal]0.026; R = [decimal]0.105; Refinance = [decimal]0.0575
        EngineVolume = '6.5 6.7 5.8 4.8 3.9 3.2 2.5 2.0 1.6 1.2'
        EnginePrice = '2.0 1.8 1.8 1.7 1.7 1.7 1.7 1.6 1.6 1.6'
        CompVolume = '5.5 6.0 5.4 4.6 4.0 3.5 3.0 2.4 1.8 1.4'
        CompPrice = '2.0 2.0 1.9 1.9 1.8 1.8 1.7 1.6 1.6 1.6'
        EngineGross = '15.25 15.40 15.55 15.65 15.68 15.62 15.55 15.48 15.40 15.35'
        CompGross = '30.30 30.60 30.85 31.00 31.00 30.80 30.60 30.40 30.20 30.00'
        SGA = '4.85 4.82 4.80 4.76 4.73 4.72 4.72 4.73 4.74 4.75'
        SBC = '0.30 0.30 0.30 0.30 0.30 0.30 0.30 0.30 0.30 0.30'
        Legacy = '1.42 1.27 1.12 0.97 0.84 0.73 0.61 0.49 0.39 0.30'
        Dep = '1.08 1.10 1.14 1.18 1.23 1.28 1.32 1.35 1.37 1.38'
        License = '0.68 0.69 0.70 0.72 0.73 0.75 0.77 0.78 0.79 0.80'
        Capex = '1.58 1.70 1.77 1.82 1.88 1.93 1.98 2.03 2.07 2.10'
        WC = '24.7 24.6 24.5 24.4 24.4 24.4 24.5 24.5 24.5 24.5'
        Other = '0.65 0.75 0.95 1.10 1.20'
    }
    B = @{
        Growth = [decimal]0.028; R = [decimal]0.125; Refinance = [decimal]0.056
        EngineVolume = '6.5 7.8 7.9 7.0 5.9 4.9 4.0 3.1 2.4 1.7'
        EnginePrice = '2.0 2.0 2.0 2.0 1.9 1.9 1.8 1.8 1.7 1.7'
        CompVolume = '6.5 8.5 9.2 8.6 7.5 6.4 5.2 4.0 3.0 2.3'
        CompPrice = '2.0 2.0 2.0 2.0 2.0 1.9 1.9 1.8 1.8 1.8'
        EngineGross = '15.25 15.58 16.05 16.48 16.75 16.92 16.95 16.91 16.84 16.75'
        CompGross = '30.50 31.20 32.00 32.75 33.25 33.30 33.10 32.80 32.40 32.00'
        SGA = '5.02 5.02 5.00 4.97 4.94 4.92 4.91 4.92 4.93 4.95'
        SBC = '0.32 0.33 0.34 0.35 0.35 0.35 0.35 0.35 0.35 0.35'
        Legacy = '1.42 1.25 1.08 0.92 0.80 0.67 0.55 0.45 0.36 0.30'
        Dep = '1.10 1.16 1.22 1.30 1.38 1.45 1.50 1.53 1.54 1.55'
        License = '0.70 0.73 0.77 0.81 0.85 0.87 0.89 0.90 0.90 0.90'
        Capex = '1.85 2.08 2.25 2.40 2.50 2.53 2.54 2.53 2.52 2.50'
        WC = '25.1 25.3 25.2 24.6 24.0 23.5 23.1 22.8 22.6 22.5'
        Other = '0.80 1.00 1.20 1.40 1.55'
    }
    C = @{
        Growth = [decimal]0.022; R = [decimal]0; Refinance = [decimal]0.0675
        EngineVolume = '4.0 1.8 0.2 -1.0 -0.5 0.1 0.4 0.6 0.7 0.8'
        EnginePrice = '1.5 1.1 0.7 0.8 1.0 1.1 1.2 1.3 1.4 1.4'
        CompVolume = '4.0 2.5 1.3 0.2 0.5 0.8 1.0 1.0 1.1 1.1'
        CompPrice = '1.6 1.5 1.4 1.3 1.3 1.4 1.4 1.4 1.4 1.4'
        EngineGross = '14.75 14.10 13.38 12.70 12.23 12.05 12.05 12.10 12.15 12.20'
        CompGross = '29.50 28.80 28.10 27.70 27.30 27.20 27.25 27.35 27.45 27.50'
        SGA = '4.95 5.02 5.13 5.24 5.30 5.30 5.24 5.18 5.13 5.08'
        SBC = '0.30 0.29 0.29 0.29 0.29 0.29 0.29 0.29 0.29 0.29'
        Legacy = '1.45 1.34 1.24 1.14 1.00 0.86 0.73 0.61 0.48 0.38'
        Dep = '1.07 1.10 1.12 1.14 1.16 1.17 1.19 1.20 1.21 1.22'
        License = '0.67 0.67 0.68 0.68 0.69 0.70 0.70 0.71 0.72 0.73'
        Capex = '1.47 1.43 1.40 1.41 1.44 1.51 1.58 1.64 1.70 1.75'
        WC = '26.8 27.5 28.1 28.5 28.5 28.4 28.2 28.0 27.9 27.8'
        Other = '0.70 0.80 0.85 0.95 1.00'
    }
}

function Get-Factor([decimal]$Rate, [int]$Years) {
    $factor = [decimal]1
    foreach ($year in 1..$Years) { $factor = $factor + $factor * $Rate }
    $factor
}
if (([decimal]121 / (Get-Factor ([decimal]0.10) 2)) -ne [decimal]100) {
    throw 'Known discount check failed.'
}

$fyEngine = ($stubInputs.GuideEngineLow + $stubInputs.GuideEngineHigh) / [decimal]2
$fyComp = ($stubInputs.GuideCompLow + $stubInputs.GuideCompHigh) / [decimal]2
$q4Engine = $fyEngine - $filed.NineMonthEngine
$q4Comp = $fyComp - $filed.NineMonthComp
$daysInStubShare = [decimal]1 / [decimal]3
$nextFiscalShare = [decimal]11 / [decimal]12
$q4DepAmort = $stubInputs.PPECharge + $stubInputs.RightsCharge + $stubInputs.OtherIntangiblesCharge
$q4Ebit = ($stubInputs.GuideEBITDALow + $stubInputs.GuideEBITDAHigh) / [decimal]2 -
    $filed.NineMonthAdjEBITDA - $q4DepAmort - $stubInputs.SBC - $stubInputs.RecurringExcluded
$q4Gross = $q4Ebit + $stubInputs.SGA + $stubInputs.OtherIntangiblesCharge
$q4NI = ($q4Ebit - $stubInputs.Interest) * ([decimal]1 - $taxRate)
$q4Cfo = ($stubInputs.GuideFCFLow + $stubInputs.GuideFCFHigh) / [decimal]2 -
    ($filed.NineMonthCFO + $filed.NineMonthDisposals - $filed.NineMonthCapex) + $stubInputs.Capex
$octNovCfo = $stubInputs.CfoBeforeValuation * $q4Cfo
$octNovFcf = $octNovCfo - $stubInputs.Capex * ([decimal]1 - $daysInStubShare)
$openingCash = $filed.SepCash + $octNovFcf + $stubInputs.TermProceeds -
    $stubInputs.OldRevolverRepaid - $stubInputs.ASR - $stubInputs.OtherBuybacks - $stubInputs.ClosingFees
$minimumCash = ($fyEngine + $fyComp) * $cashFloorRate + $cashReserve
$excess = $openingCash - $minimumCash
$openingDebt = $filed.PrincipalDebt + $stubInputs.TermProceeds - $stubInputs.OldRevolverRepaid
$novemberPPE = $filed.PPE + ($stubInputs.Capex - $stubInputs.PPECharge) * ([decimal]1 - $daysInStubShare)
$novemberIntangibles = $filed.Intangibles -
    ($stubInputs.RightsCharge + $stubInputs.OtherIntangiblesCharge) * ([decimal]1 - $daysInStubShare)
$baseWC = $filed.AR + $filed.ContractAssets + $filed.Inventory + $filed.Prepaids -
    $filed.Payables - $filed.Accrued - $filed.AccruedEmployees - $filed.CustomerAdvances
$otherOperatingNet = $filed.LeaseAsset + $filed.OtherAsset + $filed.CurrentTaxAR + $filed.DeferredTaxAsset -
    $filed.LeaseLiabilities - $filed.DeferredTaxLiability - $filed.CurrentTaxAP - $filed.LongTermTaxAP -
    $filed.OtherLongTermLiability
$otherFixedCapital = $otherOperatingNet + $filed.Goodwill
$novemberWCChange = ($q4NI + $q4DepAmort + $stubInputs.SBC) * ([decimal]1 - $daysInStubShare) - $octNovCfo
$beginningEconomicEquity = $filed.Equity - ($filed.PrincipalDebt - $filed.CarryingDebt) +
    ($q4NI + $stubInputs.SBC) * ([decimal]1 - $daysInStubShare) - $stubInputs.ASR -
    $stubInputs.OtherBuybacks - $stubInputs.ClosingFees - $excess

function Get-Opening([bool]$ExactEarnout, [bool]$SeparateCap) {
    $earnout = $filed.RoundedEarnout
    if ($ExactEarnout) { $earnout = $filed.ExactEarnout }
    $sepCap = [decimal]0
    if ($SeparateCap) { $sepCap = $filed.SepCapLiability }
    $novCap = $sepCap * $daysInStubShare
    $sepCapital = $filed.Equity + $filed.CarryingDebt - ($filed.SepCash - $minimumCash) + $earnout + $sepCap
    $wc = $baseWC + $earnout + $novemberWCChange + $novCap + $minimumCash
    $opCapital = $wc + $novemberPPE + $novemberIntangibles + $otherFixedCapital
    $financing = $earnout + $novCap
    if ([math]::Abs($opCapital - $beginningEconomicEquity - $openingDebt - $financing) -gt [decimal]0.00001) {
        throw 'Opening valuation-date assets and claims do not add up.'
    }
    @{
        Earnout = $earnout; Cap = $novCap; OtherClaims = $financing; BeginningCapital = $opCapital; WC = $wc
        L = ($filed.PrincipalDebt + $earnout + $sepCap) / $sepCapital
    }
}

function New-ProjectedBusiness($Definition) {
    $driver = @{}
    foreach ($key in $Definition.Keys) {
        if ($Definition[$key] -is [string]) {
            $driver[$key] = @($Definition[$key].Split(' ') | ForEach-Object { [decimal]$_ / [decimal]100 })
        }
    }
    $engineBase = $fyEngine
    $componentBase = $fyComp
    foreach ($idx in 0..9) {
        $engineRevenue = $engineBase * (1 + $driver.EngineVolume[$idx]) * (1 + $driver.EnginePrice[$idx])
        $compRevenue = $componentBase * (1 + $driver.CompVolume[$idx]) * (1 + $driver.CompPrice[$idx])
        $salesBasis = $engineRevenue + $compRevenue
        $gross = $engineRevenue * $driver.EngineGross[$idx] + $compRevenue * $driver.CompGross[$idx]
        $sga = $salesBasis * $driver.SGA[$idx]
        $sbc = $salesBasis * $driver.SBC[$idx]
        $legacy = $salesBasis * $driver.Legacy[$idx]
        $license = $salesBasis * $driver.License[$idx]
        $physical = $salesBasis * $driver.Dep[$idx]
        $capex = $salesBasis * $driver.Capex[$idx]
        $other = [decimal]0
        if ($idx -lt 5) { $other = $salesBasis * $driver.Other[$idx] }
        if ($idx -eq 0) {
            $engineRevenue = $engineRevenue * $nextFiscalShare + $q4Engine * $daysInStubShare
            $compRevenue = $compRevenue * $nextFiscalShare + $q4Comp * $daysInStubShare
            $gross = $gross * $nextFiscalShare + $q4Gross * $daysInStubShare
            $sga = $sga * $nextFiscalShare + $stubInputs.SGA * $daysInStubShare
            $sbc = $sbc * $nextFiscalShare + $stubInputs.SBC * $daysInStubShare
            $legacy = $legacy * $nextFiscalShare + $stubInputs.OtherIntangiblesCharge * $daysInStubShare
            $license = $license * $nextFiscalShare + $stubInputs.RightsCharge * $daysInStubShare
            $physical = $physical * $nextFiscalShare + $stubInputs.PPECharge * $daysInStubShare
            $capex = $capex * $nextFiscalShare + $stubInputs.Capex * $daysInStubShare
            $other *= $nextFiscalShare
        }
        $engineBase = $engineRevenue
        $componentBase = $compRevenue
        @{
            P = $idx + 1; Eng = $engineRevenue; CRS = $compRevenue; Sales = $engineRevenue + $compRevenue
            EBIT = $gross - $sga - $legacy; Gross = $gross; SGA = $sga; SBC = $sbc
            Legacy = $legacy; License = $license; Dep = $physical; DA = $legacy + $license + $physical
            Capex = $capex; Other = $other; NoncashRate = $driver.WC[$idx]
        }
    }
}

function Get-Tax([decimal]$Ebit, [decimal]$Da, [decimal]$Interest, [decimal]$Pool, [bool]$Fix) {
    $federalLimit = $deductibleShare * $usEbitdaShare * ($Ebit + $Da)
    $currentInterest = $usInterestShare * $Interest
    $room = $federalLimit - $currentInterest
    $use = [math]::Min($Pool, $usFederalTax * [math]::Min($maxOldDeduction, [math]::Max([decimal]0, $room)))
    $regular = [math]::Max([decimal]0, $taxRate * ($Ebit - $Interest))
    $disallowed = [math]::Max([decimal]0, -$room)
    $addedTax = [decimal]0
    if ($Fix) { $addedTax = $usFederalTax * $disallowed }
    @{
        Tax = [math]::Max([decimal]0, $regular - $use) + $addedTax
        Pool = $Pool - $use
        # An unused opening pool already fills all available later capacity in C.
        Disallowed = $disallowed; AddedTax = $addedTax
    }
}

function Measure-Business($Definition, $Opening, [decimal]$Rate, [decimal]$ReturnOverride,
    [bool]$TaxFix, [bool]$NoNewDebt, [bool]$KeepRatios) {
    $plans = @(New-ProjectedBusiness $Definition)
    $p5 = $plans[4]
    $p10 = $plans[9]
    $growth = $Definition.Growth
    $baseReturn = $Definition.R
    if ($ReturnOverride -gt 0) { $baseReturn = $ReturnOverride }
    $marginalReturn = $baseReturn
    if ($baseReturn -eq 0) { $baseReturn = $r; $marginalReturn = $Rate }
    $other10 = (($growth / $baseReturn) * ([decimal]1 - $taxRate) * $p10.EBIT +
        $p10.DA - $p10.Capex) / $p10.Sales -
        ($p10.NoncashRate + $cashFloorRate) * ($growth / ([decimal]1 + $growth))
    $other5 = $p5.Other / $p5.Sales
    $openingWC = $Opening.WC
    $ppe = $novemberPPE
    $intangible = $novemberIntangibles
    $equity = $beginningEconomicEquity
    $debt = $openingDebt
    $pool = $oldShieldPool
    $pv = [decimal]0
    $maxBalanceError = [decimal]0

    $rows = foreach ($row in $plans) {
        $period = $row.P
        $ebit = $row.EBIT
        $capex = $row.Capex
        $dep = $row.Dep
        $intangibleCharge = $row.Legacy + $row.License
        $wcRate = $row.NoncashRate
        $other = $row.Other
        if ($period -gt 5) {
            $other = $row.Sales * ($other5 + ($other10 - $other5) * ([decimal]($period - 5) / [decimal]5))
            if ($KeepRatios) {
                $scale = $row.Sales / $p5.Sales
                $ebit = $p5.EBIT * $scale
                $capex = $p5.Capex * $scale
                $dep = $p5.Dep * $scale
                $intangibleCharge = ($p5.Legacy + $p5.License) * $scale
                $wcRate = $p5.NoncashRate
            }
        }
        $da = $dep + $intangibleCharge
        $endWC = $row.Sales * ($wcRate + $cashFloorRate) + $cashReserve
        $netInv = ($capex + $other + $endWC) - ($da + $openingWC)
        $cashInterest = $debt * $preRefiRate + $preRefiFee
        if ($period -gt 5) { $cashInterest = $debt * $Definition.Refinance }
        $tax = Get-Tax $ebit $da $cashInterest $pool $TaxFix
        $pool = $tax.Pool
        $ni = $ebit - $cashInterest - $tax.Tax
        $newLoan = $Opening.L * $netInv
        if ($NoNewDebt) { $newLoan = [math]::Min([decimal]0, $newLoan) }
        $loanCashFlow = $newLoan
        if ($period -eq 1) { $loanCashFlow -= $Opening.OtherClaims }
        $fcfe = $ni + $da - $capex - ($endWC - $openingWC) - $other + $loanCashFlow
        $pv += $fcfe / (Get-Factor $Rate $period)

        $ppe = $ppe + $capex - $dep
        $intangible = $intangible + $other - $intangibleCharge
        $debt += $newLoan
        $equity += $ni - $fcfe
        $operatingCapital = $ppe + $intangible + $endWC + $otherFixedCapital
        $balanceError = [math]::Abs($operatingCapital - $debt - $equity)
        $maxBalanceError = [math]::Max($maxBalanceError, $balanceError)
        if ($balanceError -gt [decimal]0.00001) { throw "Unbalanced period $period." }

        [pscustomobject]@{
            P = $period; Eng = $row.Eng; CRS = $row.CRS; Sales = $row.Sales
            Gross = $row.Gross; SGA = $row.SGA; SBC = $row.SBC; EBIT = $ebit
            DA = $da; Interest = $cashInterest; Tax = $tax.Tax; NI = $ni
            Capex = $capex; Other = $other; ChangeWC = $endWC - $openingWC; WC = $endWC
            NetInv = $netInv; Borrow = $loanCashFlow; FCFE = $fcfe
            Debt = $debt; Equity = $equity; PPE = $ppe; Intangible = $intangible
            IC = $operatingCapital; Disallow = $tax.Disallowed; AddedTax = $tax.AddedTax
        }
        $openingWC = $endWC
    }
    $terminalBase = $rows[9]
    $terminalEbit = $terminalBase.EBIT * (1 + $growth)
    $nopat = $terminalEbit * (1 - $taxRate)
    $terminalNetInv = $nopat * $growth / $marginalReturn
    $terminalInterest = $terminalBase.Debt * $Definition.Refinance
    $terminalTax = Get-Tax $terminalEbit ($terminalBase.DA * (1 + $growth)) $terminalInterest ([decimal]0) $TaxFix
    $terminalNI = $terminalEbit - $terminalInterest - $terminalTax.Tax
    $terminalLoan = $terminalNetInv * $Opening.L
    if ($NoNewDebt) { $terminalLoan = [decimal]0 }
    $terminalFlow = $terminalNI - $terminalNetInv + $terminalLoan
    $terminalValue = $terminalFlow / ($Rate - $growth)
    $pvTerminal = $terminalValue / (Get-Factor $Rate 10)
    $raw = ($pv + $pvTerminal + $excess) / $shares
    [pscustomobject]@{
        Rows = $rows; Raw = $raw; Value = [math]::Max([decimal]0, $raw)
        PvExplicit = $pv; PvTerminal = $pvTerminal; TerminalValue = $terminalValue; TerminalFlow = $terminalFlow
        Reinvestment11 = $terminalNetInv; Nopat11 = $nopat; MarginalReturn = $marginalReturn
        OtherRatio10 = $other10; MaxBalanceError = $maxBalanceError
        EquityValue = $pv + $pvTerminal + $excess
        EarlyIncrementalMargin = ($rows[4].EBIT - $rows[0].EBIT) / ($rows[4].Sales - $rows[0].Sales)
        LateIncrementalMargin = ($rows[9].EBIT - $rows[4].EBIT) / ($rows[9].Sales - $rows[4].Sales)
        LateIncrementalCashMargin = (($rows[9].EBIT + $rows[9].DA) - ($rows[4].EBIT + $rows[4].DA)) /
            ($rows[9].Sales - $rows[4].Sales)
    }
}

$defaultGross = $openingCash + $filed.AR * $defaultInputs.AR + $filed.ContractAssets * $defaultInputs.ContractAssets +
    $filed.Inventory * $defaultInputs.Inventory + $novemberPPE * $defaultInputs.PPE +
    $novemberIntangibles * $defaultInputs.Intangibles
$defaultClaims = $openingDebt + $filed.Payables + $filed.Accrued + $filed.AccruedEmployees +
    $filed.CustomerAdvances + $filed.CurrentTaxAP + $filed.LongTermTaxAP +
    $filed.OtherLongTermLiability + $defaultInputs.Costs
$defaultRaw = ($defaultGross - $defaultClaims) / (Get-Factor $r $defaultInputs.Period) / $shares
$defaultFloored = [math]::Max([decimal]0, $defaultRaw)

[pscustomobject]@{
    Rate = $r; Weights = $weightsTotal; Shares = $shares; Excess = $excess
    Q4Engine = $q4Engine; Q4Component = $q4Comp; Q4Cfo = $q4Cfo; Q4Ebit = $q4Ebit
    PriorQuarterCash = $octNovFcf; NovCash = $openingCash; NovDebt = $openingDebt
    RawD = $defaultRaw; FlooredD = $defaultFloored; DefaultGross = $defaultGross; DefaultClaims = $defaultClaims
} | Format-List | Out-String -Width 150

# Each step isolates the effect of a correction, including the terminal-return test.
$stages = @(
    @{ Label = 'Original'; TaxFix = $false; ExactEarnout = $false; SeparateCap = $false; RemoveAPremium = $false },
    @{ Label = 'Tax'; TaxFix = $true; ExactEarnout = $false; SeparateCap = $false; RemoveAPremium = $false },
    @{ Label = 'ExactEarnout'; TaxFix = $true; ExactEarnout = $true; SeparateCap = $false; RemoveAPremium = $false },
    @{ Label = 'CapClassification'; TaxFix = $true; ExactEarnout = $true; SeparateCap = $true; RemoveAPremium = $false },
    @{ Label = 'Corrected'; TaxFix = $true; ExactEarnout = $true; SeparateCap = $true; RemoveAPremium = $true }
)
$stageWeights = [ordered]@{}
$stageRows = foreach ($stage in $stages) {
    $open = Get-Opening $stage.ExactEarnout $stage.SeparateCap
    $weighted = $weights.D * $defaultFloored
    foreach ($id in $caseInputs.Keys) {
        $definition = $caseInputs[$id]
        if ($stage.RemoveAPremium -and $id -eq 'A') {
            $definition = $definition.Clone()
            $definition.R = [decimal]0
        }
        $value = Measure-Business $definition $open $r ([decimal]0) $stage.TaxFix $false $false
        $weighted += $weights[$id] * $value.Value
        $low = Measure-Business $definition $open ($r - [decimal]0.01) ([decimal]0) $stage.TaxFix $false $false
        $high = Measure-Business $definition $open ($r + [decimal]0.01) ([decimal]0) $stage.TaxFix $false $false
        $unlevered = Measure-Business $definition $open $r ([decimal]0) $stage.TaxFix $true $false
        $held = Measure-Business $definition $open $r ([decimal]0) $stage.TaxFix $false $true
        [pscustomobject][ordered]@{
            Stage = $stage.Label; ID = $id; Value = $value.Value; LowRate = $low.Value; HighRate = $high.Value
            NoNewDebt = $unlevered.Value; Hold = $held.Value
            PvExplicit = $value.PvExplicit; PvTerminal = $value.PvTerminal; Tv = $value.TerminalValue
            CF11 = $value.TerminalFlow; NOPAT11 = $value.Nopat11; NetInv11 = $value.Reinvestment11
            R = $value.MarginalReturn; L = $open.L; BalanceError = $value.MaxBalanceError
            OtherRatio10 = $value.OtherRatio10; EquityValue = $value.EquityValue
        }
        if ($stage.Label -eq 'Original' -or $stage.Label -eq 'Corrected') {
            "ANNUAL $($stage.Label) $id P|Eng|CRS|Sales|Gross|SGA|SBC|EBIT|Interest|Tax|NI|DA|Capex|ChangeWC|Other|NetInv|Borrow|FCFE|WC|PPE|Intangibles|Debt|Equity|IC" | Write-Host
            foreach ($row in $value.Rows) {
                $rounded = $row | Select-Object P,Eng,CRS,Sales,Gross,SGA,SBC,EBIT,Interest,Tax,NI,DA,Capex,ChangeWC,Other,NetInv,Borrow,FCFE,WC,PPE,Intangible,Debt,Equity,IC
                (($rounded.PSObject.Properties | ForEach-Object { '{0:F3}' -f $_.Value }) -join '|') | Write-Host
            }
            "Incremental EBIT / sales $id P1-P5=$($value.EarlyIncrementalMargin) P5-P10=$($value.LateIncrementalMargin) EBITDA/sales P5-P10=$($value.LateIncrementalCashMargin)" | Write-Host
        }
        if ($stage.TaxFix -and $stage.Label -eq 'Tax') {
            $value.Rows | Where-Object { $_.Disallow -gt 0 } | Select-Object P,Disallow,AddedTax,FCFE |
                Format-Table -AutoSize | Out-String -Width 150 | Write-Host
        }
    }
    $stageWeights[$stage.Label] = $weighted
    "WEIGHTED $($stage.Label) $weighted" | Write-Host
}
foreach ($index in 1..($stageWeights.Count - 1)) {
    'EFFECT {0} {1:F9}' -f @($stageWeights.Keys)[$index], ($stageWeights[$index] - $stageWeights[$index - 1])
}
foreach ($row in $stageRows) {
    ($row.PSObject.Properties | ForEach-Object {
        if ($_.Value -is [decimal]) { '{0:F8}' -f $_.Value } else { $_.Value }
    }) -join '|'
}
