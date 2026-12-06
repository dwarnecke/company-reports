# Johnson & Johnson (JNJ) weigh-stage outcome calculations.
# Monetary figures are expressed as percentages of revenue unless noted.
# Inputs are evidence-based judgments documented in the weigh-stage report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known-value decimal test.
$known = [decimal]2 + [decimal]2
if ($known -ne [decimal]4) { throw 'Decimal arithmetic test failed.' }
Write-Output "Decimal test: 2 + 2 = $known"

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Launch flywheel'; Probability=[decimal]'0.24'
        NetIncomeMargin=[decimal]'24.0'; DandA=[decimal]'7.5'; Capex=[decimal]'5.5'
        WorkingCapitalInvestment=[decimal]'0.8'; OtherReinvestment=[decimal]'1.5'; NetBorrowing=[decimal]'0.0'
    },
    [pscustomobject]@{
        ID='O2'; Name='Orderly handoff'; Probability=[decimal]'0.46'
        NetIncomeMargin=[decimal]'21.5'; DandA=[decimal]'8.0'; Capex=[decimal]'5.5'
        WorkingCapitalInvestment=[decimal]'0.5'; OtherReinvestment=[decimal]'1.5'; NetBorrowing=[decimal]'0.0'
    },
    [pscustomobject]@{
        ID='O3'; Name='Patent squeeze'; Probability=[decimal]'0.18'
        NetIncomeMargin=[decimal]'14.5'; DandA=[decimal]'8.5'; Capex=[decimal]'5.0'
        WorkingCapitalInvestment=[decimal]'0.0'; OtherReinvestment=[decimal]'1.0'; NetBorrowing=[decimal]'0.0'
    },
    [pscustomobject]@{
        ID='O4'; Name='Device stall'; Probability=[decimal]'0.09'
        NetIncomeMargin=[decimal]'19.0'; DandA=[decimal]'8.0'; Capex=[decimal]'6.0'
        WorkingCapitalInvestment=[decimal]'0.5'; OtherReinvestment=[decimal]'1.0'; NetBorrowing=[decimal]'0.0'
    },
    [pscustomobject]@{
        ID='O5'; Name='Capital retreat'; Probability=[decimal]'0.03'
        NetIncomeMargin=[decimal]'8.0'; DandA=[decimal]'8.0'; Capex=[decimal]'4.0'
        WorkingCapitalInvestment=[decimal]'0.5'; OtherReinvestment=[decimal]'1.5'; NetBorrowing=[decimal]'2.0'
    }
)

$probabilitySum = [decimal]0
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }
$tolerance = [decimal]'0.000000001'
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt [double]$tolerance) {
    throw "Outcome probabilities sum to $probabilitySum, not 1."
}

Write-Output "Probability sum: $probabilitySum"
Write-Output "`nOwner-cash margins using normalized NI + D&A - capex - WC investment - other reinvestment + net borrowing:"

$results = foreach ($o in $outcomes) {
    $ownerCashMargin = $o.NetIncomeMargin + $o.DandA - $o.Capex - $o.WorkingCapitalInvestment - $o.OtherReinvestment + $o.NetBorrowing
    [pscustomobject]@{
        ID=$o.ID
        Name=$o.Name
        Probability=$o.Probability
        NetIncomeMargin=$o.NetIncomeMargin
        DandA=$o.DandA
        Capex=$o.Capex
        WCInvestment=$o.WorkingCapitalInvestment
        OtherReinvestment=$o.OtherReinvestment
        NetBorrowing=$o.NetBorrowing
        OwnerCashMargin=$ownerCashMargin
    }
}
$results | Format-Table -AutoSize | Out-String -Width 200 | Write-Output

# Probability-weighted operating descriptor; this is not a valuation and does not set a DCF schedule.
$weightedOwnerCashMargin = [decimal]0
foreach ($r in $results) { $weightedOwnerCashMargin += $r.Probability * $r.OwnerCashMargin }
Write-Output "Probability-weighted owner-cash margin diagnostic (not a DCF input): $weightedOwnerCashMargin%"

# Baseline references carried from the research-stage calculation.
$ttmRevenue = [decimal]99335
$ttmReportedOwnerCash = [decimal]17979
$ttmReportedOwnerCashMargin = $ttmReportedOwnerCash / $ttmRevenue * [decimal]100
Write-Output "TTM reported, unnormalized owner-cash margin: $([math]::Round($ttmReportedOwnerCashMargin,2))%"
