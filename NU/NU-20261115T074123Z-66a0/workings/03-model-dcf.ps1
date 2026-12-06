$ErrorActionPreference = 'Stop'

# Nu Holdings model stage. All monetary inputs and outputs are US$ millions,
# except per-share values and monthly ARPAC. Percentages are decimal values.
$Treasury10Y = [decimal]0.0515
$ImpliedERP = [decimal]0.0441
$R = $Treasury10Y + $ImpliedERP
$G = [decimal]0.0350
$FedLongRunRealGrowth = [decimal]0.020
$FedLongRunInflation = [decimal]0.020
$FedNominalGrowthAnchor = ([decimal]1 + $FedLongRunRealGrowth) * ([decimal]1 + $FedLongRunInflation) - [decimal]1
$Shares = [decimal]4884.941315
$ExcessAssets = [decimal]0
$BaselineRevenue = [decimal]20987.405
$Q3Revenue = [decimal]5820.364
$Q3RunRateRevenue = $Q3Revenue * [decimal]4
$Q3ManagerialRevenue = [decimal]6258.5
$Q3ManagerialArpac = [decimal]17.7
$Q3AverageActiveCustomers = ($Q3ManagerialRevenue / [decimal]3) / $Q3ManagerialArpac
$AccountingRevenueFactor = $Q3Revenue / $Q3ManagerialRevenue
$Q3ReportedParentNetIncome = [decimal]1090.836
$Q3PBT = [decimal]1350.293
$Q3Tax = [decimal]258.735
$Q3EffectiveTaxRate = $Q3Tax / $Q3PBT
$Q3OneOffECL = [decimal]133.551
$Q3NormalizedNetIncome = $Q3ReportedParentNetIncome + ($Q3OneOffECL * ([decimal]1 - $Q3EffectiveTaxRate))
$Q3NormalizedRunRateNetIncome = $Q3NormalizedNetIncome * [decimal]4
$Q3NormalizedNetMargin = $Q3NormalizedNetIncome / $Q3Revenue
$Q3DA = [decimal]43.819
$Q3RunRateDA = $Q3DA * [decimal]4
$Q3Capex = ([decimal]344.728 - [decimal]100.474)
$Q3RunRateCapex = $Q3Capex * [decimal]4
$OpeningEquity = [decimal]14342.624
$OpeningDebt = [decimal]4980.122
$OpeningInvestedCapital = $OpeningEquity + $OpeningDebt - $ExcessAssets
$L = $OpeningDebt / $OpeningInvestedCapital
$TTMNetIncome = [decimal]3915.469
$CurrentReturnOnInvestedCapital = $TTMNetIncome / $OpeningInvestedCapital
$AvailableFunding = [decimal]43700
$GrossCreditPortfolio = [decimal]41600
$RawOperatingFundingShare = $AvailableFunding / $GrossCreditPortfolio
$OperatingFundingShare = [decimal]1
$DebtRate = @([decimal]0.1136,[decimal]0.1050,[decimal]0.0950,[decimal]0.0850,[decimal]0.0800,[decimal]0.0800,[decimal]0.0800,[decimal]0.0800,[decimal]0.0800,[decimal]0.0800)

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function F([decimal]$Value, [int]$Places = 1) { return $Value.ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$Value, [int]$Places = 1) { return ($Value * [decimal]100).ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture) + '%' }

function Discount-Factor([decimal]$Rate, [int]$Period) {
    $Factor = [decimal]1
    1..$Period | ForEach-Object { $Factor = $Factor * ([decimal]1 + $Rate) }
    return [decimal]1 / $Factor
}

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$RevenueGrowth,
        [decimal[]]$ActiveGrowth,
        [decimal[]]$NetMargin,
        [decimal[]]$TaxRate,
        [decimal[]]$DaRatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$OtherReinvestmentRatio
    )
    if ($RevenueGrowth.Count -ne 10 -or $ActiveGrowth.Count -ne 10 -or $NetMargin.Count -ne 10 -or
        $TaxRate.Count -ne 10 -or $DaRatio.Count -ne 10 -or $CapexRatio.Count -ne 10 -or
        $OtherReinvestmentRatio.Count -ne 10) { throw "$Id does not have ten annual inputs" }
    [pscustomobject]@{
        Id = $Id; Name = $Name; Probability = $Probability; RevenueGrowth = $RevenueGrowth
        ActiveGrowth = $ActiveGrowth; NetMargin = $NetMargin; TaxRate = $TaxRate
        DaRatio = $DaRatio; CapexRatio = $CapexRatio
        OtherReinvestmentRatio = $OtherReinvestmentRatio
    }
}

function Build-Schedule {
    param([pscustomobject]$Outcome, [bool]$HoldPreFadeRatios = $false)

    $Rows = @()
    $Revenue = $BaselineRevenue
    $Active = $Q3AverageActiveCustomers
    $OpeningIC = $OpeningInvestedCapital
    $Debt = $OpeningDebt
    $PV = [decimal]0
    $PVNoBorrowing = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $j = if ($HoldPreFadeRatios -and $i -ge 5) { 4 } else { $i }
        $Revenue = $Revenue * ([decimal]1 + $Outcome.RevenueGrowth[$i])
        $Active = $Active * ([decimal]1 + $Outcome.ActiveGrowth[$i])
        $Arpac = $Revenue / ($Active * [decimal]12 * $AccountingRevenueFactor)
        $NI = $Revenue * $Outcome.NetMargin[$j]
        $PBT = $NI / ([decimal]1 - $Outcome.TaxRate[$j])
        $Taxes = $PBT - $NI
        $Interest = $Debt * $DebtRate[$i]
        $OperatingProfit = $PBT + $Interest
        $DA = $Revenue * $Outcome.DaRatio[$j]
        $Capex = $Revenue * $Outcome.CapexRatio[$j]
        $WorkingCapital = [decimal]0
        $OtherReinvestment = $Revenue * $Outcome.OtherReinvestmentRatio[$j]
        $NetInvestment = $Capex - $DA + $WorkingCapital + $OtherReinvestment
        $NetBorrowing = $L * $NetInvestment
        $OwnerCash = $NI + $DA - $Capex - $WorkingCapital - $OtherReinvestment + $NetBorrowing
        $OwnerCashNoBorrowing = $OwnerCash - $NetBorrowing
        $EndingIC = $OpeningIC + $NetInvestment
        $EndingDebt = $Debt + $NetBorrowing
        $DF = Discount-Factor -Rate $R -Period ($i + 1)
        $PVOCF = $OwnerCash * $DF
        $PV += $PVOCF
        $PVNoBorrowing += $OwnerCashNoBorrowing * $DF

        $Rows += [pscustomobject]@{
            Period = $i + 1
            EndDate = (Get-Date '2026-11-15').AddYears($i + 1).ToString('yyyy-MM-dd')
            ActiveCustomers = $Active
            Arpac = $Arpac
            RevenueGrowth = $Outcome.RevenueGrowth[$i]
            Revenue = $Revenue
            OperatingProfit = $OperatingProfit
            Interest = $Interest
            PBT = $PBT
            TaxRate = $Outcome.TaxRate[$j]
            Taxes = $Taxes
            NetMargin = $Outcome.NetMargin[$j]
            NetIncome = $NI
            DA = $DA
            Capex = $Capex
            WorkingCapital = $WorkingCapital
            OtherReinvestment = $OtherReinvestment
            NetInvestment = $NetInvestment
            NetBorrowing = $NetBorrowing
            OwnerCash = $OwnerCash
            OwnerCashNoBorrowing = $OwnerCashNoBorrowing
            EndingIC = $EndingIC
            EndingDebt = $EndingDebt
            DiscountFactor = $DF
            PVOwnerCash = $PVOCF
        }
        $OpeningIC = $EndingIC
        $Debt = $EndingDebt
    }

    $jTerminal = if ($HoldPreFadeRatios) { 4 } else { 9 }
    $TerminalRevenue = $Revenue * ([decimal]1 + $G)
    $TerminalNI = $TerminalRevenue * $Outcome.NetMargin[$jTerminal]
    $TerminalPBT = $TerminalNI / ([decimal]1 - $Outcome.TaxRate[$jTerminal])
    $TerminalTaxes = $TerminalPBT - $TerminalNI
    $TerminalInterest = $Debt * $DebtRate[9]
    $TerminalOperatingProfit = $TerminalPBT + $TerminalInterest
    $TerminalDA = $TerminalRevenue * $Outcome.DaRatio[$jTerminal]
    $TerminalCapex = $TerminalRevenue * $Outcome.CapexRatio[$jTerminal]
    $TerminalWorkingCapital = [decimal]0
    $TerminalOther = $TerminalRevenue * $Outcome.OtherReinvestmentRatio[$jTerminal]
    $TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalWorkingCapital + $TerminalOther
    $TerminalNetBorrowing = $L * $TerminalNetInvestment
    $TerminalOwnerCash = $TerminalNI + $TerminalDA - $TerminalCapex - $TerminalOther + $TerminalNetBorrowing
    $TerminalOwnerCashNoBorrowing = $TerminalOwnerCash - $TerminalNetBorrowing
    $TV = $TerminalOwnerCash / ($R - $G)
    $TVNoBorrowing = $TerminalOwnerCashNoBorrowing / ($R - $G)
    $DF10 = Discount-Factor -Rate $R -Period 10
    $PVTV = $TV * $DF10
    $PVTVNoBorrowing = $TVNoBorrowing * $DF10
    $EquityValue = $PV + $PVTV + $ExcessAssets
    $EquityValueNoBorrowing = $PVNoBorrowing + $PVTVNoBorrowing + $ExcessAssets
    $PerShare = $EquityValue / $Shares
    $PerShareNoBorrowing = $EquityValueNoBorrowing / $Shares
    $ReinvestmentRate = $TerminalNetInvestment / $TerminalNI
    $ImpliedRonic = $G / $ReinvestmentRate
    $BalanceSheetRonic = ($TerminalNI - $Rows[9].NetIncome) / $TerminalNetInvestment

    $RateSensitivity = @()
    foreach ($Rate in @(($R - [decimal]0.01), $R, ($R + [decimal]0.01))) {
        $PVAtRate = [decimal]0
        foreach ($Row in $Rows) { $PVAtRate += $Row.OwnerCash * (Discount-Factor -Rate $Rate -Period $Row.Period) }
        $TVAtRate = $TerminalOwnerCash / ($Rate - $G)
        $ValueAtRate = $PVAtRate + $TVAtRate * (Discount-Factor -Rate $Rate -Period 10) + $ExcessAssets
        $RateSensitivity += [pscustomobject]@{ Rate = $Rate; PerShare = $ValueAtRate / $Shares }
    }

    return [pscustomobject]@{
        Outcome = $Outcome; Rows = $Rows
        Terminal = [pscustomobject]@{
            Revenue = $TerminalRevenue; OperatingProfit = $TerminalOperatingProfit; Interest = $TerminalInterest
            PBT = $TerminalPBT; TaxRate = $Outcome.TaxRate[$jTerminal]; Taxes = $TerminalTaxes
            NetMargin = $Outcome.NetMargin[$jTerminal]; NetIncome = $TerminalNI; DA = $TerminalDA
            Capex = $TerminalCapex; WorkingCapital = $TerminalWorkingCapital
            OtherReinvestment = $TerminalOther; NetInvestment = $TerminalNetInvestment
            NetBorrowing = $TerminalNetBorrowing; OwnerCash = $TerminalOwnerCash
            OwnerCashNoBorrowing = $TerminalOwnerCashNoBorrowing
            EndingIC = $Rows[9].EndingIC + $TerminalNetInvestment
            EndingDebt = $Rows[9].EndingDebt + $TerminalNetBorrowing
        }
        PVExplicit = $PV; PVTerminal = $PVTV; EquityValue = $EquityValue; PerShare = $PerShare
        EquityValueNoBorrowing = $EquityValueNoBorrowing; PerShareNoBorrowing = $PerShareNoBorrowing
        ReinvestmentRate = $ReinvestmentRate; ImpliedRonic = $ImpliedRonic; BalanceSheetRonic = $BalanceSheetRonic
        RateSensitivity = $RateSensitivity
    }
}

$Outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Global platform' -Probability (D '0.08') `
        -RevenueGrowth @((D '0.22'),(D '0.20'),(D '0.18'),(D '0.17'),(D '0.16'),(D '0.13'),(D '0.11'),(D '0.09'),(D '0.07'),(D '0.052')) `
        -ActiveGrowth @((D '0.06'),(D '0.10'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.05'),(D '0.04'),(D '0.03'),(D '0.02')) `
        -NetMargin @((D '0.195'),(D '0.200'),(D '0.205'),(D '0.210'),(D '0.215'),(D '0.220'),(D '0.222'),(D '0.223'),(D '0.224'),(D '0.225')) `
        -TaxRate @((D '0.240'),(D '0.245'),(D '0.250'),(D '0.250'),(D '0.255'),(D '0.255'),(D '0.260'),(D '0.260'),(D '0.260'),(D '0.260')) `
        -DaRatio @((D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.0068'),(D '0.0067'),(D '0.0066'),(D '0.0065')) `
        -CapexRatio @((D '0.025'),(D '0.025'),(D '0.025'),(D '0.025'),(D '0.025'),(D '0.023'),(D '0.021'),(D '0.019'),(D '0.018'),(D '0.018')) `
        -OtherReinvestmentRatio @((D '0.060'),(D '0.060'),(D '0.060'),(D '0.060'),(D '0.060'),(D '0.055'),(D '0.050'),(D '0.045'),(D '0.040'),(D '0.035'))),
    (New-Outcome -Id 'O2' -Name 'LatAm replication' -Probability (D '0.27') `
        -RevenueGrowth @((D '0.17'),(D '0.16'),(D '0.15'),(D '0.14'),(D '0.13'),(D '0.11'),(D '0.09'),(D '0.07'),(D '0.055'),(D '0.048')) `
        -ActiveGrowth @((D '0.04'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.05'),(D '0.04'),(D '0.03'),(D '0.02'),(D '0.015')) `
        -NetMargin @((D '0.200'),(D '0.205'),(D '0.208'),(D '0.210'),(D '0.212'),(D '0.214'),(D '0.215'),(D '0.216'),(D '0.216'),(D '0.216')) `
        -TaxRate @((D '0.245'),(D '0.250'),(D '0.250'),(D '0.255'),(D '0.255'),(D '0.260'),(D '0.260'),(D '0.260'),(D '0.260'),(D '0.260')) `
        -DaRatio @((D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.0068'),(D '0.0067'),(D '0.0066'),(D '0.0065'),(D '0.0065')) `
        -CapexRatio @((D '0.022'),(D '0.022'),(D '0.022'),(D '0.022'),(D '0.022'),(D '0.020'),(D '0.019'),(D '0.018'),(D '0.017'),(D '0.017')) `
        -OtherReinvestmentRatio @((D '0.050'),(D '0.050'),(D '0.050'),(D '0.050'),(D '0.045'),(D '0.040'),(D '0.035'),(D '0.030'),(D '0.028'),(D '0.025'))),
    (New-Outcome -Id 'O3' -Name 'Brazil compounder' -Probability (D '0.42') `
        -RevenueGrowth @((D '0.13'),(D '0.11'),(D '0.10'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.06'),(D '0.055'),(D '0.050'),(D '0.047')) `
        -ActiveGrowth @((D '0.03'),(D '0.06'),(D '0.05'),(D '0.04'),(D '0.03'),(D '0.025'),(D '0.02'),(D '0.015'),(D '0.010'),(D '0.010')) `
        -NetMargin @((D '0.190'),(D '0.192'),(D '0.193'),(D '0.194'),(D '0.194'),(D '0.193'),(D '0.192'),(D '0.191'),(D '0.190'),(D '0.190')) `
        -TaxRate @((D '0.250'),(D '0.255'),(D '0.260'),(D '0.260'),(D '0.265'),(D '0.265'),(D '0.270'),(D '0.270'),(D '0.270'),(D '0.270')) `
        -DaRatio @((D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.0068'),(D '0.0067'),(D '0.0066'),(D '0.0065'),(D '0.0065')) `
        -CapexRatio @((D '0.018'),(D '0.018'),(D '0.018'),(D '0.018'),(D '0.018'),(D '0.017'),(D '0.016'),(D '0.015'),(D '0.015'),(D '0.015')) `
        -OtherReinvestmentRatio @((D '0.030'),(D '0.030'),(D '0.030'),(D '0.030'),(D '0.030'),(D '0.028'),(D '0.025'),(D '0.023'),(D '0.021'),(D '0.020'))),
    (New-Outcome -Id 'O4' -Name 'Credit retrenchment' -Probability (D '0.14') `
        -RevenueGrowth @((D '0.01'),(D '0.00'),(D '0.02'),(D '0.05'),(D '0.08'),(D '0.09'),(D '0.08'),(D '0.07'),(D '0.055'),(D '0.048')) `
        -ActiveGrowth @((D '0.00'),(D '-0.02'),(D '0.00'),(D '0.02'),(D '0.04'),(D '0.04'),(D '0.03'),(D '0.02'),(D '0.015'),(D '0.010')) `
        -NetMargin @((D '0.040'),(D '0.030'),(D '0.050'),(D '0.080'),(D '0.100'),(D '0.110'),(D '0.120'),(D '0.125'),(D '0.130'),(D '0.130')) `
        -TaxRate @((D '0.150'),(D '0.150'),(D '0.200'),(D '0.230'),(D '0.250'),(D '0.260'),(D '0.270'),(D '0.270'),(D '0.270'),(D '0.270')) `
        -DaRatio @((D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.0068'),(D '0.0067'),(D '0.0066'),(D '0.0065'),(D '0.0065')) `
        -CapexRatio @((D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015')) `
        -OtherReinvestmentRatio @((D '0.005'),(D '0.0025'),(D '0.005'),(D '0.010'),(D '0.015'),(D '0.018'),(D '0.020'),(D '0.020'),(D '0.020'),(D '0.020'))),
    (New-Outcome -Id 'O5' -Name 'Competitive erosion' -Probability (D '0.08') `
        -RevenueGrowth @((D '0.05'),(D '0.05'),(D '0.045'),(D '0.04'),(D '0.035'),(D '0.032'),(D '0.032'),(D '0.035'),(D '0.04'),(D '0.045')) `
        -ActiveGrowth @((D '0.01'),(D '0.02'),(D '0.02'),(D '0.02'),(D '0.015'),(D '0.01'),(D '0.01'),(D '0.01'),(D '0.01'),(D '0.01')) `
        -NetMargin @((D '0.120'),(D '0.115'),(D '0.110'),(D '0.105'),(D '0.100'),(D '0.095'),(D '0.092'),(D '0.090'),(D '0.090'),(D '0.090')) `
        -TaxRate @((D '0.250'),(D '0.255'),(D '0.260'),(D '0.265'),(D '0.270'),(D '0.275'),(D '0.280'),(D '0.280'),(D '0.280'),(D '0.280')) `
        -DaRatio @((D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.007'),(D '0.0068'),(D '0.0067'),(D '0.0066'),(D '0.0065'),(D '0.0065')) `
        -CapexRatio @((D '0.018'),(D '0.018'),(D '0.018'),(D '0.018'),(D '0.018'),(D '0.016'),(D '0.015'),(D '0.015'),(D '0.015'),(D '0.015')) `
        -OtherReinvestmentRatio @((D '0.020'),(D '0.020'),(D '0.018'),(D '0.015'),(D '0.013'),(D '0.012'),(D '0.012'),(D '0.012'),(D '0.013'),(D '0.015')))
)

$Schedules = @()
foreach ($Outcome in $Outcomes) {
    $BaseSchedule = Build-Schedule -Outcome $Outcome
    $PreFadeSchedule = Build-Schedule -Outcome $Outcome -HoldPreFadeRatios $true
    $BaseSchedule | Add-Member -NotePropertyName PreFadePerShare -NotePropertyValue $PreFadeSchedule.PerShare
    $Schedules += $BaseSchedule
}

# Capital-failure mechanism: event at six months, no distribution and no common recovery.
# The loss is sized to exhaust the disclosed $5.7bn capital above requirements.
$O6Probability = D '0.01'
$O6EventYears = D '0.5'
$O6Revenue = $BaselineRevenue * $O6EventYears
$O6NetLoss = D '-6000'
$O6DA = $O6Revenue * (D '0.007')
$O6Capex = $O6Revenue * (D '0.015')
$O6OtherReinvestment = D '-2000'
$O6NetInvestment = $O6Capex - $O6DA + $O6OtherReinvestment
$O6NetBorrowing = $L * $O6NetInvestment
$O6OwnerCash = $O6NetLoss + $O6DA - $O6Capex - $O6OtherReinvestment + $O6NetBorrowing
$O6OwnerCashNoBorrowing = $O6OwnerCash - $O6NetBorrowing
$O6HalfYearFactor = [decimal]1 + ($R * $O6EventYears)
$O6Unfloored = $O6OwnerCash / $O6HalfYearFactor / $Shares
$O6UnflooredNoBorrowing = $O6OwnerCashNoBorrowing / $O6HalfYearFactor / $Shares
$O6PerShare = [decimal]0

$ProbabilityTotal = ($Outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + $O6Probability
$WeightedValue = [decimal]0
$WeightedNoBorrowing = [decimal]0
foreach ($Schedule in $Schedules) {
    $WeightedValue += $Schedule.Outcome.Probability * $Schedule.PerShare
    $WeightedNoBorrowing += $Schedule.Outcome.Probability * $Schedule.PerShareNoBorrowing
}
$WeightedValue += $O6Probability * $O6PerShare
$WeightedNoBorrowing += $O6Probability * $O6PerShare
$P1OpeningStubShare = [decimal]46 / [decimal]365
$P1FullQuarterShare = [decimal]273 / [decimal]365
$P1ClosingStubShare = [decimal]46 / [decimal]365

Write-Output "CONSTANTS"
[pscustomobject]@{
    Treasury10Y = $Treasury10Y; ImpliedERP = $ImpliedERP; R = $R; G = $G
    FedNominalGrowthAnchor = $FedNominalGrowthAnchor; Shares = $Shares
    ExcessAssets = $ExcessAssets; OpeningEquity = $OpeningEquity; OpeningDebt = $OpeningDebt
    OpeningInvestedCapital = $OpeningInvestedCapital; L = $L; Q3RunRateRevenue = $Q3RunRateRevenue
    TTMNetIncome = $TTMNetIncome; CurrentReturnOnInvestedCapital = $CurrentReturnOnInvestedCapital
    AvailableFunding = $AvailableFunding; GrossCreditPortfolio = $GrossCreditPortfolio
    RawOperatingFundingShare = $RawOperatingFundingShare; OperatingFundingShare = $OperatingFundingShare
    Q3AverageActiveCustomers = $Q3AverageActiveCustomers; AccountingRevenueFactor = $AccountingRevenueFactor
    Q3EffectiveTaxRate = $Q3EffectiveTaxRate; Q3NormalizedNetIncome = $Q3NormalizedNetIncome
    Q3NormalizedRunRateNetIncome = $Q3NormalizedRunRateNetIncome; Q3NormalizedNetMargin = $Q3NormalizedNetMargin
    Q3RunRateDA = $Q3RunRateDA; Q3RunRateCapex = $Q3RunRateCapex
    ProbabilityTotal = $ProbabilityTotal
} | Format-List

Write-Output "PERIOD 1 COMPONENTS"
$Schedules | ForEach-Object {
    [pscustomobject]@{
        Id = $_.Outcome.Id
        RestOfQ4_2026 = $_.Rows[0].Revenue * $P1OpeningStubShare
        Q1ToQ3_2027 = $_.Rows[0].Revenue * $P1FullQuarterShare
        StartOfQ4_2027 = $_.Rows[0].Revenue * $P1ClosingStubShare
        Period1Revenue = $_.Rows[0].Revenue
    }
} | Format-Table -AutoSize

Write-Output "VALIDATION"
$BridgeMaxError = [decimal]0
$LeverageMaxError = [decimal]0
foreach ($Schedule in $Schedules) {
    foreach ($Row in $Schedule.Rows) {
        $BridgeCheck = $Row.NetIncome + $Row.DA - $Row.Capex - $Row.WorkingCapital - $Row.OtherReinvestment + $Row.NetBorrowing
        $BridgeError = [Math]::Abs([decimal]($BridgeCheck - $Row.OwnerCash))
        if ($BridgeError -gt $BridgeMaxError) { $BridgeMaxError = $BridgeError }
        $LeverageError = [Math]::Abs([decimal](($Row.EndingDebt / $Row.EndingIC) - $L))
        if ($LeverageError -gt $LeverageMaxError) { $LeverageMaxError = $LeverageError }
    }
}
[pscustomobject]@{
    ProbabilityError = [Math]::Abs([decimal]($ProbabilityTotal - [decimal]1))
    MaxOwnerCashBridgeError = $BridgeMaxError
    MaxLeverageError = $LeverageMaxError
} | Format-List

foreach ($Schedule in $Schedules) {
    Write-Output ("SCHEDULE {0} {1}" -f $Schedule.Outcome.Id, $Schedule.Outcome.Name)
    $Schedule.Rows | Format-Table Period,EndDate,ActiveCustomers,Arpac,RevenueGrowth,Revenue,OperatingProfit,Interest,PBT,TaxRate,Taxes,NetMargin,NetIncome,DA,Capex,WorkingCapital,OtherReinvestment,NetInvestment,NetBorrowing,OwnerCash,OwnerCashNoBorrowing,EndingIC,EndingDebt,DiscountFactor,PVOwnerCash -AutoSize
    Write-Output "TERMINAL"
    $Schedule.Terminal | Format-List
    Write-Output "VALUATION"
    [pscustomobject]@{
        PVExplicit = $Schedule.PVExplicit; PVTerminal = $Schedule.PVTerminal; EquityValue = $Schedule.EquityValue
        PerShare = $Schedule.PerShare; PerShareNoBorrowing = $Schedule.PerShareNoBorrowing
        PreFadePerShare = $Schedule.PreFadePerShare; ReinvestmentRate = $Schedule.ReinvestmentRate
        ImpliedRonic = $Schedule.ImpliedRonic; BalanceSheetRonic = $Schedule.BalanceSheetRonic
    } | Format-List
    Write-Output "RATE SENSITIVITY"
    $Schedule.RateSensitivity | Format-Table -AutoSize
}

Write-Output "O6 CAPITAL FAILURE"
[pscustomobject]@{
    Probability = $O6Probability; EventYears = $O6EventYears; PreEventRevenue = $O6Revenue
    NetLoss = $O6NetLoss; DA = $O6DA; Capex = $O6Capex; OtherReinvestment = $O6OtherReinvestment
    NetInvestment = $O6NetInvestment; NetBorrowing = $O6NetBorrowing; OwnerCash = $O6OwnerCash
    OwnerCashNoBorrowing = $O6OwnerCashNoBorrowing; CommonRecovery = 0
    UnflooredPerShare = $O6Unfloored; UnflooredPerShareNoBorrowing = $O6UnflooredNoBorrowing
    FlooredPerShare = $O6PerShare
} | Format-List

Write-Output "OUTCOME VALUES"
$Schedules | ForEach-Object {
    [pscustomobject]@{
        Id = $_.Outcome.Id; Name = $_.Outcome.Name; Probability = $_.Outcome.Probability
        PerShare = $_.PerShare; PerShareNoBorrowing = $_.PerShareNoBorrowing
        Weighted = $_.Outcome.Probability * $_.PerShare
    }
} | Format-Table -AutoSize
[pscustomobject]@{ WeightedPerShare = $WeightedValue; WeightedPerShareNoBorrowing = $WeightedNoBorrowing; ProbabilityTotal = $ProbabilityTotal } | Format-List
