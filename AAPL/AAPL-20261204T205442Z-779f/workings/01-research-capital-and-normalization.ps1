$ErrorActionPreference = 'Stop'

# Apple filings and announcements. USD billions, except per-share values and shares in billions.
$reportedNetFY26 = [decimal]132.175
$reportedOperatingFY26 = [decimal]158.063
$reportedRevenueFY26 = [decimal]478.834
$q3RefundEps = [decimal]0.11
$q4RefundEps = [decimal]0.05
$q3Diluted = [decimal]14.714676
$q4Diluted = [decimal]14.630318
$q3Revenue = [decimal]109.4
$q3RefundGrossMargin = [decimal]0.02
$q4Tax = [decimal]5.424
$q4Pretax = [decimal]36.135
$liquidAtYearEnd = [decimal]136.935
$debtAtYearEnd = [decimal]80.111
$termPrincipalYearEnd = [decimal]78.678
$shortDebtsAtYearEnd = [decimal]1.997
$newGrossDebt = [decimal]7.5
$newNetProceeds = [decimal]7.47
$eurUsd = [decimal]1.0801
$novemberMaturityEur = [decimal]1.4
$scheduleOld = [decimal[]]@(9.991, 9.300, 5.175, 4.956, 3.750, 45.506)
$scheduleAdded = [decimal[]]@(0, 1.5, 1.75, 0, 1, 3.25)
$iphoneQ4 = [decimal]57.583
$iphoneQ4EstimatedShipments = [decimal]56.5
$services = [decimal]123.301
$activesMin = [decimal]2.5
$servicesGross = [decimal]93.943
$commissionFineEur = [decimal]0.500

if (([decimal]0.05 * [decimal]20) -ne 1) { throw 'Per-share bridge check failed' }
$afterTaxRefund = $q3RefundEps*$q3Diluted + $q4RefundEps*$q4Diluted
$proxyPretaxRefund = $q3Revenue*$q3RefundGrossMargin + $q4RefundEps*$q4Diluted/(1-$q4Tax/$q4Pretax)
$novemberMaturityUsd = $novemberMaturityEur*$eurUsd
'Combined Q3 and Q4 after-tax refund proxy: {0:N3}bn' -f $afterTaxRefund
'FY26 net less refund proxy: {0:N3}bn' -f ($reportedNetFY26-$afterTaxRefund)
'FY26 EBIT less estimated refunds: {0:N3}bn, margin {1:P2}' -f ($reportedOperatingFY26-$proxyPretaxRefund),(($reportedOperatingFY26-$proxyPretaxRefund)/$reportedRevenueFY26)
'November known-flow-only cash proxy: {0:N3}bn' -f ($liquidAtYearEnd+$newNetProceeds-$novemberMaturityUsd)
'November known-flow-only carrying debt proxy: {0:N3}bn' -f ($debtAtYearEnd+$newNetProceeds-$novemberMaturityUsd)
'November known-flow-only gross principal incl. CP proxy: {0:N3}bn' -f ($termPrincipalYearEnd+$shortDebtsAtYearEnd+$newGrossDebt-$novemberMaturityUsd)
'EU fine translated at valuation spot: {0:N3}bn' -f ($commissionFineEur*$eurUsd)
$updated = for ($index=0; $index -lt $scheduleOld.Count; $index++) {
    $value = $scheduleOld[$index] + $scheduleAdded[$index]
    if ($index -eq 0) { $value -= $novemberMaturityUsd }
    [pscustomobject]@{FY=(2027+$index); Principal=$value}
}
$updated | Format-Table -AutoSize
'September-quarter iPhone net revenue per Omdia shipment proxy: {0:C0}' -f ($iphoneQ4*1000/$iphoneQ4EstimatedShipments)
'FY26 Services sales and gross profit per 2.5bn active devices: {0:C1} and {1:C1}' -f ($services/$activesMin),($servicesGross/$activesMin)
