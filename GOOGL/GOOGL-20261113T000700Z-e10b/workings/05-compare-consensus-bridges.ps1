# Alphabet (GOOGL) compare-stage calculations at November 12, 2026.
# Units are USD millions except per-share values and rates. All material
# arithmetic uses [decimal]; discount factors are built by repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
function CDec([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function CF([decimal]$Value, [int]$Places = 2) { return $Value.ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture) }
function CPercent([decimal]$Value, [int]$Places = 3) { return (($Value * (CDec '100')).ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture) + '%') }
function CAssert([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label) {
    [decimal]$Difference = $Actual - $Expected
    if ($Difference -lt (CDec '0')) { $Difference = -$Difference }
    if ($Difference -gt $Tolerance) { throw "$Label failed: actual=$Actual expected=$Expected tolerance=$Tolerance" }
}

# Required known decimal calculation.
CAssert ((CDec '2') + (CDec '3')) (CDec '5') (CDec '0') 'Known decimal calculation'

# Load the refute-stage functions, corrected balance sheet, outcome drivers and
# interest-rate path. Suppress that stage's report; this script prints its own audit.
. .\04-refute-recompute.ps1 | Out-Null

# Primary-source post-balance-sheet financing omitted from the prior model.
# Alphabet closed EUR6.0bn of notes on 2026-11-05 and estimated EUR5.97bn net
# proceeds. Translate both at the 2026-11-12 ECB reference rate. Consistent with
# the model's treatment of the post-balance-sheet Waymo loan, net proceeds are
# operating cash/invested capital, not a separately valued excess asset. The
# initial debt carrying amount is approximated by net proceeds; the modeled
# sustainable refinancing-rate path is charged to that debt.
$EuroPrincipalEUR = CDec '6000'
$EuroNetProceedsEUR = CDec '5970'
$EURUSDValuationDate = CDec '1.1081'
$EuroPrincipalUSD = $EuroPrincipalEUR * $EURUSDValuationDate
$EuroNetProceedsUSD = $EuroNetProceedsEUR * $EURUSDValuationDate
$EuroIssueCostAndDiscountUSD = $EuroPrincipalUSD - $EuroNetProceedsUSD
$CompareOpeningInvestedCapital = $FullyCorrectedIC + $RefuteWaymoLoan + $EuroNetProceedsUSD
$CompareOpeningDebt = $RefuteFiledDebt + $RefuteWaymoLoan + $EuroNetProceedsUSD
$InitialThreeMonthEuribor = CDec '0.02765'
$InitialFloatingCoupon = $InitialThreeMonthEuribor + (CDec '0.005')
$EuroWeightedCoupon = (
    (CDec '750')*$InitialFloatingCoupon +
    (CDec '750')*(CDec '0.037') +
    (CDec '1250')*(CDec '0.0405') +
    (CDec '750')*(CDec '0.0425') +
    (CDec '750')*(CDec '0.045') +
    (CDec '750')*(CDec '0.04875') +
    (CDec '1000')*(CDec '0.0525')
) / $EuroPrincipalEUR

function Get-BaseCorrectedResult($Outcome) {
    Invoke-RefuteOutcome -Outcome $Outcome -ExcessAssets $FullyCorrectedExcess -FiledInvestedCapital $FullyCorrectedIC -DebtShare $FullyCorrectedL -OperatingInterestIncome $OperatingCashInterestPretax
}

function Add-EuroFinancingCorrection {
    param(
        [Parameter(Mandatory)]$Outcome,
        [Parameter(Mandatory)]$BaseResult,
        [Parameter(Mandatory)][decimal]$DiscountRate,
        [Parameter(Mandatory)][decimal]$SharesForValue
    )
    [decimal]$DiscountDenominator = 1
    [decimal]$PVInterestEffect = 0
    $CorrectedRows = @()
    for ($T = 0; $T -lt 10; $T++) {
        [decimal]$PretaxInterest = $EuroNetProceedsUSD * $InterestRate[$T]
        [decimal]$AfterTaxInterest = $PretaxInterest * ((CDec '1') - $Outcome.Tax[$T])
        $DiscountDenominator *= ((CDec '1') + $DiscountRate)
        $PVInterestEffect -= $AfterTaxInterest / $DiscountDenominator
        $Row = $BaseResult.Rows[$T]
        $CorrectedRows += [pscustomobject]@{
            Period=$Row.Period
            Revenue=$Row.Revenue
            NetIncome=$Row.NetIncome-$AfterTaxInterest
            OwnerCash=$Row.OwnerCash-$AfterTaxInterest
            OperatingIncome=$Row.OperatingIncome
            TaxRate=$Row.TaxRate
            EuroPretaxInterest=$PretaxInterest
            EuroAfterTaxInterest=$AfterTaxInterest
        }
    }
    [decimal]$TerminalAfterTaxInterest = $EuroNetProceedsUSD * $InterestRate[9] * ((CDec '1') - $Outcome.Tax[9])
    [decimal]$PVTerminalInterestEffect = -($TerminalAfterTaxInterest / ($DiscountRate - $Outcome.G)) / $DiscountDenominator
    [decimal]$EquityEffect = $PVInterestEffect + $PVTerminalInterestEffect
    [decimal]$OriginalEquity = $BaseResult.PerShare * $RefuteShares
    [decimal]$CorrectedPerShare = ($OriginalEquity + $EquityEffect) / $SharesForValue
    [pscustomobject]@{
        Outcome=$Outcome
        Rows=$CorrectedRows
        BasePerShare=$BaseResult.PerShare
        PerShare=$CorrectedPerShare
        PerShareEffect=$CorrectedPerShare-$BaseResult.PerShare
        EquityEffect=$EquityEffect
        ExplicitInterestEffect=$PVInterestEffect
        TerminalInterestEffect=$PVTerminalInterestEffect
    }
}

function Get-ScenarioAtRate {
    param([Parameter(Mandatory)][decimal]$Rate)
    [decimal]$PriorRate = $RefuteR
    $script:RefuteR = $Rate
    try {
        $ScenarioRows = foreach ($Outcome in $Outcomes) {
            $Base = Get-BaseCorrectedResult $Outcome
            Add-EuroFinancingCorrection -Outcome $Outcome -BaseResult $Base -DiscountRate $Rate -SharesForValue $RefuteShares
        }
    } finally {
        $script:RefuteR = $PriorRate
    }
    return $ScenarioRows
}

function Get-ScenarioAtCommonGrowth {
    param([Parameter(Mandatory)][decimal]$Growth)
    $ScenarioRows = foreach ($Outcome in $Outcomes) {
        $Copy = $Outcome.PSObject.Copy()
        $Copy.G = $Growth
        $Base = Get-BaseCorrectedResult $Copy
        Add-EuroFinancingCorrection -Outcome $Copy -BaseResult $Base -DiscountRate $RefuteR -SharesForValue $RefuteShares
    }
    return $ScenarioRows
}

function Get-WeightedValue($ScenarioRows) {
    [decimal]$Value = 0
    foreach ($Row in $ScenarioRows) { $Value += $Row.Outcome.Probability * $Row.PerShare }
    return $Value
}

function Get-FiveYearValue {
    param([Parameter(Mandatory)]$CorrectedResult)
    [decimal]$DiscountDenominator = 1
    [decimal]$PVExplicit = 0
    for ($T = 0; $T -lt 5; $T++) {
        $DiscountDenominator *= ((CDec '1') + $RefuteR)
        $PVExplicit += $CorrectedResult.Rows[$T].OwnerCash / $DiscountDenominator
    }
    [decimal]$P5OwnerCash = $CorrectedResult.Rows[4].OwnerCash
    [decimal]$Terminal = ($P5OwnerCash * ((CDec '1') + $CorrectedResult.Outcome.G)) / ($RefuteR - $CorrectedResult.Outcome.G)
    [decimal]$PVTerminal = $Terminal / $DiscountDenominator
    return ($PVExplicit + $PVTerminal + $FullyCorrectedExcess) / $RefuteShares
}

$CompareResults = foreach ($Outcome in $Outcomes) {
    $Base = Get-BaseCorrectedResult $Outcome
    Add-EuroFinancingCorrection -Outcome $Outcome -BaseResult $Base -DiscountRate $RefuteR -SharesForValue $RefuteShares
}

[decimal]$ProbabilityTotal = 0
[decimal]$RefuteWeighted = 0
[decimal]$CompareWeighted = 0
foreach ($Result in $CompareResults) {
    $ProbabilityTotal += $Result.Outcome.Probability
    $RefuteWeighted += $Result.Outcome.Probability * $Result.BasePerShare
    $CompareWeighted += $Result.Outcome.Probability * $Result.PerShare
}
CAssert $ProbabilityTotal (CDec '1') (CDec '0.000000001') 'Probability total'

# Consensus: QDD Research's 2026-2028 mean sales and EPS. EPS is re-based on
# the run's constant diluted share count. Period 1 uses 49/92 of inferred Q4
# 2026 plus 316/365 of 2027. Period 2 uses 49/365 of 2027 plus 317/366 of 2028.
$ConsensusAnnual = @(
    [pscustomobject]@{Year=2026; Revenue=CDec '499608'; EPS=CDec '19.60'},
    [pscustomobject]@{Year=2027; Revenue=CDec '638658'; EPS=CDec '14.94'},
    [pscustomobject]@{Year=2028; Revenue=CDec '786074'; EPS=CDec '18.12'}
)
$Actual9M26Revenue = CDec '357269'
$Actual9M26CommonNI = CDec '200855'
$FY26ConsensusRevenue = ($ConsensusAnnual | Where-Object Year -eq 2026).Revenue
$FY26ConsensusNIRebased = ($ConsensusAnnual | Where-Object Year -eq 2026).EPS * $RefuteShares
$FY27ConsensusRevenue = ($ConsensusAnnual | Where-Object Year -eq 2027).Revenue
$FY27ConsensusNIRebased = ($ConsensusAnnual | Where-Object Year -eq 2027).EPS * $RefuteShares
$FY28ConsensusRevenue = ($ConsensusAnnual | Where-Object Year -eq 2028).Revenue
$FY28ConsensusNIRebased = ($ConsensusAnnual | Where-Object Year -eq 2028).EPS * $RefuteShares
$Q4ConsensusRevenue = $FY26ConsensusRevenue - $Actual9M26Revenue
$Q4ConsensusNI = $FY26ConsensusNIRebased - $Actual9M26CommonNI

$P1ConsensusRevenue = $Q4ConsensusRevenue*(CDec '49')/(CDec '92') + $FY27ConsensusRevenue*(CDec '316')/(CDec '365')
$P1ConsensusNI = $Q4ConsensusNI*(CDec '49')/(CDec '92') + $FY27ConsensusNIRebased*(CDec '316')/(CDec '365')
$P2ConsensusRevenue = $FY27ConsensusRevenue*(CDec '49')/(CDec '365') + $FY28ConsensusRevenue*(CDec '317')/(CDec '366')
$P2ConsensusNI = $FY27ConsensusNIRebased*(CDec '49')/(CDec '365') + $FY28ConsensusNIRebased*(CDec '317')/(CDec '366')
$ConsensusRolling = @(
    [pscustomobject]@{Period=1; Revenue=$P1ConsensusRevenue; NetIncome=$P1ConsensusNI; EPS=$P1ConsensusNI/$RefuteShares},
    [pscustomobject]@{Period=2; Revenue=$P2ConsensusRevenue; NetIncome=$P2ConsensusNI; EPS=$P2ConsensusNI/$RefuteShares}
)

$WeightedModelRolling = @()
for ($P = 0; $P -lt 2; $P++) {
    [decimal]$Revenue=0; [decimal]$NetIncome=0
    foreach ($Result in $CompareResults) {
        $Revenue += $Result.Outcome.Probability*$Result.Rows[$P].Revenue
        $NetIncome += $Result.Outcome.Probability*$Result.Rows[$P].NetIncome
    }
    $WeightedModelRolling += [pscustomobject]@{Period=$P+1; Revenue=$Revenue; NetIncome=$NetIncome; EPS=$NetIncome/$RefuteShares}
}
$O2Result = $CompareResults | Where-Object {$_.Outcome.ID -eq 'O2'}
$O2Rolling = @(
    [pscustomobject]@{Period=1; Revenue=$O2Result.Rows[0].Revenue; NetIncome=$O2Result.Rows[0].NetIncome; EPS=$O2Result.Rows[0].NetIncome/$RefuteShares},
    [pscustomobject]@{Period=2; Revenue=$O2Result.Rows[1].Revenue; NetIncome=$O2Result.Rows[1].NetIncome; EPS=$O2Result.Rows[1].NetIncome/$RefuteShares}
)

$GapRows = for ($P = 0; $P -lt 2; $P++) {
    [decimal]$Gap = $ConsensusRolling[$P].NetIncome - $O2Rolling[$P].NetIncome
    [decimal]$O2Margin = $O2Rolling[$P].NetIncome / $O2Rolling[$P].Revenue
    [decimal]$Scale = ($ConsensusRolling[$P].Revenue - $O2Rolling[$P].Revenue) * $O2Margin
    [decimal]$CombinedBasisAndMargin = $Gap - $Scale
    [pscustomobject]@{Period=$P+1; Gap=$Gap; O2Margin=$O2Margin; Scale=$Scale; CombinedBasisAndMargin=$CombinedBasisAndMargin}
}

# Outside-method convention diagnostics, changed one at a time from the final
# probability-weighted compare model. They are never applied to the valuation.
$YXRateRows = Get-ScenarioAtRate (CDec '0.102')
$PierceRateRows = Get-ScenarioAtRate (CDec '0.088')
$YXGrowthRows = Get-ScenarioAtCommonGrowth (CDec '0.025')
$PierceGrowthRows = Get-ScenarioAtCommonGrowth (CDec '0.035')
$YXRateValue = Get-WeightedValue $YXRateRows
$PierceRateValue = Get-WeightedValue $PierceRateRows
$YXGrowthValue = Get-WeightedValue $YXGrowthRows
$PierceGrowthValue = Get-WeightedValue $PierceGrowthRows
$YXShareValue = $CompareWeighted * $RefuteShares / (CDec '12230')
[decimal]$FiveYearWeighted = 0
foreach ($Result in $CompareResults) { $FiveYearWeighted += $Result.Outcome.Probability * (Get-FiveYearValue $Result) }

"KNOWN TEST: 2 + 3 = 5"
"EURO NOTES: principal EUR=$(CF $EuroPrincipalEUR 0); net proceeds EUR=$(CF $EuroNetProceedsEUR 0); EUR/USD=$(CF $EURUSDValuationDate 4); principal USD=$(CF $EuroPrincipalUSD 3); net proceeds/carrying USD=$(CF $EuroNetProceedsUSD 3); issue cost and discount USD=$(CF $EuroIssueCostAndDiscountUSD 3)"
"COMPARE OPENING OPERATING BALANCE: invested capital=$(CF $CompareOpeningInvestedCapital 3); debt=$(CF $CompareOpeningDebt 3); common L remains latest-balance-sheet $(CPercent $FullyCorrectedL 6)"
"EURO NOTES COUPON CROSS-CHECK: initial 3M EURIBOR=$(CPercent $InitialThreeMonthEuribor 3); floating coupon=$(CPercent $InitialFloatingCoupon 3); principal-weighted initial coupon=$(CPercent $EuroWeightedCoupon 4); valuation uses the model's 5.0%-5.6% sustainable refinancing path"
"VALUES AFTER PRIMARY-SOURCE FINANCING CORRECTION"
$CompareResults | ForEach-Object { "$($_.Outcome.ID) $($_.Outcome.Name): refute=$(CF $_.BasePerShare 6); compare=$(CF $_.PerShare 6); effect=$(CF $_.PerShareEffect 6); equity effect=$(CF $_.EquityEffect 3)" }
"WEIGHTED: refute=$(CF $RefuteWeighted 6); compare=$(CF $CompareWeighted 6); effect=$(CF ($CompareWeighted-$RefuteWeighted) 6); probability=$(CF $ProbabilityTotal 9)"
"CONSENSUS ANNUAL INPUTS (QDD, rebased EPS x run shares for NI)"
$ConsensusAnnual | ForEach-Object { "FY$($_.Year): revenue=$(CF $_.Revenue 0); EPS=$(CF $_.EPS 2); rebased NI=$(CF ($_.EPS*$RefuteShares) 3)" }
"CONSENSUS ROLLING"
$ConsensusRolling | ForEach-Object { "P$($_.Period): revenue=$(CF $_.Revenue 3); NI=$(CF $_.NetIncome 3); EPS=$(CF $_.EPS 4)" }
"MODEL WEIGHTED ROLLING"
$WeightedModelRolling | ForEach-Object { "P$($_.Period): revenue=$(CF $_.Revenue 3); NI=$(CF $_.NetIncome 3); EPS=$(CF $_.EPS 4)" }
"MODEL O2 ROLLING"
$O2Rolling | ForEach-Object { "P$($_.Period): revenue=$(CF $_.Revenue 3); NI=$(CF $_.NetIncome 3); EPS=$(CF $_.EPS 4)" }
"GAPS CONSENSUS LESS O2"
$GapRows | ForEach-Object { "P$($_.Period): gap=$(CF $_.Gap 3); scale=$(CF $_.Scale 3); combined unobservable basis+margin=$(CF $_.CombinedBasisAndMargin 3); O2 NI margin=$(CPercent $_.O2Margin 3)" }
"OUTSIDE METHOD ONE-CONVENTION BRIDGES (effects versus compare weighted)"
"YX: rate 10.2% value=$(CF $YXRateValue 6) effect=$(CF ($YXRateValue-$CompareWeighted) 6); common g 2.5% value=$(CF $YXGrowthValue 6) effect=$(CF ($YXGrowthValue-$CompareWeighted) 6); shares 12,230m value=$(CF $YXShareValue 6) effect=$(CF ($YXShareValue-$CompareWeighted) 6); horizon 10 years effect=0"
"Pierce: rate 8.8% value=$(CF $PierceRateValue 6) effect=$(CF ($PierceRateValue-$CompareWeighted) 6); common g 3.5% value=$(CF $PierceGrowthValue 6) effect=$(CF ($PierceGrowthValue-$CompareWeighted) 6); horizon 5 years value=$(CF $FiveYearWeighted 6) effect=$(CF ($FiveYearWeighted-$CompareWeighted) 6)"
"OUTSIDE METHOD BRIDGE EFFECTS BY OUTCOME"
foreach ($Result in $CompareResults) {
    $ID = $Result.Outcome.ID
    $YXRateResult = $YXRateRows | Where-Object {$_.Outcome.ID -eq $ID}
    $YXGrowthResult = $YXGrowthRows | Where-Object {$_.Outcome.ID -eq $ID}
    $PierceRateResult = $PierceRateRows | Where-Object {$_.Outcome.ID -eq $ID}
    $PierceGrowthResult = $PierceGrowthRows | Where-Object {$_.Outcome.ID -eq $ID}
    [decimal]$YXShareOutcome = $Result.PerShare*$RefuteShares/(CDec '12230')
    [decimal]$FiveYearOutcome = Get-FiveYearValue $Result
    "${ID}: YX rate=$(CF ($YXRateResult.PerShare-$Result.PerShare) 6), YX g=$(CF ($YXGrowthResult.PerShare-$Result.PerShare) 6), YX shares=$(CF ($YXShareOutcome-$Result.PerShare) 6); Pierce rate=$(CF ($PierceRateResult.PerShare-$Result.PerShare) 6), Pierce g=$(CF ($PierceGrowthResult.PerShare-$Result.PerShare) 6), Pierce 5-year horizon=$(CF ($FiveYearOutcome-$Result.PerShare) 6)"
}
