# Salesforce (CRM) weigh-stage calculations.
# All monetary values are USD millions. Percentage inputs are percentage points.
# Primary sources:
# Q2 FY27 results and guidance:
# https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm
# FY2026 Form 10-K:
# https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm
# Q2 FY27 Form 10-Q:
# https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm
# September 2026 Investor Day:
# https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm

$ErrorActionPreference = 'Stop'

function Fmt([decimal]$Value, [int]$Places = 2) {
    return $Value.ToString("N$Places")
}

Write-Output "Decimal arithmetic check: 0.1 + 0.2 = $([decimal]0.1 + [decimal]0.2)"

# Near-term growth reconciliation.
$fy26Revenue = [decimal]41525
$fy27GuideLow = [decimal]46100
$fy27GuideHigh = [decimal]46400
$fy27GuideMid = ($fy27GuideLow + $fy27GuideHigh) / [decimal]2
$fy27ReportedGrowth = $fy27GuideMid / $fy26Revenue - [decimal]1
$informaticaContributionPoints = [decimal]3.0 # Filing says "slightly above" 3 points.
$contentfulFinRevenue = [decimal]200
$contentfulFinPoints = [decimal]100 * $contentfulFinRevenue / $fy26Revenue
$roughNonAcquisitionGrowthPoints = [decimal]100 * $fy27ReportedGrowth -
    $informaticaContributionPoints - $contentfulFinPoints

$fy30RevenueTarget = [decimal]63000
$yearsFy27ToFy30 = [double]3
$fy27ToFy30TargetCagr = [math]::Pow([double]($fy30RevenueTarget / $fy27GuideHigh),
    [double](1 / $yearsFy27ToFy30)) - 1

Write-Output "`nGrowth reconciliation"
Write-Output "FY27 guide midpoint = $(Fmt $fy27GuideMid 0)"
Write-Output "FY27 midpoint reported growth % = $(Fmt ([decimal]100 * $fy27ReportedGrowth))"
Write-Output "Contentful + Fin guide contribution / FY26 revenue % = $(Fmt $contentfulFinPoints)"
Write-Output "Rough non-acquisition growth after 3.0 Informatica points and Contentful/Fin % = $(Fmt $roughNonAcquisitionGrowthPoints)"
Write-Output "FY27 high-end to FY30 $63bn target CAGR % = $(Fmt ([decimal]100 * [decimal]$fy27ToFy30TargetCagr))"

# TTM normalized operating owner-cash anchor. Strategic investment gains are
# removed after an assumed 23.5% tax rate disclosed in the Q2 earnings exhibit.
# Working-capital investment is set to zero because the TTM $3.562bn cash source
# is not assumed to recur. Acquisitions and net borrowing are shown separately.
$ttmRevenue = [decimal]43938
$ttmNetIncome = [decimal]9662
$ttmStrategicGain = [decimal]4245
$strategicGainTaxRate = [decimal]0.235
$ttmRestructuring = [decimal]720
$ttmDA = [decimal]3922
$ttmCapex = [decimal]596
$ttmCommissionReinvestment = [decimal]816
$normalizedNiBeforeRestructuringAddback = $ttmNetIncome -
    $ttmStrategicGain * ([decimal]1 - $strategicGainTaxRate)
$normalizedOwnerCashBeforeAcqDebt = $normalizedNiBeforeRestructuringAddback +
    $ttmDA - $ttmCapex - $ttmCommissionReinvestment
$normalizedOwnerCashWithRestructuringAddback = $normalizedOwnerCashBeforeAcqDebt +
    $ttmRestructuring * ([decimal]1 - $strategicGainTaxRate)

Write-Output "`nOwner-cash anchor"
Write-Output "Normalized NI excluding after-tax strategic gain = $(Fmt $normalizedNiBeforeRestructuringAddback)"
Write-Output "Owner cash before acquisitions, net borrowing and restructuring addback = $(Fmt $normalizedOwnerCashBeforeAcqDebt); margin % = $(Fmt ([decimal]100 * $normalizedOwnerCashBeforeAcqDebt / $ttmRevenue))"
Write-Output "Owner cash with after-tax restructuring addback = $(Fmt $normalizedOwnerCashWithRestructuringAddback); margin % = $(Fmt ([decimal]100 * $normalizedOwnerCashWithRestructuringAddback / $ttmRevenue))"

# Year-five center points for the four causal outcomes. Owner cash follows:
# normalized NI + D&A - capex - WC investment - other reinvestment + net borrowing.
# Other reinvestment includes net capitalized commissions and cash acquisitions.
$outcomes = @(
    [pscustomobject]@{Id='W1'; Name='Agentic Platform'; Probability=[decimal]0.27; NetIncome=[decimal]19.0; DA=[decimal]6.0; Capex=[decimal]1.5; WC=[decimal]0.0; Commission=[decimal]1.5; Acquisitions=[decimal]0.5; NetBorrowing=[decimal]-1.5},
    [pscustomobject]@{Id='W2'; Name='Installed Harvest'; Probability=[decimal]0.45; NetIncome=[decimal]16.0; DA=[decimal]6.5; Capex=[decimal]1.5; WC=[decimal]0.0; Commission=[decimal]1.5; Acquisitions=[decimal]1.0; NetBorrowing=[decimal]-1.0},
    [pscustomobject]@{Id='W3'; Name='Acquisition Treadmill'; Probability=[decimal]0.20; NetIncome=[decimal]12.0; DA=[decimal]8.0; Capex=[decimal]1.5; WC=[decimal]0.0; Commission=[decimal]1.5; Acquisitions=[decimal]6.0; NetBorrowing=[decimal]3.0},
    [pscustomobject]@{Id='W4'; Name='Workflow Displacement'; Probability=[decimal]0.08; NetIncome=[decimal]5.0; DA=[decimal]7.0; Capex=[decimal]1.5; WC=[decimal]2.0; Commission=[decimal]0.5; Acquisitions=[decimal]0.0; NetBorrowing=[decimal]-2.0}
)

$probabilitySum = [decimal]0
$weightedOwnerCashMargin = [decimal]0
Write-Output "`nOutcome center-point owner-cash bridges (% of revenue)"
Write-Output "ID | Probability | NI | D&A | Capex | WC invest | Commissions | Acquisitions | Net borrowing | Owner cash margin"
foreach ($o in $outcomes) {
    $ownerCash = $o.NetIncome + $o.DA - $o.Capex - $o.WC - $o.Commission -
        $o.Acquisitions + $o.NetBorrowing
    $probabilitySum += $o.Probability
    $weightedOwnerCashMargin += $o.Probability * $ownerCash
    Write-Output "$($o.Id) | $($o.Probability) | $($o.NetIncome) | $($o.DA) | $($o.Capex) | $($o.WC) | $($o.Commission) | $($o.Acquisitions) | $($o.NetBorrowing) | $ownerCash"
}

Write-Output "Probability sum = $probabilitySum"
Write-Output "Probability-weighted year-five center owner-cash margin % (diagnostic only) = $(Fmt $weightedOwnerCashMargin)"

if ($probabilitySum -ne [decimal]1) {
    throw "Probabilities do not sum to exactly 1. Revisit judgments; do not rescale."
}
