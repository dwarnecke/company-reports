# New Corteva historical continuing-business baseline. All inputs are USD millions
# except shares, percentages and ratios. Period order: FY25, FY24, FY23, 9M26, 9M25.
# Sources: Corteva Oct 1 Form 8-K Ex. 99.1 and Nov 12 Form 8-K (000037) Ex. 99.1,
# statements of operations, cash flows and equity. Cash uses are positive for
# capex and other investing, and the four working-capital flows retain cash-flow signs.
$historicalInputs = [ordered]@{
    Sales                       = [decimal[]](7840,7553,8070,5536,5519)
    CostOfGoods                 = [decimal[]](4739,4744,5105,3225,3376)
    ResearchExpense             = [decimal[]](479,486,496,346,328)
    SellingAndAdmin             = [decimal[]](1390,1287,1299,1014,987)
    IntangibleAmortization      = [decimal[]](155,160,145,117,116)
    Restructuring               = [decimal[]](143,218,238,130,128)
    Separation                  = [decimal[]](0,0,0,1,0)
    OtherIncomeNet              = [decimal[]](129,-236,-436,-101,123)
    InterestExpense             = [decimal[]](175,232,231,131,130)
    PretaxContinuing            = [decimal[]](888,190,120,471,577)
    IncomeTaxContinuing         = [decimal[]](219,271,111,274,171)
    NetIncomeContinuing         = [decimal[]](669,-81,9,197,406)
    NetIncomeDiscontinued       = [decimal[]](-99,56,-194,-95,-87)
    NetIncome                   = [decimal[]](570,-25,-185,102,319)
    NetIncomeAttributable       = [decimal[]](560,-35,-195,95,312)
    DepreciationAndAmortization = [decimal[]](422,424,405,314,311)
    CapitalExpenditures         = [decimal[]](245,259,292,146,155)
    ReceivablesCashFlow         = [decimal[]](-307,-461,499,26,-512)
    InventoriesCashFlow         = [decimal[]](-43,455,269,-203,-252)
    PayablesCashFlow            = [decimal[]](97,42,-353,277,564)
    DeferredRevenueCashFlow     = [decimal[]](34,-71,78,-279,-244)
    OtherAssetsLiabilitiesFlow  = [decimal[]](-368,-133,-316,-711,-160)
    ShareBasedCompInEquity      = [decimal[]](33,28,25,34,23)
    NetAcquisitions             = [decimal[]](0,0,1456,43,0)
    AffiliateInvestmentsLoans   = [decimal[]](9,0,32,6,0)
    PensionOPEBContributions    = [decimal[]](110,124,120,1548,90)
    OperatingCashContinuing     = [decimal[]](510,344,916,-1240,97)
    OperatingCashDiscontinued   = [decimal[]](-51,-151,-40,-70,-28)
}
# Article 11 and management reconciliations: Oct 1 8-K Ex. 99.4, Nov 12 8-K
# (000031) Ex. 99.3. Period order FY25, 9M26, 9M25. Combined issuer, continuing.
$proFormaInputs = [ordered]@{
    Sales                   = [decimal[]](7592,5357,5419)
    CostOfGoods             = [decimal[]](4696,3205,3366)
    ResearchExpense         = [decimal[]](480,346,328)
    SellingAndAdmin         = [decimal[]](1375,1011,982)
    IntangibleAmortization  = [decimal[]](155,117,116)
    Restructuring           = [decimal[]](143,130,128)
    Separation              = [decimal[]](0,1,0)
    OtherIncomeNet          = [decimal[]](122,-106,117)
    PretaxContinuing        = [decimal[]](709,356,500)
    InterestExpense         = [decimal[]](156,85,116)
    NetIncomeContinuing     = [decimal[]](533,112,347)
    NetIncomeAttributable   = [decimal[]](523,105,340)
    ProFormaOperatingEBITDA = [decimal[]](1298,960,963)
    AdjustedOperatingEBITDA = [decimal[]](1267,943,937)
    IncrementalPretaxCosts  = [decimal[]](37,20,30)
    DepreciationAndAmortization = [decimal[]](424,316,312)
}
# Opening balance sheet (Nov 12 Ex. 99.3), pension (Nov 12 Ex. 99.1 Note 14),
# and point-in-time share inputs (Sep 10-Q cover and Note 8).
[decimal]$openingCash = 1798
[decimal]$openingMarketableSecurities = 1
[decimal]$openingShortTermDebt = 60
[decimal]$openingLongTermDebt = 944
[decimal]$openingCommittedFacility = 2000
[decimal]$discretionaryPensionJune = 1061
[decimal]$discretionaryPensionJuly = 399
[decimal]$latestCommonShares = 667.323
[decimal]$historicalDilution = 1.2
[decimal[]]$filedAnnualSbcExpense = 35,29,23
[decimal[]]$originalEidpNotePrincipal = 500,500,600
[decimal[]]$exchangedEidpPrincipal = 435,476,528
[decimal]$new2036NotePrincipal = 700
[decimal]$mediumTermNotePrincipal = 95
[decimal]$historicalSeedTreatmentSales2025 = 337
[decimal[]]$manufacturingProgramCashEstimate = 375,418
[decimal]$manufacturingProgramCashPaid = 246
[decimal[]]$organizationProgramCashEstimate = 40,50
[decimal]$organizationProgramCashPaid = 17
[decimal[]]$purchaseConsideration2023 = 1220,370
# FY25/FY24 New Corteva audited combined balance sheets. Illustrative 25% tax.
[decimal[]]$capitalInputs2025 = 11435,782,1686,3685,8
[decimal[]]$capitalInputs2024 = 9795,735,1953,2513,56
[decimal]$illustrativeTaxRate = 0.25
# Historical actual buybacks (Corteva 2025 10-K equity note and Sep 2026 10-Q).
$repurchases = @(
    [pscustomobject]@{ Period = 'FY23'; Cash = [decimal]500 + [decimal]250; Shares = [decimal]10.026 + [decimal]4.098 }
    [pscustomobject]@{ Period = 'FY24'; Cash = [decimal]1000; Shares = [decimal]17.909 }
    [pscustomobject]@{ Period = 'FY25'; Cash = [decimal]500 + [decimal]571; Shares = [decimal]7.815 + [decimal]8.318 }
    [pscustomobject]@{ Period = '9M26'; Cash = [decimal]500; Shares = [decimal]6.285 }
)
[decimal]$yearEnd2022IssuedShares = 713.419
[decimal]$lastIssuedShares = 667.304
# Federal court consent-order context and SEC carve-out Note 12.
[decimal]$environmentalAccrual = 548
[decimal]$environmentalIndemnity = 363
[decimal]$currentLitigation = 261
[decimal]$litigationCurrentIndemnity = 76

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Check a small known decimal calculation and repeated multiplication.
[decimal]$discountDenominator = 1
for ($period = 0; $period -lt 2; $period++) {
    $discountDenominator *= [decimal]1.10
}
if ($discountDenominator -ne [decimal]1.21 -or [decimal]121 / $discountDenominator -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output 'Decimal check passed. 121 discounted twice at 10% equals 100.'

function Get-PeriodResults {
    param($Inputs, [int]$Index)
    $result = [ordered]@{}
    foreach ($key in $Inputs.Keys) {
        $result[$key] = $Inputs[$key][$Index]
    }
    $result['OperatingIncome'] = $result.Sales - $result.CostOfGoods - $result.ResearchExpense - $result.SellingAndAdmin -
        $result.IntangibleAmortization - $result.Restructuring - $result.Separation
    if ($result.OperatingIncome + $result.OtherIncomeNet - $result.InterestExpense -ne $result.PretaxContinuing) {
        throw 'Operating-income bridge failed to reconcile to filed pretax income.'
    }
    $result['GrossProfit'] = $result.Sales - $result.CostOfGoods
    $result['OperatingIncomeBeforeRestructuringAndSeparation'] =
        $result.OperatingIncome + $result.Restructuring + $result.Separation
    if ($Inputs.Contains('ReceivablesCashFlow')) {
        $result['WorkingCapitalInvestment'] = -($result.ReceivablesCashFlow + $result.InventoriesCashFlow +
            $result.PayablesCashFlow + $result.DeferredRevenueCashFlow)
        $result['AllAssetLiabilityChangesCashUse'] = $result.WorkingCapitalInvestment - $result.OtherAssetsLiabilitiesFlow
        $result['OperatingCashLessCapex'] = $result.OperatingCashContinuing - $result.CapitalExpenditures
    }
    return $result
}
function Get-TrailingResults {
    param($Annual, $CurrentNineMonths, $PriorNineMonths)
    $trailing = [ordered]@{}
    foreach ($key in $Annual.Keys) {
        $trailing[$key] = $Annual[$key] + $CurrentNineMonths[$key] - $PriorNineMonths[$key]
    }
    return $trailing
}
function Show-Results {
    param($Periods)
    $rows = foreach ($line in $Periods.TTM.Keys) {
        $row = [ordered]@{ Line = $line }
        foreach ($period in $Periods.Keys) {
            $row[$period] = $Periods[$period][$line]
        }
        [pscustomobject]$row
    }
    $rows | Format-Table -AutoSize
    foreach ($period in $Periods.Keys) {
        $item = $Periods[$period]
        '{0}: gross margin {1:P2}; operating margin {2:P2}; operating income / gross interest {3:N2}x' -f
            $period, ($item.GrossProfit / $item.Sales), ($item.OperatingIncome / $item.Sales),
            ($item.OperatingIncome / $item.InterestExpense)
    }
}

$fy25 = Get-PeriodResults $historicalInputs 0
$fy24 = Get-PeriodResults $historicalInputs 1
$fy23 = Get-PeriodResults $historicalInputs 2
$nine26 = Get-PeriodResults $historicalInputs 3
$nine25 = Get-PeriodResults $historicalInputs 4
$ttm = Get-TrailingResults $fy25 $nine26 $nine25
Write-Output 'Historical Crop Protection carve-out (USD millions)'
Show-Results ([ordered]@{ TTM = $ttm; FY25 = $fy25; FY24 = $fy24; FY23 = $fy23; '9M26' = $nine26; '9M25' = $nine25 })
$pro25 = Get-PeriodResults $proFormaInputs 0
$proNine26 = Get-PeriodResults $proFormaInputs 1
$proNine25 = Get-PeriodResults $proFormaInputs 2
$proTtm = Get-TrailingResults $pro25 $proNine26 $proNine25
Write-Output 'Article 11 pro forma (USD millions)'
Show-Results ([ordered]@{ TTM = $proTtm; FY25 = $pro25; '9M26' = $proNine26; '9M25' = $proNine25 })
'Article 11 TTM operating income after estimated incremental standalone costs: {0}' -f
    ($proTtm.OperatingIncome - $proTtm.IncrementalPretaxCosts)
'New commercial agreement TTM sales impact: {0}; FY25: {1}' -f
    ($proTtm.Sales - $ttm.Sales), ($pro25.Sales - $fy25.Sales)
'Historical carve-out less FY25 intersegment seed treatment sales: {0}' -f
    ($fy25.Sales - $historicalSeedTreatmentSales2025)
'Opening gross debt: {0}; net cash including securities: {1}; cash and committed capacity: {2}' -f
    ($openingShortTermDebt + $openingLongTermDebt),
    ($openingCash + $openingMarketableSecurities - $openingShortTermDebt - $openingLongTermDebt),
    ($openingCash + $openingCommittedFacility)
'Estimated latest diluted shares (millions): {0}' -f ($latestCommonShares + $historicalDilution)
'Filed annual SBC pretax expense, FY25/FY24/FY23: {0}' -f ($filedAnnualSbcExpense -join ', ')
$remaining2030 = $originalEidpNotePrincipal[0] - $exchangedEidpPrincipal[0]
$remaining2032 = $originalEidpNotePrincipal[1] - $exchangedEidpPrincipal[1]
$remaining2033 = $originalEidpNotePrincipal[2] - $exchangedEidpPrincipal[2]
'Remaining EIDP notes principal: 2030 {0}; 2032 {1}; 2033 {2}; total long-term principal {3}' -f
    $remaining2030, $remaining2032, $remaining2033,
    ($remaining2030 + $remaining2032 + $remaining2033 + $new2036NotePrincipal + $mediumTermNotePrincipal)
'Discretionary pension contribution: {0}; TTM operating cash less capex and excluding contribution: {1}' -f
    ($discretionaryPensionJune + $discretionaryPensionJuly),
    ($ttm.OperatingCashLessCapex + $discretionaryPensionJune + $discretionaryPensionJuly)
'Remaining manufacturing program cash range: {0} to {1}; organization program cash range: {2} to {3}' -f
    ($manufacturingProgramCashEstimate[0] - $manufacturingProgramCashPaid),
    ($manufacturingProgramCashEstimate[1] - $manufacturingProgramCashPaid),
    ($organizationProgramCashEstimate[0] - $organizationProgramCashPaid),
    ($organizationProgramCashEstimate[1] - $organizationProgramCashPaid)
'FY23 Stoller and Symborg gross consideration: {0}' -f
    ($purchaseConsideration2023[0] + $purchaseConsideration2023[1])
$invested2025 = $capitalInputs2025[0] + $capitalInputs2025[1] + $capitalInputs2025[2] - $capitalInputs2025[3] - $capitalInputs2025[4]
$invested2024 = $capitalInputs2024[0] + $capitalInputs2024[1] + $capitalInputs2024[2] - $capitalInputs2024[3] - $capitalInputs2024[4]
[decimal]$averageInvestedCapital = ($invested2025 + $invested2024) / [decimal]2
'FY25 illustrative after-tax operating return: {0:P2}; average book invested capital: {1}' -f
    ($fy25.OperatingIncome * (1 - $illustrativeTaxRate) / $averageInvestedCapital), $averageInvestedCapital
foreach ($record in $repurchases) {
    '{0}: {1} million shares repurchased for ${2} million at ${3:N2}/share' -f
        $record.Period, $record.Shares, $record.Cash, ($record.Cash / $record.Shares)
}
'Issued share count change from FY22: {0:P2}' -f ($lastIssuedShares / $yearEnd2022IssuedShares - 1)
'Environmental booked gross less indemnification: {0}; current litigation less current indemnification: {1}' -f
    ($environmentalAccrual - $environmentalIndemnity), ($currentLitigation - $litigationCurrentIndemnity)
