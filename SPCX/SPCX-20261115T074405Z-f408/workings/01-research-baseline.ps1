$ErrorActionPreference = 'Stop'

# Space Exploration Technologies Corp. baseline calculations.
# Units are USD millions except shares, per-share metrics, percentages and operating units.
# Inputs: FY 2025 Form 10-K financial statements as reproduced in the June 2026 IPO prospectus;
# nine months ended September 30, 2026 and 2025 from the Q3 2026 Form 10-Q.

function D([string]$Value) { return [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$Numerator, [decimal]$Denominator) { return ($Numerator / $Denominator) * (D '100') }
function F([decimal]$Value, [int]$Places = 1) { return $Value.ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture) }

# Known-answer test required before material arithmetic.
$known = (D '1.25') + (D '2.75')
if ($known -ne (D '4.00')) { throw 'Decimal arithmetic known-answer test failed.' }
Write-Output "Known-answer decimal test: 1.25 + 2.75 = $(F $known 2) [PASS]"

$fy2025 = [ordered]@{
    Revenue = D '18674'; NetIncome = D '-4937'; NetIncomeCommon = D '-4937'; DA = D '6701'; Capex = D '20737'; SBC = D '1947'
    AR = D '-543'; Inventory = D '-413'; PrepaidsOtherAssets = D '-673'; AP = D '709'; DeferredRevenue = D '1929'; LeaseLiabilities = D '-56'; OtherLiabilities = D '1136'
    DebtProceeds = D '16055'; DebtPrincipal = D '6858'; FinanceLeasePrincipal = D '295'; OtherReinvestment = D '0'
}
$ytd2026 = [ordered]@{
    Revenue = D '27083'; NetIncome = D '-413'; NetIncomeCommon = D '-1084'; DA = D '8934'; Capex = D '48069'; SBC = D '3833'
    AR = D '-2882'; Inventory = D '-1381'; PrepaidsOtherAssets = D '-1305'; AP = D '-970'; DeferredRevenue = D '4922'; LeaseLiabilities = D '0'; OtherLiabilities = D '1991'
    DebtProceeds = D '51834'; DebtPrincipal = D '39845'; FinanceLeasePrincipal = D '270'; OtherReinvestment = D '866'
}
$ytd2025 = [ordered]@{
    Revenue = D '13714'; NetIncome = D '-2590'; NetIncomeCommon = D '-2590'; DA = D '4784'; Capex = D '13846'; SBC = D '1044'
    AR = D '-934'; Inventory = D '-378'; PrepaidsOtherAssets = D '-427'; AP = D '668'; DeferredRevenue = D '404'; LeaseLiabilities = D '0'; OtherLiabilities = D '1122'
    DebtProceeds = D '10947'; DebtPrincipal = D '6014'; FinanceLeasePrincipal = D '213'; OtherReinvestment = D '0'
}

function WorkingCapitalCashContribution($Period) {
    return $Period.AR + $Period.Inventory + $Period.PrepaidsOtherAssets + $Period.AP + $Period.DeferredRevenue + $Period.LeaseLiabilities + $Period.OtherLiabilities
}
function WorkingCapitalInvestment($Period) { return -(WorkingCapitalCashContribution $Period) }
function NetBorrowing($Period) { return $Period.DebtProceeds - $Period.DebtPrincipal - $Period.FinanceLeasePrincipal }
function TTM([string]$Line) { return $fy2025[$Line] + $ytd2026[$Line] - $ytd2025[$Line] }

$baselineLines = @('Revenue','NetIncome','NetIncomeCommon','DA','Capex','SBC')
Write-Output ""
Write-Output 'TTM bridge (FY 2025 + 9M 2026 - 9M 2025):'
foreach ($line in $baselineLines) {
    $ttmValue = TTM $line
    Write-Output ("{0,-20} {1,12} + {2,12} - {3,12} = {4,12}" -f $line,(F $fy2025[$line]),(F $ytd2026[$line]),(F $ytd2025[$line]),(F $ttmValue))
}

$wcFy = WorkingCapitalInvestment $fy2025
$wcCurrent = WorkingCapitalInvestment $ytd2026
$wcPrior = WorkingCapitalInvestment $ytd2025
$wcTtm = $wcFy + $wcCurrent - $wcPrior
$nbFy = NetBorrowing $fy2025
$nbCurrent = NetBorrowing $ytd2026
$nbPrior = NetBorrowing $ytd2025
$nbTtm = $nbFy + $nbCurrent - $nbPrior
$otherTtm = TTM 'OtherReinvestment'
Write-Output ("{0,-20} {1,12} + {2,12} - {3,12} = {4,12}" -f 'WC investment',(F $wcFy),(F $wcCurrent),(F $wcPrior),(F $wcTtm))
Write-Output ("{0,-20} {1,12} + {2,12} - {3,12} = {4,12}" -f 'Net borrowing',(F $nbFy),(F $nbCurrent),(F $nbPrior),(F $nbTtm))
Write-Output ("{0,-20} {1,12} + {2,12} - {3,12} = {4,12}" -f 'Other reinvestment',(F $fy2025.OtherReinvestment),(F $ytd2026.OtherReinvestment),(F $ytd2025.OtherReinvestment),(F $otherTtm))

$ownerCashFlow = (TTM 'NetIncomeCommon') + (TTM 'DA') - (TTM 'Capex') - $wcTtm - $otherTtm + $nbTtm
Write-Output ""
Write-Output 'Mechanical reported owner-cash-flow bridge (not normalized):'
Write-Output ("Net income attributable common {0}; + D&A {1}; - capex {2}; - WC investment {3}; - other reinvestment {4}; + net borrowing {5}; = {6}" -f (F (TTM 'NetIncomeCommon')),(F (TTM 'DA')),(F (TTM 'Capex')),(F $wcTtm),(F $otherTtm),(F $nbTtm),(F $ownerCashFlow))

$history = @(
    [ordered]@{Year='2023'; Revenue=D '10387'; COGS=D '6110'; OpIncome=D '-3505'; NetIncome=D '-4628'; DA=D '2635'; Capex=D '4415'; WCInvestment=D '-2006'; SBC=D '679'},
    [ordered]@{Year='2024'; Revenue=D '14015'; COGS=D '7996'; OpIncome=D '466'; NetIncome=D '791'; DA=D '3824'; Capex=D '11163'; WCInvestment=D '-1673'; SBC=D '784'},
    [ordered]@{Year='2025'; Revenue=D '18674'; COGS=D '9451'; OpIncome=D '-2589'; NetIncome=D '-4937'; DA=D '6701'; Capex=D '20737'; WCInvestment=D '-2089'; SBC=D '1947'}
)
Write-Output ""
Write-Output 'Filed fiscal-year history and ratios:'
Write-Output 'Year Revenue GrossM% OpM% NetM% Capex/Rev% D&A/Rev% WCInv/Rev% SBC/Rev%'
foreach ($h in $history) {
    $gross = $h.Revenue - $h.COGS
    Write-Output ("{0} {1,8} {2,7} {3,6} {4,6} {5,10} {6,9} {7,10} {8,8}" -f $h.Year,(F $h.Revenue),(F (Pct $gross $h.Revenue)),(F (Pct $h.OpIncome $h.Revenue)),(F (Pct $h.NetIncome $h.Revenue)),(F (Pct $h.Capex $h.Revenue)),(F (Pct $h.DA $h.Revenue)),(F (Pct $h.WCInvestment $h.Revenue)),(F (Pct $h.SBC $h.Revenue)))
}

$segments = @(
    [ordered]@{Name='Space'; Rev2025=D '4086'; Rev2024=D '3796'; Op2025=D '-657'; Op2024=D '21'},
    [ordered]@{Name='Connectivity'; Rev2025=D '11387'; Rev2024=D '7599'; Op2025=D '4423'; Op2024=D '2006'},
    [ordered]@{Name='AI'; Rev2025=D '3201'; Rev2024=D '2620'; Op2025=D '-6355'; Op2024=D '-1561'}
)
Write-Output ""
Write-Output 'Segment check and margins:'
$sumRev25=D '0'; $sumRev24=D '0'; $sumOp25=D '0'; $sumOp24=D '0'
foreach ($s in $segments) {
    $sumRev25 += $s.Rev2025; $sumRev24 += $s.Rev2024; $sumOp25 += $s.Op2025; $sumOp24 += $s.Op2024
    Write-Output ("{0,-13} Rev25 {1,8}; Rev24 {2,8}; Op25 {3,8} ({4}%); Op24 {5,8} ({6}%)" -f $s.Name,(F $s.Rev2025),(F $s.Rev2024),(F $s.Op2025),(F (Pct $s.Op2025 $s.Rev2025)),(F $s.Op2024),(F (Pct $s.Op2024 $s.Rev2024)))
}
if ($sumRev25 -ne (D '18674') -or $sumRev24 -ne (D '14015') -or $sumOp25 -ne (D '-2589') -or $sumOp24 -ne (D '466')) { throw 'Segment reconciliation failed.' }
Write-Output "Segment reconciliation: PASS"

Write-Output ""
Write-Output 'Q3 / 9M 2026 unit and capital-intensity indicators:'
Write-Output ("Space Q3 launch-service revenue per customer launch: {0}m; Q3 total mass per launch: {1} metric tons" -f (F ((D '1130')/(D '12')) 2),(F ((D '476')/(D '35')) 2))
Write-Output ("Space 9M launch-service revenue per customer launch: {0}m; 9M total mass per launch: {1} metric tons" -f (F ((D '2108')/(D '29')) 2),(F ((D '1517')/(D '113')) 2))
Write-Output ("Connectivity Q3 operating margin: {0}%; 9M operating margin: {1}%" -f (F (Pct (D '2367') (D '5248')) 1),(F (Pct (D '5211') (D '12796')) 1))
Write-Output ("SI Q3 operating margin: {0}%; 9M operating margin: {1}%; 9M capex/revenue: {2}%" -f (F (Pct (D '431') (D '7560')) 1),(F (Pct (D '-3295') (D '10939')) 1),(F (Pct (D '39995') (D '10939')) 1))

$cash = D '51294'; $marketableCurrent = D '38561'; $minOperatingCash = D '30000'; $longTermSecurities = D '297'; $bitcoin = D '1573'; $equityMethod = D '653'; $restrictedCash = D '2093'
$excessLiquid = $cash + $marketableCurrent - $minOperatingCash
$identifiedExcess = $excessLiquid + $longTermSecurities + $bitcoin + $equityMethod
Write-Output ""
Write-Output 'Excess-assets judgment:'
Write-Output ("Cash {0} + current marketable securities {1} - minimum operating liquidity {2} = excess liquid {3}; + long-term securities {4} + Bitcoin {5} + equity-method investments {6} = identified excess assets {7}. Restricted cash {8} excluded." -f (F $cash),(F $marketableCurrent),(F $minOperatingCash),(F $excessLiquid),(F $longTermSecurities),(F $bitcoin),(F $equityMethod),(F $identifiedExcess),(F $restrictedCash))

$classA = D '8246541218'; $classB = D '5334522491'; $dilutiveEquivalents = D '533000000'
$basicCurrent = $classA + $classB
$dilutedProxy = $basicCurrent + $dilutiveEquivalents
Write-Output ""
Write-Output 'Share-count proxy:'
Write-Output ("Class A {0} + Class B {1} = current basic {2}; + Q3 dilutive equivalents {3} = diluted proxy {4} shares." -f (F $classA 0),(F $classB 0),(F $basicCurrent 0),(F $dilutiveEquivalents 0),(F $dilutedProxy 0))

Write-Output ""
Write-Output 'All checks complete.'
