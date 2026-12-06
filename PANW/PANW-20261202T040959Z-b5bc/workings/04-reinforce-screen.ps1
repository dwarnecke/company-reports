param([switch]$TopOnly)
$ErrorActionPreference = 'Stop'
$modelPath = Join-Path $PSScriptRoot '04-reinforce-dcf.ps1'

# Before-source tests for the five highest-ranked axes, in screen order.
# N1 Equity pay. Raise as a share of sales if PANW's grants and economic
# expense remain elevated at comparable scale through organic periods and
# its committed vesting requires a higher normalized run rate. Lower if its
# grant and headcount costs fall durably as cohorts scale, with independent
# filings showing that the relevant talent can be retained under that model.
# N2 Selling costs before equity pay and purchase amortization. Raise if
# direct disclosures show quota or partner costs persist through renewals and
# acquisition integration requires separate seller motions. Lower with dated
# PANW expense schedules showing recurring leverage after these exclusions,
# especially through a comparable sum of renewals and new deployments.
# N3 A probability against B. Raise with independent buyer awards showing
# repeated, separately paid expansions across distinct PANW product families.
# Lower with independent orders separating adjacent workflows among vendors
# or showing multi-family adoption tied to a single discounted initial term.
# N4 Network post-P1 sales growth. Raise with realized paid software/SASE
# adoption and sustained refresh/retention evidence broader than vendor win
# examples. Lower with wins splitting or displacing core PANW network spend,
# independently reported weaker demand, or free attach that slows paid sales.
# N5 Network gross margin. Raise with PANW component costs confirming durable
# high-margin support/software mix and hosting cost leverage. Lower if direct
# evidence shows third-party cloud, support, appliance inputs, or discounts
# structurally outweigh that mix. A competitor's aggregate margin is a check.

# These are bounds on inputs, in the units accepted by the model wrapper.
# Zero-based percentages are percentage-point shifts, except where noted.
$inputRanges = @'
Key,Low,High
NetworkGross,-5,3
CortexGross,-6,5
IdiraGross,-6,2.5
CorporateGross,-10,12
ComputeGross,-12,9
SalesEfficiency,-3,3.5
RDIntensity,-2,2.5
AdminIntensity,-0.7,1.1
EquityPay,-3,3.8
CoreCapex,-0.7,1.1
CoreDepreciation,-0.5,0.6
WorkingCapital,-7,12
RoutineGrowthSpend,-0.6,1.1
NetworkGrowth,-2.8,2
CortexGrowth,-4,3.5
IdiraGrowth,-3.5,3
OtherGrowth,-2,3
TerminalGrowth,0.0275,0.04
MoatReturn,-1,1
NormalTax,0.21,0.28
TaxAssetUsage,0.30,1.60
P1CoreRevenue,0.975,1.02
P1Gross,-1.3,1.1
P1CoreExpense,-0.9,1.4
ConsolidationOdds,0.25,0.50
MigrationOdds,0.10,0.25
ComputeOdds,0.04,0.15
RestructureOdds,0,0.03
ComputeDVolume,0.70,1.30
ComputeCoreVolume,0,1.8
ComputeCapital,0.75,1.30
ComputeAssetLife,3,6
ComputeWorkingCapital,0.02,0.15
MigrationPrepayments,0.50,1.40
CashFloor,0.60,1.50
UnavailableCash,0,0.50
NovemberCash,-0.3,0.4
IncrementalCash,0.02,0.05
RefinanceYield,-0.005,0.009
RefinanceTiming,0,0.9
AppliedCost,4.3,4.65
PurchaseAllocation,0.45,1.35
PurchaseAssetLife,4,8
IntegrationSpend,0.60,2.10
SettlementTiming,1,5
TerminalTransition,2,5
EstateCash,1,4.5
EstateAssetSale,1.2,7
EstateCustomerClaims,2,5.5
EstateCloudClaims,1,4
'@ | ConvertFrom-Csv

$culture = [cultureinfo]::InvariantCulture
function Weighted-Value([hashtable]$InputOverrides) {
    $output = & $modelPath -Overrides $InputOverrides
    $line = $output | Where-Object { $_ -match '^Probability-weighted value/share ' }
    return [decimal]::Parse(($line -split ' ')[-1], $culture)
}

$baseline = Weighted-Value @{}
Write-Output ('Model baseline: {0:F4} USD per share' -f $baseline)
$results = foreach ($range in $inputRanges) {
    try {
        $low = [decimal]::Parse($range.Low, $culture)
        $high = [decimal]::Parse($range.High, $culture)
        $lowOverride = @{}
        $lowOverride[$range.Key] = $low
        $highOverride = @{}
        $highOverride[$range.Key] = $high
        $lowValue = Weighted-Value $lowOverride
        $highValue = Weighted-Value $highOverride
        [pscustomobject]@{
            Input = $range.Key
            Low = $low
            High = $high
            AtLow = $lowValue
            AtHigh = $highValue
            Swing = [math]::Abs([decimal]($highValue - $lowValue))
        }
    } catch {
        throw ('Screen failed for {0}: {1}' -f $range.Key, $_)
    }
}
$ranked = $results | Sort-Object Swing -Descending
if ($TopOnly) { $ranked = $ranked | Select-Object -First 6 }
$ranked | Format-Table -AutoSize
