$ErrorActionPreference = 'Stop'

# TELUS Corporation research-stage baseline, CAD millions unless stated.
# Source inputs: FY2025 Form 40-F exhibit 99.4 and Q3 2026 Form 6-K exhibit 99.1;
# history is from FY2022, FY2023, FY2024 and FY2025 annual filings.

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

$fy = [ordered]@{
    Revenue = [decimal]20346; NetIncomeCommon = [decimal]1113; DA = [decimal]4059
    Capex = [decimal]2566; CashCapex = [decimal]2515; WorkingCapitalInvestment = [decimal]105
    SBC = [decimal]144; ShortTermNetBorrowing = [decimal]13
    DebtIssued = [decimal]12773; DebtRepaid = [decimal]11631
    Spectrum = [decimal]0; Acquisitions = [decimal]531; JVAdvances = [decimal]3
    JVReceipts = [decimal]1; PortfolioInvestments = [decimal]106; DispositionProceeds = [decimal]114
}
$cy = [ordered]@{
    Revenue = [decimal]14929; NetIncomeCommon = [decimal]-2371; DA = [decimal]3010
    Capex = [decimal]2030; CashCapex = [decimal]1950; WorkingCapitalInvestment = [decimal]-507
    SBC = [decimal]131; ShortTermNetBorrowing = [decimal]665
    DebtIssued = [decimal]3848; DebtRepaid = [decimal]5893
    Spectrum = [decimal]373; Acquisitions = [decimal]0; JVAdvances = [decimal]1
    JVReceipts = [decimal]6; PortfolioInvestments = [decimal]198; DispositionProceeds = [decimal]35
}
$py = [ordered]@{
    Revenue = [decimal]15116; NetIncomeCommon = [decimal]821; DA = [decimal]3007
    Capex = [decimal]1917; CashCapex = [decimal]1886; WorkingCapitalInvestment = [decimal]-68
    SBC = [decimal]121; ShortTermNetBorrowing = [decimal]12
    DebtIssued = [decimal]9513; DebtRepaid = [decimal]9948
    Spectrum = [decimal]0; Acquisitions = [decimal]464; JVAdvances = [decimal]1
    JVReceipts = [decimal]1; PortfolioInvestments = [decimal]81; DispositionProceeds = [decimal]76
}

function Net-Borrowing($p) {
    return $p.ShortTermNetBorrowing + $p.DebtIssued - $p.DebtRepaid
}
function Other-Reinvestment($p) {
    return $p.Spectrum + $p.Acquisitions + $p.JVAdvances + $p.PortfolioInvestments - $p.JVReceipts - $p.DispositionProceeds
}
function Owner-Cash($p) {
    return $p.NetIncomeCommon + $p.DA - $p.Capex - $p.WorkingCapitalInvestment - (Other-Reinvestment $p) + (Net-Borrowing $p)
}

$lines = @('Revenue','NetIncomeCommon','DA','Capex','CashCapex','WorkingCapitalInvestment','SBC')
Write-Output 'Known check: 2 + 3 = 5'
Write-Output 'TTM baseline (FY2025 + 9M2026 - 9M2025)'
foreach ($line in $lines) {
    $ttm = $fy[$line] + $cy[$line] - $py[$line]
    '{0,-28} {1,10:N0} + {2,10:N0} - {3,10:N0} = {4,10:N0}' -f $line,$fy[$line],$cy[$line],$py[$line],$ttm
}

$fyNB = Net-Borrowing $fy; $cyNB = Net-Borrowing $cy; $pyNB = Net-Borrowing $py
$ttmNB = $fyNB + $cyNB - $pyNB
$fyOther = Other-Reinvestment $fy; $cyOther = Other-Reinvestment $cy; $pyOther = Other-Reinvestment $py
$ttmOther = $fyOther + $cyOther - $pyOther
$fyOC = Owner-Cash $fy; $cyOC = Owner-Cash $cy; $pyOC = Owner-Cash $py
$ttmOC = $fyOC + $cyOC - $pyOC
Write-Output ''
Write-Output 'Owner-cash bridge inputs'
'Net borrowing                 {0,10:N0} + {1,10:N0} - {2,10:N0} = {3,10:N0}' -f $fyNB,$cyNB,$pyNB,$ttmNB
'Other identified reinvestment {0,10:N0} + {1,10:N0} - {2,10:N0} = {3,10:N0}' -f $fyOther,$cyOther,$pyOther,$ttmOther
'Owner cash (unnormalized)      {0,10:N0} + {1,10:N0} - {2,10:N0} = {3,10:N0}' -f $fyOC,$cyOC,$pyOC,$ttmOC
Write-Output 'TTM formula: NI common + D&A - capex - WC investment - other reinvestment + net borrowing'
$ttmCashCapex = $fy.CashCapex + $cy.CashCapex - $py.CashCapex
$ttmOwnerCashCashBasis = ($fy.NetIncomeCommon + $cy.NetIncomeCommon - $py.NetIncomeCommon) +
    ($fy.DA + $cy.DA - $py.DA) - $ttmCashCapex -
    ($fy.WorkingCapitalInvestment + $cy.WorkingCapitalInvestment - $py.WorkingCapitalInvestment) -
    $ttmOther + $ttmNB
'Alternative cash-paid capex convention: TTM capex {0:N0}; owner cash {1:N0}' -f $ttmCashCapex,$ttmOwnerCashCashBasis

$history = @(
    [ordered]@{Year=2021; Revenue=[decimal]16838; OperatingIncome=[decimal]3074; NetIncomeCommon=[decimal]1655; DA=[decimal]3216; Capex=[decimal]3498; WCInvestment=[decimal]82; SBC=[decimal]139},
    [ordered]@{Year=2022; Revenue=[decimal]18292; OperatingIncome=[decimal]2954; NetIncomeCommon=[decimal]1615; DA=[decimal]3452; Capex=[decimal]3472; WCInvestment=[decimal]193; SBC=[decimal]122},
    # FY2023 working-capital cash effect was a C$552m use (not C$326m).
    [ordered]@{Year=2023; Revenue=[decimal]20005; OperatingIncome=[decimal]2362; NetIncomeCommon=[decimal]841; DA=[decimal]4069; Capex=[decimal]2822; WCInvestment=[decimal]552; SBC=[decimal]117},
    [ordered]@{Year=2024; Revenue=[decimal]20139; OperatingIncome=[decimal]2804; NetIncomeCommon=[decimal]993; DA=[decimal]4036; Capex=[decimal]2635; WCInvestment=[decimal]-21; SBC=[decimal]151},
    [ordered]@{Year=2025; Revenue=[decimal]20346; OperatingIncome=[decimal]2363; NetIncomeCommon=[decimal]1113; DA=[decimal]4059; Capex=[decimal]2566; WCInvestment=[decimal]105; SBC=[decimal]144}
)
Write-Output ''
Write-Output 'Five-year history and ratios to operating revenue'
Write-Output 'Year Revenue OpInc OpMargin NICommon NIMargin D&A D&A% Capex Capex% WCInv WC% SBC SBC%'
foreach ($h in $history) {
    $opm = [decimal]100 * $h.OperatingIncome / $h.Revenue
    $nim = [decimal]100 * $h.NetIncomeCommon / $h.Revenue
    $dap = [decimal]100 * $h.DA / $h.Revenue
    $cap = [decimal]100 * $h.Capex / $h.Revenue
    $wcp = [decimal]100 * $h.WCInvestment / $h.Revenue
    $sbcp = [decimal]100 * $h.SBC / $h.Revenue
    '{0} {1:N0} {2:N0} {3:N2}% {4:N0} {5:N2}% {6:N0} {7:N2}% {8:N0} {9:N2}% {10:N0} {11:N2}% {12:N0} {13:N2}%' -f $h.Year,$h.Revenue,$h.OperatingIncome,$opm,$h.NetIncomeCommon,$nim,$h.DA,$dap,$h.Capex,$cap,$h.WCInvestment,$wcp,$h.SBC,$sbcp
}

$cash = [decimal]1308
$minimumOperatingCash = [decimal]750
$excessCash = $cash - $minimumOperatingCash
$issuedShares = [decimal]1590
$rsus = [decimal]22.920326
$fullyDilutedBase = $issuedShares + $rsus
Write-Output ''
Write-Output 'Balance-sheet judgments'
'Cash and temporary investments: {0:N0}' -f $cash
'Minimum operating cash judgment: {0:N0}' -f $minimumOperatingCash
'Excess cash judgment: {0:N0}' -f $excessCash
'Issued shares (millions): {0:N3}' -f $issuedShares
'Plus non-vested RSUs (millions, 100% reported units): {0:N6}' -f $rsus
'Diluted base before option treasury-stock effect (millions): {0:N6}' -f $fullyDilutedBase
'All-award upper bound including 3.523612m options (millions): {0:N6}' -f ($fullyDilutedBase + [decimal]3.523612)
'Minimum operating cash as % of TTM revenue: {0:N2}%' -f ([decimal]100 * $minimumOperatingCash / [decimal]20159)

$segment2025 = @(
    [ordered]@{Name='TTech'; Revenue=[decimal]15614; EBITDA=[decimal]6336; AdjustedEBITDA=[decimal]6575; Capex=[decimal]2225},
    [ordered]@{Name='TELUS Health'; Revenue=[decimal]2060; EBITDA=[decimal]322; AdjustedEBITDA=[decimal]354; Capex=[decimal]243},
    [ordered]@{Name='TELUS Digital'; Revenue=[decimal]3882; EBITDA=[decimal]343; AdjustedEBITDA=[decimal]504; Capex=[decimal]171},
    [ordered]@{Name='Eliminations'; Revenue=[decimal]-1050; EBITDA=[decimal]-79; AdjustedEBITDA=[decimal]-79; Capex=[decimal]-73}
)

$segmentReported = @(
    [ordered]@{Name='TTech'; Revenue2025=[decimal]15614; Revenue2024=[decimal]15809; OperatingIncome2025=[decimal]3243; OperatingIncome2024=[decimal]2918},
    [ordered]@{Name='TELUS Health'; Revenue2025=[decimal]2060; Revenue2024=[decimal]1790; OperatingIncome2025=[decimal]-138; OperatingIncome2024=[decimal]-218},
    [ordered]@{Name='TELUS Digital'; Revenue2025=[decimal]3882; Revenue2024=[decimal]3724; OperatingIncome2025=[decimal]-663; OperatingIncome2024=[decimal]154},
    [ordered]@{Name='Eliminations'; Revenue2025=[decimal]-1050; Revenue2024=[decimal]-937; OperatingIncome2025=[decimal]-79; OperatingIncome2024=[decimal]-50},
    [ordered]@{Name='Consolidated'; Revenue2025=[decimal]20506; Revenue2024=[decimal]20386; OperatingIncome2025=[decimal]2363; OperatingIncome2024=[decimal]2804}
)
Write-Output ''
Write-Output 'Reported segment table (revenue includes other income and intersegment amounts)'
Write-Output 'Segment Revenue2025 Revenue2024 OperatingIncome2025 OperatingIncome2024'
foreach ($s in $segmentReported) {
    '{0,-15} {1,11:N0} {2,11:N0} {3,19:N0} {4,19:N0}' -f $s.Name,$s.Revenue2025,$s.Revenue2024,$s.OperatingIncome2025,$s.OperatingIncome2024
}
Write-Output ''
Write-Output 'FY2025 segment unit-economics proxies'
Write-Output 'Segment Revenue AdjEBITDA AdjMargin Capex CapexIntensity AdjEBITDA-Capex'
foreach ($s in $segment2025) {
    $margin = if ($s.Revenue -ne 0) { [decimal]100 * $s.AdjustedEBITDA / $s.Revenue } else { [decimal]0 }
    $capint = if ($s.Revenue -ne 0) { [decimal]100 * $s.Capex / $s.Revenue } else { [decimal]0 }
    $after = $s.AdjustedEBITDA - $s.Capex
    '{0,-15} {1,8:N0} {2,9:N0} {3,8:N2}% {4,7:N0} {5,8:N2}% {6,10:N0}' -f $s.Name,$s.Revenue,$s.AdjustedEBITDA,$margin,$s.Capex,$capint,$after
}

$directEconomics = @(
    [ordered]@{Name='TTech mobile'; Revenue=[decimal]9131; DirectContribution=[decimal]6074},
    [ordered]@{Name='TTech fixed'; Revenue=[decimal]6313; DirectContribution=[decimal]4386},
    [ordered]@{Name='TELUS Health'; Revenue=[decimal]2041; DirectContribution=[decimal]1071}
)
Write-Output ''
Write-Output 'FY2025 direct-contribution proxies'
foreach ($u in $directEconomics) {
    $directMargin = [decimal]100 * $u.DirectContribution / $u.Revenue
    '{0,-15} Revenue {1,8:N0}; direct contribution {2,8:N0}; margin {3,6:N2}%' -f $u.Name,$u.Revenue,$u.DirectContribution,$directMargin
}

# One-offs useful for normalizing TTM earnings. Impairment is stated gross;
# restructuring is the amount included in EBITDA; debt-purchase gains and
# real-estate contribution gains are stated as positive gains here.
$oneOffFY = [ordered]@{Impairment=[decimal]500; Restructuring=[decimal]432; DebtPurchaseGain=[decimal]303; RealEstateGain=[decimal]44; DebtPrepaymentPremium=[decimal]48; RealEstateImpairment=[decimal]21}
$oneOffCY = [ordered]@{Impairment=[decimal]2935; Restructuring=[decimal]715; DebtPurchaseGain=[decimal]0; RealEstateGain=[decimal]15; DebtPrepaymentPremium=[decimal]51; RealEstateImpairment=[decimal]5}
$oneOffPY = [ordered]@{Impairment=[decimal]500; Restructuring=[decimal]339; DebtPurchaseGain=[decimal]222; RealEstateGain=[decimal]21; DebtPrepaymentPremium=[decimal]48; RealEstateImpairment=[decimal]0}
Write-Output ''
Write-Output 'TTM identified one-offs (FY2025 + 9M2026 - 9M2025)'
foreach ($item in $oneOffFY.Keys) {
    $ttmOneOff = $oneOffFY[$item] + $oneOffCY[$item] - $oneOffPY[$item]
    '{0,-24} {1,8:N0} + {2,8:N0} - {3,8:N0} = {4,8:N0}' -f $item,$oneOffFY[$item],$oneOffCY[$item],$oneOffPY[$item],$ttmOneOff
}

# Identified historical non-recurring items. Positive Amount means the stated
# magnitude; Direction says whether it increased or reduced reported earnings.
# Items not separately quantified by TELUS are not silently entered as zero.
$historicalOneOffs = @(
    [ordered]@{Year=2021; Item='Restructuring and other costs'; Amount=[decimal]186; Direction='expense'; StatementLine='Operating expenses'},
    [ordered]@{Year=2021; Item='Financial-solutions business disposition'; Amount=[decimal]410; Direction='gain'; StatementLine='Other income'},
    [ordered]@{Year=2021; Item='Long-term debt prepayment premium'; Amount=[decimal]10; Direction='expense'; StatementLine='Financing costs'},
    [ordered]@{Year=2022; Item='Restructuring and other costs'; Amount=[decimal]240; Direction='expense'; StatementLine='Operating expenses'},
    [ordered]@{Year=2022; Item='Real-estate rationalization impairment'; Amount=[decimal]9; Direction='expense'; StatementLine='Depreciation'},
    [ordered]@{Year=2022; Item='Virtual power purchase agreement fair-value change'; Amount=[decimal]193; Direction='gain'; StatementLine='Financing costs'},
    [ordered]@{Year=2022; Item='LifeWorks control remeasurement'; Amount=[decimal]15; Direction='gain'; StatementLine='Other income'},
    [ordered]@{Year=2023; Item='Restructuring and other costs'; Amount=[decimal]718; Direction='expense'; StatementLine='Operating expenses'},
    [ordered]@{Year=2023; Item='Real-estate rationalization impairment'; Amount=[decimal]73; Direction='expense'; StatementLine='Depreciation'},
    [ordered]@{Year=2023; Item='Real-estate joint-venture contribution'; Amount=[decimal]35; Direction='gain'; StatementLine='Other income'},
    [ordered]@{Year=2024; Item='Restructuring and other costs'; Amount=[decimal]493; Direction='expense'; StatementLine='Operating expenses'},
    [ordered]@{Year=2024; Item='Real-estate rationalization impairment'; Amount=[decimal]102; Direction='expense'; StatementLine='Depreciation'},
    [ordered]@{Year=2024; Item='Virtual power purchase agreement fair-value change'; Amount=[decimal]231; Direction='expense'; StatementLine='Financing costs'},
    [ordered]@{Year=2024; Item='Real-estate joint-venture contribution'; Amount=[decimal]110; Direction='gain'; StatementLine='Other income'},
    [ordered]@{Year=2024; Item='TELUS Sky cessation'; Amount=[decimal]30; Direction='gain'; StatementLine='Other income'},
    [ordered]@{Year=2025; Item='Restructuring and other costs'; Amount=[decimal]432; Direction='expense'; StatementLine='Operating expenses'},
    [ordered]@{Year=2025; Item='Real-estate rationalization impairment'; Amount=[decimal]21; Direction='expense'; StatementLine='Depreciation'},
    [ordered]@{Year=2025; Item='TELUS Digital goodwill impairment'; Amount=[decimal]500; Direction='expense'; StatementLine='Goodwill impairment'},
    [ordered]@{Year=2025; Item='Debt repurchase'; Amount=[decimal]303; Direction='gain'; StatementLine='Financing costs'},
    [ordered]@{Year=2025; Item='Long-term debt prepayment premium'; Amount=[decimal]48; Direction='expense'; StatementLine='Financing costs'},
    [ordered]@{Year=2025; Item='Real-estate joint-venture contribution'; Amount=[decimal]44; Direction='gain'; StatementLine='Other income'},
    [ordered]@{Year=2025; Item='Virtual power purchase agreement transition'; Amount=[decimal]3; Direction='gain'; StatementLine='Financing costs'}
)
Write-Output ''
Write-Output 'Identified historical non-recurring items (no unreported zeros)'
Write-Output 'Year Amount Direction StatementLine Item'
foreach ($o in $historicalOneOffs) {
    '{0} {1,7:N0} {2,-7} {3,-20} {4}' -f $o.Year,$o.Amount,$o.Direction,$o.StatementLine,$o.Item
}

$debtPrincipalMaturities = @([decimal]1363,[decimal]2491,[decimal]2422,[decimal]1795,[decimal]1934,[decimal]6951,[decimal]12140)
$debtPrincipalTotal = [decimal]0
foreach ($maturity in $debtPrincipalMaturities) { $debtPrincipalTotal += $maturity }
Write-Output ''
Write-Output 'Debt cross-checks at September 30, 2026'
'Long-term debt including leases: 26,546 + 3,238 = {0:N0}' -f ([decimal]26546 + [decimal]3238)
'Principal maturity buckets sum: {0:N0}' -f $debtPrincipalTotal
'Reported future principal cash outflows: {0:N0}' -f [decimal]29096

$historicalCash = @([decimal]723,[decimal]974,[decimal]864,[decimal]869,[decimal]2621)
$historicalCashSorted = $historicalCash | Sort-Object
$historicalCashMedian = $historicalCashSorted[2]
$latestOperatingRevenue = [decimal]20159
$portfolioInvestments = [decimal]773
$excessCash = [decimal]1308 - $minimumOperatingCash
$totalExcessAssets = $excessCash + $portfolioInvestments
$grossInterestBearingDebt = [decimal]1576 + [decimal]26546 + [decimal]3238
$operatingCashDays = [decimal]365 * $minimumOperatingCash / $latestOperatingRevenue
Write-Output ''
Write-Output 'Operating-cash judgment cross-check'
'Year-end cash, 2021-2025: {0}' -f (($historicalCash | ForEach-Object { $_.ToString('N0') }) -join ', ')
'Five-year median: {0:N0}; minimum: {1:N0}; selected floor: {2:N0}' -f $historicalCashMedian,$historicalCashSorted[0],$minimumOperatingCash
'Selected floor / TTM revenue: {0:N2}%; cash days: {1:N2}' -f ([decimal]100 * $minimumOperatingCash / $latestOperatingRevenue),$operatingCashDays
'Excess cash: 1,308 - {0:N0} = {1:N0}; plus portfolio investments {2:N0} = total excess assets {3:N0}' -f $minimumOperatingCash,$excessCash,$portfolioInvestments,$totalExcessAssets
'Gross interest-bearing debt: short-term borrowings 1,576 + notes/other 26,546 + lease liabilities 3,238 = {0:N0}' -f $grossInterestBearingDebt

$peerPhoneBases = [ordered]@{Rogers=[decimal]12.285; Bell=[decimal]10.433954; TELUS=[decimal]10.419}
$peerPhoneTotal = [decimal]0
foreach ($base in $peerPhoneBases.Values) { $peerPhoneTotal += $base }
Write-Output ''
Write-Output 'Q3 2026 national-incumbent phone-base proxy (not national market share)'
foreach ($peer in $peerPhoneBases.Keys) {
    '{0,-8} {1,7:N3}m / {2,7:N3}m = {3,6:N2}%' -f $peer,$peerPhoneBases[$peer],$peerPhoneTotal,([decimal]100 * $peerPhoneBases[$peer] / $peerPhoneTotal)
}

$dividendsDeclared2025 = [decimal]2532
$cfoLessCapex2025 = [decimal]2300
$netCashDividends2025 = [decimal]1656
$companyFreeCashFlow2025 = [decimal]2208
Write-Output ''
Write-Output 'FY2025 distribution cross-checks'
'Dividends declared / CFO less capex = {0:N0} / {1:N0} = {2:N2}%' -f $dividendsDeclared2025,$cfoLessCapex2025,([decimal]100 * $dividendsDeclared2025 / $cfoLessCapex2025)
'Net cash dividends / company-defined FCF = {0:N0} / {1:N0} = {2:N2}%' -f $netCashDividends2025,$companyFreeCashFlow2025,([decimal]100 * $netCashDividends2025 / $companyFreeCashFlow2025)
