param([switch]$ShowSchedules, [switch]$ExportSchedule)

$ErrorActionPreference = 'Stop'

# Inputs are USD millions unless a label specifies trucks, miles or dollars per mile.
$ValuationYear = 2026
$Treasury = [decimal]0.0493
$DamodaranLatest = [decimal]0.0462
$DamodaranNovember = [decimal]0.0441
$RateBump = [decimal]0.01
$ModelShares = [decimal]2164.62
$ScenarioProbability = [ordered]@{ A = [decimal]0.25; B = [decimal]0.35; C = [decimal]0.20; D = [decimal]0.20 }
$ScenarioGrowth = @{ A = [decimal]0.025; B = [decimal]0.02; C = [decimal]0.015 }
$PlatformNewReturn = [decimal]0.15
$HoldYear = 7
$AmortYears = 9
$FinalAmortizationMonths = [decimal]7 # Dec. 2034 through June 2035, the latest month supported by the filing.

# Aurora 2025 10-K and Q3 2026 10-Q, consolidated operations and cash flows.
# Revenue, CoR, R&D, SG&A, EBIT, derivatives, other income, NI, D&A, capex,
# SBC, cash-flow changes in other operating assets/liabilities, CFO, award tax cash.
$FiledFlows = [ordered]@{
    FY2023 = [decimal[]]@(0,0,716,119,-835,-20,59,-796,21,15,160,1,22,-598,7)
    FY2024 = [decimal[]]@(0,0,676,110,-786,-24,62,-748,21,34,144,-22,-3,-611,2)
    FY2025 = [decimal[]]@(3,17,745,142,-901,29,56,-816,30,31,188,-9,67,-581,79)
    Nine25 = [decimal[]]@(2,11,551,103,-663,12,41,-610,17,23,140,-6,46,-435,66)
    Nine26 = [decimal[]]@(6,21,609,143,-767,-4,44,-727,18,92,160,-2,2,-554,67)
}

# September balance sheet and management's Q4 cash guide, read from the primary sources.
$Filed = @{
    Cash = [decimal]141; Investment = [decimal]893; Restricted = [decimal]17
    CurrentAssets = [decimal]31; CurrentRestricted = [decimal]4; CurrentOperatingLiabilities = [decimal]100
    NetPPE = [decimal]189; Intangibles = [decimal]617; LeaseAsset = [decimal]81; LeaseLiability = [decimal]80
    OtherNoncurrentAssets = [decimal]55; NoncurrentRestricted = [decimal]13; OtherOperatingLiabilities = [decimal]8
    SponsorDerivative = [decimal]23; FundedDebt = [decimal]0
}
$FourthQuarterSpend = [decimal]250
$ElapsedFourthQuarterMonths = [decimal]2
$ElapsedCapex = [decimal]48
$ElapsedDepreciation = [decimal]6
$OperatingReserve = [decimal]85
$December = @{
    Sales = [decimal]1.3; DirectCost = [decimal]3.5; Research = [decimal]70; Overhead = [decimal]17
    SBC = [decimal]17; Capex = [decimal]30; Depreciation = [decimal]4
}
# November 24 Forms 4, Tables I and footnote 1, transaction date November 20.
$SharesHeldForPayroll = [decimal[]]@(54412,41698,70281)
$PayrollSettlementValue = [decimal]3.84
$CurrentAssetsToOpex = [decimal]0.025
$CurrentLiabToOpex = [decimal]0.10
$TradePayableToSales = [decimal]0.03

# Filed tax balances and the same point estimates for availability as Stage 03.
$TaxFederal = [decimal]0.21
$TaxState = [decimal]0.03
$TaxFederalNOLCap = [decimal]0.8
$TaxStateNOLCap = [decimal]0.6
$TaxCreditCap = [decimal]0.75
$TaxFederalOld = [decimal]2688
$TaxStateOld = [decimal]3142
$TaxFederalCredits = [decimal]248
$TaxStateCredits = [decimal]63
$TaxFederalOldUsable = [decimal]0.75
$TaxStateOldUsable = [decimal]0.50
$TaxCreditsUsable = [decimal]0.50
$TaxFederalNewUsable = [decimal]0.85
$TaxStateNewUsable = [decimal]0.50
$ElapsedOperatingLoss = [decimal]175
$TaxStateExpiryTranches = 8
$TaxFederalOldExpiryFraction = [decimal]0.1

# Stated model driver inputs, not its outputs. Calendar-run-rate P1, then full model years.
# Trucks T/D | annual paid miles T/D | fees T/D | direct costs T/D |
# R&D | SG&A | capex | tangible D&A | trade WC / revenue | SBC / total R&D and SG&A.
$Drivers = @{
    A = @'
250 350 160000 175000 1.95 .85 2.12 .60 825 205 145 36 .065 .205
450 2200 177000 196000 2.02 .83 1.87 .50 850 220 155 49 .055 .190
450 6800 190000 211000 2.08 .81 1.83 .40 875 248 185 65 .050 .168
400 14500 196000 221000 2.10 .79 1.80 .35 900 292 250 83 .045 .148
350 22000 200000 227000 2.12 .77 1.80 .31 925 360 320 102 .043 .135
325 30000 203000 231000 2.14 .75 1.80 .29 950 448 370 123 .041 .125
300 37000 205000 234000 2.16 .73 1.82 .285 985 525 435 143 .040 .116
300 42000 205000 234000 2.16 .715 1.84 .285 1030 592 445 154 .040 .110
300 44000 205000 234000 2.16 .70 1.85 .29 1080 640 455 166 .040 .105
'@
    B = @'
220 170 155000 166000 1.94 .82 2.16 .73 800 195 120 34 .075 .205
400 1200 170000 181000 1.98 .77 1.96 .57 785 196 135 46 .070 .190
425 3200 180000 194000 2.00 .73 1.90 .45 700 195 135 58 .065 .174
425 6500 186000 204000 2.02 .70 1.89 .385 585 195 150 74 .062 .157
400 10000 191000 211000 2.04 .67 1.88 .35 485 196 165 89 .060 .140
375 13700 194000 215000 2.05 .64 1.88 .34 410 198 177 103 .060 .128
350 16500 195000 219000 2.06 .62 1.87 .33 365 201 190 115 .060 .120
350 18700 195000 220000 2.06 .61 1.87 .325 355 205 186 124 .060 .114
350 19750 195000 220000 2.06 .60 1.87 .325 360 209 175 132 .060 .110
'@
    C = @'
210 65 143000 150000 1.95 .82 2.22 .78 430 140 85 28 .10 .19
350 450 154000 160000 2.00 .76 2.02 .64 240 84 75 36 .10 .17
450 1000 164000 168000 2.04 .72 1.87 .52 140 65 60 41 .10 .15
480 1800 170000 176000 2.08 .70 1.82 .47 97 55 55 44 .10 .13
500 2700 172000 181000 2.10 .68 1.80 .43 85 52 52 46 .10 .12
500 3450 174000 185000 2.12 .67 1.80 .42 85 50 50 47 .10 .11
500 3900 175000 185000 2.13 .66 1.80 .42 85 49 50 48 .10 .105
500 4300 175000 185000 2.14 .65 1.82 .42 85 49 52 48 .10 .10
500 4500 175000 185000 2.14 .65 1.86 .42 85 49 54 49 .10 .10
'@
}

$DistressCashUse = [decimal[]]@(650,150)
$DistressProceeds = [decimal[]]@(65,15,10,0)
$DistressClaims = [decimal[]]@(65,55,50)

# Motorola FY2025 10-K; capital inputs are cash, securities, debt and total equity.
$Motorola = @{ Earnings = [decimal]2988; Gain = [decimal]157; FY2024 = [decimal[]]@(2102,135,5997,1719); FY2025 = [decimal[]]@(1165,187,9162,2427) }
# Aurora capital inputs are assets, cash, securities, restricted cash, liabilities and derivatives.
$AuroraCapital = [ordered]@{
    FY2023 = [decimal[]]@(2235,501,847,17,250,24)
    FY2024 = [decimal[]]@(2138,211,1012,16,263,48)
    FY2025 = [decimal[]]@(2343,221,1238,14,203,19)
    Sep2025 = [decimal[]]@(2510,87,1517,15,219,36)
    Sep2026 = [decimal[]]@(2007,141,893,17,211,23)
}

function Sum-Decimal([decimal[]]$Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    $sum
}

$knownDiscount = [decimal]1.1
$knownDiscount *= [decimal]1.1
if ([decimal]121 / $knownDiscount -ne [decimal]100) { throw 'Discount arithmetic failed.' }
if ((Sum-Decimal $ScenarioProbability.Values) -ne [decimal]1) { throw 'Probabilities do not sum to one.' }
if ($Filed.FundedDebt -ne 0) { throw 'Add debt service and financing flows if the reported funded-debt input changes.' }

$BaseRate = $Treasury + $DamodaranLatest
$CombinedTaxRate = $TaxFederal + $TaxState
$ModelLiquid = $Filed.Cash + $Filed.Investment - $FourthQuarterSpend * $ElapsedFourthQuarterMonths / 3
$WithheldMillions = (Sum-Decimal $SharesHeldForPayroll) / 1000000
$WithholdingCash = $WithheldMillions * $PayrollSettlementValue
$StartPPE = $Filed.NetPPE + $ElapsedCapex - $ElapsedDepreciation
$StartCA = $Filed.CurrentAssets - $Filed.CurrentRestricted
$StartCL = $Filed.CurrentOperatingLiabilities
$StartWC = $StartCA - $StartCL
$FixedAssets = $OperatingReserve + $Filed.LeaseAsset + $Filed.OtherNoncurrentAssets - $Filed.NoncurrentRestricted
$FixedLiabilities = $Filed.LeaseLiability + $Filed.OtherOperatingLiabilities
$StartingOperatingEquity = $FixedAssets + $StartPPE + $Filed.Intangibles + $StartCA - $FixedLiabilities - $StartCL
$SeptemberInvestedCapital = $StartingOperatingEquity - $ElapsedCapex + $ElapsedDepreciation
$DebtShare = $Filed.FundedDebt / $SeptemberInvestedCapital

function Get-BusinessInputs([string]$Id) {
    $period = 0
    $rows = foreach ($line in ($Drivers[$Id] -split '\r?\n')) {
        $period++
        $driver = [decimal[]]($line -split '\s+')
        $yearFraction = [decimal]1
        $stub = @{ Sales = [decimal]0; DirectCost = [decimal]0; Research = [decimal]0; Overhead = [decimal]0; SBC = [decimal]0; Capex = [decimal]0; Depreciation = [decimal]0 }
        if ($period -eq 1) {
            $yearFraction = [decimal]11 / 12
            $stub = $December
        }
        $tm = $driver[0] * $driver[2] / 1000000 * $yearFraction
        $dm = $driver[1] * $driver[3] / 1000000 * $yearFraction
        [pscustomobject]@{
            TaaS = $tm * $driver[4] + $stub.Sales; DaaS = $dm * $driver[5]
            Direct = $tm * $driver[6] + $dm * $driver[7] + $stub.DirectCost
            RAndD = $driver[8] * $yearFraction + $stub.Research
            SGAndA = $driver[9] * $yearFraction + $stub.Overhead
            SBC = ($driver[8] + $driver[9]) * $driver[13] * $yearFraction + $stub.SBC
            Capex = $driver[10] * $yearFraction + $stub.Capex
            TangibleDAndA = $driver[11] * $yearFraction + $stub.Depreciation
            TradeWC = $driver[12]
        }
    }
    $rows
    # TaaS in C grows by price and cost per mile at a fixed truck count.
    # Other revenue drivers grow by volume, yielding the same aggregate calculation.
    $last = $rows[-1]
    $grow = [decimal]1 + $ScenarioGrowth[$Id]
    [pscustomobject]@{
        TaaS = $last.TaaS * $grow; DaaS = $last.DaaS * $grow; Direct = $last.Direct * $grow
        RAndD = $last.RAndD * $grow; SGAndA = $last.SGAndA * $grow; SBC = $last.SBC * $grow
        Capex = [decimal]0; TangibleDAndA = $last.TangibleDAndA * $grow; TradeWC = $last.TradeWC
    }
}

function Use-TaxPools($Pools, [string]$Name, [decimal]$Base, [decimal]$Cap, [decimal]$TaxRate) {
    $oldKey = $Name + 'Legacy'
    $newKey = $Name + 'Recent'
    $creditKey = $Name + 'Credit'
    $use = [math]::Min($Base * $Cap, $Pools[$oldKey] + $Pools[$newKey])
    $legacyUsed = [math]::Min($use, $Pools[$oldKey])
    $Pools[$oldKey] -= $legacyUsed
    $Pools[$newKey] -= $use - $legacyUsed
    $tax = ($Base - $use) * $TaxRate
    $credit = [math]::Min($tax * $TaxCreditCap, $Pools[$creditKey])
    $Pools[$creditKey] -= $credit
    $tax - $credit
}

function Get-TaxRollforward($Pools, [int]$Year, [decimal]$TaxBase) {
    if ($Year -ge 2029) { $Pools.StateLegacy = [math]::Max([decimal]0, $Pools.StateLegacy - $TaxStateOld * $TaxStateOldUsable / $TaxStateExpiryTranches) }
    if ($Year -ge 2032) { $Pools.StateCredit = [math]::Max([decimal]0, $Pools.StateCredit - $TaxStateCredits * $TaxCreditsUsable / $TaxStateExpiryTranches) }
    if ($Year -eq 2036) { $Pools.FederalLegacy *= [decimal]1 - $TaxFederalOldExpiryFraction }
    if ($TaxBase -le 0) {
        $Pools.FederalRecent -= $TaxBase * $TaxFederalNewUsable
        $Pools.StateRecent -= $TaxBase * $TaxStateNewUsable
        return [decimal]0
    }
    (Use-TaxPools $Pools Federal $TaxBase $TaxFederalNOLCap $TaxFederal) + (Use-TaxPools $Pools State $TaxBase $TaxStateNOLCap $TaxState)
}

function Get-FiniteFederalShield([decimal]$Taxable11, [decimal]$LossPool, [decimal]$Growth, [decimal]$Rate, [decimal]$Factor10) {
    # Continue only admitted post-2017 federal losses; legacy vintages and all credits are excluded.
    $pv = [decimal]0
    $factor = $Factor10
    $earnings = $Taxable11
    $years = 0
    $firstYearSaving = [math]::Max([decimal]0, [math]::Min($LossPool, $earnings * $TaxFederalNOLCap) * $TaxFederal)
    while ($LossPool -gt 0 -and $earnings -gt 0) {
        $factor *= 1 + $Rate
        $deduction = [math]::Min($LossPool, $earnings * $TaxFederalNOLCap)
        $pv += $deduction * $TaxFederal / $factor
        $LossPool -= $deduction
        $earnings *= 1 + $Growth
        $years++
    }
    [pscustomobject]@{ PV = $pv; Years = $years; FirstYearSaving = $firstYearSaving }
}

function Invoke-Rebuild([string]$Id, [decimal]$Rate, [decimal]$ExplicitFadeRate, [bool]$Hold, [bool]$Withhold, [bool]$TailShield, [bool]$ProrateAmortization = $false) {
    $cash = $ModelLiquid
    $shares = $ModelShares
    if ($Withhold) {
        $cash -= $WithholdingCash
        $shares -= $WithheldMillions
    }
    if ($Id -eq 'D') {
        $net = $cash - (Sum-Decimal $DistressCashUse) + (Sum-Decimal $DistressProceeds) - (Sum-Decimal $DistressClaims)
        $factor = [decimal]1 + $Rate
        $factor *= [decimal]1 + $Rate
        return [pscustomobject]@{ Id = $Id; PV = $net / $factor; RawPerShare = $net / $factor / $shares; PerShare = [math]::Max([decimal]0, $net / $factor / $shares); NominalRecovery = $net; CashAtResolution = $cash - (Sum-Decimal $DistressCashUse) }
    }

    $growth = $ScenarioGrowth[$Id]
    $newReturn = $Rate
    $explicitReturn = $ExplicitFadeRate
    if ($Id -eq 'A') { $newReturn = $PlatformNewReturn; $explicitReturn = $PlatformNewReturn }
    $inputs = @(Get-BusinessInputs $Id)
    $amortSales = Sum-Decimal ($inputs[0..($AmortYears-1)] | ForEach-Object { $_.TaaS + $_.DaaS })
    if ($ProrateAmortization) {
        $finalAmortYear = $inputs[$AmortYears - 1]
        $amortSales -= ($finalAmortYear.TaaS + $finalAmortYear.DaaS) * (1 - $FinalAmortizationMonths / 12)
    }
    $preLoss = -$FiledFlows.Nine26[4] + $ElapsedOperatingLoss
    $pools = @{
        FederalLegacy = $TaxFederalOld * $TaxFederalOldUsable; StateLegacy = $TaxStateOld * $TaxStateOldUsable
        FederalRecent = $preLoss * $TaxFederalNewUsable; StateRecent = $preLoss * $TaxStateNewUsable
        FederalCredit = $TaxFederalCredits * $TaxCreditsUsable; StateCredit = $TaxStateCredits * $TaxCreditsUsable
    }
    $priorWC = $StartWC
    $priorSales = [decimal]0
    $priorEBIT = [decimal]0
    $priorRecurringEBIT = [decimal]0
    $plant = $StartPPE
    $acquired = $Filed.Intangibles
    $cumInvestment = [decimal]0
    $equityLedger = $StartingOperatingEquity
    $pvExplicit = [decimal]0
    $discount = [decimal]1
    $grossFunding = [decimal]0
    $schedule = foreach ($i in 0..9) {
        $p = $i + 1
        $row = $inputs[$i]
        $revenue = $row.TaaS + $row.DaaS
        $acquisitionCharge = [decimal]0
        if ($p -lt $AmortYears) {
            $acquisitionCharge = $Filed.Intangibles * $revenue / $amortSales
        } elseif ($p -eq $AmortYears) {
            $acquisitionCharge = $acquired
        }
        $opex = $row.RAndD + $row.SGAndA
        $recurringEBIT = $revenue - $row.Direct - $opex
        $physicalDA = $row.TangibleDAndA
        $capex = $row.Capex
        $payables = $opex * $CurrentLiabToOpex + $revenue * $TradePayableToSales
        $receivables = $opex * $CurrentAssetsToOpex + $revenue * ($TradePayableToSales + $row.TradeWC)
        if ($Hold -and $p -gt $HoldYear) {
            $recurringEBIT = $revenue * $held.RecurringMargin
            $physicalDA = $revenue * $held.TangibleRatio
            $capex = $revenue * $held.CapexRatio
            $receivables = $payables + $revenue * $held.WCRatio
        }
        $wc = $receivables - $payables
        $wcOutlay = $wc - $priorWC
        $ebit = $recurringEBIT - $acquisitionCharge
        $da = $physicalDA + $acquisitionCharge
        if ($p -eq 10 -and !$Hold) {
            $requiredNet = $growth / $explicitReturn * $ebit * (1 - $CombinedTaxRate)
            $capex = $da - $wcOutlay + $requiredNet
        }
        if ($p -eq $HoldYear) {
            $held = @{ RecurringMargin = $recurringEBIT / $revenue; TangibleRatio = $physicalDA / $revenue; CapexRatio = $capex / $revenue; WCRatio = $wc / $revenue }
        }
        $investment = $capex + $wcOutlay - $da
        $tax = Get-TaxRollforward $pools ($ValuationYear + $p) $recurringEBIT
        $ni = $ebit - $tax
        $ocf = $ni + $da - $capex - $wcOutlay
        $discount *= 1 + $Rate
        $pvExplicit += $ocf / $discount
        $grossFunding -= [math]::Min([decimal]0, $ocf)
        $cumInvestment += $investment
        $plant += $capex - $physicalDA
        $acquired -= $acquisitionCharge
        $assets = $receivables + $plant + $acquired + $FixedAssets
        $liabilities = $payables + $FixedLiabilities
        $equity = $StartingOperatingEquity + $cumInvestment
        $equityLedger += $ni - $ocf
        $balanceError = $assets - $liabilities - $equity
        if ([math]::Abs($balanceError) -gt [decimal]0.00000001 -or [math]::Abs($equity - $equityLedger) -gt [decimal]0.00000001) {
            throw "Balance sheet failed in case $Id P$p."
        }
        $incrementalMargin = [decimal]0
        $incrementalRecurringMargin = [decimal]0
        if ($p -gt 1) {
            $incrementalMargin = ($ebit - $priorEBIT) / ($revenue - $priorSales)
            $incrementalRecurringMargin = ($recurringEBIT - $priorRecurringEBIT) / ($revenue - $priorSales)
        }
        [pscustomobject]@{
            P = $p; Sales = $revenue; TaaS = $row.TaaS; DaaS = $row.DaaS; GrossProfit = $ebit + $opex
            RD = $row.RAndD; SGA = $row.SGAndA; SBC = $row.SBC; EBIT = $ebit; RecurringEBIT = $recurringEBIT; AcquireAmort = $acquisitionCharge
            IncomeTax = $tax; NICommon = $ni; DA = $da; Capex = $capex; WCInvestment = $wcOutlay; OCF = $ocf; PV = $ocf / $discount
            CA = $receivables; CL = $payables; PPE = $plant; Acquired = $acquired; NWC = $wc; TotalAssets = $assets
            TotalLiabilities = $liabilities; Equity = $equity; Residual = $balanceError
            IncrementalMargin = $incrementalMargin; IncrementalRecurring = $incrementalRecurringMargin
        }
        $priorWC = $wc
        $priorSales = $revenue
        $priorEBIT = $ebit
        $priorRecurringEBIT = $recurringEBIT
    }

    $p10 = $schedule[-1]
    $nextEBIT = $p10.EBIT * (1 + $growth)
    $nopat = $nextEBIT * (1 - $CombinedTaxRate)
    $netInv11 = $nopat * $growth / $newReturn
    if (!$Hold -and $newReturn -eq $explicitReturn) {
        $ratioImplied11 = ($p10.Capex - $p10.DA) * (1 + $growth) + $p10.NWC * $growth
        if ([math]::Abs($ratioImplied11 - $netInv11) -gt [decimal]0.00000001) { throw "Terminal investment failed in case $Id." }
    }
    $terminal = ($nopat - $netInv11) / ($Rate - $growth)
    $shield = [pscustomobject]@{ PV = [decimal]0; Years = 0; FirstYearSaving = [decimal]0 }
    if ($TailShield) { $shield = Get-FiniteFederalShield $nextEBIT $pools.FederalRecent $growth $Rate $discount }
    $pv = $pvExplicit + $terminal / $discount + $cash - $OperatingReserve + $shield.PV
    [pscustomobject]@{
        Id = $Id; Schedule = $schedule; PV = $pv; RawPerShare = $pv / $shares; PerShare = [math]::Max([decimal]0, $pv / $shares)
        ExplicitPV = $pvExplicit; Terminal = $terminal; PVTerminal = $terminal / $discount; P11NOPAT = $nopat
        P11NetInvestment = $netInv11; P11FCFE = $nopat - $netInv11; R = $newReturn; G = $growth
        FiniteShieldPV = $shield.PV; FiniteShieldYears = $shield.Years; EndFederalRecent = $pools.FederalRecent
        FederalShield11 = $shield.FirstYearSaving
        EndFederalLegacy = $pools.FederalLegacy; EndState = $pools.StateLegacy + $pools.StateRecent
        EndFederalCredit = $pools.FederalCredit; EndStateCredit = $pools.StateCredit; GrossFunding = $grossFunding
        Held = $held
    }
}

$ttm = [decimal[]]@(foreach ($i in 0..14) { $FiledFlows.FY2025[$i] - $FiledFlows.Nine25[$i] + $FiledFlows.Nine26[$i] })
$history = $FiledFlows.Keys + @('TTM')
foreach ($year in $history) {
    $h = $FiledFlows[$year]
    if ($year -eq 'TTM') { $h = $ttm }
    if ($h[0] - $h[1] - $h[2] - $h[3] -ne $h[4] -or $h[4] + $h[5] + $h[6] -ne $h[7]) { throw "Historical books failed in $year." }
    '{0}: sales={1}, gross={2}, EBIT={3}, NI={4}, NI ex derivatives={5}, DA={6}, capex={7}, SBC={8}, WC investment={9}, CFO={10}, CFO-capex={11}, award tax={12}, owner cash proxy={13}' -f
        $year, $h[0], ($h[0] - $h[1]), $h[4], $h[7], ($h[7] - $h[5]), $h[8], $h[9], $h[10], (-$h[11] - $h[12]),
        $h[13], ($h[13] - $h[9]), $h[14], ($h[4] + $h[8] - $h[9] + $h[11] + $h[12])
}
$historicalIC = foreach ($yr in $AuroraCapital.Keys) {
    $a = $AuroraCapital[$yr]
    $a[0] - $a[1] - $a[2] - $a[3] - $a[4] + $a[5]
}
'Aurora invested capital: {0}' -f ($historicalIC -join '/')
'Aurora ROIC: FY23={0:P2}, FY24={1:P2}, FY25={2:P2}, LTM={3:P2}' -f
    ($FiledFlows.FY2023[4] / $historicalIC[0]), (2 * $FiledFlows.FY2024[4] / ($historicalIC[0] + $historicalIC[1])),
    (2 * $FiledFlows.FY2025[4] / ($historicalIC[1] + $historicalIC[2])), (2 * $ttm[4] / ($historicalIC[3] + $historicalIC[4]))
$msiCapital = foreach ($year in 'FY2024','FY2025') {
    $m = $Motorola[$year]
    $m[2] + $m[3] - $m[0] - $m[1]
}
$msiR = ($Motorola.Earnings - $Motorola.Gain) * (1 - $CombinedTaxRate) / ((Sum-Decimal $msiCapital) / 2)
'Motorola capital={0}/{1}; normalized ROIC={2:P4}' -f $msiCapital[0], $msiCapital[1], $msiR
'r={0}; November-only r={1}; cash bridge={2:F7}; payroll withholding cash={3:F8}, shares={4:F6}; corrected excess={5:F8}, shares={6:F6}; invested capital={7}; L={8}; opening operating equity={9}' -f
    $BaseRate, ($Treasury + $DamodaranNovember), $ModelLiquid, $WithholdingCash, $WithheldMillions, ($ModelLiquid - $OperatingReserve - $WithholdingCash), ($ModelShares - $WithheldMillions), $SeptemberInvestedCapital, $DebtShare, $StartingOperatingEquity

$weightedModel = [decimal]0
$weightedWithholding = [decimal]0
$weightedCorrected = [decimal]0
foreach ($id in $ScenarioProbability.Keys) {
    $before = Invoke-Rebuild $id $BaseRate $BaseRate $false $false $false
    $priorDown = Invoke-Rebuild $id ($BaseRate - $RateBump) $BaseRate $false $false $false
    $priorUp = Invoke-Rebuild $id ($BaseRate + $RateBump) $BaseRate $false $false $false
    $priorHold = Invoke-Rebuild $id $BaseRate $BaseRate $true $false $false
    $step1 = Invoke-Rebuild $id $BaseRate $BaseRate $false $true $false
    $after = Invoke-Rebuild $id $BaseRate $BaseRate $false $true $true $true
    $lower = Invoke-Rebuild $id ($BaseRate - $RateBump) $BaseRate $false $true $true $true
    $higher = Invoke-Rebuild $id ($BaseRate + $RateBump) $BaseRate $false $true $true $true
    $noBorrow = Invoke-Rebuild $id $BaseRate $BaseRate $false $true $true $true
    $flat = Invoke-Rebuild $id $BaseRate $BaseRate $true $true $true $true
    $weightedModel += $before.PerShare * $ScenarioProbability[$id]
    $weightedWithholding += $step1.PerShare * $ScenarioProbability[$id]
    $weightedCorrected += $after.PerShare * $ScenarioProbability[$id]
    'Case {0} p={1} reproduced={2:F9} raw={3:F9} after withholding={4:F9} corrected={5:F9} corrected raw={6:F9}' -f
        $id, $ScenarioProbability[$id], $before.PerShare, $before.RawPerShare, $step1.PerShare, $after.PerShare, $after.RawPerShare
    'Reproduced sensitivity {0}: down={1:F8}, up={2:F8}, no borrowing={3:F8}, hold={4:F8}' -f
        $id, $priorDown.PerShare, $priorUp.PerShare, $before.PerShare, $priorHold.PerShare
    'Sensitivity {0}: down={1:F8}, up={2:F8}, no borrowing={3:F8}, hold={4:F8}; raw={5:F8}/{6:F8}/{7:F8}/{8:F8}' -f
        $id, $lower.PerShare, $higher.PerShare, $noBorrow.PerShare, $flat.PerShare,
        $lower.RawPerShare, $higher.RawPerShare, $noBorrow.RawPerShare, $flat.RawPerShare
    if ($id -eq 'D') {
        'D corrected cash at resolution={0:F8}; unfloored recovery={1:F8}, PV={2:F8}' -f $after.CashAtResolution, $after.NominalRecovery, $after.PV
        continue
    }
    if ($ExportSchedule) {
        foreach ($auditedYear in $before.Schedule) {
            [pscustomobject]@{ Kind = 'AuditYear'; Id = $id; Data = $auditedYear }
        }
    }
    $cashFlowDifference = [decimal]0
    foreach ($i in 0..9) {
        $cashFlowDifference = [math]::Max($cashFlowDifference, [math]::Abs($before.Schedule[$i].OCF - $after.Schedule[$i].OCF))
    }
    if ($cashFlowDifference -gt [decimal]0.00000001) { throw "Amortization timing changed owner cash flow in $id." }
    'Case {0}: amortization P1={1:F5} to {2:F5}, P9={3:F5} to {4:F5}; corrected P1 EBIT={5:F5}, P9 EBIT={6:F5}' -f
        $id, $before.Schedule[0].AcquireAmort, $after.Schedule[0].AcquireAmort, $before.Schedule[8].AcquireAmort, $after.Schedule[8].AcquireAmort,
        $after.Schedule[0].EBIT, $after.Schedule[8].EBIT
    $first = $before.Schedule[0]
    'Case {0} P1: TaaS={1:F4}, DaaS={2:F4}, revenue={3:F4}, GP={4:F4}, EBIT={5:F4}, NI={6:F4}, OCF={7:F4}, PV={8:F4}; P1-P10 PV={9:F4}' -f
        $id, $first.TaaS, $first.DaaS, $first.Sales, $first.GrossProfit, $first.EBIT, $first.NICommon, $first.OCF, $first.PV, $before.ExplicitPV
    'Case {0}: R={1:P2}, g={2:P2}, P11 NOPAT={3:F6}, P11 net investment={4:F6}, P11 OCF={5:F6}, TV={6:F6}, TV PV={7:F6}, loss funding={8:F4}' -f
        $id, $before.R, $before.G, $before.P11NOPAT, $before.P11NetInvestment, $before.P11FCFE, $before.Terminal, $before.PVTerminal, $before.GrossFunding
    'Case {0}: eligible federal recent/legacy remaining={1:F6}/{2:F6}; finite shield PV={3:F6}, years={4}; held recurring/DA/capex/WC={5:P4}/{6:P4}/{7:P4}/{8:P4}' -f
        $id, $after.EndFederalRecent, $after.EndFederalLegacy, $after.FiniteShieldPV, $after.FiniteShieldYears,
        $flat.Held.RecurringMargin, $flat.Held.TangibleRatio, $flat.Held.CapexRatio, $flat.Held.WCRatio
    'Case {0}: period-11 federal cash-tax saving={1:F6}, owner cash including saving={2:F6}, value PV={3:F6}, capital required after revised excess={4:F6}' -f
        $id, $after.FederalShield11, ($after.P11FCFE + $after.FederalShield11), $after.PV,
        ($after.GrossFunding - ($ModelLiquid - $OperatingReserve - $WithholdingCash))
    'P2-P10 incremental EBIT margin {0}: {1}' -f $id, (($before.Schedule | Select-Object -Skip 1 | ForEach-Object { '{0:P0}/{1:P0}' -f $_.IncrementalMargin, $_.IncrementalRecurring }) -join ', ')
    if ($ShowSchedules) {
        $before.Schedule | Format-Table -AutoSize | Out-String -Width 350
    }
}
'Weighted reproduced={0:F10}; after settlement={1:F10}; corrected={2:F10}; signed settlement={3:F10}; signed finite tax shield={4:F10}' -f
    $weightedModel, $weightedWithholding, $weightedCorrected, ($weightedWithholding - $weightedModel), ($weightedCorrected - $weightedWithholding)
