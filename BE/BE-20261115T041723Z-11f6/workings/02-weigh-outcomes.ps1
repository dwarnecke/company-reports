$ErrorActionPreference = 'Stop'

# Bloom Energy weigh-stage calculations. Monetary amounts are USD millions;
# capacity amounts are MW; margins and probabilities are decimal fractions.
# Source locators and the judgment supporting each outcome are in the report.

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal test (2 + 3): $known"

# Counterparty-verified announced project/contract amounts. These projects can
# overlap management's backlog, but do not overlap one another. Brookfield's
# financing framework is deliberately excluded because it may finance some of
# the same projects.
$aepEquipmentPurchase = [decimal]2650.0
$aepMW = [decimal]702.0
$oracleInitiallyContractedMW = [decimal]1200.0
$nebiusMW = [decimal]328.0
$nttMW = [decimal]900.0
$announcedInitialMW = $aepMW + $oracleInitiallyContractedMW + $nebiusMW + $nttMW
$aepEquipmentValuePerMW = $aepEquipmentPurchase / $aepMW
$indicativeValueAtAepUnitPrice = $announcedInitialMW * $aepEquipmentValuePerMW

Write-Output "`nDisclosed-project sizing anchor:"
[pscustomobject]@{
    AEPEquipmentPurchaseUSDm = $aepEquipmentPurchase
    AEPCapacityMW = $aepMW
    AEPEquipmentValueUSDmPerMW = [math]::Round($aepEquipmentValuePerMW, 6)
    OracleInitialContractMW = $oracleInitiallyContractedMW
    NebiusPlannedMW = $nebiusMW
    NTTAgreementMW = $nttMW
    TotalAnnouncedInitialMW = $announcedInitialMW
    IndicativeEquipmentValueAtAEPUnitPriceUSDm = [math]::Round($indicativeValueAtAepUnitPrice, 3)
} | Format-List

# Q3 standalone cash conversion, derived as nine months less six months.
$q3OperatingCashFlow = [decimal]272.895 - [decimal]300.042
$q3Capex = [decimal]231.310 - [decimal]77.823
$q3CashAfterCapex = $q3OperatingCashFlow - $q3Capex
$q3ContractAssetIncrease = [decimal]858.646 - [decimal]428.298
Write-Output "`nQ3 2026 standalone cash-conversion diagnostics:"
[pscustomobject]@{
    OperatingCashFlowUSDm = $q3OperatingCashFlow
    CapexUSDm = $q3Capex
    OperatingCashFlowLessCapexUSDm = $q3CashAfterCapex
    ContractAssetIncreaseUSDm = $q3ContractAssetIncrease
} | Format-List

# Research-stage TTM owner-cash bridge before net borrowing. This contains the
# separately listed TTM one-offs and therefore is a diagnostic, not normalized.
$ttmRevenue = [decimal]3829.939
$ttmPreBorrowOwnerCash = [decimal]518.306 + [decimal]54.014 -
    [decimal]254.264 - [decimal]-68.314 - [decimal]287.488 - [decimal]38.498
$ttmPreBorrowOwnerCashMargin = $ttmPreBorrowOwnerCash / $ttmRevenue
Write-Output "`nTTM pre-borrowing owner-cash diagnostic:"
[pscustomobject]@{
    RevenueUSDm = $ttmRevenue
    PreBorrowOwnerCashUSDm = $ttmPreBorrowOwnerCash
    PreBorrowOwnerCashMarginPct = [math]::Round([decimal]100 * $ttmPreBorrowOwnerCashMargin, 3)
} | Format-List

# Representative mature-state margin bridges. These are explicit judgments,
# not company guidance. Net borrowing is zero in the stable operating paths;
# financing differences are stated separately in the report. Positive working
# capital means investment/use of cash; negative means a release.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Power Platform'; Probability=[decimal]0.28; RevenueLow=[decimal]8000; RevenueHigh=[decimal]13000; NetIncomeMargin=[decimal]0.13; DAMargin=[decimal]0.015; CapexMargin=[decimal]0.030; WCMargin=[decimal]0.010; OtherReinvestmentMargin=[decimal]0.010; NetBorrowingMargin=[decimal]0.000 },
    [pscustomobject]@{ ID='O2'; Name='AI Bridge'; Probability=[decimal]0.42; RevenueLow=[decimal]4500; RevenueHigh=[decimal]7000; NetIncomeMargin=[decimal]0.08; DAMargin=[decimal]0.015; CapexMargin=[decimal]0.025; WCMargin=[decimal]0.010; OtherReinvestmentMargin=[decimal]0.010; NetBorrowingMargin=[decimal]0.000 },
    [pscustomobject]@{ ID='O3'; Name='Project Retrenchment'; Probability=[decimal]0.20; RevenueLow=[decimal]2500; RevenueHigh=[decimal]4500; NetIncomeMargin=[decimal]0.00; DAMargin=[decimal]0.020; CapexMargin=[decimal]0.015; WCMargin=[decimal]-0.005; OtherReinvestmentMargin=[decimal]0.005; NetBorrowingMargin=[decimal]0.000 },
    [pscustomobject]@{ ID='O4'; Name='Supply Breakdown'; Probability=[decimal]0.08; RevenueLow=[decimal]1000; RevenueHigh=[decimal]3000; NetIncomeMargin=[decimal]-0.08; DAMargin=[decimal]0.025; CapexMargin=[decimal]0.015; WCMargin=[decimal]-0.010; OtherReinvestmentMargin=[decimal]0.005; NetBorrowingMargin=[decimal]0.000 },
    [pscustomobject]@{ ID='O5'; Name='Capital Restructuring'; Probability=[decimal]0.02; RevenueLow=[decimal]0; RevenueHigh=[decimal]0; NetIncomeMargin=[decimal]-0.20; DAMargin=[decimal]0.030; CapexMargin=[decimal]0.005; WCMargin=[decimal]-0.020; OtherReinvestmentMargin=[decimal]0.000; NetBorrowingMargin=[decimal]0.000 }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Outcome probabilities do not sum to one: $probabilitySum"
}

Write-Output "`nOutcome probability and representative owner-cash checks:"
$outcomeChecks = @($outcomes | ForEach-Object {
    $ownerCashMargin = $_.NetIncomeMargin + $_.DAMargin - $_.CapexMargin -
        $_.WCMargin - $_.OtherReinvestmentMargin + $_.NetBorrowingMargin
    [pscustomobject]@{
        ID = $_.ID
        Name = $_.Name
        Probability = $_.Probability
        RevenueEnvelopeUSDm = if ($_.ID -eq 'O5') { 'Not stable' } else { "$($_.RevenueLow)-$($_.RevenueHigh)" }
        NetIncomeMarginPct = [math]::Round([decimal]100 * $_.NetIncomeMargin, 2)
        DAMarginPct = [math]::Round([decimal]100 * $_.DAMargin, 2)
        CapexMarginPct = [math]::Round([decimal]100 * $_.CapexMargin, 2)
        WCInvestmentMarginPct = [math]::Round([decimal]100 * $_.WCMargin, 2)
        OtherReinvestmentMarginPct = [math]::Round([decimal]100 * $_.OtherReinvestmentMargin, 2)
        NetBorrowingMarginPct = [math]::Round([decimal]100 * $_.NetBorrowingMargin, 2)
        OwnerCashMarginPct = [math]::Round([decimal]100 * $ownerCashMargin, 2)
    }
})
$outcomeChecks | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
Write-Output "Representative owner-cash margins:"
$outcomeChecks | Select-Object ID,Name,OwnerCashMarginPct | Format-Table -AutoSize

Write-Output "Probability sum: $probabilitySum"
