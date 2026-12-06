[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Compare-stage calculations. All monetary values are USD millions and per-share
# amounts are USD. This script imports the independently reconstructed and
# corrected scenario schedules from the refute stage, then performs only the
# date rebasing, gap attribution, and outside-method diagnostics needed here.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function D5([string]$Value) {
    return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture)
}

function DF5([decimal]$Rate, [int]$Period) {
    [decimal]$Factor = 1
    1..$Period | ForEach-Object { $Factor *= (1 + $Rate) }
    return $Factor
}

function MaxD5([decimal]$A, [decimal]$B) {
    if ($A -gt $B) { return $A }
    return $B
}

# Public S&P Global consensus extract displayed by Simply Wall St on 2026-11-03.
# The source labels these as USD millions and says normalized data can lag.
$ConsensusFiscal = [ordered]@{
    FY2026 = [pscustomobject]@{ Revenue=(D5 '3813'); NetIncome=(D5 '-579') }
    FY2027 = [pscustomobject]@{ Revenue=(D5 '7272'); NetIncome=(D5 '-438') }
    FY2028 = [pscustomobject]@{ Revenue=(D5 '9182'); NetIncome=(D5 '-419') }
}

# Current S&P extract displayed by StockAnalysis on 2026-11-12. Only FY2026
# and FY2027 revenue are public; FY2027 GAAP net income and FY2028 values are
# paywalled, while displayed EPS is explicitly non-GAAP.
[decimal]$CurrentSAndPFY2026Revenue = D5 '3680'
[decimal]$CurrentSAndPFY2027Revenue = D5 '6750'

# Inclusive calendar-day fractions. Period 1 is 2026-11-13 through 2027-11-12;
# period 2 is 2027-11-13 through 2028-11-12. No seasonality adjustment is
# possible because the public GAAP consensus series is annual.
[decimal]$P1DaysFY2026 = D5 '49'
[decimal]$P1DaysFY2027 = D5 '316'
[decimal]$P2DaysFY2027 = D5 '49'
[decimal]$P2DaysFY2028 = D5 '317'
[decimal]$Days2026 = D5 '365'
[decimal]$Days2027 = D5 '365'
[decimal]$Days2028 = D5 '366'

function RebaseFiscalFlow {
    param(
        [Parameter(Mandatory)][decimal]$FirstAnnual,
        [Parameter(Mandatory)][decimal]$FirstDays,
        [Parameter(Mandatory)][decimal]$FirstYearDays,
        [Parameter(Mandatory)][decimal]$SecondAnnual,
        [Parameter(Mandatory)][decimal]$SecondDays,
        [Parameter(Mandatory)][decimal]$SecondYearDays
    )
    return ($FirstAnnual * $FirstDays / $FirstYearDays) +
        ($SecondAnnual * $SecondDays / $SecondYearDays)
}

$Consensus = @(
    [pscustomobject]@{
        Period=1; EndDate='2027-11-12'
        Revenue=(RebaseFiscalFlow $ConsensusFiscal.FY2026.Revenue $P1DaysFY2026 $Days2026 $ConsensusFiscal.FY2027.Revenue $P1DaysFY2027 $Days2027)
        NetIncome=(RebaseFiscalFlow $ConsensusFiscal.FY2026.NetIncome $P1DaysFY2026 $Days2026 $ConsensusFiscal.FY2027.NetIncome $P1DaysFY2027 $Days2027)
    },
    [pscustomobject]@{
        Period=2; EndDate='2028-11-12'
        Revenue=(RebaseFiscalFlow $ConsensusFiscal.FY2027.Revenue $P2DaysFY2027 $Days2027 $ConsensusFiscal.FY2028.Revenue $P2DaysFY2028 $Days2028)
        NetIncome=(RebaseFiscalFlow $ConsensusFiscal.FY2027.NetIncome $P2DaysFY2027 $Days2027 $ConsensusFiscal.FY2028.NetIncome $P2DaysFY2028 $Days2028)
    }
)
[decimal]$CurrentSAndPP1Revenue = RebaseFiscalFlow $CurrentSAndPFY2026Revenue $P1DaysFY2026 $Days2026 $CurrentSAndPFY2027Revenue $P1DaysFY2027 $Days2027

$ModelComparison = @()
foreach ($Period in 1..2) {
    [decimal]$WeightedRevenue = 0
    [decimal]$WeightedNetIncome = 0
    foreach ($Result in $Results) {
        $Row = $Result.Corrected.Rows[$Period - 1]
        $WeightedRevenue += $Result.Probability * $Row.Revenue
        $WeightedNetIncome += $Result.Probability * $Row.NetIncome
    }
    # O5 is a restructuring recovery rather than an operating statement; its
    # revenue and net income are therefore zero in this operating comparison.
    $O4 = ($Results | Where-Object ID -eq 'O4').Corrected.Rows[$Period - 1]
    $ModelComparison += [pscustomobject]@{
        Period=$Period; EndDate=$Consensus[$Period-1].EndDate
        WeightedRevenue=$WeightedRevenue; WeightedNetIncome=$WeightedNetIncome
        WeightedEPS=$WeightedNetIncome/$Shares
        O4Revenue=$O4.Revenue; O4NetIncome=$O4.NetIncome; O4EPS=$O4.NetIncome/$Shares
    }
}

$Gaps = @()
foreach ($Period in 1..2) {
    $C = $Consensus[$Period-1]
    $M = $ModelComparison[$Period-1]
    [decimal]$Gap = $C.NetIncome - $M.O4NetIncome
    [decimal]$O4NetMargin = $M.O4NetIncome / $M.O4Revenue
    [decimal]$Basis = 0
    [decimal]$Scale = ($C.Revenue - $M.O4Revenue) * $O4NetMargin
    [decimal]$Margin = $Gap - $Basis - $Scale
    $Gaps += [pscustomobject]@{
        Period=$Period; Gap=$Gap; Basis=$Basis; Scale=$Scale; Margin=$Margin
        O4NetMargin=$O4NetMargin; Check=$Basis+$Scale+$Margin
    }
}

# Recalculate the scenario value at a different common discount rate. This is a
# diagnostic convention change only; it is not an adopted model correction.
function WeightedAtRate([decimal]$Rate) {
    [decimal]$SavedRate = $script:R
    $script:R = $Rate
    try {
        [decimal]$Weighted = (D5 '0.08') * (((D5 '22.25') / (1 + $Rate)) / $Shares)
        foreach ($Scenario in $Scenarios) {
            $V = ValueScenario -Scenario $Scenario -IncludeOperatingInterest:$true -CorrectMaturityTiming:$true
            $Weighted += $Scenario.Probability * $V.PerShare
        }
        return $Weighted
    } finally {
        $script:R = $SavedRate
    }
}

# Approximate the outside five-year explicit horizon by terminalizing the same
# corrected operating path after period 5 at the run's 2% perpetual growth and
# period-5 ratios. This isolates horizon timing; it does not reproduce an exit
# multiple or any outside cash-flow forecast.
function ValueAtFiveYearHorizon {
    param([Parameter(Mandatory)]$Scenario)

    $Full = ValueScenario -Scenario $Scenario -IncludeOperatingInterest:$true -CorrectMaturityTiming:$true
    $Rows = @($Full.Rows[0..4])
    $Last = $Rows[-1]
    [decimal]$TerminalRevenue = $Last.Revenue * (1 + $G)
    [decimal]$TerminalEbit = $TerminalRevenue * ($Last.EBIT / $Last.Revenue)
    [decimal]$TerminalInvestment = $Last.InvestedCapital * $G
    [decimal]$TerminalDa = $Last.DA * (1 + $G)
    [decimal]$TerminalCapex = $TerminalDa + ($TerminalInvestment * (D5 '0.60'))
    [decimal]$TerminalWc = $TerminalInvestment * (D5 '0.40')
    [decimal]$TerminalBorrowing = $L * $TerminalInvestment
    [decimal]$TerminalOtherIncome = $OperatingInterestIncome * (1 + $G)
    [decimal]$TerminalEbt = $TerminalEbit - ($Last.CorporateDebt * $Scenario.RefinanceRate) + $TerminalOtherIncome
    [decimal]$TerminalTax = 0
    if ($TerminalEbt -gt 0) {
        $TerminalTax = if ($Last.Nol -gt 0) { $TerminalEbt * $CashTaxRate } else { $TerminalEbt * $NormalizedTaxRate }
    }
    [decimal]$TerminalNi = $TerminalEbt - $TerminalTax
    [decimal]$TerminalOwnerCash = $TerminalNi + $TerminalDa - $TerminalCapex - $TerminalWc + $TerminalBorrowing
    [decimal]$PvExplicit = 0
    foreach ($Row in $Rows) { $PvExplicit += $Row.OwnerCash / (DF5 $R $Row.Period) }
    [decimal]$PvTerminal = ($TerminalOwnerCash / ($R - $G)) / (DF5 $R 5)
    [decimal]$Equity = MaxD5 0 ($PvExplicit + $PvTerminal + $ExcessAssets)
    return $Equity / $Shares
}

# Isolate a terminal return-on-new-capital convention. ThinkValue's displayed
# terminal NOPAT of 81.8 and reinvestment of 35.7 imply a 43.643% reinvestment
# rate; its displayed terminal revenue growth of 681.3/649.3-1 then implies an
# 11.291% return on new capital. The run otherwise remains unchanged.
[decimal]$ThinkTerminalGrowth = (D5 '681.3') / (D5 '649.3') - 1
[decimal]$ThinkReinvestmentRate = (D5 '35.7') / (D5 '81.8')
[decimal]$ThinkRonic = $ThinkTerminalGrowth / $ThinkReinvestmentRate

function ValueWithTerminalRonic {
    param(
        [Parameter(Mandatory)]$Scenario,
        [Parameter(Mandatory)][decimal]$Ronic
    )
    $Full = ValueScenario -Scenario $Scenario -IncludeOperatingInterest:$true -CorrectMaturityTiming:$true
    $Rows = $Full.Rows
    $Last = $Rows[-1]
    [decimal]$TerminalRevenue = $Last.Revenue * (1 + $G)
    [decimal]$TerminalEbit = $TerminalRevenue * ($Last.EBIT / $Last.Revenue)
    [decimal]$TerminalOtherIncome = $OperatingInterestIncome * (1 + $G)
    [decimal]$TerminalEbt = $TerminalEbit - ($Last.CorporateDebt * $Scenario.RefinanceRate) + $TerminalOtherIncome
    [decimal]$TerminalTax = if ($TerminalEbt -gt 0) { if ($Last.Nol -gt 0) { $TerminalEbt*$CashTaxRate } else { $TerminalEbt*$NormalizedTaxRate } } else { 0 }
    [decimal]$TerminalNi = $TerminalEbt - $TerminalTax
    [decimal]$TerminalNopat = MaxD5 0 ($TerminalEbit * (1 - $NormalizedTaxRate))
    [decimal]$TerminalInvestment = if ($Ronic -gt 0) { $TerminalNopat * $G / $Ronic } else { 0 }
    [decimal]$TerminalBorrowing = $L * $TerminalInvestment
    [decimal]$TerminalOwnerCash = $TerminalNi - $TerminalInvestment + $TerminalBorrowing
    [decimal]$PvExplicit = 0
    foreach ($Row in $Rows) { $PvExplicit += $Row.OwnerCash / (DF5 $R $Row.Period) }
    [decimal]$PvTerminal = ($TerminalOwnerCash / ($R-$G)) / (DF5 $R 10)
    [decimal]$Equity = MaxD5 0 ($PvExplicit + $PvTerminal + $ExcessAssets)
    return $Equity / $Shares
}

[decimal]$OriginalWeighted = $WeightedCorrected
[decimal]$ValueInvestingRateWeighted = WeightedAtRate (D5 '0.0860')
[decimal]$FiveYearWeighted = (D5 '0.08') * $O5PerShare
[decimal]$ThinkRonicWeighted = (D5 '0.08') * $O5PerShare
foreach ($Scenario in $Scenarios) {
    $FiveYearWeighted += $Scenario.Probability * (ValueAtFiveYearHorizon $Scenario)
    $ThinkRonicWeighted += $Scenario.Probability * (ValueWithTerminalRonic $Scenario $ThinkRonic)
}
[decimal]$ValueInvestingShares = D5 '964.74'
[decimal]$ValueInvestingShareWeighted = $OriginalWeighted * $Shares / $ValueInvestingShares
[decimal]$AardvarkBaseShares = D5 '950'
[decimal]$AardvarkShareWeighted = $OriginalWeighted * $Shares / $AardvarkBaseShares

"Decimal test: 1.1 x 1.1 = $((D5 '1.1')*(D5 '1.1'))"
"Consensus day weights: P1=49/365 FY2026 + 316/365 FY2027; P2=49/365 FY2027 + 317/366 FY2028"
"Current S&P public P1 revenue-only consensus=$CurrentSAndPP1Revenue; P2 and GAAP net income inaccessible"
foreach ($C in $Consensus) {
    "Consensus P$($C.Period) end=$($C.EndDate) revenue=$($C.Revenue) net_income=$($C.NetIncome) eps=$($C.NetIncome/$Shares)"
}
foreach ($M in $ModelComparison) {
    "Model P$($M.Period) weighted_revenue=$($M.WeightedRevenue) weighted_net_income=$($M.WeightedNetIncome) weighted_eps=$($M.WeightedEPS) O4_revenue=$($M.O4Revenue) O4_net_income=$($M.O4NetIncome) O4_eps=$($M.O4EPS)"
}
"Current S&P P1 revenue gaps: versus_weighted=$($CurrentSAndPP1Revenue-$ModelComparison[0].WeightedRevenue) versus_O4=$($CurrentSAndPP1Revenue-$ModelComparison[0].O4Revenue)"
foreach ($i in 0..1) {
    "Margins P$($i+1) consensus=$($Consensus[$i].NetIncome/$Consensus[$i].Revenue) weighted=$($ModelComparison[$i].WeightedNetIncome/$ModelComparison[$i].WeightedRevenue) O4=$($ModelComparison[$i].O4NetIncome/$ModelComparison[$i].O4Revenue)"
}
foreach ($X in $Gaps) {
    "Gap P$($X.Period) consensus_minus_O4=$($X.Gap) basis=$($X.Basis) scale=$($X.Scale) margin=$($X.Margin) O4_net_margin=$($X.O4NetMargin) check=$($X.Check)"
}
"Bridge original=$OriginalWeighted"
"Bridge valueinvesting rate_8.60=$ValueInvestingRateWeighted effect=$($ValueInvestingRateWeighted-$OriginalWeighted)"
"Bridge valueinvesting horizon_5=$FiveYearWeighted effect=$($FiveYearWeighted-$OriginalWeighted)"
"Bridge valueinvesting shares_964.74=$ValueInvestingShareWeighted effect=$($ValueInvestingShareWeighted-$OriginalWeighted)"
"Bridge aardvark shares_950=$AardvarkShareWeighted effect=$($AardvarkShareWeighted-$OriginalWeighted)"
"Bridge thinkvalue terminal_growth=$ThinkTerminalGrowth reinvestment_rate=$ThinkReinvestmentRate ronic=$ThinkRonic weighted=$ThinkRonicWeighted effect=$($ThinkRonicWeighted-$OriginalWeighted)"
foreach ($Result in $Results) {
    [decimal]$AardvarkShareValue = $Result.Corrected.FlooredEquity / $AardvarkBaseShares
    [decimal]$ValueInvestingShareValue = $Result.Corrected.FlooredEquity / $ValueInvestingShares
    [decimal]$ThinkRonicValue = ValueWithTerminalRonic ($Scenarios | Where-Object ID -eq $Result.ID) $ThinkRonic
    "Bridge outcome=$($Result.ID) share950_effect=$($AardvarkShareValue-$Result.Corrected.PerShare) share964.74_effect=$($ValueInvestingShareValue-$Result.Corrected.PerShare) think_ronic_effect=$($ThinkRonicValue-$Result.Corrected.PerShare)"
}
[decimal]$O5Share950Effect = (((D5 '22.25')/(1+$R))/$AardvarkBaseShares) - $O5PerShare
[decimal]$O5Share964Effect = (((D5 '22.25')/(1+$R))/$ValueInvestingShares) - $O5PerShare
"Bridge outcome=O5 share950_effect=$O5Share950Effect share964.74_effect=$O5Share964Effect think_ronic_effect=0"

if ([math]::Abs([double]($Gaps[0].Check-$Gaps[0].Gap)) -gt 0.000001 -or
    [math]::Abs([double]($Gaps[1].Check-$Gaps[1].Gap)) -gt 0.000001) {
    throw 'Gap attribution does not add to the net-income gap.'
}
"Checks: both gap attributions add exactly; imported probability sum and balance-sheet checks passed."
