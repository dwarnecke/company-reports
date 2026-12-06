# AVGO stage 3 model. All monetary inputs and outputs are USD billions except per-share values.
# Valuation date: 2026-11-24. Periods end each November 24 from 2027 through 2036.
# All arithmetic is [decimal]. Discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -------------------------
# Inputs shared by outcomes
# -------------------------
[decimal]$Treasury10Y = 0.0492d             # U.S. Treasury daily par yield, 2026-11-23
[decimal]$EquityRiskPremium = 0.0441d        # Damodaran implied US ERP, 2026-11-01
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.035d
[decimal]$Shares = 4.887d                    # billion diluted shares, quarter ended 2026-08-02
[decimal]$FiledCash = 23.975d                 # filed cash at 2026-08-02
[decimal]$EstimatedQ4FreeCashFlow = 14.000d   # judgment anchored to Q3 FCF and Q4 guidance
[decimal]$EstimatedQ4Dividend = 3.100d        # judgment at the Q3 cash dividend run rate
[decimal]$EstimatedQ4DebtRepayment = 2.252d   # assumes current debt was repaid at maturity
[decimal]$StrategicInvestment = 1.000d        # Anthropic investment at cost
[decimal]$CashBridgeBeforeRounding = $FiledCash + $EstimatedQ4FreeCashFlow - $EstimatedQ4Dividend - $EstimatedQ4DebtRepayment - $StrategicInvestment
[decimal]$ValuationCash = 31.500d             # rounded/conservative estimate at 2026-11-24
[decimal]$MinimumCash = 5.29445d             # 5% x estimated FY2026 revenue of $105.889bn
[decimal]$ExcessAssets = $ValuationCash - $MinimumCash + $StrategicInvestment
[decimal]$FiledDebt = 59.419d                 # carrying debt at 2026-08-02
[decimal]$FiledEquity = 99.690d
[decimal]$FiledMinimumCash = 4.45520d         # 5% x TTM revenue of $89.104bn
[decimal]$FiledExcessCash = $FiledCash - $FiledMinimumCash
[decimal]$FiledInvestedCapital = $FiledDebt + $FiledEquity - $FiledExcessCash
[decimal]$DebtShare = $FiledDebt / $FiledInvestedCapital
[decimal]$OpeningDebt = 57.167d               # bridge assumes FY2026 current maturities were repaid
[decimal]$FiledNetWorkingCapital = 9.612d     # AR + inventory + other CA - AP - comp - other CL
[decimal]$OpeningNetWorkingCapital = 12.70668d # 12% x estimated FY2026 revenue
[decimal]$EstimatedQ4Capex = 1.400d
[decimal]$EstimatedQ4DandA = 2.100d
[decimal]$EstimatedQ4NwcInvestment = $OpeningNetWorkingCapital - $FiledNetWorkingCapital
[decimal]$OpeningInvestedCapital = $FiledInvestedCapital + $EstimatedQ4Capex - $EstimatedQ4DandA + $EstimatedQ4NwcInvestment

# Long-run benchmark inputs.
[decimal]$LongRunRealGrowth = 0.020d
[decimal]$LongRunInflation = 0.020d
[decimal]$LongRunNominalBenchmark = (1d + $LongRunRealGrowth) * (1d + $LongRunInflation) - 1d
[decimal]$BenchmarkTaxRate = 0.21d
[decimal]$SemiconductorAfterTaxMargin = 0.3466d
[decimal]$SoftwareAfterTaxMargin = 0.3262d
[decimal]$SemiconductorPretaxMargin = $SemiconductorAfterTaxMargin / (1d - $BenchmarkTaxRate)
[decimal]$SoftwarePretaxMargin = $SoftwareAfterTaxMargin / (1d - $BenchmarkTaxRate)

# Historical return on invested capital check.
[decimal]$PriorDebt = 65.136d
[decimal]$PriorEquity = 81.292d
[decimal]$PriorCash = 16.178d
[decimal]$PriorMinimumCash = 3.19435d          # 5% x FY2025 revenue of $63.887bn
[decimal]$PriorInvestedCapital = $PriorDebt + $PriorEquity - ($PriorCash - $PriorMinimumCash)
[decimal]$AverageInvestedCapital = ($PriorInvestedCapital + $FiledInvestedCapital) / 2d
[decimal]$TtmOperatingIncome = 42.814d
[decimal]$NormalizedTaxRate = 0.16d
[decimal]$HistoricalRoc = ($TtmOperatingIncome * (1d - $NormalizedTaxRate)) / $AverageInvestedCapital

# Common period assumptions. SBC is a memo line included in, not added back to, operating income.
[decimal[]]$TaxRates = @(0.16d,0.17d,0.18d,0.19d,0.20d,0.21d,0.21d,0.21d,0.21d,0.21d)
[decimal[]]$SbcRatios = @(0.050d,0.040d,0.035d,0.032d,0.030d,0.030d,0.030d,0.030d,0.030d,0.030d)
[decimal[]]$BaseInterestRates = @(0.050d,0.050d,0.050d,0.050d,0.050d,0.050d,0.050d,0.050d,0.050d,0.050d)
[decimal[]]$StressInterestRates = @(0.050d,0.065d,0.065d,0.060d,0.055d,0.0525d,0.050d,0.050d,0.050d,0.050d)
[decimal[]]$DandARatios = @(0.048d,0.035d,0.030d,0.027d,0.026d,0.026d,0.027d,0.028d,0.029d,0.030d)
[decimal[]]$NoOtherReinvestment = @(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
[decimal[]]$FinancingUnwindReinvestment = @(5d,15d,0d,0d,0d,0d,0d,0d,0d,0d)

# Recovery waterfall for O6.
[decimal]$O6CashAndInvestmentsRecovery = 31.500d
[decimal]$O6ReceivableRecovery = 14.000d
[decimal]$O6InventoryAndPpeRecovery = 8.000d
[decimal]$O6BusinessAndIpSaleRecovery = 70.000d
[decimal]$O6DebtClaims = 57.167d
[decimal]$O6OperatingClaims = 25.000d
[decimal]$O6AiCommitmentClaims = 75.000d
[decimal]$O6AdministrationClaims = 5.000d

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$SemiconductorRevenue,
        [decimal[]]$SoftwareRevenue,
        [decimal[]]$OperatingMargins,
        [decimal[]]$CapexRatios,
        [decimal[]]$NetWorkingCapitalRatios,
        [decimal[]]$OtherReinvestment,
        [decimal[]]$InterestRates,
        [decimal]$ReturnOnNewCapital,
        [decimal]$OtherReinvestmentDebtShare
    )
    [pscustomobject]@{
        Id = $Id
        Name = $Name
        Probability = $Probability
        SemiconductorRevenue = $SemiconductorRevenue
        SoftwareRevenue = $SoftwareRevenue
        OperatingMargins = $OperatingMargins
        CapexRatios = $CapexRatios
        DandARatios = $DandARatios
        NetWorkingCapitalRatios = $NetWorkingCapitalRatios
        SbcRatios = $SbcRatios
        TaxRates = $TaxRates
        OtherReinvestment = $OtherReinvestment
        InterestRates = $InterestRates
        ReturnOnNewCapital = $ReturnOnNewCapital
        OtherReinvestmentDebtShare = $OtherReinvestmentDebtShare
    }
}

$Outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Open Standard' -Probability 0.20d `
        -SemiconductorRevenue @(132.2d,245d,310d,360d,400d,430d,455d,476d,494d,511d) `
        -SoftwareRevenue @(35d,39d,43d,47d,51d,55d,59d,63d,67d,70d) `
        -OperatingMargins @(0.520d,0.540d,0.550d,0.550d,0.540d,0.530d,0.520d,0.510d,0.505d,0.500d) `
        -CapexRatios @(0.040d,0.040d,0.038d,0.036d,0.035d,0.034d,0.033d,0.032d,0.032d,0.032d) `
        -NetWorkingCapitalRatios @(0.125d,0.120d,0.110d,0.100d,0.095d,0.090d,0.085d,0.080d,0.080d,0.080d) `
        -OtherReinvestment $NoOtherReinvestment -InterestRates $BaseInterestRates `
        -ReturnOnNewCapital 0.2053d -OtherReinvestmentDebtShare $DebtShare),
    (New-Outcome -Id 'O2' -Name 'Design-In Harvest' -Probability 0.45d `
        -SemiconductorRevenue @(132.2d,205d,235d,250d,260d,270d,278d,286d,295d,305d) `
        -SoftwareRevenue @(34.7d,38d,41d,44d,47d,50d,53d,56d,59d,62d) `
        -OperatingMargins @(0.510d,0.520d,0.520d,0.515d,0.505d,0.495d,0.485d,0.475d,0.465d,0.460d) `
        -CapexRatios @(0.035d,0.035d,0.034d,0.033d,0.032d,0.031d,0.030d,0.030d,0.030d,0.030d) `
        -NetWorkingCapitalRatios @(0.120d,0.115d,0.105d,0.095d,0.090d,0.085d,0.080d,0.080d,0.080d,0.080d) `
        -OtherReinvestment $NoOtherReinvestment -InterestRates $BaseInterestRates `
        -ReturnOnNewCapital 0.1600d -OtherReinvestmentDebtShare $DebtShare),
    (New-Outcome -Id 'O3' -Name 'Silicon Displacement' -Probability 0.15d `
        -SemiconductorRevenue @(125d,105d,95d,92d,95d,99d,103d,107d,111d,115d) `
        -SoftwareRevenue @(34.7d,37d,39.5d,42d,44.5d,47d,49.5d,52d,54.5d,57d) `
        -OperatingMargins @(0.490d,0.390d,0.340d,0.350d,0.360d,0.370d,0.380d,0.380d,0.380d,0.380d) `
        -CapexRatios @(0.035d,0.034d,0.032d,0.030d,0.029d,0.028d,0.028d,0.028d,0.028d,0.028d) `
        -NetWorkingCapitalRatios @(0.115d,0.110d,0.100d,0.090d,0.085d,0.080d,0.075d,0.070d,0.070d,0.070d) `
        -OtherReinvestment $NoOtherReinvestment -InterestRates $BaseInterestRates `
        -ReturnOnNewCapital 0.1300d -OtherReinvestmentDebtShare $DebtShare),
    (New-Outcome -Id 'O4' -Name 'Software Escape' -Probability 0.10d `
        -SemiconductorRevenue @(132.2d,205d,235d,250d,260d,270d,278d,286d,295d,305d) `
        -SoftwareRevenue @(30d,27d,25d,24d,24d,25d,26d,27d,28d,29d) `
        -OperatingMargins @(0.470d,0.400d,0.370d,0.370d,0.380d,0.390d,0.400d,0.405d,0.410d,0.410d) `
        -CapexRatios @(0.035d,0.035d,0.034d,0.033d,0.032d,0.031d,0.030d,0.030d,0.030d,0.030d) `
        -NetWorkingCapitalRatios @(0.120d,0.110d,0.100d,0.095d,0.090d,0.085d,0.080d,0.080d,0.080d,0.080d) `
        -OtherReinvestment $NoOtherReinvestment -InterestRates $BaseInterestRates `
        -ReturnOnNewCapital 0.1500d -OtherReinvestmentDebtShare $DebtShare),
    (New-Outcome -Id 'O5' -Name 'Financing Unwind' -Probability 0.07d `
        -SemiconductorRevenue @(100d,82d,90d,105d,120d,135d,148d,158d,165d,171d) `
        -SoftwareRevenue @(34d,37d,40d,43d,46d,49d,52d,55d,58d,61d) `
        -OperatingMargins @(0.420d,0.300d,0.320d,0.340d,0.360d,0.370d,0.380d,0.380d,0.380d,0.380d) `
        -CapexRatios @(0.030d,0.025d,0.026d,0.027d,0.028d,0.028d,0.028d,0.028d,0.028d,0.028d) `
        -NetWorkingCapitalRatios @(0.140d,0.130d,0.120d,0.110d,0.100d,0.090d,0.085d,0.080d,0.080d,0.080d) `
        -OtherReinvestment $FinancingUnwindReinvestment -InterestRates $StressInterestRates `
        -ReturnOnNewCapital 0.1200d -OtherReinvestmentDebtShare 0d)
)

function Copy-DecimalArray([decimal[]]$InputArray) {
    [decimal[]]$copy = @()
    foreach ($item in $InputArray) { $copy += [decimal]$item }
    return $copy
}

function Invoke-OutcomeValuation {
    param(
        [pscustomobject]$Outcome,
        [decimal]$Rate = $DiscountRate,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal[]]$operatingMargins = Copy-DecimalArray $Outcome.OperatingMargins
    [decimal[]]$capexRatios = Copy-DecimalArray $Outcome.CapexRatios
    [decimal[]]$dAndARatios = Copy-DecimalArray $Outcome.DandARatios
    [decimal[]]$nwcRatios = Copy-DecimalArray $Outcome.NetWorkingCapitalRatios
    if ($HoldPreFadeRatios) {
        # Period 3 is the last high-change/pre-fade year in every path.
        for ($i = 3; $i -lt 10; $i++) {
            $operatingMargins[$i] = $operatingMargins[2]
            $capexRatios[$i] = $capexRatios[2]
            $dAndARatios[$i] = $dAndARatios[2]
            $nwcRatios[$i] = $nwcRatios[2]
        }
    }

    [decimal]$debt = $OpeningDebt
    [decimal]$investedCapital = $OpeningInvestedCapital
    [decimal]$priorNwc = $OpeningNetWorkingCapital
    [decimal]$discountFactor = 1d
    [decimal]$pvOwnerCashFlow = 0d
    $schedule = @()

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$semiconductorRevenue = $Outcome.SemiconductorRevenue[$i]
        [decimal]$softwareRevenue = $Outcome.SoftwareRevenue[$i]
        [decimal]$revenue = $semiconductorRevenue + $softwareRevenue
        [decimal]$operatingIncome = $revenue * $operatingMargins[$i]
        [decimal]$sbc = $revenue * $Outcome.SbcRatios[$i]
        [decimal]$openingDebtForPeriod = $debt
        [decimal]$interest = $openingDebtForPeriod * $Outcome.InterestRates[$i]
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = if ($pretaxIncome -gt 0d) { $pretaxIncome * $Outcome.TaxRates[$i] } else { 0d }
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$dAndA = $revenue * $dAndARatios[$i]
        [decimal]$capex = $revenue * $capexRatios[$i]
        [decimal]$endingNwc = $revenue * $nwcRatios[$i]
        [decimal]$nwcInvestment = $endingNwc - $priorNwc
        [decimal]$otherReinvestment = $Outcome.OtherReinvestment[$i]
        [decimal]$ordinaryNetInvestment = $capex - $dAndA + $nwcInvestment
        [decimal]$netInvestment = $ordinaryNetInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0d
        if (-not $NoNewBorrowing) {
            $netBorrowing = ($ordinaryNetInvestment * $DebtShare) + ($otherReinvestment * $Outcome.OtherReinvestmentDebtShare)
        }
        [decimal]$ownerCashFlow = $netIncome + $dAndA - $capex - $nwcInvestment - $otherReinvestment + $netBorrowing
        $debt = $openingDebtForPeriod + $netBorrowing
        $investedCapital = $investedCapital + $netInvestment
        [decimal]$ownersFinancing = $investedCapital - $debt
        $discountFactor = $discountFactor / (1d + $Rate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvOwnerCashFlow += $presentValue

        $schedule += [pscustomobject]@{
            Period = $i + 1
            EndDate = ('{0}-11-24' -f (2027 + $i))
            SemiconductorRevenue = $semiconductorRevenue
            SoftwareRevenue = $softwareRevenue
            Revenue = $revenue
            OperatingMargin = $operatingMargins[$i]
            OperatingIncome = $operatingIncome
            SbcExpenseMemo = $sbc
            Interest = $interest
            Tax = $tax
            NetIncome = $netIncome
            DandA = $dAndA
            Capex = $capex
            NwcInvestment = $nwcInvestment
            OtherReinvestment = $otherReinvestment
            NetBorrowing = $netBorrowing
            OwnerCashFlow = $ownerCashFlow
            EndingNwc = $endingNwc
            EndingDebt = $debt
            EndingOperatingAssets = $investedCapital
            EndingOwnersFinancing = $ownersFinancing
            DiscountFactor = $discountFactor
            PresentValue = $presentValue
        }
        $priorNwc = $endingNwc
    }

    $last = $schedule[9]
    [decimal]$revenue11 = $last.Revenue * (1d + $TerminalGrowth)
    [decimal]$operatingIncome11 = $revenue11 * $operatingMargins[9]
    [decimal]$nopat11 = $operatingIncome11 * (1d - $Outcome.TaxRates[9])
    [decimal]$interest11 = $debt * $Outcome.InterestRates[9]
    [decimal]$pretaxIncome11 = $operatingIncome11 - $interest11
    [decimal]$tax11 = if ($pretaxIncome11 -gt 0d) { $pretaxIncome11 * $Outcome.TaxRates[9] } else { 0d }
    [decimal]$netIncome11 = $pretaxIncome11 - $tax11
    [decimal]$terminalNetInvestment = ($TerminalGrowth / $Outcome.ReturnOnNewCapital) * $nopat11
    [decimal]$terminalDebtShare = if ($NoNewBorrowing) { 0d } else { $DebtShare }
    [decimal]$ownerCashFlow11 = $netIncome11 - $terminalNetInvestment + ($terminalDebtShare * $terminalNetInvestment)
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $TerminalGrowth)
    [decimal]$pvTerminalValue = $terminalValue * $discountFactor
    [decimal]$equityValue = $pvOwnerCashFlow + $pvTerminalValue + $ExcessAssets
    [decimal]$unflooredPerShare = $equityValue / $Shares
    [decimal]$perShare = if ($unflooredPerShare -gt 0d) { $unflooredPerShare } else { 0d }

    [pscustomobject]@{
        Outcome = $Outcome
        Schedule = $schedule
        PvOwnerCashFlow = $pvOwnerCashFlow
        Revenue11 = $revenue11
        OperatingIncome11 = $operatingIncome11
        Nopat11 = $nopat11
        NetIncome11 = $netIncome11
        TerminalNetInvestment = $terminalNetInvestment
        TerminalReinvestmentShare = $terminalNetInvestment / $nopat11
        OwnerCashFlow11 = $ownerCashFlow11
        TerminalValue = $terminalValue
        PvTerminalValue = $pvTerminalValue
        EquityValue = $equityValue
        UnflooredPerShare = $unflooredPerShare
        PerShare = $perShare
    }
}

function F([decimal]$Value) { return $Value.ToString('0.000') }
function P([decimal]$Value) { return ($Value * 100d).ToString('0.00') + '%' }

# Required arithmetic check: $100 discounted one period at 10% = $90.909090...
[decimal]$KnownCalculation = 100d / (1d + 0.10d)
[decimal]$KnownCalculationDifference = $KnownCalculation - 90.90909090909090909090909091d
if ($KnownCalculationDifference -lt 0d) { $KnownCalculationDifference = -$KnownCalculationDifference }
if ($KnownCalculationDifference -gt 0.00000000000000000000000001d) {
    throw 'Known discount-factor check failed.'
}

Write-Output ('KNOWN CHECK | 100 / 1.10 = {0}' -f $KnownCalculation.ToString('0.000000000000'))
Write-Output ('CONSTANTS | r={0} | Treasury={1} | ERP={2} | g={3} | shares={4}bn | excess assets=${5}bn | L={6} | historical ROIC={7}' -f (P $DiscountRate),(P $Treasury10Y),(P $EquityRiskPremium),(P $TerminalGrowth),(F $Shares),(F $ExcessAssets),(P $DebtShare),(P $HistoricalRoc))
Write-Output ('BRIDGES | cash before rounding={0} | valuation cash={1} | opening NWC={2} | opening operating capital={3} | long-run nominal benchmark={4} | semiconductor pretax margin benchmark={5} | software pretax margin benchmark={6}' -f `
    (F $CashBridgeBeforeRounding),(F $ValuationCash),(F $OpeningNetWorkingCapital),(F $OpeningInvestedCapital),(P $LongRunNominalBenchmark),(P $SemiconductorPretaxMargin),(P $SoftwarePretaxMargin))

$Results = @()
foreach ($outcome in $Outcomes) {
    $base = Invoke-OutcomeValuation -Outcome $outcome
    $minus100 = Invoke-OutcomeValuation -Outcome $outcome -Rate ($DiscountRate - 0.01d)
    $plus100 = Invoke-OutcomeValuation -Outcome $outcome -Rate ($DiscountRate + 0.01d)
    $noBorrowing = Invoke-OutcomeValuation -Outcome $outcome -NoNewBorrowing
    $heldRatios = Invoke-OutcomeValuation -Outcome $outcome -HoldPreFadeRatios
    $Results += [pscustomobject]@{
        Id = $outcome.Id
        Name = $outcome.Name
        Probability = $outcome.Probability
        Base = $base
        Minus100 = $minus100
        Plus100 = $plus100
        NoBorrowing = $noBorrowing
        HeldRatios = $heldRatios
    }

    Write-Output ''
    Write-Output ('SCHEDULE {0} {1}' -f $outcome.Id,$outcome.Name)
    Write-Output '|P|End|Semi rev|Software rev|Revenue|Op margin|Op income|SBC memo|Interest|Tax|Net income|D&A|Capex|WC invest|Other reinvest|Net borrowing|Owner CF|End NWC|End debt|Operating assets|Owners financing|DF|PV owner CF|'
    Write-Output '|-:|---|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|-:|'
    foreach ($row in $base.Schedule) {
        Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}|{22}|' -f `
            $row.Period,$row.EndDate,(F $row.SemiconductorRevenue),(F $row.SoftwareRevenue),(F $row.Revenue),(P $row.OperatingMargin), `
            (F $row.OperatingIncome),(F $row.SbcExpenseMemo),(F $row.Interest),(F $row.Tax),(F $row.NetIncome),(F $row.DandA), `
            (F $row.Capex),(F $row.NwcInvestment),(F $row.OtherReinvestment),(F $row.NetBorrowing),(F $row.OwnerCashFlow), `
            (F $row.EndingNwc),(F $row.EndingDebt),(F $row.EndingOperatingAssets),(F $row.EndingOwnersFinancing), `
            $row.DiscountFactor.ToString('0.000000'),(F $row.PresentValue))
    }
    Write-Output ('TERMINAL {0} | rev11={1} | EBIT11={2} | NOPAT11={3} | NI11={4} | R={5} | reinvest share={6} | net investment11={7} | owner CF11={8} | TV={9} | PV TV={10} | PV years1-10={11} | excess={12} | equity={13} | unfloored/share={14} | floored/share={15}' -f `
        $outcome.Id,(F $base.Revenue11),(F $base.OperatingIncome11),(F $base.Nopat11),(F $base.NetIncome11),(P $outcome.ReturnOnNewCapital), `
        (P $base.TerminalReinvestmentShare),(F $base.TerminalNetInvestment),(F $base.OwnerCashFlow11),(F $base.TerminalValue), `
        (F $base.PvTerminalValue),(F $base.PvOwnerCashFlow),(F $ExcessAssets),(F $base.EquityValue),(F $base.UnflooredPerShare),(F $base.PerShare))
    Write-Output ('SENSITIVITY {0} | r-100bp={1} | r+100bp={2} | no new borrowing={3} | held pre-fade ratios={4}' -f `
        $outcome.Id,(F $minus100.PerShare),(F $plus100.PerShare),(F $noBorrowing.PerShare),(F $heldRatios.PerShare))
}

[decimal]$o6Assets = $O6CashAndInvestmentsRecovery + $O6ReceivableRecovery + $O6InventoryAndPpeRecovery + $O6BusinessAndIpSaleRecovery
[decimal]$o6Claims = $O6DebtClaims + $O6OperatingClaims + $O6AiCommitmentClaims + $O6AdministrationClaims
[decimal]$o6Residual = $o6Assets - $o6Claims
[decimal]$o6UnflooredPerShare = $o6Residual / $Shares
[decimal]$o6PerShare = if ($o6UnflooredPerShare -gt 0d) { $o6UnflooredPerShare } else { 0d }

Write-Output ''
Write-Output ('RECOVERY O6 | cash/investments={0} | receivables={1} | inventory/PP&E={2} | business/IP={3} | assets={4} | debt={5} | operating claims={6} | AI commitments={7} | administration={8} | claims={9} | residual={10} | unfloored/share={11} | floored/share={12}' -f `
    (F $O6CashAndInvestmentsRecovery),(F $O6ReceivableRecovery),(F $O6InventoryAndPpeRecovery),(F $O6BusinessAndIpSaleRecovery),(F $o6Assets), `
    (F $O6DebtClaims),(F $O6OperatingClaims),(F $O6AiCommitmentClaims),(F $O6AdministrationClaims),(F $o6Claims), `
    (F $o6Residual),(F $o6UnflooredPerShare),(F $o6PerShare))

[decimal]$ProbabilitySum = 0d
[decimal]$WeightedValue = 0d
foreach ($result in $Results) {
    $ProbabilitySum += $result.Probability
    $WeightedValue += $result.Probability * $result.Base.PerShare
}
$ProbabilitySum += 0.03d
$WeightedValue += 0.03d * $o6PerShare
if ($ProbabilitySum -ne 1d) { throw ('Probabilities sum to {0}, not 1.' -f $ProbabilitySum) }
Write-Output ('WEIGHTED | probability={0} | fair value/share={1}' -f (P $ProbabilitySum),(F $WeightedValue))

