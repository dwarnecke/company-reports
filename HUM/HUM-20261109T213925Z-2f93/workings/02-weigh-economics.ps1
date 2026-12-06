$ErrorActionPreference = 'Stop'

# Humana weigh-stage outcome economics.
# All bridge inputs below are percentages of revenue.  The bridge follows the
# required policy: net income + D&A - capex - working-capital investment
# - other identified reinvestment + net borrowing.

$valuationDate = [datetime]'2026-11-09'
$ttmRevenue = [decimal]154185
$ttmOwnerCashBeforeAcquisitions = [decimal]3059
$ttmOwnerCashAfterAcquisitions = [decimal]1976

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Integrated engine'; Probability=[decimal]'0.15'
        NetIncomeMargin=[decimal]'2.55'; DandA=[decimal]'0.625'
        Capex=[decimal]'0.525'; WCInvestment=[decimal]'0.150'
        OtherReinvestment=[decimal]'0.225'; NetBorrowing=[decimal]'0.000'
    },
    [pscustomobject]@{
        ID='O2'; Name='Pricing recovery'; Probability=[decimal]'0.52'
        NetIncomeMargin=[decimal]'1.90'; DandA=[decimal]'0.625'
        Capex=[decimal]'0.475'; WCInvestment=[decimal]'0.100'
        OtherReinvestment=[decimal]'0.125'; NetBorrowing=[decimal]'0.000'
    },
    [pscustomobject]@{
        ID='O3'; Name='Medical squeeze'; Probability=[decimal]'0.23'
        NetIncomeMargin=[decimal]'0.55'; DandA=[decimal]'0.625'
        Capex=[decimal]'0.425'; WCInvestment=[decimal]'0.025'
        OtherReinvestment=[decimal]'0.100'; NetBorrowing=[decimal]'0.000'
    },
    [pscustomobject]@{
        ID='O4'; Name='Scale unwind'; Probability=[decimal]'0.08'
        NetIncomeMargin=[decimal]'-0.25'; DandA=[decimal]'0.600'
        Capex=[decimal]'0.350'; WCInvestment=[decimal]'-0.200'
        OtherReinvestment=[decimal]'0.250'; NetBorrowing=[decimal]'-0.250'
    },
    [pscustomobject]@{
        ID='O5'; Name='Capital failure'; Probability=[decimal]'0.02'
        NetIncomeMargin=$null; DandA=$null; Capex=$null
        WCInvestment=$null; OtherReinvestment=$null; NetBorrowing=$null
    }
)

Write-Output ('DECIMAL TEST: 7 / 4 = ' + ([decimal]7 / [decimal]4))
Write-Output 'PERIOD-END TEST DATES (twelve-month periods from valuation date)'
1..10 | ForEach-Object {
    [pscustomobject]@{ Period = "P$_"; EndDate = $valuationDate.AddYears($_).ToString('yyyy-MM-dd') }
} | Format-Table -AutoSize

$probabilitySum = [decimal]0
$economics = foreach ($o in $outcomes) {
    $probabilitySum += $o.Probability
    $ownerCashMargin = $null
    if ($null -ne $o.NetIncomeMargin) {
        $ownerCashMargin = $o.NetIncomeMargin + $o.DandA - $o.Capex -
            $o.WCInvestment - $o.OtherReinvestment + $o.NetBorrowing
    }
    [pscustomobject]@{
        ID=$o.ID; Name=$o.Name; Probability=$o.Probability
        NetIncomeMarginPct=$o.NetIncomeMargin; DandAPct=$o.DandA
        CapexPct=$o.Capex; WCInvestmentPct=$o.WCInvestment
        OtherReinvestmentPct=$o.OtherReinvestment
        NetBorrowingPct=$o.NetBorrowing
        RepresentativeOwnerCashMarginPct=$ownerCashMargin
    }
}

Write-Output 'OUTCOME PROBABILITY AND OWNER-CASH CHECK'
$economics | Format-Table -AutoSize
Write-Output ("Probability sum={0}; exact sum test={1}" -f $probabilitySum, ($probabilitySum -eq [decimal]1))
Write-Output 'CONDITIONAL BRANCH CHECKS IMPLIED BY PARTITION ORDER'
$afterNoFailure = [decimal]1 - [decimal]'0.02'
$afterNoFailureOrUnwind = $afterNoFailure - [decimal]'0.08'
$afterNoFailureUnwindOrIntegrated = $afterNoFailureOrUnwind - [decimal]'0.15'
[pscustomobject]@{
    ScaleUnwind_GivenNoCapitalFailure = [decimal]'0.08' / $afterNoFailure
    Integrated_GivenNoFailureOrUnwind = [decimal]'0.15' / $afterNoFailureOrUnwind
    MedicalSqueeze_GivenResidualOperatingBranch = [decimal]'0.23' / $afterNoFailureUnwindOrIntegrated
    PricingRecovery_GivenResidualOperatingBranch = [decimal]'0.52' / $afterNoFailureUnwindOrIntegrated
} | Format-List
Write-Output 'TTM MECHANICAL OWNER-CASH MARGINS'
[pscustomobject]@{
    BeforeAcquisitionsPct = [decimal]100 * $ttmOwnerCashBeforeAcquisitions / $ttmRevenue
    AfterAcquisitionsPct  = [decimal]100 * $ttmOwnerCashAfterAcquisitions / $ttmRevenue
} | Format-List
