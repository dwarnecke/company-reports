$ErrorActionPreference = 'Stop'

# Boeing Stage 2 outcome economics.
# All monetary inputs are USD millions. Margins are percentages of revenue.
# Owner cash = normalized common net income + D&A - capex
#              - working-capital investment - other reinvestment + net borrowing.
# Negative working-capital investment is a release of cash; negative net borrowing is debt repayment.

$outcomes = @(
    [pscustomobject]@{
        ID = 'O1'; Name = 'Integrated recovery'; Probability = [decimal]0.33
        Revenue = [decimal]125000; NetIncomePct = [decimal]6.8; DAPct = [decimal]2.0
        CapexPct = [decimal]3.2; WCInvestmentPct = [decimal]-2.4
        OtherReinvestmentPct = [decimal]0.3; NetBorrowingPct = [decimal]-2.4
    },
    [pscustomobject]@{
        ID = 'O2'; Name = 'Defense drag'; Probability = [decimal]0.22
        Revenue = [decimal]121000; NetIncomePct = [decimal]4.5; DAPct = [decimal]2.1
        CapexPct = [decimal]3.3; WCInvestmentPct = [decimal]-1.2
        OtherReinvestmentPct = [decimal]0.4; NetBorrowingPct = [decimal]-1.0
    },
    [pscustomobject]@{
        ID = 'O3'; Name = 'Bottleneck plateau'; Probability = [decimal]0.30
        Revenue = [decimal]105000; NetIncomePct = [decimal]1.5; DAPct = [decimal]2.2
        CapexPct = [decimal]3.8; WCInvestmentPct = [decimal]0.5
        OtherReinvestmentPct = [decimal]0.4; NetBorrowingPct = [decimal]0.5
    },
    [pscustomobject]@{
        ID = 'O4'; Name = 'Quality relapse'; Probability = [decimal]0.11
        Revenue = [decimal]88000; NetIncomePct = [decimal]-4.5; DAPct = [decimal]2.5
        CapexPct = [decimal]3.0; WCInvestmentPct = [decimal]2.0
        OtherReinvestmentPct = [decimal]0.5; NetBorrowingPct = [decimal]5.0
    },
    [pscustomobject]@{
        ID = 'O5'; Name = 'Capital reset'; Probability = [decimal]0.04
        Revenue = [decimal]85000; NetIncomePct = [decimal]-8.0; DAPct = [decimal]2.7
        CapexPct = [decimal]1.8; WCInvestmentPct = [decimal]2.5
        OtherReinvestmentPct = [decimal]1.0; NetBorrowingPct = [decimal]-1.0
    }
)

Write-Output "DECIMAL TEST: 10 / 4 = $([decimal]10 / [decimal]4)"
$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum
Write-Output "PROBABILITY SUM: $probabilitySum"
if ($probabilitySum -ne [decimal]1) { throw "Outcome probabilities do not sum to one." }

Write-Output "`nPRIMARY-EVIDENCE CHECKS"
$q3BDSRevenue = [decimal]7935
$q3BDSOperatingIncome = [decimal]492
$q3HRLGain = [decimal]252
$q3BDSAdjustedMarginPct = ($q3BDSOperatingIncome - $q3HRLGain) / $q3BDSRevenue * [decimal]100
$advanceIncrease = [decimal]67502 - [decimal]59404
$management2029FcfMarginOnO1Revenue = [decimal]10000 / [decimal]125000 * [decimal]100
Write-Output "Q3 2026 BDS margin excluding HRL gain: ($q3BDSOperatingIncome - $q3HRLGain) / $q3BDSRevenue = $q3BDSAdjustedMarginPct%"
Write-Output "Advances/progress billings increase in 9M26: 67502 - 59404 = $advanceIncrease"
Write-Output "Management 2029 FCF target / O1 representative revenue: 10000 / 125000 = $management2029FcfMarginOnO1Revenue%"
Write-Output "Management normalized rate building blocks: 737 at 52/month = $([decimal]52 * 12)/year; 787 at 10/month = $([decimal]10 * 12)/year"
Write-Output "Management 2029 operating-rate indications: 737 at 57/month midpoint = $([decimal]57 * 12)/year; 787 at 12/month = $([decimal]12 * 12)/year"

Write-Output "`nCENTRAL REPRESENTATIVE-YEAR OWNER-CASH BRIDGES"
$results = foreach ($o in $outcomes) {
    $netIncome = $o.Revenue * $o.NetIncomePct / [decimal]100
    $da = $o.Revenue * $o.DAPct / [decimal]100
    $capex = $o.Revenue * $o.CapexPct / [decimal]100
    $wcInvestment = $o.Revenue * $o.WCInvestmentPct / [decimal]100
    $otherReinvestment = $o.Revenue * $o.OtherReinvestmentPct / [decimal]100
    $netBorrowing = $o.Revenue * $o.NetBorrowingPct / [decimal]100
    $preFinancingOwnerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
    $ownerCash = $preFinancingOwnerCash + $netBorrowing
    $ownerCashPct = $ownerCash / $o.Revenue * [decimal]100
    $preFinancingPct = $preFinancingOwnerCash / $o.Revenue * [decimal]100

    [pscustomobject]@{
        ID = $o.ID
        Name = $o.Name
        ProbabilityPct = $o.Probability * [decimal]100
        Revenue = $o.Revenue
        NetIncome = $netIncome
        DA = $da
        Capex = $capex
        WCInvestment = $wcInvestment
        OtherReinvestment = $otherReinvestment
        PreFinancingOwnerCash = $preFinancingOwnerCash
        PreFinancingOwnerCashPct = $preFinancingPct
        NetBorrowing = $netBorrowing
        OwnerCash = $ownerCash
        OwnerCashPct = $ownerCashPct
    }
}
$results | ForEach-Object {
    Write-Output ("{0} {1}: probability {2}%; revenue {3}; NI {4}; D&A {5}; capex {6}; WC investment {7}; other reinvestment {8}; pre-financing owner cash {9} ({10}%); net borrowing {11}; owner cash {12} ({13}%)" -f `
        $_.ID, $_.Name, $_.ProbabilityPct, $_.Revenue, $_.NetIncome, $_.DA, $_.Capex, $_.WCInvestment, $_.OtherReinvestment, `
        $_.PreFinancingOwnerCash, $_.PreFinancingOwnerCashPct, $_.NetBorrowing, $_.OwnerCash, $_.OwnerCashPct)
}

Write-Output "`nCONDITIONAL BRANCH CHECKS"
$ordinaryFinancing = [decimal]1 - ($outcomes | Where-Object ID -eq 'O5').Probability
$noQualityRelapse = $ordinaryFinancing - ($outcomes | Where-Object ID -eq 'O4').Probability
$commercialStabilization = (($outcomes | Where-Object ID -eq 'O1').Probability + ($outcomes | Where-Object ID -eq 'O2').Probability)
$defenseImprovementGivenCommercial = ($outcomes | Where-Object ID -eq 'O1').Probability / $commercialStabilization
Write-Output "Ordinary financing probability: $($ordinaryFinancing * 100)%"
Write-Output "No quality relapse and ordinary financing probability: $($noQualityRelapse * 100)%"
Write-Output "Commercial stabilization conditional on no capital reset/quality relapse: $(($commercialStabilization / $noQualityRelapse) * 100)%"
Write-Output "Defense improvement conditional on commercial stabilization: $($defenseImprovementGivenCommercial * 100)%"
