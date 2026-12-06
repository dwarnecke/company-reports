param([switch]$Compact)

$ErrorActionPreference = 'Stop'

# USD millions, except per-share figures and indicated percentages.
$treasuryYield = [decimal]'0.0493'  # Treasury nominal 10-year par yield, 2026-11-30
$equityPremium = [decimal]'0.0441'  # Damodaran adjusted payout, 2026-11-01
$shares = [decimal]'190.684646'    # Research's valuation-date diluted proxy
$july = @{
    Cash = [decimal]3607.669; Equity = [decimal]31151.379
    DebtBook = [decimal]10037.360; DebtFace = [decimal]10110.449
    PayableInterest = [decimal]170.462; Receivables = [decimal]1318.747
    Inventory = [decimal]479.129; Prepaid = [decimal]1238.791
    ExtendedContractAssets = [decimal]364.200; PayablesAndAccruals = [decimal]1480.598
    ContractLiabilities = [decimal]2715.109; PPE = [decimal]749.598
    AcquiredIntangibles = [decimal]11458.656; Goodwill = [decimal]26834.774
    RightOfUse = [decimal]694.603; LeaseLiability = [decimal]804.429
    OtherLongAssets = [decimal]1248.781; DeferredTaxAsset = [decimal]95.515; DeferredTaxLiability = [decimal]850.250
    OtherLongLiabilities = [decimal]1537.388; ReceivableFromSale = [decimal]22.202
    MarketableEquity = [decimal]0.684; TotalAssets = [decimal]47726.263
    OperatingCashFlowYTD = [decimal]2298.603; CapexYTD = [decimal]156.089
    SharePlanProceedsYTD = [decimal]124.585; ShareSettlementTaxYTD = [decimal]262.761
}
$bridge = @{
    FY26CFO = [decimal]2800; FY26Capex = [decimal]225; FY27Capex = [decimal]500
    NovemberCFO = [decimal]240; ASR = [decimal]1000; MaturedPrincipal = [decimal]11.057
    MinimumCash = [decimal]850; TrappedReserve = [decimal]400
    NovemberAccruedInterest = [decimal]85; OrdinaryStubDA = [decimal]65
    StubCoreWorkingCapital = [decimal]150; FY26Q4AcquiredAmort = [decimal]401.849
}
$baseRevenue = [decimal[]]@(4970, 2980, 1765) # FY26 estimate, EDA and Other, Ansys, Design IP
$purchasedAmort = [decimal[]]@(1542.106, 1383.126, 1380.166, 1374.666, 1310, 1120, 1020, 860, 470, 65, 45)
$finiteIntangibleShare = [decimal]0.40
$newIntangibleLife = 8
$legacyTaxTiming = [decimal]0.06  # cash tax above book expense per dollar of legacy acquired amortization
$ordinaryRates = @{
    Eda = [decimal[]]@(13,12,11,9,8,7,6,5,4.5,4.2,4)
    Simulation = [decimal[]]@(10.8,10,9,8,7,6,5,4.5,4.2,4,3.8)
    IP = [decimal[]]@(14,12,10,9,8,7,6,5,4.5,4.2,4)
}

# Revenue growth covers FY27 through FY37. Ratio anchors are for periods 1, 6, 10.
# Anchor order: EDA gross, simulation gross, IP gross, R&D, sales, G&A,
# capex, ordinary D&A, net core working capital, gross WC assets, minimum cash,
# other productive investment, normalized tax, average interest on opening debt.
# Gross and expense ratios exclude acquired amortization and identified restructuring, include SBC.
$cases = [ordered]@{
    A = @{
        Label = 'Durable Workflows'; Probability = [decimal]0.40; G = [decimal]0.034; R = [decimal]0.14
        Growth = $ordinaryRates
        First = [decimal[]]@(83.5,87,73,29.1,15.7,7.0,4.48,1.85,-4.5,33,7.8,.75,21.5,5.15)
        Peak = [decimal[]]@(84.2,88.1,76.5,25.5,13.7,5.1,3.35,2.30,-4.8,32,7.8,2.60,22,5.55)
        Last = [decimal[]]@(83.3,87,76,27,15,5.8,2.70,2.15,-4.1,32,7.8,6.35,22,5.70)
        Restructure = [decimal]75
    }
    B = @{
        Label = 'Co-Design Standard'; Probability = [decimal]0.20; G = [decimal]0.038; R = [decimal]0.16
        Growth = @{
            Eda = [decimal[]]@(15.5,17,16,14,12,10,8,7,6,5,4.8)
            Simulation = [decimal[]]@(13.5,15,14,13,11,9,8,7,6,5,4.8)
            IP = [decimal[]]@(14.5,13,12,10,9,8,7,6,5,4.8,4.6)
        }
        First = [decimal[]]@(84,87.3,73,29.4,15.5,6.9,4.65,1.85,-4.2,33,7.8,1.20,21.5,5.15)
        Peak = [decimal[]]@(86.5,89.5,77.5,26,13.3,5,3.9,2.65,-4.5,33,7.8,3.40,22,5.50)
        Last = [decimal[]]@(85,89,77,26.8,14.2,5.6,3.20,2.55,-3.8,32.5,7.8,6.65,22,5.55)
        Restructure = [decimal]75
    }
    C = @{
        Label = 'Custom IP Royalties'; Probability = [decimal]0.15; G = [decimal]0.036; R = [decimal]0.15
        Growth = @{ Eda = $ordinaryRates.Eda; Simulation = $ordinaryRates.Simulation; IP = [decimal[]]@(22,22,22,20,17,14,11,9,7,6,5.5) }
        First = [decimal[]]@(83.5,87,71,29.7,15.6,7,4.60,1.85,-3.6,34,7.8,.95,21.5,5.15)
        Peak = [decimal[]]@(84.2,88.1,84.5,26.1,13.9,5.1,3.6,2.35,-3.2,35,7.8,3.50,22,5.55)
        Last = [decimal[]]@(83.3,87,83,27.7,14.5,5.6,2.90,2.25,-3,34,7.8,6.50,22,5.65)
        Restructure = [decimal]75
    }
    D = @{
        Label = 'IP Socket Loss'; Probability = [decimal]0.15; G = [decimal]0.028; R = [decimal]0.12
        Growth = @{ Eda = $ordinaryRates.Eda; Simulation = $ordinaryRates.Simulation; IP = [decimal[]]@(3.5,-4,-6,-3,0,1,2,2.5,2.5,2.7,2.7) }
        First = [decimal[]]@(83.5,87,68,29.5,15.8,7.15,4.40,1.85,-4.3,33,7.8,.35,22,5.15)
        Peak = [decimal[]]@(83.9,87.7,66,27.7,14.7,5.6,3.2,2.18,-3.4,32,7.8,1.30,22.5,5.95)
        Last = [decimal[]]@(83.3,87,69,28.6,15.2,5.9,2.60,2.08,-3.1,32,7.8,5.30,22.5,6.25)
        Restructure = [decimal]95
    }
    E = @{
        Label = 'Signoff Substitution'; Probability = [decimal]0.08; G = [decimal]0.018; R = $null
        Growth = @{
            Eda = [decimal[]]@(10.5,7,3,-2,-4,-2,0,1,1.5,2,2)
            Simulation = [decimal[]]@(9.5,8,6,4,3,3,3,3,3,3,3)
            IP = [decimal[]]@(10,7,5,3,2,2,2,2,2,2,2)
        }
        First = [decimal[]]@(82.8,86.8,72,29.6,15.9,7.2,4.45,1.85,-4.1,33,7.8,.20,22,5.15)
        Peak = [decimal[]]@(79,85,72,30.8,16.4,6.9,3.1,2.3,-1.7,35,7.8,.90,23,6.75)
        Last = [decimal[]]@(77.5,84,73,31,16.1,6.8,2.50,2.15,-1.4,34,7.8,3.70,23,7.40)
        Restructure = [decimal]100
    }
}

$oldTaxCreditUse = [decimal[]]@(18,16,12,8,6,0,0,0,0,0)
$f = @{
    Probability = [decimal]0.02; Revenue = [decimal]6500; Margin = [decimal]0.12
    Tax = [decimal]0.23; NetMaintenance = [decimal]50; ResidualCash = [decimal]400
    PriorityAndProcess = [decimal]450
}
$historical = @{
    FY23Equity = [decimal]6153.258; FY24Equity = [decimal]8993.206
    FY23Cash = [decimal]1585.605; FY24Cash = [decimal]4050.401
    FY23Debt = [decimal]18.078; FY24Debt = [decimal]15.601
    FY23Revenue = [decimal]5318.014; FY24Revenue = [decimal]6127.436
    FY24EBIT = [decimal]1355.711
    FY23DiscontinuedAssets = [decimal]114.654 + [decimal]908.759
    FY23DiscontinuedLiabilities = [decimal]286.244 + [decimal]33.257
    FY25Equity = [decimal]28327.015; FY25Debt = [decimal]13484.515
    FY25Cash = [decimal]2960.959; TTMEBIT = [decimal]802.356
    Cadence24Equity = [decimal]4673.578; Cadence25Equity = [decimal]5474.181
    Cadence24Debt = [decimal]2476.183; Cadence25Debt = [decimal]2480.150
    Cadence24Cash = [decimal]2644.030; Cadence25Cash = [decimal]3001.317
    Cadence24Revenue = [decimal]4641.264; Cadence25Revenue = [decimal]5296.759
    Cadence25EBIT = [decimal]1492.042; Tax = [decimal]0.22
}

function Get-PresentValue([decimal]$amount, [decimal]$factor) {
    return $amount / $factor
}
$knownFactor = [decimal]'1.10' * [decimal]'1.10'
if ((Get-PresentValue 121 $knownFactor) -ne [decimal]100) { throw 'Known present-value check failed.' }

$r = $treasuryYield + $equityPremium
$novWeight = [decimal]1 / 12
$fiscalWeight = [decimal]1 - $novWeight
$julyCoreAssets = $july.Receivables + $july.Inventory + $july.Prepaid - $july.ReceivableFromSale + $july.ExtendedContractAssets
$julyCoreLiabilities = $july.PayablesAndAccruals - $july.PayableInterest + $july.ContractLiabilities
$julyOtherOperatingAssets = $july.OtherLongAssets - $july.ExtendedContractAssets - $july.MarketableEquity + $july.DeferredTaxAsset
$julyOperatingLiabilities = $julyCoreLiabilities + $july.LeaseLiability + $july.OtherLongLiabilities
$julyCapital = $bridge.MinimumCash + $julyCoreAssets + $july.PPE + $july.AcquiredIntangibles + $july.Goodwill + $july.RightOfUse + $julyOtherOperatingAssets - $julyOperatingLiabilities
$julyCapitalFromFinancing = $july.Equity + $july.DebtBook + $july.PayableInterest - ($july.Cash - $bridge.MinimumCash) - $july.ReceivableFromSale - $july.MarketableEquity
if ($julyCapital -ne $julyCapitalFromFinancing) { throw "July invested capital failed to reconcile: $julyCapital vs $julyCapitalFromFinancing" }
if (($julyCapital + $julyOperatingLiabilities + $july.Cash - $bridge.MinimumCash + $july.ReceivableFromSale + $july.MarketableEquity) -ne $july.TotalAssets) { throw 'July asset classification failed.' }
$L = $july.DebtBook / $julyCapital

$q4CFO = $bridge.FY26CFO - $july.OperatingCashFlowYTD
$stubCapex = $bridge.FY26Capex - $july.CapexYTD + $bridge.FY27Capex * $novWeight
$stubEquityPlanCash = ($july.SharePlanProceedsYTD - $july.ShareSettlementTaxYTD) * [decimal]4 / 9
$novCash = $july.Cash + $q4CFO + $bridge.NovemberCFO - $stubCapex + $stubEquityPlanCash - $bridge.ASR - $bridge.MaturedPrincipal
$excess = $novCash - $bridge.MinimumCash - $bridge.TrappedReserve - $bridge.NovemberAccruedInterest + $july.ReceivableFromSale + $july.MarketableEquity
$debtStart = $july.DebtFace - $bridge.MaturedPrincipal
$opening = @{
    Cash = $bridge.MinimumCash; WCAssets = $julyCoreAssets + $bridge.StubCoreWorkingCapital; WCLiabilities = $julyCoreLiabilities
    PPE = $july.PPE + $stubCapex - $bridge.OrdinaryStubDA
    Acquired = $july.AcquiredIntangibles - $bridge.FY26Q4AcquiredAmort - $purchasedAmort[0] * $novWeight
    OtherAssets = $julyOtherOperatingAssets; Debt = $debtStart
}
$opening.WC = $opening.Cash + $opening.WCAssets - $opening.WCLiabilities
$opening.Assets = $opening.Cash + $opening.WCAssets + $opening.PPE + $opening.Acquired + $opening.OtherAssets + $july.Goodwill + $july.RightOfUse
$opening.DeferredLiability = $july.DeferredTaxLiability - ($july.AcquiredIntangibles - $opening.Acquired) * $legacyTaxTiming
$opening.OperatingLiabilities = $opening.WCLiabilities + $july.LeaseLiability + $july.OtherLongLiabilities - $july.DeferredTaxLiability + $opening.DeferredLiability
$opening.Equity = $opening.Assets - $opening.OperatingLiabilities - $debtStart

function Get-Anchor($case, [int]$period, [int]$index) {
    if ($period -le 6) {
        $fraction = [decimal]($period - 1) / 5
        return ($case.First[$index] + $fraction * ($case.Peak[$index] - $case.First[$index])) / 100
    }
    $fraction = [decimal]($period - 6) / 4
    return ($case.Peak[$index] + $fraction * ($case.Last[$index] - $case.Peak[$index])) / 100
}

function Get-Forecast($case, [decimal]$discount, [bool]$noNewDebt, [bool]$hold) {
    $fy = @{}
    $groups = @('Eda', 'Simulation', 'IP')
    for ($group = 0; $group -lt 3; $group++) {
        $amount = $baseRevenue[$group]
        $fy[$groups[$group]] = @($amount)
        foreach ($growthRate in $case.Growth[$groups[$group]]) {
            $amount *= (1 + $growthRate / 100)
            $fy[$groups[$group]] += $amount
        }
    }

    $rows = @()
    $prior = $opening
    $priorRevenue = $baseRevenue[0] + $baseRevenue[1] + $baseRevenue[2]
    foreach ($group in $groups) {
        $priorRevenue += ($fy[$group][1] - $fy[$group][0]) * $novWeight
    }
    $factor = [decimal]1
    $pv = [decimal]0

    for ($year = 1; $year -le 10; $year++) {
        $rates = for ($j = 0; $j -lt 14; $j++) { Get-Anchor $case $year $j }
        $eda = $fy.Eda[$year] * $fiscalWeight + $fy.Eda[$year + 1] * $novWeight
        $simulation = $fy.Simulation[$year] * $fiscalWeight + $fy.Simulation[$year + 1] * $novWeight
        $ip = $fy.IP[$year] * $fiscalWeight + $fy.IP[$year + 1] * $novWeight
        $revenue = $eda + $simulation + $ip
        $gross = $eda * $rates[0] + $simulation * $rates[1] + $ip * $rates[2]
        $rd = $revenue * $rates[3]
        $sales = $revenue * $rates[4]
        $overhead = $revenue * $rates[5]
        $capex = $revenue * $rates[6]
        $ordinaryDA = $revenue * $rates[7]
        $amort = $purchasedAmort[$year - 1] * $fiscalWeight + $purchasedAmort[$year] * $novWeight
        $deferredSettlement = $amort * $legacyTaxTiming
        $deferredLiability = $prior.DeferredLiability - $deferredSettlement
        $newAmort = [decimal]0
        for ($vintage = [Math]::Max(0, $year - 1 - $newIntangibleLife); $vintage -lt $year - 1; $vintage++) {
            $newAmort += $rows[$vintage].OtherProductive * $finiteIntangibleShare / $newIntangibleLife
        }
        $depreciation = $ordinaryDA + $amort + $newAmort
        $coreWC = $revenue * $rates[8]
        $cash = $revenue * $rates[10]
        $wcInvestment = $cash + $coreWC - $prior.WC
        $otherProductive = $revenue * $rates[11]
        $credit = $oldTaxCreditUse[$year - 1]
        $restructuring = [decimal]0
        if ($year -eq 1) { $restructuring = $case.Restructure * $fiscalWeight }
        $ebit = $gross - $rd - $sales - $overhead - $amort - $newAmort - $restructuring
        if ($hold -and $year -gt 6) {
            $reference = $rows[5]
            $ebit = $revenue * $reference.Margin
            $capex = $revenue * $reference.Capex / $reference.Revenue
            $depreciation = $revenue * $reference.DA / $reference.Revenue
            $coreWC = $revenue * $reference.CoreWC / $reference.Revenue
            $cash = $revenue * $reference.Cash / $reference.Revenue
            $wcInvestment = $cash + $coreWC - $prior.WC
            # The sensitivity freezes aggregate D&A even after the booked amortization would unwind.
            $amort = [Math]::Min($prior.Acquired, [Math]::Max([decimal]0, $depreciation - $ordinaryDA - $newAmort))
            $ordinaryDA = $depreciation - $amort - $newAmort
        }
        $interest = $prior.Debt * $rates[13]
        $pretax = $ebit - $interest
        $tax = [Math]::Max([decimal]0, $pretax * $rates[12])
        $netIncome = $pretax - $tax
        $other = $otherProductive - $credit + $deferredSettlement
        $investment = $capex - $depreciation + $wcInvestment + $other
        $borrowing = $L * $investment
        if ($noNewDebt -and $borrowing -gt 0) { $borrowing = [decimal]0 }
        $fcfe = $netIncome - $investment + $borrowing
        $factor *= 1 + $discount
        $periodPV = Get-PresentValue $fcfe $factor
        $pv += $periodPV

        $wcAssets = $revenue * $rates[9]
        $wcLiabilities = $wcAssets - $coreWC
        $ppe = $prior.PPE + $capex - $ordinaryDA
        $acquired = $prior.Acquired - $amort
        $otherAssets = $prior.OtherAssets + $otherProductive - $credit - $newAmort
        $assets = $cash + $wcAssets + $ppe + $acquired + $otherAssets + $july.Goodwill + $july.RightOfUse
        $liabilities = $wcLiabilities + $july.LeaseLiability + $july.OtherLongLiabilities - $july.DeferredTaxLiability + $deferredLiability
        $debt = $prior.Debt + $borrowing
        $equity = $prior.Equity + $netIncome - $fcfe
        $residual = $assets - $liabilities - $debt - $equity
        if ([Math]::Abs($residual) -gt [decimal]'0.0000001') { throw "Balance sheet failed for $($case.Label) P$year." }
        if (!$hold -and ($ppe -lt 0 -or $acquired -lt 0 -or $debt -lt 0 -or $deferredLiability -lt 0)) { throw "Base book value fell below zero for $($case.Label) P$year." }

        $row = [pscustomobject]@{
            P = $year; Eda = $eda; SA = $simulation; IP = $ip; Revenue = $revenue
            Growth = $revenue / $priorRevenue - 1; Gross = $gross; RD = $rd; Sales = $sales; GA = $overhead
            Restructuring = $restructuring; PA = $amort + $newAmort; EBIT = $ebit; Margin = $ebit / $revenue; MarginPct = 100 * $ebit / $revenue
            Interest = $interest; DebtRate = $rates[13]; Tax = $tax; TaxRate = $rates[12]; NI = $netIncome; CashTax = $tax + $deferredSettlement - $credit
            OrdinaryDA = $ordinaryDA; DA = $depreciation; Capex = $capex; WCInvestment = $wcInvestment
            Other = $other; OtherProductive = $otherProductive; NetInvestment = $investment; Borrow = $borrowing; FCFE = $fcfe; DF = 1 / $factor; PV = $periodPV
            Cash = $cash; WCAssets = $wcAssets; WCLiabilities = $wcLiabilities; CoreWC = $coreWC; WC = $cash + $coreWC
            PPE = $ppe; Acquired = $acquired; OtherAssets = $otherAssets; Assets = $assets
            OperatingLiabilities = $liabilities; DeferredLiability = $deferredLiability; Debt = $debt; Equity = $equity; BalanceCheck = $residual
        }
        $rows += $row
        $prior = $row
        $priorRevenue = $revenue
    }

    $last = $rows[9]
    if ([Math]::Abs($last.Growth - $case.G) -gt [decimal]0.02) { throw "Year-ten growth has not converged for $($case.Label)." }
    $terminalR = $case.R
    if ($null -eq $terminalR) { $terminalR = $discount }
    $ebit11 = $last.EBIT * (1 + $case.G)
    $interest11 = $last.Debt * $last.DebtRate
    $nopat11 = $ebit11 * (1 - $last.TaxRate)
    $netIncome11 = ($ebit11 - $interest11) * (1 - $last.TaxRate)
    $reinvestmentShare = $case.G / $terminalR
    $investment11 = $reinvestmentShare * $nopat11
    $borrowing11 = $L * $investment11
    if ($noNewDebt) { $borrowing11 = [decimal]0 }
    $fcfe11 = $netIncome11 - $investment11 + $borrowing11
    $terminal = $fcfe11 / ($discount - $case.G)
    $tvPV = Get-PresentValue $terminal $factor
    $raw = ($pv + $tvPV + $excess) / $shares
    return [pscustomobject]@{
        Rows = $rows; PV = $pv; Ebit11 = $ebit11; NOPAT = $nopat11; Interest11 = $interest11; NI11 = $netIncome11
        R = $terminalR; ReinvestmentShare = $reinvestmentShare; Investment11 = $investment11; Borrow11 = $borrowing11
        FCFE11 = $fcfe11; TV = $terminal; TVPV = $tvPV; Raw = $raw; Value = [Math]::Max([decimal]0, $raw)
        FY27Revenue = $fy.Eda[1] + $fy.Simulation[1] + $fy.IP[1]
        Nov27Revenue = ($fy.Eda[2] + $fy.Simulation[2] + $fy.IP[2]) * $novWeight
        Dec26ToOct27Revenue = ($fy.Eda[1] + $fy.Simulation[1] + $fy.IP[1]) * $fiscalWeight
    }
}

function Get-Recovery([decimal]$discount) {
    $cashFlow = $f.Revenue * $f.Margin * (1 - $f.Tax) - $f.NetMaintenance
    $enterprise = $cashFlow / $discount
    $residual = $enterprise + $f.ResidualCash - $debtStart - $f.PriorityAndProcess
    $raw = (Get-PresentValue $residual (1 + $discount)) / $shares
    return [pscustomobject]@{ CashFlow = $cashFlow; Enterprise = $enterprise; Residual = $residual; Raw = $raw; Value = [Math]::Max([decimal]0, $raw) }
}

function Write-Table($rows, [string[]]$fields, [int]$decimals = 1) {
    $format = 'F' + $decimals
    foreach ($row in $rows) {
        $columns = foreach ($field in $fields) {
            $item = $row.$field
            if ($item -is [decimal]) { $item.ToString($format, [Globalization.CultureInfo]::InvariantCulture) }
            else { $item }
        }
        Write-Output ('| ' + ($columns -join ' | ') + ' |')
    }
}

Write-Output ('Known check: 121 / (1.10 x 1.10) = 100. Exact discount r={0:P2}; July capital={1:F3}; L={2:F8}; shares={3:F6}.' -f $r, $julyCapital, $L, $shares)
Write-Output ('Opening: Q4 operating cash {0:F3}; November operating cash {1:F3}; capex {2:F3}; equity-plan cash {3:F3}; total cash {4:F3}; net excess {5:F3}; debt {6:F3}.' -f $q4CFO, $bridge.NovemberCFO, $stubCapex, $stubEquityPlanCash, $novCash, $excess, $debtStart)
Write-Output ('Opening operating balance: Cash {0:F3}; WC assets {1:F3}; WC liabilities {2:F3}; PPE {3:F3}; acquired {4:F3}; other assets {5:F3}; assets {6:F3}; op liabilities {7:F3}; equity {8:F3}.' -f $opening.Cash,$opening.WCAssets,$opening.WCLiabilities,$opening.PPE,$opening.Acquired,$opening.OtherAssets,$opening.Assets,$opening.OperatingLiabilities,$opening.Equity)

$h = $historical
$fy23IC = $h.FY23Equity + $h.FY23Debt - $h.FY23Cash + $h.FY23Revenue * $bridge.MinimumCash / 9715 - $h.FY23DiscontinuedAssets + $h.FY23DiscontinuedLiabilities
$fy24IC = $h.FY24Equity + $h.FY24Debt - $h.FY24Cash + $h.FY24Revenue * $bridge.MinimumCash / 9715
$fy25IC = $h.FY25Equity + $h.FY25Debt - $h.FY25Cash + [decimal]7054.178 * $bridge.MinimumCash / 9715
$cad24IC = $h.Cadence24Equity + $h.Cadence24Debt - $h.Cadence24Cash + $h.Cadence24Revenue * $bridge.MinimumCash / 9715
$cad25IC = $h.Cadence25Equity + $h.Cadence25Debt - $h.Cadence25Cash + $h.Cadence25Revenue * $bridge.MinimumCash / 9715
$preDealROIC = $h.FY24EBIT * (1 - $h.Tax) / (($fy23IC + $fy24IC) / 2)
$ttmROIC = $h.TTMEBIT * (1 - $h.Tax) / (($fy25IC + $julyCapital) / 2)
$cadenceROIC = $h.Cadence25EBIT * (1 - $h.Tax) / (($cad24IC + $cad25IC) / 2)
Write-Output ('Historical ROIC: FY24 SNPS {0:P2}, TTM SNPS {1:P2}, FY25 CDNS {2:P2}; capital inputs {3:F3}, {4:F3}, {5:F3}, {6:F3}, {7:F3}.' -f $preDealROIC,$ttmROIC,$cadenceROIC,$fy23IC,$fy24IC,$fy25IC,$cad24IC,$cad25IC)

$weighted = [decimal]0
$probabilitySum = $f.Probability
foreach ($caseEntry in $cases.GetEnumerator()) {
    $case = $caseEntry.Value
    $base = Get-Forecast $case $r $false $false
    $lower = Get-Forecast $case ($r - [decimal]0.01) $false $false
    $upper = Get-Forecast $case ($r + [decimal]0.01) $false $false
    $zeroNewDebt = Get-Forecast $case $r $true $false
    $frozen = Get-Forecast $case $r $false $true
    $weighted += $base.Value * $case.Probability
    $probabilitySum += $case.Probability
    Write-Output "`n$($caseEntry.Key) $($case.Label)"
    Write-Output ('Fiscal FY27, Dec-Oct and Nov27: {0:F3} | {1:F3} | {2:F3}' -f $base.FY27Revenue,$base.Dec26ToOct27Revenue,$base.Nov27Revenue)
    if ($Compact) {
        Write-Output 'P | EDA+Other | S&A | IP | Rev | EBIT | Margin % | Interest | Tax | NI | D&A | Capex | WC investment | Other investment | Net borrowing | FCFE'
        Write-Table $base.Rows @('P','Eda','SA','IP','Revenue','EBIT','MarginPct','Interest','Tax','NI','DA','Capex','WCInvestment','Other','Borrow','FCFE')
    }
    else {
        Write-Output 'P | EDA+Other | S&A | IP | Rev | Gross pre PPA | R&D | S&M | G&A | Restructure | PPA | EBIT | Margin % | Interest | Tax | Cash tax | NI'
        Write-Table $base.Rows @('P','Eda','SA','IP','Revenue','Gross','RD','Sales','GA','Restructuring','PA','EBIT','MarginPct','Interest','Tax','CashTax','NI')
        Write-Output 'P | D&A | Capex | WC investment | Other investment | Net borrowing | FCFE | PV'
        Write-Table $base.Rows @('P','DA','Capex','WCInvestment','Other','Borrow','FCFE','PV')
    }
    Write-Output 'P | Operating cash | WC assets | WC liabilities | PP&E | Acquired intangibles | Other operating assets | Total assets | Op liabilities | Debt | Equity'
    Write-Table $base.Rows @('P','Cash','WCAssets','WCLiabilities','PPE','Acquired','OtherAssets','Assets','OperatingLiabilities','Debt','Equity')
    Write-Output ('P10 net investment {0:F3}; P6 EBIT margin {1:P2}; deferred tax liability P0/P10 {2:F3}/{3:F3}; cash tax P1 {4:F3}.' -f $base.Rows[9].NetInvestment, $base.Rows[5].Margin, $opening.DeferredLiability, $base.Rows[9].DeferredLiability, $base.Rows[0].CashTax)
    Write-Output ('Credit check: max closing debt {0:F1}; min EBIT interest cover {1:F2}; P10 growth {2:P2}; P10 margin {3:P2}.' -f (($base.Rows.Debt | Measure-Object -Maximum).Maximum), (($base.Rows | ForEach-Object { $_.EBIT / $_.Interest } | Measure-Object -Minimum).Minimum), $base.Rows[9].Growth, $base.Rows[9].Margin)
    Write-Output ('Terminal: r {0:P2}; g {1:P2}; R {2:P2}; reinvestment share {3:P2}; P11 EBIT {4:F3}; NOPAT {5:F3}; interest {6:F3}; NI {7:F3}; net inv {8:F3}; net borrowing {9:F3}; FCFE {10:F3}; TV {11:F3}; PV TV {12:F3}; PV years {13:F3}.' -f $r,$case.G,$base.R,$base.ReinvestmentShare,$base.Ebit11,$base.NOPAT,$base.Interest11,$base.NI11,$base.Investment11,$base.Borrow11,$base.FCFE11,$base.TV,$base.TVPV,$base.PV)
    Write-Output ('Per share: raw {0:F4}; floored {1:F4}; minus 100bp {2:F4}; plus 100bp {3:F4}; no new debt {4:F4}; frozen {5:F4}.' -f $base.Raw,$base.Value,$lower.Value,$upper.Value,$zeroNewDebt.Value,$frozen.Value)
}

if ($probabilitySum -ne [decimal]1) { throw "Probabilities sum to $probabilitySum." }
$distress = Get-Recovery $r
$weighted += $distress.Value * $f.Probability
Write-Output ('F Creditor Restructuring: cash flow {0:F3}; post-workout operating value {1:F3}; shortfall {2:F3}; unfloored {3:F4}; floored {4:F4}; minus 100bp {5:F4}; plus 100bp {6:F4}.' -f $distress.CashFlow,$distress.Enterprise,$distress.Residual,$distress.Raw,$distress.Value,(Get-Recovery ($r - [decimal]0.01)).Value,(Get-Recovery ($r + [decimal]0.01)).Value)
Write-Output ('Weighted common value per share {0:F6}.' -f $weighted)
