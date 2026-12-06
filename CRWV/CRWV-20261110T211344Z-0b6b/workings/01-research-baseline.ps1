# CoreWeave (CRWV) research-stage baseline calculations
# Units: USD millions except shares (millions), power (MW), and ratios.
# Inputs are transcribed from CoreWeave's 2025 10-K, 2026 Q2 10-Q,
# 2025 IPO prospectus (for FY2022), September 2026 prospectus/8-K.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return [decimal]0 }
    return ($numerator / $denominator) * [decimal]100
}

function F2([decimal]$value) { return $value.ToString('N2') }

# Required arithmetic smoke test.
$test = [decimal]1 + [decimal]2
if ($test -ne [decimal]3) { throw 'Decimal arithmetic smoke test failed.' }
Write-Output "Decimal arithmetic test: 1 + 2 = $test (PASS)"

# Fiscal-year statement inputs.
$years = @(
    [pscustomobject]@{ Year=2022; Revenue=[decimal]15.830; CostRevenue=[decimal]12.122; OperatingIncome=[decimal]-22.880; NetIncome=[decimal]-31.055; DA=[decimal]11.695; CashCapex=[decimal]72.404; AR=[decimal]-1.893; Prepaids=[decimal]-0.960; APAccrued=[decimal]1.404; DeferredRevenue=[decimal]9.354; SBC=[decimal]1.490; DebtProceeds=[decimal]90.000; DebtRepayments=[decimal]3.055; ActiveMW=$null },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]228.943; CostRevenue=[decimal]68.780; OperatingIncome=[decimal]-14.451; NetIncome=[decimal]-593.748; DA=[decimal]103.210; CashCapex=[decimal]2943.130; AR=[decimal]-162.413; Prepaids=[decimal]-139.281; APAccrued=[decimal]26.807; DeferredRevenue=[decimal]1986.304; SBC=[decimal]15.154; DebtProceeds=[decimal]1415.862; DebtRepayments=[decimal]2.180; ActiveMW=[decimal]70 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]1915.426; CostRevenue=[decimal]493.350; OperatingIncome=[decimal]324.358; NetIncome=[decimal]-863.448; DA=[decimal]863.413; CashCapex=[decimal]8702.078; AR=[decimal]-279.720; Prepaids=[decimal]-514.532; APAccrued=[decimal]510.568; DeferredRevenue=[decimal]2049.068; SBC=[decimal]31.487; DebtProceeds=[decimal]7022.291; DebtRepayments=[decimal]588.555; ActiveMW=[decimal]360 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]5131; CostRevenue=[decimal]1453; OperatingIncome=[decimal]-46; NetIncome=[decimal]-1167; DA=[decimal]2454; CashCapex=[decimal]10309; AR=[decimal]-2749; Prepaids=[decimal]-784; APAccrued=[decimal]253; DeferredRevenue=[decimal]4174; SBC=[decimal]630; DebtProceeds=[decimal]11829; DebtRepayments=[decimal]3399; ActiveMW=[decimal]850 }
)

# TTM bridge inputs: FY2025 + H1 2026 - H1 2025.
$fy = [ordered]@{ Revenue=[decimal]5131; CostRevenue=[decimal]1453; OperatingIncome=[decimal]-46; NetIncome=[decimal]-1167; NetIncomeCommon=[decimal]-1196; DA=[decimal]2454; CashCapex=[decimal]10309; AR=[decimal]-2749; Prepaids=[decimal]-784; APAccrued=[decimal]253; DeferredRevenue=[decimal]4174; SBC=[decimal]630; DebtProceeds=[decimal]11829; DebtRepayments=[decimal]3399; NoncashPPE=[decimal]11151 }
$cy = [ordered]@{ Revenue=[decimal]4653; CostRevenue=[decimal]1595; OperatingIncome=[decimal]-193; NetIncome=[decimal]-1366; NetIncomeCommon=[decimal]-1366; DA=[decimal]2540; CashCapex=[decimal]14117; AR=[decimal]607; Prepaids=[decimal]-611; APAccrued=[decimal]304; DeferredRevenue=[decimal]1365; SBC=[decimal]318; DebtProceeds=[decimal]16747; DebtRepayments=[decimal]5219; NoncashPPE=[decimal]9796 }
$py = [ordered]@{ Revenue=[decimal]2194; CostRevenue=[decimal]575; OperatingIncome=[decimal]-8; NetIncome=[decimal]-605; NetIncomeCommon=[decimal]-634; DA=[decimal]1003; CashCapex=[decimal]3860; AR=[decimal]-1505; Prepaids=[decimal]-70; APAccrued=[decimal]-289; DeferredRevenue=[decimal]743; SBC=[decimal]329; DebtProceeds=[decimal]4396; DebtRepayments=[decimal]1575; NoncashPPE=[decimal]2155 }

$ttm = [ordered]@{}
foreach ($key in $fy.Keys) { $ttm[$key] = [decimal]$fy[$key] + [decimal]$cy[$key] - [decimal]$py[$key] }

# Working-capital cash flow excludes lease-liability movements. Positive cash-flow
# sign means a working-capital source; "investment" is the opposite sign.
function WCSource($period) {
    return [decimal]$period.AR + [decimal]$period.Prepaids + [decimal]$period.APAccrued + [decimal]$period.DeferredRevenue
}
$fyWCSource = WCSource $fy
$cyWCSource = WCSource $cy
$pyWCSource = WCSource $py
$ttmWCSource = $fyWCSource + $cyWCSource - $pyWCSource
$ttmWCInvestment = -$ttmWCSource
$ttmNetBorrowing = ([decimal]$ttm.DebtProceeds - [decimal]$ttm.DebtRepayments)
$ttmGrossPPEReinvestmentProxy = [decimal]$ttm.CashCapex + [decimal]$ttm.NoncashPPE

Write-Output ''
Write-Output 'TTM bridge (FY2025 + H1 2026 - H1 2025), USD millions'
foreach ($key in @('Revenue','NetIncome','NetIncomeCommon','DA','CashCapex')) {
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $key,(F2 $fy[$key]),(F2 $cy[$key]),(F2 $py[$key]),(F2 $ttm[$key]))
}
Write-Output ("Working-capital source: {0} + {1} - ({2}) = {3}; investment = {4}" -f (F2 $fyWCSource),(F2 $cyWCSource),(F2 $pyWCSource),(F2 $ttmWCSource),(F2 $ttmWCInvestment))
Write-Output ("SBC: {0} + {1} - {2} = {3}" -f (F2 $fy.SBC),(F2 $cy.SBC),(F2 $py.SBC),(F2 $ttm.SBC))
Write-Output ("Net borrowing: ({0}-{1}) + ({2}-{3}) - ({4}-{5}) = {6}" -f (F2 $fy.DebtProceeds),(F2 $fy.DebtRepayments),(F2 $cy.DebtProceeds),(F2 $cy.DebtRepayments),(F2 $py.DebtProceeds),(F2 $py.DebtRepayments),(F2 $ttmNetBorrowing))
Write-Output ("Non-cash PPE additions: {0} + {1} - {2} = {3}" -f (F2 $fy.NoncashPPE),(F2 $cy.NoncashPPE),(F2 $py.NoncashPPE),(F2 $ttm.NoncashPPE))
Write-Output ("Cash capex + non-cash PPE additions proxy: {0} + {1} = {2}" -f (F2 $ttm.CashCapex),(F2 $ttm.NoncashPPE),(F2 $ttmGrossPPEReinvestmentProxy))

Write-Output ''
Write-Output 'History ratios'
Write-Output 'Year | Gross margin | Operating margin | Net margin | Cash capex/revenue | D&A/revenue | WC investment/revenue | SBC/revenue | Revenue/ending active MW'
foreach ($row in $years) {
    $wcSource = [decimal]$row.AR + [decimal]$row.Prepaids + [decimal]$row.APAccrued + [decimal]$row.DeferredRevenue
    $wcInvestment = -$wcSource
    $revPerMW = if ($null -eq $row.ActiveMW) { 'n/a' } else { (F2 ([decimal]$row.Revenue / [decimal]$row.ActiveMW)) }
    Write-Output ("{0} | {1}% | {2}% | {3}% | {4}% | {5}% | {6}% | {7}% | {8}" -f $row.Year,(F2 (Pct ($row.Revenue-$row.CostRevenue) $row.Revenue)),(F2 (Pct $row.OperatingIncome $row.Revenue)),(F2 (Pct $row.NetIncome $row.Revenue)),(F2 (Pct $row.CashCapex $row.Revenue)),(F2 (Pct $row.DA $row.Revenue)),(F2 (Pct $wcInvestment $row.Revenue)),(F2 (Pct $row.SBC $row.Revenue)),$revPerMW)
}
Write-Output ("TTM | {0}% | {1}% | {2}% | {3}% | {4}% | {5}% | {6}% | n/a" -f (F2 (Pct ([decimal]$ttm.Revenue-[decimal]$ttm.CostRevenue) $ttm.Revenue)),(F2 (Pct $ttm.OperatingIncome $ttm.Revenue)),(F2 (Pct $ttm.NetIncome $ttm.Revenue)),(F2 (Pct $ttm.CashCapex $ttm.Revenue)),(F2 (Pct $ttm.DA $ttm.Revenue)),(F2 (Pct $ttmWCInvestment $ttm.Revenue)),(F2 (Pct $ttm.SBC $ttm.Revenue)))

# Unit economics proxies at June 30, 2026.
$activeMW = [decimal]1500
$q2Revenue = [decimal]2575
$grossPPE = [decimal]52622
$netPPE = [decimal]46736
Write-Output ''
Write-Output 'Unit proxies at June 30, 2026'
Write-Output ("Annualized Q2 revenue / ending active MW: ({0} x 4) / {1} = USD {2}m" -f (F2 $q2Revenue),(F2 $activeMW),(F2 (($q2Revenue*[decimal]4)/$activeMW)))
Write-Output ("Gross PPE / ending active MW: {0} / {1} = USD {2}m" -f (F2 $grossPPE),(F2 $activeMW),(F2 ($grossPPE/$activeMW)))
Write-Output ("Net PPE / ending active MW: {0} / {1} = USD {2}m" -f (F2 $netPPE),(F2 $activeMW),(F2 ($netPPE/$activeMW)))

# Balance sheet and excess-cash judgment.
$cash = [decimal]5524
$marketable = [decimal]15
$minimumOperatingCash = [decimal]2000
$excessCash = $cash + $marketable - $minimumOperatingCash
$restrictedCash = [decimal]873 + [decimal]507
Write-Output ''
Write-Output 'Excess cash judgment at June 30, 2026, USD millions'
Write-Output ("Unrestricted cash + marketable securities - minimum operating cash = {0} + {1} - {2} = {3}" -f (F2 $cash),(F2 $marketable),(F2 $minimumOperatingCash),(F2 $excessCash))
Write-Output ("Restricted cash excluded: 873 + 507 = {0}" -f (F2 $restrictedCash))

# Share count and post-quarter known debt floor.
$classA = [decimal]458.871690
$classB = [decimal]92.664912
$options = [decimal]23.641274
$rsu2019 = [decimal]14.221812
$rsu2025 = [decimal]15.106561
$warrants = [decimal]11.864667
$actualCommon = $classA + $classB
$grossDiluted = $actualCommon + $options + $rsu2019 + $rsu2025 + $warrants
$atmMaximum = [decimal]35
$convert2033InitialShares = [decimal]4200 / [decimal]1000 * [decimal]10.2194
$juneGrossDebtPrincipal = [decimal]35551
$postJuneDDTL = [decimal]1200
$postJuneRevolver = [decimal]1200
$postJuneConvert = [decimal]4200
$knownProFormaGrossDebt = $juneGrossDebtPrincipal + $postJuneDDTL + $postJuneRevolver + $postJuneConvert
Write-Output ''
Write-Output 'Shares and known post-quarter debt gross-up'
Write-Output ("Actual common: Class A {0} + Class B {1} = {2}m" -f (F2 $classA),(F2 $classB),(F2 $actualCommon))
Write-Output ("Gross diluted before convertibles/future plan reserve/ATM: {0} + {1} + {2} + {3} + {4} = {5}m" -f (F2 $actualCommon),(F2 $options),(F2 $rsu2019),(F2 $rsu2025),(F2 $warrants),(F2 $grossDiluted))
Write-Output ("ATM maximum potential shares (sales not disclosed): {0}m; gross diluted upper bound if all sold = {1}m" -f (F2 $atmMaximum),(F2 ($grossDiluted+$atmMaximum)))
Write-Output ("2033 convertible initial underlying shares: 4,200 / 1,000 x 10.2194 = {0}m (excluded while debt is counted)" -f (F2 $convert2033InitialShares))
Write-Output ("June principal plus disclosed new borrowing: 35,551 + 1,200 + 1,200 + 4,200 = {0}m; this is not a current balance because post-June repayments and any other draws are undisclosed" -f (F2 $knownProFormaGrossDebt))
