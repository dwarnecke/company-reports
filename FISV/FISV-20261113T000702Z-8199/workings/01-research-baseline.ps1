$ErrorActionPreference = 'Stop'

# Fiserv research-stage calculations. Dollar inputs are USD millions except shares and per-share data.
# Sources: 2025 Form 10-K; 2026 Q3 Form 10-Q; 2022 Form 10-K; annual non-GAAP reconciliations.

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) {
    return [math]::Round(($numerator / $denominator) * (D '100'), 2)
}
function Ttm([decimal]$fy, [decimal]$cytd, [decimal]$pytd) { return $fy + $cytd - $pytd }

# Required arithmetic smoke test.
$test = (D '0.1') + (D '0.2')
if ($test -ne (D '0.3')) { throw "Decimal arithmetic test failed: $test" }
Write-Output "Decimal test: 0.1 + 0.2 = $test"

$ttmInputs = [ordered]@{
    Revenue =                  @{ FY2025 = D '21193'; CYTD2026 = D '15515'; PYTD2025 = D '15909' }
    NetIncomeAttributable =    @{ FY2025 = D '3480';  CYTD2026 = D '-4743'; PYTD2025 = D '2669' }
    DAIncludingFinancing =     @{ FY2025 = D '3207';  CYTD2026 = D '2554';  PYTD2025 = D '2392' }
    OperatingDA =              @{ FY2025 = D '3161';  CYTD2026 = D '2518';  PYTD2025 = D '2358' }
    Capex =                    @{ FY2025 = D '1763';  CYTD2026 = D '1438';  PYTD2025 = D '1321' }
    WorkingCapitalInvestment = @{ FY2025 = D '9';     CYTD2026 = D '959';   PYTD2025 = D '710' }
    AdvanceReinvestment =      @{ FY2025 = D '636';   CYTD2026 = D '-227';  PYTD2025 = D '614' }
    AcquisitionReinvestment =  @{ FY2025 = D '820';   CYTD2026 = D '0';     PYTD2025 = D '369' }
    SBC =                      @{ FY2025 = D '357';   CYTD2026 = D '345';   PYTD2025 = D '302' }
    NetBorrowing =             @{ FY2025 = D '2179';  CYTD2026 = D '-2066'; PYTD2025 = D '3570' }
}

Write-Output "`nTTM bridge (USD millions)"
$ttm = @{}
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $ttm[$line] = Ttm $v.FY2025 $v.CYTD2026 $v.PYTD2025
    '{0,-28} FY={1,8} CYTD={2,8} PYTD={3,8} TTM={4,8}' -f $line,$v.FY2025,$v.CYTD2026,$v.PYTD2025,$ttm[$line]
}

# Recheck the TTM bridge using direct independent expressions.
$recheck = [ordered]@{
    Revenue = (D '21193') + (D '15515') - (D '15909')
    NetIncomeAttributable = (D '3480') + (D '-4743') - (D '2669')
    DAIncludingFinancing = ((D '1857') + (D '1304') + (D '46')) + ((D '1595') + (D '923') + (D '36')) - ((D '1365') + (D '993') + (D '34'))
    OperatingDA = ((D '1857') + (D '1304')) + ((D '1595') + (D '923')) - ((D '1365') + (D '993'))
    Capex = (D '1763') + (D '1438') - (D '1321')
    WorkingCapitalInvestment = (D '9') + (D '959') - (D '710')
    AdvanceReinvestment = ((D '1129') - (D '1018') + (D '525')) + ((D '804') - (D '923') - (D '108')) - (D '614')
    AcquisitionReinvestment = (D '820') + (D '0') - (D '369')
    SBC = (D '357') + (D '345') - (D '302')
    NetBorrowing = (D '2179') + (D '-2066') - (D '3570')
}
foreach ($line in $recheck.Keys) {
    if ($recheck[$line] -ne $ttm[$line]) { throw "TTM recheck failed for $line" }
}
Write-Output "TTM recheck: PASS"

# The research-stage bridge is deliberately unnormalized; operating D&A excludes financing-cost amortization.
$totalOtherReinvestment = $ttm.AdvanceReinvestment + $ttm.AcquisitionReinvestment
$rawOwnerCash = $ttm.NetIncomeAttributable + $ttm.OperatingDA - $ttm.Capex - $ttm.WorkingCapitalInvestment - $totalOtherReinvestment + $ttm.NetBorrowing
Write-Output ("Raw, unnormalized owner-cash bridge = NI {0} + operating D&A {1} - capex {2} - WC investment {3} - other reinvestment {4} (advances {5} + acquisitions {6}) + net borrowing {7} = {8}" -f $ttm.NetIncomeAttributable,$ttm.OperatingDA,$ttm.Capex,$ttm.WorkingCapitalInvestment,$totalOtherReinvestment,$ttm.AdvanceReinvestment,$ttm.AcquisitionReinvestment,$ttm.NetBorrowing,$rawOwnerCash)

# Mechanical mapping of the company's own TTM non-GAAP adjustments into the owner-cash definition.
# Acquisition-intangible amortization is omitted here because operating D&A is already added back below.
# This is an illustration, not a normalized estimate or forecast assumption.
$companyTtmAdjustmentsExcludingAcqAmort = (D '95') + (D '560') + (D '219') - (D '98') - (D '23') - (D '156') - (D '68') - (D '290') + (D '6402')
$companyTtmAcquiredIntangibleAmortAdjustment = (D '1304') + (D '923') - (D '994')
$companyDefinedAdjustedNetIncome = $ttm.NetIncomeAttributable + $companyTtmAdjustmentsExcludingAcqAmort + $companyTtmAcquiredIntangibleAmortAdjustment
$mappedNetIncome = $ttm.NetIncomeAttributable + $companyTtmAdjustmentsExcludingAcqAmort
$companyMappedOwnerCash = $mappedNetIncome + $ttm.OperatingDA - $ttm.Capex - $ttm.WorkingCapitalInvestment - $totalOtherReinvestment + $ttm.NetBorrowing
Write-Output ("Derived company-defined TTM adjusted NI = {0}; acquired-intangible amortization adjustment = {1}" -f $companyDefinedAdjustedNetIncome,$companyTtmAcquiredIntangibleAmortAdjustment)
Write-Output ("Company-adjustment-mapped illustration: NI {0} + adjustments excluding acquired-intangible amortization {1} = mapped NI {2}; mapped owner cash = {3}" -f $ttm.NetIncomeAttributable,$companyTtmAdjustmentsExcludingAcqAmort,$mappedNetIncome,$companyMappedOwnerCash)

$history = @(
    [pscustomobject]@{Year=2020; Revenue=D '14852'; OperatingIncome=D '1852'; NetIncome=D '958';  DA=D '3257'; Capex=D '900';  WCInvestment=D '211'; SBC=D '369'},
    [pscustomobject]@{Year=2021; Revenue=D '16226'; OperatingIncome=D '2288'; NetIncome=D '1334'; DA=D '3248'; Capex=D '1160'; WCInvestment=D '495'; SBC=D '239'},
    [pscustomobject]@{Year=2022; Revenue=D '17737'; OperatingIncome=D '3740'; NetIncome=D '2530'; DA=D '3212'; Capex=D '1479'; WCInvestment=D '744'; SBC=D '323'},
    [pscustomobject]@{Year=2023; Revenue=D '19093'; OperatingIncome=D '5014'; NetIncome=D '3068'; DA=D '3162'; Capex=D '1388'; WCInvestment=D '912'; SBC=D '342'},
    [pscustomobject]@{Year=2024; Revenue=D '20456'; OperatingIncome=D '5879'; NetIncome=D '3131'; DA=D '3138'; Capex=D '1569'; WCInvestment=D '338'; SBC=D '367'},
    [pscustomobject]@{Year=2025; Revenue=D '21193'; OperatingIncome=D '5818'; NetIncome=D '3480'; DA=D '3207'; Capex=D '1763'; WCInvestment=D '9'; SBC=D '357'}
)
Write-Output "`nHistory ratios"
Write-Output "Year | Op margin | Net margin | D&A/revenue | Capex/revenue | WC investment/revenue | SBC/revenue"
foreach ($h in $history) {
    '{0} | {1}% | {2}% | {3}% | {4}% | {5}% | {6}%' -f $h.Year,(Pct $h.OperatingIncome $h.Revenue),(Pct $h.NetIncome $h.Revenue),(Pct $h.DA $h.Revenue),(Pct $h.Capex $h.Revenue),(Pct $h.WCInvestment $h.Revenue),(Pct $h.SBC $h.Revenue)
}

$segments = @(
    [pscustomobject]@{Segment='Merchant Solutions'; Rev2025=D '10140'; Rev2024=D '9631'; Op2025=D '3502'; Op2024=D '3561'},
    [pscustomobject]@{Segment='Financial Solutions'; Rev2025=D '9664'; Rev2024=D '9477'; Op2025=D '4380'; Op2024=D '4485'},
    [pscustomobject]@{Segment='Corporate and Other'; Rev2025=D '1389'; Rev2024=D '1348'; Op2025=D '-2064'; Op2024=D '-2167'}
)
Write-Output "`nSegments (USD millions)"
foreach ($s in $segments) {
    '{0}: rev {1}/{2}; operating income {3}/{4}; margins {5}%/{6}%' -f $s.Segment,$s.Rev2025,$s.Rev2024,$s.Op2025,$s.Op2024,(Pct $s.Op2025 $s.Rev2025),(Pct $s.Op2024 $s.Rev2024)
}
$segRev25 = ($segments | Measure-Object Rev2025 -Sum).Sum
$segRev24 = ($segments | Measure-Object Rev2024 -Sum).Sum
$segOp25 = ($segments | Measure-Object Op2025 -Sum).Sum
$segOp24 = ($segments | Measure-Object Op2024 -Sum).Sum
if ($segRev25 -ne (D '21193') -or $segRev24 -ne (D '20456') -or $segOp25 -ne (D '5818') -or $segOp24 -ne (D '5879')) { throw 'Segment reconciliation failed' }
Write-Output "Segment reconciliation: PASS"

$noteMaturities = [ordered]@{
    2027 = D '1803'; 2028 = D '3452'; 2029 = D '3000'; 2030 = D '2988'; 2031 = D '3106';
    2032 = D '880'; 2033 = D '2200'; 2034 = D '2219'; 2035 = D '1000'; 2036 = D '738'; 2049 = D '1006'
}
$seniorNotes = ($noteMaturities.Values | Measure-Object -Sum).Sum
Write-Output "`nSenior-note principal by stated maturity year (USD millions)"
$noteMaturities.GetEnumerator() | ForEach-Object { '{0}: {1}' -f $_.Key,$_.Value }
Write-Output "Senior-note principal total: $seniorNotes"
if ($seniorNotes -ne (D '22392')) { throw 'Senior note total failed' }

$commercialPaper = (D '1063') + (D '547')
$revolver = D '240'
$foreignCreditLines = D '641'
$financeAndOther = D '2421'
$discountsAndHedges = D '-241'
$totalDebt = $seniorNotes + $commercialPaper + $revolver + $foreignCreditLines + $financeAndOther + $discountsAndHedges
Write-Output "Debt reconciliation: notes $seniorNotes + CP $commercialPaper + revolver $revolver + foreign lines $foreignCreditLines + finance/other $financeAndOther - discounts/hedges 241 = $totalDebt"
if ($totalDebt -ne (D '27063')) { throw 'Total debt reconciliation failed' }

$cash = D '545'
$minimumOperatingCash = D '500'
$cashAboveFloor = $cash - $minimumOperatingCash
$excessCash = if ($cashAboveFloor -gt (D '0')) { $cashAboveFloor } else { D '0' }
Write-Output "Excess cash judgment: cash $cash - minimum operating cash $minimumOperatingCash = $excessCash"

$coverShares = D '532.047720'
$q3AdjustedDilutiveIncrement = (D '533.6') - (D '531.8')
$valuationShares = $coverShares + $q3AdjustedDilutiveIncrement
Write-Output "Valuation-date diluted-share proxy: cover shares $coverShares + Q3 treasury-stock dilution $q3AdjustedDilutiveIncrement = $valuationShares million"

$cloverRevenue = D '3300'
$cloverMerchants = D '0.9'
$cloverGPV = D '300000'
$revenuePerMerchant = $cloverRevenue / $cloverMerchants
$revenueToGPV = Pct $cloverRevenue $cloverGPV
Write-Output "`nRounded 2025 Clover unit proxies: revenue/merchant = `$$([math]::Round($revenuePerMerchant,0)); revenue/GPV = $revenueToGPV%"

$buybacks = @((D '1826'),(D '2786'),(D '2677'),(D '4827'),(D '5837'),(D '5899'))
$capex = @((D '900'),(D '1160'),(D '1479'),(D '1388'),(D '1569'),(D '1763'))
$buybacksTotal = ($buybacks | Measure-Object -Sum).Sum
$capexTotal = ($capex | Measure-Object -Sum).Sum
Write-Output "2020-2025 cash uses: buybacks $buybacksTotal; capex $capexTotal"

$fixedRpo = (D '2537') + (D '1952') + (D '1411') + (D '842') + (D '826')
Write-Output "Fixed/minimum remaining performance obligations at 2025 year-end: $fixedRpo"

# Rough GAAP group ROIC check. This is not a segment or customer-cohort return.
# NOPAT uses the 2025 consolidated effective tax rate; book invested capital is debt + total equity - cash.
$effectiveTaxRate2025 = (D '811') / (D '4264')
$nopat2025 = (D '5818') * ((D '1') - $effectiveTaxRate2025)
$investedCapital2024 = (D '1110') + (D '23730') + (D '27686') - (D '1236')
$investedCapital2025 = (D '1239') + (D '27758') + (D '25809') - (D '798')
$averageInvestedCapital = ($investedCapital2024 + $investedCapital2025) / (D '2')
$roic2025 = Pct $nopat2025 $averageInvestedCapital
Write-Output ("Rough 2025 GAAP group ROIC: NOPAT {0:N2} / average book invested capital {1:N2} = {2}%" -f $nopat2025,$averageInvestedCapital,$roic2025)
