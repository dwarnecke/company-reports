$ErrorActionPreference = 'Stop'

# MarketScreener, Projected Income Statement, retrieved November 30 2026 CT.
# Items are USD millions, ordered by fiscal quarter.
$consensus = [ordered]@{
 FY27Q3 = @(10297,382.8); FY27Q4 = @(10092,238.9)
 FY28Q1 = @(10759,598.1); FY28Q2 = @(10908,524.3)
 FY28Q3 = @(10190,398.2); FY28Q4 = @(10090,289.9)
 FY29Q1 = @(11408,919.5)
 FY28 = @(42056,2010); FY29 = @(43996,2669)
}
# Directly disclosed valuation conventions and rounded SWS diagnostic inputs.
$msWacc = [decimal]0.09
$swsEquityRate = [decimal]0.0922
$swsReportedTerminalValue = [decimal]94300
$swsReportedPeriod10FCFE = [decimal]4800
$communityRate = [decimal]0.093
$communityGrowth = [decimal]0.03
$communityReturn = [decimal]0.30
$communityShares = [decimal]1484
# Nike FY26 Form 10-K p. 57, Note 17, and August 2026 Form 10-Q pp. 3-4.
$fy26Obligations = [decimal]2000+5942
$fy26OperatingLeases = [decimal]3091
$fy26CashAndSecurities = [decimal]7563+1464
$aug26OperatingLeases = [decimal]473+2706
$aug26CashAndSecurities = [decimal]6903+1465
$aug26Obligations = [decimal]2000+5893
$fy26Gross = [decimal]19911
$fy26SellingAdmin = [decimal]16114
$fy26TariffRecovery = [decimal]986

if ([decimal]0.10 * [decimal]0.05 -ne [decimal]0.005) { throw 'Decimal control failed.' }
. (Join-Path $PSScriptRoot '03-model-dcf.ps1') | Out-Null

$q2FY29Revenue = [decimal]$consensus.FY29[0] * [decimal]$consensus.FY28Q2[0] / [decimal]$consensus.FY28[0]
$q2FY29Income = [decimal]$consensus.FY29[1] * [decimal]$consensus.FY28Q2[1] / [decimal]$consensus.FY28[1]
$revenueConsensus = @(
 ([decimal]$consensus.FY27Q3[0]+$consensus.FY27Q4[0]+$consensus.FY28Q1[0]+$consensus.FY28Q2[0]),
 ([decimal]$consensus.FY28Q3[0]+$consensus.FY28Q4[0]+$consensus.FY29Q1[0]+$q2FY29Revenue)
)
$incomeConsensus = @(
 ([decimal]$consensus.FY27Q3[1]+[decimal]$consensus.FY27Q4[1]+[decimal]$consensus.FY28Q1[1]+[decimal]$consensus.FY28Q2[1]),
 ([decimal]$consensus.FY28Q3[1]+[decimal]$consensus.FY28Q4[1]+[decimal]$consensus.FY29Q1[1]+$q2FY29Income)
)
$goingConcernProbability = [decimal]1 - [decimal]$distress.P
$comparison = foreach ($i in 0..1) {
 $weightedRevenue = [decimal]0
 $weightedIncome = [decimal]0
 foreach ($outcome in $base.Values) {
  $weightedRevenue += $outcome.P * $outcome.Rows[$i].Revenue
  $weightedIncome += $outcome.P * $outcome.Rows[$i].NI
 }
 $middle = $base.B.Rows[$i]
 $gap = $incomeConsensus[$i] - $middle.NI
 $scale = ($revenueConsensus[$i] - $middle.Revenue) * $middle.NI / $middle.Revenue
 [pscustomobject]@{
  Period=$i+1; AggregateRevenue=$revenueConsensus[$i]; AggregateIncome=$incomeConsensus[$i]
  AggregateRebasedEps=$incomeConsensus[$i]/$shares
  KnownUnconditionalRevenue=$weightedRevenue; KnownUnconditionalIncome=$weightedIncome
  GoingConcernWeightedRevenue=$weightedRevenue/$goingConcernProbability
  GoingConcernWeightedIncome=$weightedIncome/$goingConcernProbability
  GoingConcernWeightedEps=$weightedIncome/$goingConcernProbability/$shares
  BRevenue=$middle.Revenue; BIncome=$middle.NI; BEps=$middle.NI/$shares
  IncomeGap=$gap; Scale=$scale; JointBasisAndMargin=$gap-$scale
  BKnownPacePreTax=$middle.Pace; BKnownPaceAfterTax=$middle.Pace*(1-[decimal]$cases.B.Tax[$i])
 }
}

# Derived from the platform's published rounded terminal value and last FCFE
# using its stated Gordon formula. This is a proxy for its exact undisclosed g.
$swsGrowthProxy = ($swsReportedTerminalValue*$swsEquityRate-$swsReportedPeriod10FCFE) /
 ($swsReportedTerminalValue+$swsReportedPeriod10FCFE)

function Bridge-Value($rule) {
 $discountRate = [decimal]$rule.Discount
 $perShareDenominator = [decimal]$rule.Denominator
 $equityTotal = [decimal]0
 foreach ($outcome in $base.Values) {
  $c = $cases[$outcome.ID]
  $factor = [decimal]1
  $pv = [decimal]0
  foreach ($row in $outcome.Rows) {
   $factor *= 1+$discountRate
   $cashFlow = $row.OwnerCF
   if ($rule.Firm) {
    $cashFlow += $row.Interest*(1-[decimal]$c.Tax[$row.Year-1])-$row.Borrow
   }
   $pv += $cashFlow/$factor
  }
  $growth = [decimal]$outcome.G
  if ($null -ne $rule.Growth) { $growth = [decimal]$rule.Growth }
  $newCapitalReturn = [decimal]$outcome.R
  if ($null -ne $rule.Return) { $newCapitalReturn = [decimal]$rule.Return }
  if ($discountRate -le $growth) { throw 'Bridge discount rate must exceed growth.' }
  $last = $outcome.Rows[-1]
  $nopat = $last.EBIT*(1+$growth)*(1-[decimal]$c.Tax[9])
  $investment = $nopat*$growth/$newCapitalReturn
  $terminalCashFlow = $nopat-$investment
  if (-not $rule.Firm) {
   $terminalCashFlow += $investment*$L-$last.Debt*[decimal]$c.Interest[9]*(1-[decimal]$c.Tax[9])
  }
  if ($rule.RollLastFCFE) { $terminalCashFlow = $last.OwnerCF*(1+$growth) }
  $equity = $pv+$terminalCashFlow/($discountRate-$growth)/$factor
  if ($rule.AddExcess) { $equity += $excess }
  if ($rule.Firm) { $equity -= $openingDebt }
  $equityTotal += $outcome.P * [math]::Max([decimal]0,$equity)
 }
 $equityTotal/$perShareDenominator
}

$baseRule = @{ Discount=$r; Denominator=$shares; Firm=$false; Growth=$null; Return=$null
 RollLastFCFE=$false; AddExcess=$true }
$bridgeBase = Bridge-Value $baseRule
if ([math]::Abs($bridgeBase-$weighted) -gt [decimal]0.000001) { throw 'Original weighting did not reproduce.' }
$methods = [ordered]@{
 Morningstar = @(
  @{Label='Unlevered FCFF less opening financial debt'; Field='Firm'; Value=$true}
  @{Label='Discount at 9.00% WACC'; Field='Discount'; Value=$msWacc}
  @{Label='Set terminal return to WACC'; Field='Return'; Value=$msWacc}
 )
 SWSPlatform = @(
  @{Label='Discount at 9.22% cost of equity'; Field='Discount'; Value=$swsEquityRate}
  @{Label='Apply approximate platform terminal growth'; Field='Growth'; Value=$swsGrowthProxy}
  @{Label='Grow year-10 FCFE to form year 11'; Field='RollLastFCFE'; Value=$true}
  @{Label='Omit separate excess assets line'; Field='AddExcess'; Value=$false}
 )
 SWSCommunity = @(
  @{Label='Unlevered FCFF less opening financial debt'; Field='Firm'; Value=$true}
  @{Label='Discount at 9.30%'; Field='Discount'; Value=$communityRate}
  @{Label='Common terminal growth of 3%'; Field='Growth'; Value=$communityGrowth}
  @{Label='Common terminal return of 30%'; Field='Return'; Value=$communityReturn}
  @{Label='Use 1,484m shares'; Field='Denominator'; Value=$communityShares}
 )
}
$bridge = foreach ($method in $methods.Keys) {
 $rule = $baseRule.Clone()
 $previous = $bridgeBase
 foreach ($step in $methods[$method]) {
  $rule[$step.Field] = $step.Value
  $updated = Bridge-Value $rule
  [pscustomobject]@{ Method=$method; Convention=$step.Label; Delta=$updated-$previous; RunningValue=$updated }
  $previous = $updated
 }
}
[pscustomobject]@{
 FY29Q2RevenueProxy=$q2FY29Revenue; FY29Q2NetIncomeProxy=$q2FY29Income
 FY26FiledOperatingIncome=$fy26Gross-$fy26SellingAdmin
 FY26OperatingIncomeLessTariffRecovery=$fy26Gross-$fy26SellingAdmin-$fy26TariffRecovery
 FY26NetDebtExcludingOperatingLeases=$fy26Obligations-$fy26CashAndSecurities
 FY26NetDebtIncludingOperatingLeases=$fy26Obligations+$fy26OperatingLeases-$fy26CashAndSecurities
 Aug26NetDebtExcludingOperatingLeases=$aug26Obligations-$aug26CashAndSecurities
 Aug26NetDebtIncludingOperatingLeases=$aug26Obligations+$aug26OperatingLeases-$aug26CashAndSecurities
 ModelWeighted=$weighted; SWSImpliedGrowthProxy=$swsGrowthProxy
} | Format-List
$comparison | Format-List
$bridge | ConvertTo-Csv -NoTypeInformation
