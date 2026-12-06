# IREN weigh-stage outcome anchors and probability checks
# Units: USD millions unless otherwise stated. All inputs are transcribed from the
# cited FY2026 Form 10-K, Q1 FY2027 Form 10-Q, and Q1 FY2027 results exhibit.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required arithmetic test.
$test = ([decimal]1.25 + [decimal]2.75) / [decimal]2
if ($test -ne [decimal]2) { throw 'Decimal arithmetic test failed' }
"Decimal arithmetic test: (1.25 + 2.75) / 2 = $test"

# Q1 FY2027 owner-cash-flow anchor. The policy bridge is:
# normalized net income attributable to common + D&A - capex - working-capital
# investment - other identified reinvestment + net borrowing.
# Stock-based compensation remains an expense in net income and is not added back.
$q1Revenue = [decimal]228
$q1NetIncome = [decimal]-263
$q1DA = [decimal]148
$q1Capex = [decimal]2131 + [decimal]2693
$q1WorkingCapitalInvestment = [decimal]-486 # negative denotes a cash source
$q1OtherReinvestment = [decimal]65 + [decimal]337
$q1NetBorrowing = [decimal]2360 - [decimal]25 - [decimal]30

# Approximate normalization of identified Q1 items, before any tax effect:
# add back impairment, held-for-sale fair-value loss, unrealized capped-call loss,
# and acquisition costs; remove the PPE disposal gain. Q1 tax expense was only $2m.
$q1Normalization = [decimal]2 + [decimal]21 + [decimal]28 + [decimal]4 - [decimal]8
$q1NormalizedNetIncome = $q1NetIncome + $q1Normalization
$q1OwnerCash = $q1NormalizedNetIncome + $q1DA - $q1Capex -
    $q1WorkingCapitalInvestment - $q1OtherReinvestment + $q1NetBorrowing
$q1OwnerCashMargin = $q1OwnerCash / $q1Revenue

"`nQ1 FY2027 policy owner-cash-flow anchor"
"Revenue=$q1Revenue"
"Reported net income=$q1NetIncome"
"Approximate identified-item normalization=$q1Normalization"
"Approximate normalized net income=$q1NormalizedNetIncome"
"D&A=$q1DA"
"Capex=$q1Capex"
"Working-capital investment=$q1WorkingCapitalInvestment"
"Other identified reinvestment=$q1OtherReinvestment"
"Net borrowing=$q1NetBorrowing"
"Owner cash flow=$q1OwnerCash"
"Owner-cash margin={0:N2}%" -f ($q1OwnerCashMargin * 100)

# Backlog composition and commitment growth.
$rpo = [decimal]6347
$leaseContractValue = [decimal]13957
$backlog = $rpo + $leaseContractValue
$commitmentsJun = [decimal]13810
$commitmentsSep = [decimal]18947
$commitmentIncrease = $commitmentsSep - $commitmentsJun

"`nContract and commitment anchors"
"ASC 606 RPO=$rpo"
"ASC 842 remaining contracted lease value=$leaseContractValue"
"Derived filed contract total=$backlog"
"RPO share={0:N2}%" -f (($rpo / $backlog) * 100)
"Lease-value share={0:N2}%" -f (($leaseContractValue / $backlog) * 100)
"Commitments increase=$commitmentIncrease; percent={0:N2}%" -f (($commitmentIncrease / $commitmentsJun) * 100)

# One-IT-MW cohort anchor from management's Q1 illustration: $20m annual revenue,
# $60m total capex split one-third data center and two-thirds GPU. This is not a DCF.
# The 14% direct-cost rate is the filed Q1 AI direct cost ($28m) / AI revenue ($200m).
$mwRevenue = [decimal]20
$mwTotalCapex = [decimal]60
$mwDataCenterCapex = [decimal]20
$mwGpuCapex = [decimal]40
$directCostRate = [decimal]28 / [decimal]200
$mwDirectCost = $mwRevenue * $directCostRate
$mwPreDaGrossProfit = $mwRevenue - $mwDirectCost
$mwDataCenterDA = $mwDataCenterCapex / [decimal]20
$mwGpuDA = $mwGpuCapex / [decimal]5
$mwTotalDA = $mwDataCenterDA + $mwGpuDA
$mwPostDaSpread = $mwPreDaGrossProfit - $mwTotalDA

# Illustrative 90% GPU debt at the disclosed 6%-9% financing rates.
$gpuDebtShare = [decimal]0.90
$mwGpuDebt = $mwGpuCapex * $gpuDebtShare
$interestRateLow = [decimal]0.06
$interestRateHigh = [decimal]0.09
$mwInterestLow = $mwGpuDebt * $interestRateLow
$mwInterestHigh = $mwGpuDebt * $interestRateHigh
$mwSpreadAfterInterestLowRate = $mwPostDaSpread - $mwInterestLow
$mwSpreadAfterInterestHighRate = $mwPostDaSpread - $mwInterestHigh

"`nOne-IT-MW economics anchor"
"Annual revenue=$mwRevenue"
"Total capex=$mwTotalCapex; data center=$mwDataCenterCapex; GPU=$mwGpuCapex"
"Direct cost=$mwDirectCost; pre-D&A gross profit=$mwPreDaGrossProfit"
"Annual data-center D&A=$mwDataCenterDA; annual GPU D&A=$mwGpuDA; total D&A=$mwTotalDA"
"Post-D&A spread before site costs, corporate expense, interest, SBC and tax=$mwPostDaSpread"
"90% GPU financing principal=$mwGpuDebt"
"Interest at 6%=$mwInterestLow; at 9%=$mwInterestHigh"
"Spread after 6% illustrative GPU interest=$mwSpreadAfterInterestLowRate ({0:N2}% of revenue)" -f (($mwSpreadAfterInterestLowRate / $mwRevenue) * 100)
"Spread after 9% illustrative GPU interest=$mwSpreadAfterInterestHighRate ({0:N2}% of revenue)" -f (($mwSpreadAfterInterestHighRate / $mwRevenue) * 100)

# Unconditional subjective probabilities. They are judgments based only on primary
# evidence; no market quote, analyst estimate, target, consensus, or reverse DCF is used.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Platform compounding'; Probability=[decimal]0.32 },
    [pscustomobject]@{ ID='O2'; Name='Contract harvest'; Probability=[decimal]0.38 },
    [pscustomobject]@{ ID='O3'; Name='Renewal squeeze'; Probability=[decimal]0.15 },
    [pscustomobject]@{ ID='O4'; Name='Delivery breach'; Probability=[decimal]0.10 },
    [pscustomobject]@{ ID='O5'; Name='Capital restructuring'; Probability=[decimal]0.05 }
)
$probabilitySum = [decimal](($outcomes | Measure-Object -Property Probability -Sum).Sum)
$tolerance = [decimal]0.000000001
$probabilityDifference = $probabilitySum - [decimal]1
if ($probabilityDifference -lt [decimal]0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt $tolerance) {
    throw "Outcome probabilities sum to $probabilitySum, outside tolerance $tolerance"
}

"`nOutcome probabilities"
$outcomes | Format-Table -AutoSize
"Probability sum=$probabilitySum; tolerance=$tolerance"
