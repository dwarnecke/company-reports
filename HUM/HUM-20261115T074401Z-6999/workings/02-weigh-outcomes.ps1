# Humana (HUM) weigh-stage outcome calculations.
# Monetary inputs are USD millions; margin inputs are percentage points of revenue.
# Sources and evidence for the assumptions are documented in the weigh-stage report.
# All arithmetic uses [decimal]. This script sizes operating paths; it is not a DCF.

$ErrorActionPreference = 'Stop'

function D([object]$Value) { return [decimal]$Value }
function OwnerCashMargin([pscustomobject]$Bridge) {
    return $Bridge.NetIncome + $Bridge.DA - $Bridge.Capex - $Bridge.WCInvestment - $Bridge.OtherReinvestment + $Bridge.NetBorrowing
}
function RevenuePath([decimal]$Start, [decimal[]]$GrowthRates) {
    $Revenue = $Start
    foreach ($Growth in $GrowthRates) { $Revenue = $Revenue * ((D 1) + $Growth) }
    return $Revenue
}

# Management's current FY2026 revenue floor is used only as a common scale anchor.
$Revenue2026 = D 160000
$TTMRevenue = D 154185
$TTMMechanicalOwnerCash = D 3089
$TTMFinancingNeutralBeforeOther = (D 1246) + (D 763) - (D 592)

$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Care flywheel'; Probability=D 0.18; Growth2027=D 0.04; Growth2028=D 0.07
        Low=[pscustomobject]@{NetIncome=D 2.10;DA=D 0.55;Capex=D 0.55;WCInvestment=D 0.25;OtherReinvestment=D 0.25;NetBorrowing=D 0.00}
        Mid=[pscustomobject]@{NetIncome=D 2.40;DA=D 0.58;Capex=D 0.50;WCInvestment=D 0.20;OtherReinvestment=D 0.20;NetBorrowing=D 0.00}
        High=[pscustomobject]@{NetIncome=D 2.70;DA=D 0.60;Capex=D 0.45;WCInvestment=D 0.15;OtherReinvestment=D 0.15;NetBorrowing=D 0.00}
    },
    [pscustomobject]@{
        ID='O2'; Name='Bid recovery'; Probability=D 0.44; Growth2027=D 0.01; Growth2028=D 0.04
        Low=[pscustomobject]@{NetIncome=D 1.60;DA=D 0.50;Capex=D 0.50;WCInvestment=D 0.20;OtherReinvestment=D 0.10;NetBorrowing=D 0.00}
        Mid=[pscustomobject]@{NetIncome=D 1.90;DA=D 0.55;Capex=D 0.45;WCInvestment=D 0.15;OtherReinvestment=D 0.05;NetBorrowing=D 0.00}
        High=[pscustomobject]@{NetIncome=D 2.20;DA=D 0.60;Capex=D 0.40;WCInvestment=D 0.10;OtherReinvestment=D 0.05;NetBorrowing=D 0.00}
    },
    [pscustomobject]@{
        ID='O3'; Name='Profitable retreat'; Probability=D 0.22; Growth2027=D -0.06; Growth2028=D 0.01
        Low=[pscustomobject]@{NetIncome=D 1.00;DA=D 0.50;Capex=D 0.40;WCInvestment=D 0.10;OtherReinvestment=D 0.05;NetBorrowing=D -0.20}
        Mid=[pscustomobject]@{NetIncome=D 1.35;DA=D 0.55;Capex=D 0.35;WCInvestment=D 0.00;OtherReinvestment=D 0.05;NetBorrowing=D -0.15}
        High=[pscustomobject]@{NetIncome=D 1.60;DA=D 0.60;Capex=D 0.30;WCInvestment=D -0.10;OtherReinvestment=D 0.05;NetBorrowing=D -0.10}
    },
    [pscustomobject]@{
        ID='O4'; Name='Claims outrun bids'; Probability=D 0.13; Growth2027=D 0.02; Growth2028=D 0.01
        Low=[pscustomobject]@{NetIncome=D 0.00;DA=D 0.50;Capex=D 0.40;WCInvestment=D 0.40;OtherReinvestment=D 0.15;NetBorrowing=D 0.10}
        Mid=[pscustomobject]@{NetIncome=D 0.50;DA=D 0.55;Capex=D 0.35;WCInvestment=D 0.25;OtherReinvestment=D 0.10;NetBorrowing=D 0.20}
        High=[pscustomobject]@{NetIncome=D 0.90;DA=D 0.60;Capex=D 0.30;WCInvestment=D 0.10;OtherReinvestment=D 0.05;NetBorrowing=D 0.30}
    },
    [pscustomobject]@{
        ID='O5'; Name='Capital intervention'; Probability=D 0.03; Growth2027=D -0.12; Growth2028=D -0.10
        Low=[pscustomobject]@{NetIncome=D -3.00;DA=D 0.40;Capex=D 0.20;WCInvestment=D -0.80;OtherReinvestment=D 0.10;NetBorrowing=D -0.40}
        Mid=[pscustomobject]@{NetIncome=D -1.50;DA=D 0.45;Capex=D 0.20;WCInvestment=D -0.50;OtherReinvestment=D 0.05;NetBorrowing=D -0.20}
        High=[pscustomobject]@{NetIncome=D -0.50;DA=D 0.50;Capex=D 0.15;WCInvestment=D -0.50;OtherReinvestment=D 0.05;NetBorrowing=D 0.00}
    }
)

# Known arithmetic test and exact probability check.
$KnownTest = (D 7) / (D 4)
if ($KnownTest -ne (D 1.75)) { throw 'Decimal arithmetic test failed.' }
$ProbabilityTotal = ($Outcomes.Probability | Measure-Object -Sum).Sum
if ($ProbabilityTotal -ne (D 1.00)) { throw "Probabilities do not sum to 1.00: $ProbabilityTotal" }

'KNOWN DECIMAL TEST: 7 / 4 = {0:N2}' -f $KnownTest
'PROBABILITY TOTAL: {0:N9}' -f $ProbabilityTotal
'TTM mechanical owner-cash margin={0:N3}%; financing/WC-neutral margin before other reinvestment={1:N3}%' -f ((D 100)*$TTMMechanicalOwnerCash/$TTMRevenue),((D 100)*$TTMFinancingNeutralBeforeOther/$TTMRevenue)
''
'OUTCOME ECONOMIC SIZING'
'Owner-cash margin = NI + D&A - capex - WC investment - other reinvestment + net borrowing.'
foreach ($Outcome in $Outcomes) {
    $Revenue2028 = RevenuePath $Revenue2026 @($Outcome.Growth2027,$Outcome.Growth2028)
    $LowMargin = OwnerCashMargin $Outcome.Low
    $MidMargin = OwnerCashMargin $Outcome.Mid
    $HighMargin = OwnerCashMargin $Outcome.High
    $MidBeforeBorrowing = $MidMargin - $Outcome.Mid.NetBorrowing
    '{0} {1}: probability={2:P0}; 2028 revenue anchor={3:N0}; owner-cash margin low/mid/high={4:N2}%/{5:N2}%/{6:N2}%; mid before net borrowing={7:N2}%' -f $Outcome.ID,$Outcome.Name,$Outcome.Probability,$Revenue2028,$LowMargin,$MidMargin,$HighMargin,$MidBeforeBorrowing
    '  Mid bridge: NI {0:N2}% + D&A {1:N2}% - capex {2:N2}% - WC {3:N2}% - other reinvestment {4:N2}% + net borrowing {5:N2}% = {6:N2}%' -f $Outcome.Mid.NetIncome,$Outcome.Mid.DA,$Outcome.Mid.Capex,$Outcome.Mid.WCInvestment,$Outcome.Mid.OtherReinvestment,$Outcome.Mid.NetBorrowing,$MidMargin
}
