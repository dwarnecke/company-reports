$ErrorActionPreference = 'Stop'

# PayPal weigh-stage calculations. Dollar inputs are USD millions. Percentages
# are expressed as decimal fractions in calculations and percentage points in
# the outcome owner-cash bridges. These are operating-path judgments, not DCFs.

function D([string]$value) { return [decimal]$value }
function Pct([decimal]$numerator, [decimal]$denominator) {
    return [math]::Round((D '100') * $numerator / $denominator, 3)
}
function Compound([decimal]$start, [decimal]$rate, [int]$years) {
    $result = $start
    1..$years | ForEach-Object { $result = $result * ((D '1') + $rate) }
    return $result
}

# Required decimal arithmetic check.
$knownAdd = (D '2') + (D '3')
$knownDivide = (D '12') / (D '4')
if (($knownAdd -ne (D '5')) -or ($knownDivide -ne (D '3'))) {
    throw 'Decimal arithmetic sanity check failed.'
}
Write-Output "DECIMAL CHECK: 2 + 3 = $knownAdd; 12 / 4 = $knownDivide"

# TTM research-stage baseline and a normalization used only to anchor outcome
# owner-cash margins. HFS loan losses remain in earnings because they are part
# of recurring credit/funding economics. The TTM working-capital release is not
# assumed sustainable here.
$revenue = D '34295'
$reportedNetIncome = D '4727'
$da = D '969'
$capex = D '794'
$restructuringActions = D '241'
$strategicInvestmentLoss = D '88'
$discreteTaxBenefit = D '219'
$normalTaxRate = D '0.20'

$normalizedNetIncome = $reportedNetIncome +
    $restructuringActions * ((D '1') - $normalTaxRate) +
    $strategicInvestmentLoss * ((D '1') - $normalTaxRate) -
    $discreteTaxBenefit
$mechanicalOwnerCashBeforeGrowthInvestment = $normalizedNetIncome + $da - $capex

Write-Output "`nNORMALIZED STARTING ANCHOR ($ millions):"
[pscustomobject]@{
    Revenue=$revenue
    ReportedNetIncome=$reportedNetIncome
    NormalizedNetIncome=[math]::Round($normalizedNetIncome, 1)
    NormalizedNetMarginPct=Pct $normalizedNetIncome $revenue
    DA=$da
    Capex=$capex
    MechanicalOwnerCashBeforeSustainableWCAndOtherReinvestment=[math]::Round($mechanicalOwnerCashBeforeGrowthInvestment, 1)
    MechanicalOwnerCashMarginPct=Pct $mechanicalOwnerCashBeforeGrowthInvestment $revenue
} | Format-List | Out-String | Write-Output

# Outcome anchors. Revenue growth rates are midpoint anchors for the later model
# stage. The bridge margins are mature year-five percentage points of revenue.
$outcomes = @(
    [pscustomobject]@{ID='O1'; Name='Checkout Recovery'; Probability=D '0.15'; Year1Growth=D '0.04'; Years2To5Growth=D '0.07'; Years6To10Growth=D '0.045'; NIMargin=D '17.0'; DAMargin=D '2.5'; CapexMargin=D '2.3'; WCMargin=D '0.5'; OtherReinvestmentMargin=D '0.5'; NetBorrowingMargin=D '0.2'},
    [pscustomobject]@{ID='O2'; Name='Finance Flywheel'; Probability=D '0.20'; Year1Growth=D '0.05'; Years2To5Growth=D '0.065'; Years6To10Growth=D '0.04'; NIMargin=D '16.5'; DAMargin=D '2.5'; CapexMargin=D '2.5'; WCMargin=D '0.5'; OtherReinvestmentMargin=D '1.5'; NetBorrowingMargin=D '0.5'},
    [pscustomobject]@{ID='O3'; Name='Managed Rebalance'; Probability=D '0.45'; Year1Growth=D '0.035'; Years2To5Growth=D '0.04'; Years6To10Growth=D '0.025'; NIMargin=D '14.0'; DAMargin=D '2.5'; CapexMargin=D '2.4'; WCMargin=D '0.3'; OtherReinvestmentMargin=D '0.8'; NetBorrowingMargin=D '0.3'},
    [pscustomobject]@{ID='O4'; Name='Margin Erosion'; Probability=D '0.19'; Year1Growth=D '-0.01'; Years2To5Growth=D '0.005'; Years6To10Growth=D '0.015'; NIMargin=D '9.5'; DAMargin=D '2.5'; CapexMargin=D '2.2'; WCMargin=D '0.5'; OtherReinvestmentMargin=D '0.8'; NetBorrowingMargin=D '0.0'},
    [pscustomobject]@{ID='O5'; Name='Funding Failure'; Probability=D '0.01'; Year1Growth=D '-0.15'; Years2To5Growth=D '-0.05'; Years6To10Growth=D '0.00'; NIMargin=D '-10.0'; DAMargin=D '2.5'; CapexMargin=D '1.5'; WCMargin=D '2.0'; OtherReinvestmentMargin=D '2.0'; NetBorrowingMargin=D '-1.0'}
)

$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum
if ([math]::Abs([double]($probabilitySum - (D '1'))) -gt 1e-9) {
    throw "Outcome probabilities sum to $probabilitySum, not 1."
}

$outcomeRows = foreach ($o in $outcomes) {
    $year1Revenue = $revenue * ((D '1') + $o.Year1Growth)
    $year5Revenue = Compound $year1Revenue $o.Years2To5Growth 4
    $year10Revenue = Compound $year5Revenue $o.Years6To10Growth 5
    $ownerCashMargin = $o.NIMargin + $o.DAMargin - $o.CapexMargin -
        $o.WCMargin - $o.OtherReinvestmentMargin + $o.NetBorrowingMargin
    [pscustomobject]@{
        ID=$o.ID
        Name=$o.Name
        Probability=$o.Probability
        RevenueYear1=[math]::Round($year1Revenue, 1)
        RevenueYear5=[math]::Round($year5Revenue, 1)
        RevenueYear10=[math]::Round($year10Revenue, 1)
        NIMarginPct=$o.NIMargin
        PlusDAPct=$o.DAMargin
        LessCapexPct=$o.CapexMargin
        LessWCPct=$o.WCMargin
        LessOtherReinvestmentPct=$o.OtherReinvestmentMargin
        PlusNetBorrowingPct=$o.NetBorrowingMargin
        OwnerCashMarginPct=$ownerCashMargin
    }
}

Write-Output "OUTCOME OPERATING ANCHORS (not DCF schedules):"
$outcomeRows | Select-Object ID,Name,Probability,RevenueYear1,RevenueYear5,RevenueYear10,OwnerCashMarginPct |
    Format-Table -AutoSize | Out-String -Width 200 | Write-Output
Write-Output "OWNER-CASH MARGIN BRIDGES (year-five percentage points of revenue):"
$outcomeRows | Select-Object ID,NIMarginPct,PlusDAPct,LessCapexPct,LessWCPct,LessOtherReinvestmentPct,PlusNetBorrowingPct,OwnerCashMarginPct |
    Format-Table -AutoSize | Out-String -Width 220 | Write-Output
Write-Output "Probability sum = $probabilitySum"
