# Intel (INTC) weigh-stage calculations
# Valuation date: 2026-11-15
# Units: percentages of consolidated revenue unless noted otherwise.
# Owner cash flow = normalized NI attributable to common + D&A - gross capex
#                   - core working-capital investment - other identified reinvestment
#                   + net borrowing.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known arithmetic test: 5 / 2 = 2.5 exactly in decimal arithmetic.
$decimalTest = [decimal]5 / [decimal]2
Write-Output ("decimal-test={0}" -f $decimalTest)

# Research-stage TTM baseline, USD millions.
$ttm = [ordered]@{
    Revenue = [decimal]59892
    NetIncomeAttributable = [decimal]-12032
    DepreciationAndAmortization = [decimal]12619
    GrossCashCapex = [decimal]15855
    CoreWorkingCapitalInvestment = [decimal]1032
    TaxWorkingCapitalInvestment = [decimal]204
    OtherAssetsAndLiabilitiesInvestment = [decimal]1576
    NetBorrowing = [decimal]4000
}

$ttmOwnerCashBeforeOther = $ttm.NetIncomeAttributable + $ttm.DepreciationAndAmortization -
    $ttm.GrossCashCapex - $ttm.CoreWorkingCapitalInvestment + $ttm.NetBorrowing
$ttmOwnerCashAfterAll = $ttmOwnerCashBeforeOther - $ttm.TaxWorkingCapitalInvestment -
    $ttm.OtherAssetsAndLiabilitiesInvestment

Write-Output ""
Write-Output "Reported TTM owner-cash bridge (USD millions)"
Write-Output ("Before tax and other operating-balance reinvestment={0}; margin={1:N4}%" -f
    $ttmOwnerCashBeforeOther, (($ttmOwnerCashBeforeOther / $ttm.Revenue) * 100))
Write-Output ("After all reported operating-balance reinvestment={0}; margin={1:N4}%" -f
    $ttmOwnerCashAfterAll, (($ttmOwnerCashAfterAll / $ttm.Revenue) * 100))

# Unconditional probabilities selected from the primary-evidence assessment.
# These are disclosed judgments, entered independently rather than rescaled.
$probabilities = [ordered]@{
    O1 = [decimal]'0.18' # External scale
    O2 = [decimal]'0.32' # Product engine
    O3 = [decimal]'0.25' # Fab-lite reset
    O4 = [decimal]'0.20' # Capital drag
    O5 = [decimal]'0.05' # Forced restructuring
}

$probabilitySum = [decimal]0
foreach ($probability in $probabilities.Values) {
    $probabilitySum += $probability
}

Write-Output ""
Write-Output "Outcome probabilities"
foreach ($entry in $probabilities.GetEnumerator()) {
    Write-Output ("{0}={1:N2}%" -f $entry.Key, ($entry.Value * 100))
}
Write-Output ("sum={0:N12}; difference-from-one={1:N12}" -f
    $probabilitySum, ($probabilitySum - [decimal]1))

# Normalized owner-cash margin anchors for the later model stage.
# Each component is a judgment stated as a percentage of revenue. SBC remains
# in net income and is not added back. Gross capex is not netted against grants.
$outcomes = @(
    [ordered]@{ Id='O1'; Name='External scale'; NI=[decimal]16; DA=[decimal]18; Capex=[decimal]23; WC=[decimal]2; Other=[decimal]1; NetBorrowing=[decimal]0 },
    [ordered]@{ Id='O2'; Name='Product engine'; NI=[decimal]11; DA=[decimal]19; Capex=[decimal]20; WC=[decimal]2; Other=[decimal]1; NetBorrowing=[decimal]0 },
    [ordered]@{ Id='O3'; Name='Fab-lite reset'; NI=[decimal]12; DA=[decimal]12; Capex=[decimal]11; WC=[decimal]2; Other=[decimal]1; NetBorrowing=[decimal]0 },
    [ordered]@{ Id='O4'; Name='Capital drag'; NI=[decimal]-3; DA=[decimal]21; Capex=[decimal]24; WC=[decimal]1; Other=[decimal]1; NetBorrowing=[decimal]3 },
    [ordered]@{ Id='O5'; Name='Forced restructuring'; NI=[decimal]-15; DA=[decimal]20; Capex=[decimal]16; WC=[decimal]0; Other=[decimal]2; NetBorrowing=[decimal]0 }
)

Write-Output ""
Write-Output "Normalized owner-cash margin anchors (% of revenue)"
foreach ($outcome in $outcomes) {
    $preFinancing = $outcome.NI + $outcome.DA - $outcome.Capex - $outcome.WC - $outcome.Other
    $afterFinancing = $preFinancing + $outcome.NetBorrowing
    Write-Output ("{0} {1}: NI={2}; +D&A={3}; -capex={4}; -WC={5}; -other={6}; pre-financing={7}; +net-borrowing={8}; owner-cash={9}" -f
        $outcome.Id, $outcome.Name, $outcome.NI, $outcome.DA, $outcome.Capex,
        $outcome.WC, $outcome.Other, $preFinancing, $outcome.NetBorrowing, $afterFinancing)
}

# Current-quarter comparator calculations used in the evidence assessment.
$intelDCAIRevenue = [decimal]7300
$intelDCAIOperatingIncome = [decimal]3000
$amdDataCenterRevenue = [decimal]8546
$amdDataCenterOperatingIncome = [decimal]2882
$tsmcRevenue = [decimal]46720
$tsmcNetIncomeTwd = [decimal]763060 # not mixed into USD calculations; margin uses disclosed figure below
$tsmcOperatingMargin = [decimal]'58.7'

Write-Output ""
Write-Output "Current operating comparators"
Write-Output ("Intel DCAI Q3 2026 operating margin={0:N4}%" -f (($intelDCAIOperatingIncome / $intelDCAIRevenue) * 100))
Write-Output ("AMD Data Center Q3 2026 operating margin={0:N4}%" -f (($amdDataCenterOperatingIncome / $amdDataCenterRevenue) * 100))
Write-Output ("TSMC Q3 2026 disclosed operating margin={0:N4}%" -f $tsmcOperatingMargin)

