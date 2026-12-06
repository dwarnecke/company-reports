param([switch]$Compact, [switch]$UseNovemberERP, [switch]$ReportTables)

$ErrorActionPreference = 'Stop'

# Dollars and shares are in millions, except unit prices and annual miles.
# Treasury Daily Par Yield Curve, November 30; Damodaran December monthly ERP.
$ValuationDate = [datetime]'2026-11-30'
$TreasuryYield = [decimal]0.0493
$EquityRiskPremium = [decimal]0.0462
$NovemberEquityRiskPremium = [decimal]0.0441
$DilutedShares = [decimal]2164.62
$Probability = [ordered]@{ A = [decimal]0.25; B = [decimal]0.35; C = [decimal]0.20; D = [decimal]0.20 }

# Aurora Q3 2026 10-Q, Item 1 and Notes 4, 7 through 9; October letter, p. 12.
$September = @{
    Cash = [decimal]141; Securities = [decimal]893; RestrictedCash = [decimal]17
    CurrentOperatingAssets = [decimal]27; CurrentOperatingLiabilities = [decimal]100
    NetPPE = [decimal]189; AcquiredTechnology = [decimal]617
    OperatingROU = [decimal]81; OperatingLeases = [decimal]80
    OtherOperatingAssets = [decimal]42; OtherOperatingLiabilities = [decimal]8
    Debt = [decimal]0; SponsorDerivative = [decimal]23
}
$Q4CashUse = [decimal]250
$PreValuationQ4Months = [decimal]2
$OperatingCashFloor = [decimal]85
$UnverifiedOctoberNovemberIssuance = [decimal]0
$OctoberNovemberCapex = [decimal]48
$OctoberNovemberDepreciation = [decimal]6
$December = @{
    Revenue = [decimal]1.3; CostOfRevenue = [decimal]3.5; Research = [decimal]70
    Administration = [decimal]17; Capex = [decimal]30; Depreciation = [decimal]4; SBC = [decimal]17
}
$InterestRate = [decimal]0.08 # Dormant unless opening debt inputs are changed.
$CurrentAssetFixedExpenseRatio = [decimal]0.025
$CurrentLiabilityFixedExpenseRatio = [decimal]0.10
$TradePayableRatio = [decimal]0.03
$AmortizationEnd = 9 # June 2035 is in model period 9.
$PreFade = 7

# Federal statutory rate and filed tax attributes; availability and state rate are judgments.
$FederalRate = [decimal]0.21
$IncrementalStateRate = [decimal]0.03
$FederalNOLDeductionCap = [decimal]0.80
$StateNOLDeductionCap = [decimal]0.60
$CreditOffsetCap = [decimal]0.75
$FiledFederalNOL = [decimal]2688
$FiledStateNOL = [decimal]3142
$FiledFederalCredit = [decimal]248
$FiledStateCredit = [decimal]63
$LegacyFederalNOLUsable = [decimal]0.75
$LegacyStateNOLUsable = [decimal]0.50
$LegacyCreditUsable = [decimal]0.50
$RecentFederalLossUsable = [decimal]0.85
$RecentStateLossUsable = [decimal]0.50
$OperatingLossNineMonths2026 = [decimal]767
$OperatingLossOctoberNovember = [decimal]175
$StateLegacyExpiryYears = [decimal]8 # Approximation of unknown vintage schedule.
$FederalLegacyFirstExpiry = [decimal]0.10
$StateCreditExpiryRate = [decimal]0.125

# Historical invested capital inputs per Aurora balance sheets and derivative notes.
# Asset way: assets less cash, securities and restricted cash, less non-derivative liabilities.
# Order: total assets, cash, investments, restricted cash, total liabilities, derivatives.
$HistoricalCapital = [ordered]@{
    'FY2023' = [decimal[]]@(2235,501,847,17,250,24)
    'FY2024' = [decimal[]]@(2138,211,1012,16,263,48)
    'FY2025' = [decimal[]]@(2343,221,1238,14,203,19)
    'Sep2025' = [decimal[]]@(2510,87,1517,15,219,36)
    'Sep2026' = [decimal[]]@(2007,141,893,17,211,23)
}
$HistoricalEBIT = [ordered]@{ 'FY2023' = [decimal]-835; 'FY2024' = [decimal]-786; 'FY2025' = [decimal]-901; 'LTM' = [decimal]-1005 }
# Motorola Solutions FY2025 Form 10-K, consolidated balance sheets and statements of operations.
$Benchmark = @{ EBIT = [decimal]2988; LitigationGain = [decimal]157; Debt24 = [decimal]5997; Debt25 = [decimal]9162; Equity24 = [decimal]1719; Equity25 = [decimal]2427; Cash24 = [decimal]2102; Cash25 = [decimal]1165; Securities24 = [decimal]135; Securities25 = [decimal]187 }

# Case rows are calendar-year 2027 run rates for the first 11 months of P1 and
# full model-year inputs from P2. Order: TaaS trucks, DaaS trucks, paid miles per
# truck for each, prices per paid mile for each, direct cost per paid mile for
# each, R&D, SG&A, capex, tangible D&A, net trade WC / sales, SBC / R&D plus SG&A.
# P10 repeats P9 economics with g growth. Its capex is solved to match terminal reinvestment.
$Cases = [ordered]@{
    A = @{
        Growth = [decimal]0.025; MoatReturn = [decimal]0.15; Rows = @(
            [decimal[]]@(250,350,160000,175000,1.95,.85,2.12,.60,825,205,145,36,.065,.205),
            [decimal[]]@(450,2200,177000,196000,2.02,.83,1.87,.50,850,220,155,49,.055,.190),
            [decimal[]]@(450,6800,190000,211000,2.08,.81,1.83,.40,875,248,185,65,.050,.168),
            [decimal[]]@(400,14500,196000,221000,2.10,.79,1.80,.35,900,292,250,83,.045,.148),
            [decimal[]]@(350,22000,200000,227000,2.12,.77,1.80,.31,925,360,320,102,.043,.135),
            [decimal[]]@(325,30000,203000,231000,2.14,.75,1.80,.29,950,448,370,123,.041,.125),
            [decimal[]]@(300,37000,205000,234000,2.16,.73,1.82,.285,985,525,435,143,.040,.116),
            [decimal[]]@(300,42000,205000,234000,2.16,.715,1.84,.285,1030,592,445,154,.040,.110),
            [decimal[]]@(300,44000,205000,234000,2.16,.70,1.85,.29,1080,640,455,166,.040,.105)
        )
    }
    B = @{
        Growth = [decimal]0.02; MoatReturn = [decimal]0; Rows = @(
            [decimal[]]@(220,170,155000,166000,1.94,.82,2.16,.73,800,195,120,34,.075,.205),
            [decimal[]]@(400,1200,170000,181000,1.98,.77,1.96,.57,785,196,135,46,.070,.190),
            [decimal[]]@(425,3200,180000,194000,2.00,.73,1.90,.45,700,195,135,58,.065,.174),
            [decimal[]]@(425,6500,186000,204000,2.02,.70,1.89,.385,585,195,150,74,.062,.157),
            [decimal[]]@(400,10000,191000,211000,2.04,.67,1.88,.35,485,196,165,89,.060,.140),
            [decimal[]]@(375,13700,194000,215000,2.05,.64,1.88,.34,410,198,177,103,.060,.128),
            [decimal[]]@(350,16500,195000,219000,2.06,.62,1.87,.33,365,201,190,115,.060,.120),
            [decimal[]]@(350,18700,195000,220000,2.06,.61,1.87,.325,355,205,186,124,.060,.114),
            [decimal[]]@(350,19750,195000,220000,2.06,.60,1.87,.325,360,209,175,132,.060,.110)
        )
    }
    C = @{
        Growth = [decimal]0.015; MoatReturn = [decimal]0; TaaSFleetAtCapacity = $true; Rows = @(
            [decimal[]]@(210,65,143000,150000,1.95,.82,2.22,.78,430,140,85,28,.10,.19),
            [decimal[]]@(350,450,154000,160000,2.00,.76,2.02,.64,240,84,75,36,.10,.17),
            [decimal[]]@(450,1000,164000,168000,2.04,.72,1.87,.52,140,65,60,41,.10,.15),
            [decimal[]]@(480,1800,170000,176000,2.08,.70,1.82,.47,97,55,55,44,.10,.13),
            [decimal[]]@(500,2700,172000,181000,2.10,.68,1.80,.43,85,52,52,46,.10,.12),
            [decimal[]]@(500,3450,174000,185000,2.12,.67,1.80,.42,85,50,50,47,.10,.11),
            [decimal[]]@(500,3900,175000,185000,2.13,.66,1.80,.42,85,49,50,48,.10,.105),
            [decimal[]]@(500,4300,175000,185000,2.14,.65,1.82,.42,85,49,52,48,.10,.10),
            [decimal[]]@(500,4500,175000,185000,2.14,.65,1.86,.42,85,49,54,49,.10,.10)
        )
    }
}

# D liquidation bridge (judgments), paid at the end of model period 2.
$Distress = @{
    Period = 2; CashUseP1 = [decimal]650; CashUseP2 = [decimal]150
    TruckAndPropertyProceeds = [decimal]65; IPRightsProceeds = [decimal]15
    RestrictedCashReleased = [decimal]0; OtherAssetsCollected = [decimal]10
    IncrementalLeaseAndSupplierExit = [decimal]65; UnsettledTradeAndEmployeeClaims = [decimal]55
    SeveranceProfessionalAndClosure = [decimal]50
}

if (([decimal]100 / ([decimal]1 + [decimal]0.25)) -ne [decimal]80) {
    throw 'Decimal discount check failed.'
}
$totalProbability = [decimal]0
foreach ($weight in $Probability.Values) { $totalProbability += $weight }
if ($totalProbability -ne 1) { throw 'Scenario probabilities must sum to one.' }

$Rate = $TreasuryYield + $EquityRiskPremium
if ($UseNovemberERP) { $Rate = $TreasuryYield + $NovemberEquityRiskPremium }
$StatutoryRate = $FederalRate + $IncrementalStateRate
$SeptemberLiquid = $September.Cash + $September.Securities
$ElapsedCashUse = $Q4CashUse * $PreValuationQ4Months / [decimal]3
$OpeningLiquid = $SeptemberLiquid - $ElapsedCashUse + $UnverifiedOctoberNovemberIssuance
$ExcessAssets = $OpeningLiquid - $OperatingCashFloor
$OpeningPPE = $September.NetPPE + $OctoberNovemberCapex - $OctoberNovemberDepreciation
$OtherOperatingNet = $September.OtherOperatingAssets - $September.OtherOperatingLiabilities
$OpeningNWC = $September.CurrentOperatingAssets - $September.CurrentOperatingLiabilities
$SeptemberInvested = $OperatingCashFloor + $September.NetPPE + $September.AcquiredTechnology + $September.OperatingROU - $September.OperatingLeases + $OtherOperatingNet + $OpeningNWC
$DebtShare = $September.Debt / $SeptemberInvested

function Get-OperatingForecast($Case) {
    $inputRows = $Case.Rows
    $last = [decimal[]]$inputRows[-1].Clone()
    $taasGrowthInputs = @(0)
    if ($Case.TaaSFleetAtCapacity) { $taasGrowthInputs = @(4, 6) }
    foreach ($index in ($taasGrowthInputs + @(1,8,9,11))) {
        $last[$index] *= [decimal]1 + $Case.Growth
    }
    $inputRows = $inputRows + ,$last
    for ($i = 0; $i -lt $inputRows.Count; $i++) {
        $period = $i + 1
        $inputRow = $inputRows[$i]
        $fraction = [decimal]1
        $stub = @{ Revenue = 0; CostOfRevenue = 0; Research = 0; Administration = 0; Capex = 0; Depreciation = 0; SBC = 0 }
        if ($period -eq 1) {
            $fraction = [decimal]11 / [decimal]12
            $stub = $December
        }
        $taasMiles = $inputRow[0] * $inputRow[2] * $fraction / [decimal]1000000
        $daasMiles = $inputRow[1] * $inputRow[3] * $fraction / [decimal]1000000
        $taasRevenue = $taasMiles * $inputRow[4] + $stub.Revenue
        $daasRevenue = $daasMiles * $inputRow[5]
        $research = $inputRow[8] * $fraction + $stub.Research
        $administration = $inputRow[9] * $fraction + $stub.Administration
        [pscustomobject]@{
            Period = $period; TaaSTrucks = $inputRow[0]; DaaSTrucks = $inputRow[1]
            TaaSMiles = $taasMiles; DaaSMiles = $daasMiles
            TaaSRevenue = $taasRevenue; DaaSRevenue = $daasRevenue; Revenue = $taasRevenue + $daasRevenue
            TaaSCost = $taasMiles * $inputRow[6] + $stub.CostOfRevenue
            DaaSCost = $daasMiles * $inputRow[7]; Research = $research; Administration = $administration
            SBC = ($inputRow[8] + $inputRow[9]) * $fraction * $inputRow[13] + $stub.SBC
            Capex = $inputRow[10] * $fraction + $stub.Capex
            TangibleDA = $inputRow[11] * $fraction + $stub.Depreciation
            TradeWCRatio = $inputRow[12]
        }
    }
}

function Get-CaseValue($Case, [decimal]$DiscountRate, [decimal]$Leverage, [bool]$HoldRatios) {
    $newReturn = $Case.MoatReturn
    if ($newReturn -eq 0) { $newReturn = $DiscountRate }
    $cashFlowReturn = $Case.MoatReturn
    if ($cashFlowReturn -eq 0) { $cashFlowReturn = $Rate }
    $operatingRows = @(Get-OperatingForecast $Case)
    $amortizationRevenue = [decimal]0
    foreach ($row in $operatingRows) {
        if ($row.Period -le $AmortizationEnd) { $amortizationRevenue += $row.Revenue }
    }
    $remainingAcquired = $September.AcquiredTechnology
    $ppe = $OpeningPPE
    $nwc = $OpeningNWC
    $debt = $September.Debt
    $openingEquity = $OperatingCashFloor + $ppe + $remainingAcquired + $September.OperatingROU - $September.OperatingLeases + $OtherOperatingNet + $nwc - $debt
    $presentValue = [decimal]0
    $discountFactor = [decimal]1
    $rows = @()
    $previousRevenue = [decimal]0
    $federalOld = $FiledFederalNOL * $LegacyFederalNOLUsable
    $stateOld = $FiledStateNOL * $LegacyStateNOLUsable
    $stateExpiry = $stateOld / $StateLegacyExpiryYears
    $federalNew = ($OperatingLossNineMonths2026 + $OperatingLossOctoberNovember) * $RecentFederalLossUsable
    $stateNew = ($OperatingLossNineMonths2026 + $OperatingLossOctoberNovember) * $RecentStateLossUsable
    $federalCredit = $FiledFederalCredit * $LegacyCreditUsable
    $stateCredit = $FiledStateCredit * $LegacyCreditUsable
    $fixedStateCreditExpiry = $stateCredit * $StateCreditExpiryRate

    foreach ($row in $operatingRows) {
        $period = $row.Period
        $year = $ValuationDate.Year + $period
        $revenue = $row.Revenue
        $amortization = [decimal]0
        if ($period -lt $AmortizationEnd) {
            $amortization = $September.AcquiredTechnology * $revenue / $amortizationRevenue
        } elseif ($period -eq $AmortizationEnd) {
            $amortization = $remainingAcquired
        }
        $remainingAcquired -= $amortization
        $grossProfit = $revenue - $row.TaaSCost - $row.DaaSCost - $amortization
        $ebit = $grossProfit - $row.Research - $row.Administration
        $da = $row.TangibleDA + $amortization
        $fixedCosts = $row.Research + $row.Administration
        $currentLiabilities = $fixedCosts * $CurrentLiabilityFixedExpenseRatio + $revenue * $TradePayableRatio
        $currentAssets = $fixedCosts * $CurrentAssetFixedExpenseRatio + $revenue * ($row.TradeWCRatio + $TradePayableRatio)
        $endingNWC = $currentAssets - $currentLiabilities
        $capex = $row.Capex
        if ($HoldRatios -and $period -gt $PreFade) {
            $fixed = $rows[$PreFade - 1]
            $ebit = $revenue * $fixed.RecurringMargin - $amortization
            $grossProfit = $ebit + $fixedCosts
            $da = $revenue * $fixed.TangibleDARatio + $amortization
            $capex = $revenue * $fixed.CapexRatio
            $endingNWC = $revenue * $fixed.NWCRatio
            $currentAssets = $endingNWC + $currentLiabilities
        } elseif ($period -eq 10) {
            $capex = $Case.Growth / $cashFlowReturn * $ebit * ([decimal]1 - $StatutoryRate) + $da - ($endingNWC - $nwc)
        }
        $wcInvestment = $endingNWC - $nwc
        $netInvestment = $capex - $da + $wcInvestment
        $netBorrowing = [math]::Max(-$debt, $Leverage * $netInvestment)
        $interest = $debt * $InterestRate
        $debt += $netBorrowing
        $pretax = $ebit - $interest
        $taxable = $pretax + $amortization
        if ($year -ge 2029) { $stateOld = [math]::Max([decimal]0, $stateOld - $stateExpiry) }
        if ($year -ge 2032) { $stateCredit = [math]::Max([decimal]0, $stateCredit - $fixedStateCreditExpiry) }
        if ($year -eq 2036) { $federalOld *= [decimal]1 - $FederalLegacyFirstExpiry }
        $tax = [decimal]0
        if ($taxable -le 0) {
            $federalNew -= $taxable * $RecentFederalLossUsable
            $stateNew -= $taxable * $RecentStateLossUsable
        } else {
            $federalUse = [math]::Min($federalOld + $federalNew, $FederalNOLDeductionCap * $taxable)
            $stateUse = [math]::Min($stateOld + $stateNew, $StateNOLDeductionCap * $taxable)
            $oldFederalUse = [math]::Min($federalOld, $federalUse)
            $oldStateUse = [math]::Min($stateOld, $stateUse)
            $federalOld -= $oldFederalUse
            $stateOld -= $oldStateUse
            $federalNew -= $federalUse - $oldFederalUse
            $stateNew -= $stateUse - $oldStateUse
            $grossFederalTax = ($taxable - $federalUse) * $FederalRate
            $grossStateTax = ($taxable - $stateUse) * $IncrementalStateRate
            $federalCreditUse = [math]::Min($federalCredit, $grossFederalTax * $CreditOffsetCap)
            $stateCreditUse = [math]::Min($stateCredit, $grossStateTax * $CreditOffsetCap)
            $federalCredit -= $federalCreditUse
            $stateCredit -= $stateCreditUse
            $tax = $grossFederalTax + $grossStateTax - $federalCreditUse - $stateCreditUse
        }
        $netIncome = $pretax - $tax
        $ownerCashFlow = $netIncome - $netInvestment + $netBorrowing
        $equity = $openingEquity + $netIncome - $ownerCashFlow
        $ppe += $capex - ($da - $amortization)
        $leaseAsset = $September.OperatingROU
        $leaseLiability = $September.OperatingLeases
        $assets = $OperatingCashFloor + $currentAssets + $ppe + $remainingAcquired + $leaseAsset + $September.OtherOperatingAssets
        $liabilities = $currentLiabilities + $leaseLiability + $September.OtherOperatingLiabilities + $debt
        if ([math]::Abs($assets - $liabilities - $equity) -gt [decimal]0.0000001 -or $ppe -lt 0) {
            throw "Operating balance sheet failed in period $period."
        }
        $discountFactor *= [decimal]1 + $DiscountRate
        $pv = $ownerCashFlow / $discountFactor
        $presentValue += $pv
        $salesGrowth = [decimal]0
        if ($previousRevenue -gt 0) { $salesGrowth = $revenue / $previousRevenue - 1 }
        $rows += [pscustomobject][ordered]@{
            Period = $period; Year = $year; TaaSTrucks = $row.TaaSTrucks; DaaSTrucks = $row.DaaSTrucks
            TaaSMiles = $row.TaaSMiles; DaaSMiles = $row.DaaSMiles; TaaS = $row.TaaSRevenue; DaaS = $row.DaaSRevenue
            Sales = $revenue; Growth = $salesGrowth; GrossProfit = $grossProfit; Research = $row.Research; SGA = $row.Administration
            SBC = $row.SBC; EBIT = $ebit; EBITMargin = $ebit / $revenue; Interest = $interest; Tax = $tax
            NetIncome = $netIncome; DA = $da; Capex = $capex; WCInvestment = $wcInvestment
            NetBorrowing = $netBorrowing; NetInvestment = $netInvestment; OCFlow = $ownerCashFlow; PV = $pv
            CurrentAssets = $currentAssets; CurrentLiabilities = $currentLiabilities
            TangiblePPE = $ppe; AcquiredTech = $remainingAcquired; NWC = $endingNWC
            Assets = $assets; Liabilities = $liabilities; Debt = $debt; Equity = $equity
            RecurringMargin = ($ebit + $amortization) / $revenue
            TangibleDARatio = ($da - $amortization) / $revenue
            CapexRatio = $capex / $revenue; NWCRatio = $endingNWC / $revenue
            FederalNOL = $federalOld + $federalNew; StateNOL = $stateOld + $stateNew
            FederalCredit = $federalCredit; StateCredit = $stateCredit
        }
        $openingEquity = $equity
        $nwc = $endingNWC
        $previousRevenue = $revenue
    }

    $last = $rows[-1]
    $terminalSales = $last.Sales * (1 + $Case.Growth)
    $terminalEBIT = $terminalSales * $last.EBITMargin
    $terminalNOPAT = $terminalEBIT * (1 - $StatutoryRate)
    $terminalNetIncome = $terminalNOPAT - $debt * $InterestRate * (1 - $StatutoryRate)
    $terminalReinvestmentRate = $Case.Growth / $newReturn
    $terminalNetInvestment = $terminalReinvestmentRate * $terminalNOPAT
    $terminalBorrowing = $Leverage * $terminalNetInvestment
    $terminalOCF = $terminalNetIncome - $terminalNetInvestment + $terminalBorrowing
    $terminalValue = $terminalOCF / ($DiscountRate - $Case.Growth)
    $presentTerminal = $terminalValue / $discountFactor
    $unfloored = $presentValue + $presentTerminal + $ExcessAssets
    if (-not $HoldRatios -and $cashFlowReturn -eq $newReturn) {
        $steadyRatioInvestment = $last.Capex * (1 + $Case.Growth) - $last.DA * (1 + $Case.Growth) + $last.NWC * $Case.Growth
        if ([math]::Abs($steadyRatioInvestment - $terminalNetInvestment) -gt [decimal]0.0000001) {
            throw 'Terminal reinvestment and period-10 ratios do not reconcile.'
        }
    }
    [pscustomobject]@{
        Rows = $rows; Rate = $DiscountRate; R = $newReturn; ReinvestmentRate = $terminalReinvestmentRate
        P11Sales = $terminalSales; P11EBIT = $terminalEBIT; P11NOPAT = $terminalNOPAT
        P11NI = $terminalNetIncome; P11Investment = $terminalNetInvestment; P11OCF = $terminalOCF
        TerminalValue = $terminalValue; PVFlows = $presentValue; PVTerminal = $presentTerminal
        Unfloored = $unfloored; Equity = [math]::Max([decimal]0, $unfloored)
        UnflooredPerShare = $unfloored / $DilutedShares
        PerShare = [math]::Max([decimal]0, $unfloored) / $DilutedShares
    }
}

function Get-DistressValue([decimal]$DiscountRate) {
    $cashAtResolution = $OpeningLiquid - $Distress.CashUseP1 - $Distress.CashUseP2
    $assetSales = $Distress.TruckAndPropertyProceeds + $Distress.IPRightsProceeds + $Distress.OtherAssetsCollected + $Distress.RestrictedCashReleased
    $exitCosts = $Distress.IncrementalLeaseAndSupplierExit + $Distress.UnsettledTradeAndEmployeeClaims + $Distress.SeveranceProfessionalAndClosure
    $unflooredRecovery = $cashAtResolution + $assetSales - $exitCosts - $September.Debt
    $factor = [decimal]1
    for ($t = 1; $t -le $Distress.Period; $t++) { $factor *= 1 + $DiscountRate }
    $unfloored = $unflooredRecovery / $factor
    [pscustomobject]@{
        Cash = $cashAtResolution; Proceeds = $assetSales; Claims = $exitCosts
        UnflooredRecovery = $unflooredRecovery; Unfloored = $unfloored
        UnflooredPerShare = $unfloored / $DilutedShares
        PerShare = [math]::Max([decimal]0, $unfloored) / $DilutedShares
    }
}

$historicalIC = @{}
foreach ($period in $HistoricalCapital.Keys) {
    $balances = $HistoricalCapital[$period]
    $historicalIC[$period] = $balances[0] - $balances[1] - $balances[2] - $balances[3] - $balances[4] + $balances[5]
}
$benchmarkCapital24 = $Benchmark.Debt24 + $Benchmark.Equity24 - $Benchmark.Cash24 - $Benchmark.Securities24
$benchmarkCapital25 = $Benchmark.Debt25 + $Benchmark.Equity25 - $Benchmark.Cash25 - $Benchmark.Securities25
$benchmarkROIC = ($Benchmark.EBIT - $Benchmark.LitigationGain) * (1 - $StatutoryRate) / (($benchmarkCapital24 + $benchmarkCapital25) / [decimal]2)
'Constants: r={0:F4} shares={1:F2} liquid={2:F4} excess={3:F4} SeptemberIC={4:F2} L={5:F4}' -f $Rate, $DilutedShares, $OpeningLiquid, $ExcessAssets, $SeptemberInvested, $DebtShare
'Opening: operating cash={0} net PP&E={1} technology={2} NWC={3} other net={4}' -f $OperatingCashFloor, $OpeningPPE, $September.AcquiredTechnology, $OpeningNWC, $OtherOperatingNet
'Historical IC: FY23={0} FY24={1} FY25={2} Sep25={3} Sep26={4}; benchmark capital={5}/{6}, ROIC={7:P2}' -f $historicalIC.FY2023, $historicalIC.FY2024, $historicalIC.FY2025, $historicalIC.Sep2025, $historicalIC.Sep2026, $benchmarkCapital24, $benchmarkCapital25, $benchmarkROIC
'Historical ROIC: FY23 closing={0:P2}, FY24 average={1:P2}, FY25 average={2:P2}, LTM average={3:P2}' -f ($HistoricalEBIT.FY2023 / $historicalIC.FY2023), ($HistoricalEBIT.FY2024 / (($historicalIC.FY2023 + $historicalIC.FY2024) / 2)), ($HistoricalEBIT.FY2025 / (($historicalIC.FY2024 + $historicalIC.FY2025) / 2)), ($HistoricalEBIT.LTM / (($historicalIC.Sep2025 + $historicalIC.Sep2026) / 2))

$weighted = [decimal]0
$summary = foreach ($id in $Cases.Keys) {
    $case = $Cases[$id]
    $base = Get-CaseValue $case $Rate $DebtShare $false
    $lower = Get-CaseValue $case ($Rate - [decimal]0.01) $DebtShare $false
    $higher = Get-CaseValue $case ($Rate + [decimal]0.01) $DebtShare $false
    $noBorrowing = Get-CaseValue $case $Rate ([decimal]0) $false
    $hold = Get-CaseValue $case $Rate $DebtShare $true
    $weighted += $base.PerShare * $Probability[$id]
    if ($ReportTables) {
        'CASE {0} P&L and cash flow' -f $id
        foreach ($row in $base.Rows) {
            '| {0} | {1:N1} / {2:N1} | {3:N1} / {4:N1} | {5:N1} | {6:P1} | {7:N1} | {8:N1} / {9:N1} | {10:N1} | {11:N1} / {12:P1} | {13:N1} | {14:N1} | {15:N1} / {16:N1} / {17:N1} | {18:N1} / {19:N1} |' -f
                $row.Period, $row.TaaSMiles, $row.TaaS, $row.DaaSMiles, $row.DaaS, $row.Sales, $row.Growth,
                $row.GrossProfit, $row.Research, $row.SGA, $row.SBC, $row.EBIT, $row.EBITMargin, $row.Tax,
                $row.NetIncome, $row.DA, $row.Capex, $row.WCInvestment, $row.OCFlow, $row.PV
        }
        'CASE {0} balance sheet' -f $id
        foreach ($row in $base.Rows) {
            '| {0} | {1:N1} / {2:N1} | {3:N1} / {4:N1} | {5:N1} | {6:N1} | {7:N1} |' -f
                $row.Period, $row.CurrentAssets, $row.CurrentLiabilities, $row.TangiblePPE, $row.AcquiredTech,
                $row.Assets, $row.Liabilities, $row.Equity
        }
        $details = 'R','ReinvestmentRate','P11Sales','P11EBIT','P11NOPAT','P11NI','P11Investment','P11OCF','TerminalValue','PVFlows','PVTerminal','Unfloored','UnflooredPerShare','PerShare'
        ($details | ForEach-Object { '{0}={1:F5}' -f $_, $base.$_ }) -join ' '
        $cashRequired = [decimal]0
        foreach ($row in $base.Rows) { $cashRequired -= [math]::Min([decimal]0, $row.OCFlow) }
        'Undiscounted negative owner cash flow sum={0:F3}; after excess assets={1:F3}' -f $cashRequired, ($cashRequired - $ExcessAssets)
    } elseif ($Compact) {
        'CASE {0}' -f $id
        $columns = 'Period','TaaSTrucks','DaaSTrucks','TaaSMiles','DaaSMiles','TaaS','DaaS','Sales','Growth','GrossProfit','Research','SGA','SBC','EBIT','EBITMargin','Tax','NetIncome','DA','Capex','WCInvestment','OCFlow','PV','CurrentAssets','CurrentLiabilities','TangiblePPE','AcquiredTech','NWC','Assets','Liabilities','Equity','FederalNOL','StateNOL','FederalCredit','StateCredit'
        $columns -join '|'
        foreach ($row in $base.Rows) { ($columns | ForEach-Object { '{0:F2}' -f $row.$_ }) -join '|' }
        $details = 'R','ReinvestmentRate','P11Sales','P11EBIT','P11NOPAT','P11NI','P11Investment','P11OCF','TerminalValue','PVFlows','PVTerminal','Unfloored','UnflooredPerShare','PerShare'
        ($details | ForEach-Object { '{0}={1:F5}' -f $_, $base.$_ }) -join ' '
    } else {
        'CASE {0}' -f $id
        $base.Rows | Select-Object Period, Year, TaaSTrucks, DaaSTrucks, TaaS, DaaS, Sales, Growth, GrossProfit, Research, SGA, SBC, EBIT, Tax, NetIncome | Format-Table -AutoSize | Out-String -Width 240
        $base.Rows | Select-Object Period, DA, Capex, WCInvestment, NetBorrowing, OCFlow, PV, TangiblePPE, AcquiredTech, NWC, Assets, Liabilities, Equity | Format-Table -AutoSize | Out-String -Width 240
        $base | Select-Object -ExcludeProperty Rows -Property * | Format-List | Out-String
    }
    'Sensitivity {0}: low={1:F5}, high={2:F5}, no-debt={3:F5}, held={4:F5}; base={5:F5}' -f $id, $lower.PerShare, $higher.PerShare, $noBorrowing.PerShare, $hold.PerShare, $base.PerShare
    'Unfloored {0}: low={1:F5}, high={2:F5}, no-debt={3:F5}, held={4:F5}; P7 recurring margin={5:P2}, tangible D&A={6:P2}, capex={7:P2}, NWC={8:P2}' -f $id, $lower.UnflooredPerShare, $higher.UnflooredPerShare, $noBorrowing.UnflooredPerShare, $hold.UnflooredPerShare, $base.Rows[$PreFade - 1].RecurringMargin, $base.Rows[$PreFade - 1].TangibleDARatio, $base.Rows[$PreFade - 1].CapexRatio, $base.Rows[$PreFade - 1].NWCRatio
}
$summary
$resolution = Get-DistressValue $Rate
'D cash={0:F5}, asset proceeds={1:F5}, claims={2:F5}, unfloored recovery={3:F5}, unfloored PV={4:F5}, unfloored share={5:F5}, floored share={6:F5}' -f $resolution.Cash, $resolution.Proceeds, $resolution.Claims, $resolution.UnflooredRecovery, $resolution.Unfloored, $resolution.UnflooredPerShare, $resolution.PerShare
$distressLower = Get-DistressValue ($Rate - [decimal]0.01)
$distressHigher = Get-DistressValue ($Rate + [decimal]0.01)
'D rate sensitivity: low={0:F5}, high={1:F5}, unfloored low={2:F5}, unfloored high={3:F5}' -f $distressLower.PerShare, $distressHigher.PerShare, $distressLower.UnflooredPerShare, $distressHigher.UnflooredPerShare
$weighted += $resolution.PerShare * $Probability.D
'Weighted value per share: {0:F8}' -f $weighted
