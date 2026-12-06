$ErrorActionPreference = 'Stop'

# USD millions unless per share. MarketScreener projected annual/quarterly income statements.
[decimal[]]$revenueQ4Through2028Q3 = @(16486,16254,16182,16150,16215,16099,16069,16047)
[decimal[]]$incomeQ4Through2028Q3 = @(1305,1366,1366,1441,1534,1743,1712,1622)
[decimal[]]$annualRevenue = @(58491,64593,63978)
[decimal[]]$annualIncome = @(1502,5719,6296)
[decimal[]]$annualVendorEPS = @(19.22,47.75,61.94)
[decimal[]]$annualVendorCapex = @(12583,11162,9836)
[decimal[]]$annualVendorFCF = @(4917,7423,8695)
[decimal]$outsideCommonUnits = 33.586045d+15.511283d
[decimal]$videoReclassCurrent = 286d
[decimal]$videoReclassPrior = 106d
[decimal]$reportedCurrentRevenue = 16505d
[decimal]$reportedPriorRevenue = 16764d
[decimal]$reportedCurrentResidential = 12230d
[decimal]$reportedPriorResidential = 12749d
[decimal]$reportedCurrentVideo = 3609d
[decimal]$reportedPriorVideo = 4003d
# Charter 2025 Form 10-K cash flows and 2026 Q3 earnings-release LTM cash-flow reconciliation.
[decimal[]]$filedCFO = @(16077d,16017d)
[decimal[]]$filedCapex = @(11659d,12088d)
[decimal[]]$capexAccrualChange = @(586d,-141d)

. "$PSScriptRoot/04-refute-rebuild.ps1" | Out-Null
$corrected = $stages[-1].Results
[decimal]$knownFactor = 1
for ($i=0; $i -lt 2; $i++) { $knownFactor *= 1.10d }
if (121d/$knownFactor -ne 100d -or [Math]::Abs($stages[-1].Weighted-293.246767d) -gt 0.000001d) {
    throw 'Decimal or Refute baseline check failed.'
}

# Standalone December is unavailable. Weight Q4 by month and infer FY2028 Q4 from FY2028 less Q1–Q3.
[decimal[]]$revenue = $revenueQ4Through2028Q3 + ($annualRevenue[2]-(Sum-Decimal $revenueQ4Through2028Q3[5..7]))
[decimal[]]$income = $incomeQ4Through2028Q3 + ($annualIncome[2]-(Sum-Decimal $incomeQ4Through2028Q3[5..7]))
function Align-Period([decimal[]]$series, [int]$start) {
    ($series[$start]+2d*$series[$start+4])/3d + (Sum-Decimal $series[($start+1)..($start+3)])
}

$comparison = for ($period=0; $period -lt 2; $period++) {
    [decimal]$outsideRevenue = Align-Period $revenue (4*$period)
    [decimal]$outsideIncome = Align-Period $income (4*$period)
    $base = $corrected.B.Rows[$period]
    # D resolves in period 4 from the C path. Use its C precursor for periods 1–2 only.
    [decimal]$weightedRevenue = $weights.A*$corrected.A.Rows[$period].Revenue +
        $weights.B*$base.Revenue+($weights.C+$weights.D)*$corrected.C.Rows[$period].Revenue
    [decimal]$weightedIncome = $weights.A*$corrected.A.Rows[$period].NI +
        $weights.B*$base.NI+($weights.C+$weights.D)*$corrected.C.Rows[$period].NI
    [decimal]$scale = ($outsideRevenue-$base.Revenue)*$base.NI/$base.Revenue
    [decimal]$basisKnown = -$base.NI*$outsideCommonUnits/$shares
    [decimal]$gap = $outsideIncome-$base.NI
    [decimal]$unallocated = $gap-$basisKnown-$scale
    if ([Math]::Abs($basisKnown+$scale+$unallocated-$gap) -gt 0.000001d) { throw 'Gap sum failed.' }
    [pscustomobject]@{
        End=$base.Date; ConsensusRevenue=$outsideRevenue; ParentNI=$outsideIncome; MechanicalEPS=$outsideIncome/$shares
        WeightedRevenue=$weightedRevenue; WeightedNI=$weightedIncome; WeightedEPS=$weightedIncome/$shares
        BRevenue=$base.Revenue; BNI=$base.NI; BEPS=$base.NI/$shares; BMargin=$base.NI/$base.Revenue
        Gap=$gap; KnownBasis=$basisKnown; RemainingBasisAndMargin=$unallocated; Scale=$scale
        BCapex=$base.Capex; BEBITDA=$base.EBITDA; BBeforeNetBorrowing=$base.FCFE-$base.Borrowing
    }
}
$comparison | Format-List
[pscustomobject]@{
    ImpliedQ4FY28Revenue=$revenue[-1]; ImpliedQ4FY28NetIncome=$income[-1]
    QuarterSumFY27Revenue=Sum-Decimal $revenue[1..4]; QuarterSumFY27NetIncome=Sum-Decimal $income[1..4]
    AnnualFY27Revenue=$annualRevenue[1]; AnnualFY27NetIncome=$annualIncome[1]
    VendorImpliedSharesFY26=$annualIncome[0]/$annualVendorEPS[0]
    VendorImpliedSharesFY27=$annualIncome[1]/$annualVendorEPS[1]
    VendorImpliedSharesFY28=$annualIncome[2]/$annualVendorEPS[2]
    UpdatedQ3CombinedGrowth=($reportedCurrentRevenue+$videoReclassCurrent)/($reportedPriorRevenue+$videoReclassPrior)-1d
    UpdatedQ3ResidentialGrowth=($reportedCurrentResidential+$videoReclassCurrent)/($reportedPriorResidential+$videoReclassPrior)-1d
    UpdatedQ3VideoGrowth=($reportedCurrentVideo+$videoReclassCurrent)/($reportedPriorVideo+$videoReclassPrior)-1d
    FY25StandardizedFCF=$filedCFO[0]-$filedCapex[0]
    FY25IssuerFCF=$filedCFO[0]-$filedCapex[0]+$capexAccrualChange[0]
    TrailingStandardizedFCF=$filedCFO[1]-$filedCapex[1]
    TrailingIssuerFCF=$filedCFO[1]-$filedCapex[1]+$capexAccrualChange[1]
    ForecastCapex=$annualVendorCapex -join ', '
    ForecastFCF=$annualVendorFCF -join ', '
} | Format-List
