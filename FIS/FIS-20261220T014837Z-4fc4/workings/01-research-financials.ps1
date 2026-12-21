# USD millions except shares, rates, and ratios. FIS FY2025 10-K and Q3 2026 10-Q.
# For each bridge the order is FY2025, FY2024, FY2023, 9M2026, 9M2025.
$Inputs = [ordered]@{
    'Revenue'                              = @(10677, 10127, 9831, 10126, 7865)
    'Operating income'                     = @(1741, 1709, 1447, 1590, 1212)
    'Net income attributable to FIS'       = @(382, 1450, -6655, 2954, -128)
    'Discontinued income attributable'     = @(0, 663, -7157, 0, 0)
    'Equity-method result, net of tax'      = @(-526, -145, 0, 2214, -692)
    'D&A, cash-flow statement'             = @(1883, 1737, 1744, 1969, 1415)
    'Purchase accounting amortization'     = @(668, 675, 696, 931, 517)
    'Cash additions to property'           = @(154, 97, 115, 142, 135)
    'Cash additions to software'           = @(835, 720, 665, 657, 530)
    'Funded capex, noncash on purchase'      = @(185, 187, 53, 287, 141)
    'Trade and other receivables'          = @(-246, -94, 341, -76, 59)
    'Related-party receivables'            = @(44, -84, 0, 39, 50)
    'Prepaid and other assets'             = @(-135, -205, -155, -169, -1)
    'Deferred revenue'                     = @(64, 31, 29, -88, -37)
    'Payables, accruals and other'          = @(218, 72, 91, -238, -101)
    'Deferred contract cost investment'    = @(469, 509, 418, 292, 304)
    'Settlement cash contribution'         = @(14, 2, -3, 3, 4)
    'Stock compensation'                   = @(181, 186, 120, 146, 136)
    'Cash paid for acquisitions'           = @(573, 514, 202, 7859, 574)
    'Operating asset impairments'          = @(18, 52, 113, 104, 4)
    'Acquisition, integration and other'   = @(689, 624, 482, 532, 503)
    'Indirect Worldpay support'             = @(0, 14, 167, 0, 0)
    'Operating cash flow, continuing'       = @(2608, 2175, 2078, 2183, 1850)
    'Interest expense, net'                = @(367, 250, 621, 596, 279)
    'Cash interest paid'                   = @(401, 396, 696, 619, 334)
    'Investing-class interest coupons'     = @(112, 122, 28, 87, 87)
    'Provision for income taxes'           = @(265, 362, 157, 260, 179)
    'Pretax income before equity method'   = @(1176, 1297, 662, 1002, 745)
    'Reported adjusted EBITDA'             = @(4331, 4136, 3952, 4195, 3134)
}
$Capital = [ordered]@{
    '2023' = @{ Equity = 19099; Debt = 19078; Cash = 440; Worldpay = 17243 }
    '2024' = @{ Equity = 15700; Debt = 11290; Cash = 834; Worldpay = 3858 }
    '2025' = @{ Equity = 13902; Debt = 13082; Cash = 599; Worldpay = 3681 }
    'TTM'  = @{ Equity = 16231; Debt = 20769; Cash = 740; Worldpay = 0 }
}
$LoansDue = @(38, 1710, 4301, 3457, 1729, 5904)
$RevolverCommitments = 7000
$RevolverDrawn = 83
$CommercialPaper = 3904
$RestrictedCash = 25
$CovenantCashCap = 600
$StandardCovenant = 3.75
$SeptemberElectionCovenant = 4.25
$AdjustedEbitdaPF2025 = 5431
$AdjustedEbitdaPF2025FirstNine = @(1213, 1312, 1408)
$LatestBasicShares = 515.470244
$LastQuarterCommonEquivalents = 1
$SharesHistory = @(591, 555, 525, 517)
$Buybacks = @(510, 4017, 1289, 92)
$IssuerEnterprisePrice = 13500
$IssuerTaxAssetsManagementNPV = 1500
$IssuerAdjEbitda2025 = 1100
$IssuerCashCapex2025 = 165.293
$IssuerCashCapexFinanced = 84.7

function Sum-Series($Names) {
    @(for ($Index = 0; $Index -lt 5; $Index++) {
        ($Names | ForEach-Object { $Inputs[$_][$Index] } | Measure-Object -Sum).Sum
    })
}

$Inputs['Cash capex'] = Sum-Series @('Cash additions to property', 'Cash additions to software')
$Inputs['Economic capex'] = Sum-Series @('Cash capex', 'Funded capex, noncash on purchase')
$Inputs['Working-capital investment'] = @(Sum-Series @('Trade and other receivables', 'Related-party receivables', 'Prepaid and other assets', 'Deferred revenue', 'Payables, accruals and other') | ForEach-Object { -$_ })
$Inputs['Cash interest with investing coupons'] = Sum-Series @('Cash interest paid', 'Investing-class interest coupons')

$Trailing = @{}
$Rows = foreach ($Entry in $Inputs.GetEnumerator()) {
    $V = $Entry.Value
    $Trailing[$Entry.Key] = $V[0] + $V[3] - $V[4]
    [pscustomobject]@{ Line = $Entry.Key; TTM = $Trailing[$Entry.Key]; FY2025 = $V[0]; FY2024 = $V[1]; FY2023 = $V[2]; NineM2026 = $V[3]; NineM2025 = $V[4] }
}
$Rows | Format-Table -AutoSize

foreach ($Period in $Capital.Keys) {
    $B = $Capital[$Period]
    $OperatingCapital = $B.Equity + $B.Debt - $B.Cash - $B.Worldpay
    if ($Period -eq 'TTM') {
        $Ebit = $Trailing['Operating income']
        $TaxRate = $Trailing['Provision for income taxes'] / $Trailing['Pretax income before equity method']
    } else {
        $Index = 2025 - [int]$Period
        $Ebit = $Inputs['Operating income'][$Index]
        $TaxRate = $Inputs['Provision for income taxes'][$Index] / $Inputs['Pretax income before equity method'][$Index]
    }
    '{0} ending operating capital {1:N0}, tax rate {2:P2}, NOPAT {3:N0}, ending-capital return {4:P2}' -f $Period,$OperatingCapital,$TaxRate,($Ebit*(1-$TaxRate)),($Ebit*(1-$TaxRate)/$OperatingCapital)
}

$FreeRevolver = $RevolverCommitments - $RevolverDrawn - $CommercialPaper
$Cash = $Capital.TTM.Cash
$Debt = $Capital.TTM.Debt
$FullyCombinedEbitda = $AdjustedEbitdaPF2025 + $Inputs['Reported adjusted EBITDA'][3] - ($AdjustedEbitdaPF2025FirstNine | Measure-Object -Sum).Sum
$CovenantApproxDebt = $Debt - [math]::Min($Cash, $CovenantCashCap)
'FIS diluted share proxy, millions {0:N3}. Period diluted averages {1}. Buybacks at cost {2}.' -f ($LatestBasicShares + $LastQuarterCommonEquivalents),($SharesHistory -join ', '),($Buybacks -join ', ')
'Unused revolver {0:N0}, liquidity {1:N0}, restricted cash {2:N0}, net carrying debt {3:N0}' -f $FreeRevolver,($Cash + $FreeRevolver),$RestrictedCash,($Debt-$Cash)
'Long-term maturity principal {0:N0}. 2028-29 principal {1:N0}. 2027 term principal / available liquidity {2:P1}.' -f (($LoansDue | Measure-Object -Sum).Sum),($LoansDue[2]+$LoansDue[3]),($LoansDue[1]/($Cash+$FreeRevolver))
'Net carrying debt / reported adjusted EBITDA {0:N2}x. Covenant proxy {1:N2}x on {2:N0} combined EBITDA. EBITDA buffer to standard limit {3:P1} and to election limit {4:P1}.' -f (($Debt-$Cash)/$Trailing['Reported adjusted EBITDA']),($CovenantApproxDebt/$FullyCombinedEbitda),$FullyCombinedEbitda,(1-$CovenantApproxDebt/$StandardCovenant/$FullyCombinedEbitda),(1-$CovenantApproxDebt/$SeptemberElectionCovenant/$FullyCombinedEbitda)
'EBIT / net interest {0:N2}x, EBIT / cash interest plus swap coupons {1:N2}x, and (cash operations less cash capex) {2:N0}.' -f ($Trailing['Operating income']/$Trailing['Interest expense, net']),($Trailing['Operating income']/$Trailing['Cash interest with investing coupons']),($Trailing['Operating cash flow, continuing']-$Trailing['Cash capex'])
'Issuer price / prior EBITDA {0:N2}x gross, {1:N2}x tax-adjusted. Pre-tax EBITDA less cash and financed capex yield {2:P1} on tax-adjusted price.' -f ($IssuerEnterprisePrice/$IssuerAdjEbitda2025),(($IssuerEnterprisePrice-$IssuerTaxAssetsManagementNPV)/$IssuerAdjEbitda2025),(($IssuerAdjEbitda2025-$IssuerCashCapex2025-$IssuerCashCapexFinanced)/($IssuerEnterprisePrice-$IssuerTaxAssetsManagementNPV))
