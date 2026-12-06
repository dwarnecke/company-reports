# Alibaba compare-stage consensus rebasing and outside-method bridge.
# Valuation date: 2026-11-24. Monetary amounts are RMB millions unless noted.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Current consensus inputs from QDD Research (report dated 2026-11-23).
# Sales are USD millions and EPS is USD per ADS. The common run FX translates
# both to RMB; net income is then re-based to the run's constant diluted ADSs.
[decimal]$ConsensusFy27SalesUsd = '168023'
[decimal]$ConsensusFy28SalesUsd = '188392'
[decimal]$ConsensusFy29SalesUsd = '214831'
[decimal]$ConsensusFy27EpsUsd = '6.53'
[decimal]$ConsensusFy28EpsUsd = '9.40'
[decimal]$ConsensusFy29EpsUsd = '11.88'
[decimal]$CompareRmbPerUsd = '6.6770'
[decimal]$CompareDilutedAdsMillions = '2515.699337625'

# Actual first half of FY2027, used to remove already-reported results before
# spreading the FY2027 residual over the unreported half-year.
[decimal]$H1Fy27Revenue = '540472'
[decimal]$H1Fy27NonGaapNetIncomeCommon = '40614'

# Calendar-day weights. P1 is 2026-11-25 through 2027-11-24; P2 is
# 2027-11-25 through 2028-11-24. The FY2027 residual is the 182-day H2.
[decimal]$P1DaysInFy27Residual = '127'
[decimal]$Fy27H2Days = '182'
[decimal]$P1DaysInFy28 = '238'
[decimal]$Fy28Days = '366'
[decimal]$P2DaysInFy28 = '128'
[decimal]$P2DaysInFy29 = '238'
[decimal]$Fy29Days = '365'

# Basis-gap inputs. The model includes SBC and intangible amortization as
# expenses. Alibaba's non-GAAP EPS adds back non-cash SBC and amortization.
[decimal]$O2P1SbcRatio = '0.014'
[decimal]$O2P2SbcRatio = '0.014'
[decimal]$H1NonCashSbc = '5826'
[decimal]$H1TotalSbc = '6731'
[decimal]$H1IntangibleAmortization = '1321'
[decimal]$O2NoncontrollingRetention = '0.99'

# UOB Kay Hian outside-method bridge inputs (report dated 2026-11-20).
[decimal]$UobTwelveMonthTargetUsd = '137'
[decimal]$UobSotpOrdinarySharesMillions = '19164'
[decimal]$UobCoreCommerceValueHkdBillions = '687'
[decimal]$UobQuickCommerceValueHkdBillions = '119'
[decimal]$UobCloudValueHkdBillions = '1061'
[decimal]$UobAiLabsValueHkdBillions = '237'
[decimal]$UobAllOtherValueHkdBillions = '16'
[decimal]$UobNetCashValueHkdBillions = '284'
[decimal]$UobStatedCoreInitiativesHkdBillions = '2119'
[decimal]$UobStatedTotalHkdBillions = '2637'
[decimal]$UobStatedPerShareComponentSumHkd = [decimal]'35' + [decimal]'6' + [decimal]'54' + [decimal]'12' + [decimal]'1' + [decimal]'14'

# Import the independently recomputed, refute-corrected schedules. Suppress its
# report output but retain its decimal inputs, outcome rows and sensitivities.
. .\04-refute-dcf-audit.ps1 | Out-Null

# Known check: repeated multiplication, not [math]::Pow.
[decimal]$known = '1'
1..2 | ForEach-Object { $known *= '0.9' }
if ($known -ne [decimal]'0.81') { throw 'Repeated-multiplication check failed.' }
if ($CompareRmbPerUsd -ne $RmbPerUsd) { throw 'Compare and model FX inputs differ.' }
if ($CompareDilutedAdsMillions -ne $CorrectedDilutedAdsMillions) { throw 'Compare and model share inputs differ.' }

# Translate fiscal consensus into the run's RMB and constant-share basis.
[decimal]$fy27Revenue = $ConsensusFy27SalesUsd * $CompareRmbPerUsd
[decimal]$fy28Revenue = $ConsensusFy28SalesUsd * $CompareRmbPerUsd
[decimal]$fy29Revenue = $ConsensusFy29SalesUsd * $CompareRmbPerUsd
[decimal]$fy27NetIncome = $ConsensusFy27EpsUsd * $CompareRmbPerUsd * $CompareDilutedAdsMillions
[decimal]$fy28NetIncome = $ConsensusFy28EpsUsd * $CompareRmbPerUsd * $CompareDilutedAdsMillions
[decimal]$fy29NetIncome = $ConsensusFy29EpsUsd * $CompareRmbPerUsd * $CompareDilutedAdsMillions

# Re-base to the two model periods. This assumes each unreported fiscal-year
# residual is earned evenly by day; it is a diagnostic timing judgment.
[decimal]$consensusP1Revenue = (($fy27Revenue - $H1Fy27Revenue) * $P1DaysInFy27Residual / $Fy27H2Days) + ($fy28Revenue * $P1DaysInFy28 / $Fy28Days)
[decimal]$consensusP1NetIncome = (($fy27NetIncome - $H1Fy27NonGaapNetIncomeCommon) * $P1DaysInFy27Residual / $Fy27H2Days) + ($fy28NetIncome * $P1DaysInFy28 / $Fy28Days)
[decimal]$consensusP2Revenue = ($fy28Revenue * $P2DaysInFy28 / $Fy28Days) + ($fy29Revenue * $P2DaysInFy29 / $Fy29Days)
[decimal]$consensusP2NetIncome = ($fy28NetIncome * $P2DaysInFy28 / $Fy28Days) + ($fy29NetIncome * $P2DaysInFy29 / $Fy29Days)
[decimal]$consensusP1Eps = $consensusP1NetIncome / $CompareDilutedAdsMillions
[decimal]$consensusP2Eps = $consensusP2NetIncome / $CompareDilutedAdsMillions

# Probability-weight the modeled P1/P2 operating results, assigning zero to O5
# because Claim Fracture gives common holders no attributable operating claim.
[decimal]$weightedP1Revenue = '0'; [decimal]$weightedP1NetIncome = '0'
[decimal]$weightedP2Revenue = '0'; [decimal]$weightedP2NetIncome = '0'
for ($i = 0; $i -lt $CorrectedSpecs.Count; $i++) {
    [decimal]$p = $CorrectedSpecs[$i].Probability
    $weightedP1Revenue += $p * $baseCorrected[$i].Rows[0].Revenue
    $weightedP1NetIncome += $p * $baseCorrected[$i].Rows[0].NetIncomeCommon
    $weightedP2Revenue += $p * $baseCorrected[$i].Rows[1].Revenue
    $weightedP2NetIncome += $p * $baseCorrected[$i].Rows[1].NetIncomeCommon
}
[decimal]$weightedP1Eps = $weightedP1NetIncome / $CompareDilutedAdsMillions
[decimal]$weightedP2Eps = $weightedP2NetIncome / $CompareDilutedAdsMillions

$o2 = $baseCorrected | Where-Object { $_.Id -eq 'O2' }
$o2Spec = $CorrectedSpecs | Where-Object { $_.Id -eq 'O2' }
[decimal]$o2P1Revenue = $o2.Rows[0].Revenue
[decimal]$o2P1NetIncome = $o2.Rows[0].NetIncomeCommon
[decimal]$o2P2Revenue = $o2.Rows[1].Revenue
[decimal]$o2P2NetIncome = $o2.Rows[1].NetIncomeCommon
[decimal]$o2P1Eps = $o2P1NetIncome / $CompareDilutedAdsMillions
[decimal]$o2P2Eps = $o2P2NetIncome / $CompareDilutedAdsMillions
[decimal]$consensusP1NetMargin = $consensusP1NetIncome / $consensusP1Revenue
[decimal]$consensusP2NetMargin = $consensusP2NetIncome / $consensusP2Revenue
[decimal]$o2P1NetMargin = $o2P1NetIncome / $o2P1Revenue
[decimal]$o2P2NetMargin = $o2P2NetIncome / $o2P2Revenue

# Gap = consensus non-GAAP net income less O2 normalized GAAP net income.
# Basis identifies only the add-backs supported by the filing and model inputs.
[decimal]$nonCashSbcShare = $H1NonCashSbc / $H1TotalSbc
[decimal]$amortizationRatio = $H1IntangibleAmortization / $H1Fy27Revenue
[decimal]$gapP1 = $consensusP1NetIncome - $o2P1NetIncome
[decimal]$gapP2 = $consensusP2NetIncome - $o2P2NetIncome
[decimal]$basisP1 = (($o2P1Revenue * $O2P1SbcRatio * $nonCashSbcShare) + ($o2P1Revenue * $amortizationRatio)) * ('1' - $o2Spec.Tax[0]) * $O2NoncontrollingRetention
[decimal]$basisP2 = (($o2P2Revenue * $O2P2SbcRatio * $nonCashSbcShare) + ($o2P2Revenue * $amortizationRatio)) * ('1' - $o2Spec.Tax[1]) * $O2NoncontrollingRetention
[decimal]$scaleP1 = ($consensusP1Revenue - $o2P1Revenue) * ($o2P1NetIncome / $o2P1Revenue)
[decimal]$scaleP2 = ($consensusP2Revenue - $o2P2Revenue) * ($o2P2NetIncome / $o2P2Revenue)
[decimal]$marginP1 = $gapP1 - $basisP1 - $scaleP1
[decimal]$marginP2 = $gapP2 - $basisP2 - $scaleP2
if (($basisP1 + $scaleP1 + $marginP1) -ne $gapP1) { throw 'P1 gap does not add.' }
if (($basisP2 + $scaleP2 + $marginP2) -ne $gapP2) { throw 'P2 gap does not add.' }

# UOB's target is a 12-month target. First carry the run value one year at r,
# then substitute UOB's SOTP share denominator. The remaining move to the target
# is its segment-multiple/net-cash method and is not reproducible from DCF drivers.
[decimal]$bridgeStart = $weightedCorrected
[decimal]$bridgeAtTwelveMonths = $bridgeStart * ([decimal]'1' + $DiscountRate)
[decimal]$runOrdinarySharesMillions = $CompareDilutedAdsMillions * $OrdinarySharesPerAds
[decimal]$bridgeAtUobShares = $bridgeAtTwelveMonths * $runOrdinarySharesMillions / $UobSotpOrdinarySharesMillions
[decimal]$bridgeHorizonEffect = $bridgeAtTwelveMonths - $bridgeStart
[decimal]$bridgeShareEffect = $bridgeAtUobShares - $bridgeAtTwelveMonths
[decimal]$bridgeUnrecomputedResidual = $UobTwelveMonthTargetUsd - $bridgeAtUobShares
[decimal]$uobComputedCoreInitiatives = $UobCoreCommerceValueHkdBillions + $UobQuickCommerceValueHkdBillions + $UobCloudValueHkdBillions + $UobAiLabsValueHkdBillions + $UobAllOtherValueHkdBillions
[decimal]$uobComputedTotal = $uobComputedCoreInitiatives + $UobNetCashValueHkdBillions

Write-Output "KNOWN|0.9^2=$known"
Write-Output ("FISCAL_CONSENSUS|FY27 revenue={0:N3}|FY27 NI={1:N3}|FY27 EPS RMB={2:N6}|FY28 revenue={3:N3}|FY28 NI={4:N3}|FY28 EPS RMB={5:N6}|FY29 revenue={6:N3}|FY29 NI={7:N3}|FY29 EPS RMB={8:N6}" -f $fy27Revenue,$fy27NetIncome,($fy27NetIncome/$CompareDilutedAdsMillions),$fy28Revenue,$fy28NetIncome,($fy28NetIncome/$CompareDilutedAdsMillions),$fy29Revenue,$fy29NetIncome,($fy29NetIncome/$CompareDilutedAdsMillions))
Write-Output 'CONSENSUS|Period|Series|Revenue RMBm|Net income RMBm|EPS RMB/ADS'
Write-Output ("CONSENSUS|P1|Rebased consensus non-GAAP|{0:N3}|{1:N3}|{2:N6}" -f $consensusP1Revenue,$consensusP1NetIncome,$consensusP1Eps)
Write-Output ("CONSENSUS|P1|Probability-weighted model|{0:N3}|{1:N3}|{2:N6}" -f $weightedP1Revenue,$weightedP1NetIncome,$weightedP1Eps)
Write-Output ("CONSENSUS|P1|O2 Durable Engines|{0:N3}|{1:N3}|{2:N6}" -f $o2P1Revenue,$o2P1NetIncome,$o2P1Eps)
Write-Output ("CONSENSUS|P2|Rebased consensus non-GAAP|{0:N3}|{1:N3}|{2:N6}" -f $consensusP2Revenue,$consensusP2NetIncome,$consensusP2Eps)
Write-Output ("CONSENSUS|P2|Probability-weighted model|{0:N3}|{1:N3}|{2:N6}" -f $weightedP2Revenue,$weightedP2NetIncome,$weightedP2Eps)
Write-Output ("CONSENSUS|P2|O2 Durable Engines|{0:N3}|{1:N3}|{2:N6}" -f $o2P2Revenue,$o2P2NetIncome,$o2P2Eps)
Write-Output 'GAP|Period|NI gap RMBm|Basis RMBm|Scale RMBm|Margin residual RMBm'
Write-Output ("GAP|P1|{0:N3}|{1:N3}|{2:N3}|{3:N3}" -f $gapP1,$basisP1,$scaleP1,$marginP1)
Write-Output ("GAP|P2|{0:N3}|{1:N3}|{2:N3}|{3:N3}" -f $gapP2,$basisP2,$scaleP2,$marginP2)
Write-Output ("BASIS_INPUTS|Non-cash SBC share={0:P6}|Amortization/revenue={1:P6}" -f $nonCashSbcShare,$amortizationRatio)
Write-Output ("NET_MARGINS|P1 consensus={0:P6}|P1 O2={1:P6}|P2 consensus={2:P6}|P2 O2={3:P6}" -f $consensusP1NetMargin,$o2P1NetMargin,$consensusP2NetMargin,$o2P2NetMargin)
Write-Output 'BRIDGE|Step|Effect USD/ADS|Cumulative USD/ADS'
Write-Output ("BRIDGE|Carry model to UOB 12-month target date at r|{0:N6}|{1:N6}" -f $bridgeHorizonEffect,$bridgeAtTwelveMonths)
Write-Output ("BRIDGE|Replace run diluted shares with UOB SOTP shares|{0:N6}|{1:N6}" -f $bridgeShareEffect,$bridgeAtUobShares)
Write-Output ("BRIDGE|UOB SOTP multiples/net cash residual (not independently recomputed)|{0:N6}|{1:N6}" -f $bridgeUnrecomputedResidual,$UobTwelveMonthTargetUsd)
Write-Output ("UOB_ADD_CHECK|Computed core+initiatives={0:N3}|Stated core+initiatives={1:N3}|Computed total={2:N3}|Stated total={3:N3}|Stated per-share components sum={4:N3}" -f $uobComputedCoreInitiatives,$UobStatedCoreInitiativesHkdBillions,$uobComputedTotal,$UobStatedTotalHkdBillions,$UobStatedPerShareComponentSumHkd)
Write-Output 'OUTCOMES|ID|Probability|Value USD/ADS|r-100bp|r+100bp|No borrowing|Held ratios'
for ($i = 0; $i -lt $CorrectedSpecs.Count; $i++) {
    $s = $sensitivities[$i]
    Write-Output ("OUTCOMES|{0}|{1:P2}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}" -f $CorrectedSpecs[$i].Id,$CorrectedSpecs[$i].Probability,$baseCorrected[$i].PerAds,$s.Minus,$s.Plus,$s.NoBorrow,$s.Held)
}
Write-Output 'OUTCOMES|O5|5.00%|0.000000|n.m.|n.m.|n.m.|n.m.'
Write-Output ("WEIGHTED|{0:N6}" -f $weightedCorrected)
