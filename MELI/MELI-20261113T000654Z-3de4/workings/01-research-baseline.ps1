$ErrorActionPreference = 'Stop'

# MercadoLibre research-stage calculation workbook.
# Monetary inputs are USD millions except per-share/unit figures and share counts.

function D([object]$x) { return [decimal]$x }
function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return 'n/a' }
    return ('{0:N2}%' -f (($numerator / $denominator) * 100))
}
function Num([decimal]$x) { return ('{0:N3}' -f $x) }

# Known-value arithmetic check required by the analytical policy.
$known = (D 100) + (D 25) - (D 10)
if ($known -ne (D 115)) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal arithmetic check: 100 + 25 - 10 = $known (PASS)"

$fy2025 = [ordered]@{
    Revenue = D 28893; NetIncome = D 1997; DA = D 818; Capex = D 1327
    Receivables = D -1508; Inventory = D -235; OtherAssets = D -491
    PayablesAccrued = D 1487; CustomerFunds = D 5341; CardPayable = D 1592
    OtherLiabilities = D 145; LeaseLiabilities = D -408
    LoanBookInvestment = D 6659; LoanProceeds = D 44050; LoanRepayments = D 41088
}
$ytd2026 = [ordered]@{
    Revenue = D 29764; NetIncome = D 1331; DA = D 844; Capex = D 1215
    Receivables = D -2173; Inventory = D -444; OtherAssets = D -434
    PayablesAccrued = D 1612; CustomerFunds = D 3816; CardPayable = D 1648
    OtherLiabilities = D -33; LeaseLiabilities = D -403
    LoanBookInvestment = D 6212; LoanProceeds = D 55676; LoanRepayments = D 51816
}
$ytd2025 = [ordered]@{
    Revenue = D 20134; NetIncome = D 1438; DA = D 580; Capex = D 900
    Receivables = D -1103; Inventory = D -187; OtherAssets = D -234
    PayablesAccrued = D 718; CustomerFunds = D 2607; CardPayable = D 766
    OtherLiabilities = D 256; LeaseLiabilities = D -276
    LoanBookInvestment = D 4586; LoanProceeds = D 30703; LoanRepayments = D 29140
}

function CashWorkingCapital([System.Collections.IDictionary]$p) {
    return $p.Receivables + $p.Inventory + $p.OtherAssets + $p.PayablesAccrued +
        $p.CustomerFunds + $p.CardPayable + $p.OtherLiabilities + $p.LeaseLiabilities
}
function CoreCashWorkingCapital([System.Collections.IDictionary]$p) {
    return $p.Receivables + $p.Inventory + $p.OtherAssets + $p.PayablesAccrued + $p.OtherLiabilities
}
function PaymentFloatCash([System.Collections.IDictionary]$p) {
    return $p.CustomerFunds + $p.CardPayable
}

$ttm = [ordered]@{}
foreach ($line in @('Revenue','NetIncome','DA','Capex','LoanBookInvestment')) {
    $ttm[$line] = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line]
}
$wcFY = CashWorkingCapital $fy2025
$wc26 = CashWorkingCapital $ytd2026
$wc25 = CashWorkingCapital $ytd2025
$coreFY = CoreCashWorkingCapital $fy2025
$core26 = CoreCashWorkingCapital $ytd2026
$core25 = CoreCashWorkingCapital $ytd2025
$floatFY = PaymentFloatCash $fy2025
$float26 = PaymentFloatCash $ytd2026
$float25 = PaymentFloatCash $ytd2025
$leaseTTM = $fy2025.LeaseLiabilities + $ytd2026.LeaseLiabilities - $ytd2025.LeaseLiabilities
$netBorrowFY = $fy2025.LoanProceeds - $fy2025.LoanRepayments
$netBorrow26 = $ytd2026.LoanProceeds - $ytd2026.LoanRepayments
$netBorrow25 = $ytd2025.LoanProceeds - $ytd2025.LoanRepayments

Write-Output "`nTTM bridge (FY2025 + 9M2026 - 9M2025; USDm)"
Write-Output ('Line                      FY2025      9M2026      9M2025          TTM')
foreach ($line in @('Revenue','NetIncome','DA','Capex','LoanBookInvestment')) {
    Write-Output ('{0,-24}{1,12:N0}{2,12:N0}{3,12:N0}{4,13:N0}' -f $line,$fy2025[$line],$ytd2026[$line],$ytd2025[$line],$ttm[$line])
}
Write-Output ('{0,-24}{1,12:N0}{2,12:N0}{3,12:N0}{4,13:N0}' -f 'WC cash effect',$wcFY,$wc26,$wc25,($wcFY+$wc26-$wc25))
Write-Output ('{0,-24}{1,12:N0}{2,12:N0}{3,12:N0}{4,13:N0}' -f 'WC investment (sign flip)',(-$wcFY),(-$wc26),(-$wc25),(-($wcFY+$wc26-$wc25)))
Write-Output ('{0,-24}{1,12:N0}{2,12:N0}{3,12:N0}{4,13:N0}' -f 'Core WC investment',(-$coreFY),(-$core26),(-$core25),(-($coreFY+$core26-$core25)))
Write-Output ('{0,-24}{1,12:N0}{2,12:N0}{3,12:N0}{4,13:N0}' -f 'Payment-float source',$floatFY,$float26,$float25,($floatFY+$float26-$float25))
Write-Output ('{0,-24}{1,12:N0}{2,12:N0}{3,12:N0}{4,13:N0}' -f 'Lease-liability effect',$fy2025.LeaseLiabilities,$ytd2026.LeaseLiabilities,$ytd2025.LeaseLiabilities,$leaseTTM)
Write-Output ('{0,-24}{1,12:N0}{2,12:N0}{3,12:N0}{4,13:N0}' -f 'Net loan borrowing',$netBorrowFY,$netBorrow26,$netBorrow25,($netBorrowFY+$netBorrow26-$netBorrow25))

$history = @(
    [pscustomobject]@{Year=2021; Revenue=D 7069; GrossProfit=D 3005; OpIncome=D 441; NetIncome=D 83; DA=D 204; Capex=D 630; WCCash=D -1; CoreWCCash=D -1118; SBCProxy=D 1; LoanInvest=D 1348; Borrow=D 2480; Buyback=D 486},
    [pscustomobject]@{Year=2022; Revenue=D 10537; GrossProfit=D 5163; OpIncome=D 1034; NetIncome=D 482; DA=D 403; Capex=D 455; WCCash=D 411; CoreWCCash=D -761; SBCProxy=D 1; LoanInvest=D 1701; Borrow=D 1084; Buyback=D 148},
    [pscustomobject]@{Year=2023; Revenue=D 15107; GrossProfit=D 7590; OpIncome=D 2207; NetIncome=D 987; DA=D 524; Capex=D 509; WCCash=D 1795; CoreWCCash=D -232; SBCProxy=D 1; LoanInvest=D 2047; Borrow=D 122; Buyback=D 356},
    [pscustomobject]@{Year=2024; Revenue=D 20777; GrossProfit=D 9577; OpIncome=D 2631; NetIncome=D 1911; DA=D 617; Capex=D 860; WCCash=D 3191; CoreWCCash=D -1438; SBCProxy=D 0; LoanInvest=D 4688; Borrow=D 2011; Buyback=D 1},
    [pscustomobject]@{Year=2025; Revenue=D 28893; GrossProfit=D 12858; OpIncome=D 3201; NetIncome=D 1997; DA=D 818; Capex=D 1327; WCCash=D 5923; CoreWCCash=D -602; SBCProxy=D 1; LoanInvest=D 6659; Borrow=D 2962; Buyback=D 1}
)
Write-Output "`nFive-year history and ratios (USDm)"
Write-Output 'Year Revenue Gross% Op% Net% Capex% D&A% Total-WC-invest% Core-WC-invest% SBC%'
foreach ($h in $history) {
    Write-Output ('{0} {1,7:N0} {2,7} {3,7} {4,7} {5,7} {6,7} {7,16} {8,15} {9,10}' -f
        $h.Year,$h.Revenue,(Pct $h.GrossProfit $h.Revenue),(Pct $h.OpIncome $h.Revenue),
        (Pct $h.NetIncome $h.Revenue),(Pct $h.Capex $h.Revenue),(Pct $h.DA $h.Revenue),
        (Pct (-$h.WCCash) $h.Revenue),(Pct (-$h.CoreWCCash) $h.Revenue),(Pct $h.SBCProxy $h.Revenue))
}

$segments = @(
    [pscustomobject]@{Segment='Brazil'; Rev25=D 15201; Rev24=D 11406; Profit25=D 2075; Profit24=D 2286},
    [pscustomobject]@{Segment='Mexico'; Rev25=D 6475; Rev24=D 4664; Profit25=D 1171; Profit24=D 854},
    [pscustomobject]@{Segment='Argentina'; Rev25=D 5962; Rev24=D 3818; Profit25=D 2481; Profit24=D 1675},
    [pscustomobject]@{Segment='Other countries'; Rev25=D 1255; Rev24=D 889; Profit25=D 176; Profit24=D 117},
    [pscustomobject]@{Segment='Unallocated/indirect'; Rev25=D 0; Rev24=D 0; Profit25=D -2702; Profit24=D -2301}
)
Write-Output "`nReportable segment reconciliation (USDm; profit is direct contribution except reconciliation line)"
Write-Output 'Segment                  Revenue25 Revenue24 Profit25 Profit24'
foreach ($s in $segments) {
    Write-Output ('{0,-25}{1,9:N0}{2,10:N0}{3,9:N0}{4,9:N0}' -f $s.Segment,$s.Rev25,$s.Rev24,$s.Profit25,$s.Profit24)
}
$segmentProfit25 = ($segments | ForEach-Object { $_.Profit25 } | Measure-Object -Sum).Sum
$segmentProfit24 = ($segments | ForEach-Object { $_.Profit24 } | Measure-Object -Sum).Sum
Write-Output "Reconciled operating income: 2025=$segmentProfit25; 2024=$segmentProfit24"

$units = @(
    [pscustomobject]@{Year=2023; CommerceRev=D 8201; FintechRev=D 6906; GMV=D 44749; TPV=D 146904; Items=D 1405; Buyers=D 85},
    [pscustomobject]@{Year=2024; CommerceRev=D 12159; FintechRev=D 8618; GMV=D 51467; TPV=D 197622; Items=D 1789; Buyers=D 100},
    [pscustomobject]@{Year=2025; CommerceRev=D 16294; FintechRev=D 12599; GMV=D 65037; TPV=D 277823; Items=D 2429; Buyers=D 121}
)
Write-Output "`nOperating-unit diagnostics"
Write-Output 'Year CommerceRev/GMV FintechRev/TPV GMV/item CommerceRev/item GMV/buyer'
foreach ($u in $units) {
    Write-Output ('{0} {1,15} {2,14} {3,10:N2} {4,16:N2} {5,11:N2}' -f
        $u.Year,(Pct $u.CommerceRev $u.GMV),(Pct $u.FintechRev $u.TPV),
        ($u.GMV/$u.Items),($u.CommerceRev/$u.Items),($u.GMV/$u.Buyers))
}

$equity2023 = D 3071
$equity2024 = D 4351
$equity2025 = D 6748
$roe2024 = (D 1911) / (($equity2023 + $equity2024) / (D 2))
$roe2025 = (D 1997) / (($equity2024 + $equity2025) / (D 2))
Write-Output "`nReturn and allocation diagnostics"
Write-Output ('2024 ROE = {0:N2}%; 2025 ROE = {1:N2}% (net income / average equity; not ROIC)' -f ($roe2024*100),($roe2025*100))
Write-Output ('2021-2025 capex={0:N0}; loan-book investment={1:N0}; net loan borrowing={2:N0}; buybacks={3:N0}' -f
    (($history | Measure-Object Capex -Sum).Sum),
    (($history | Measure-Object LoanInvest -Sum).Sum),
    (($history | Measure-Object Borrow -Sum).Sum),
    (($history | Measure-Object Buyback -Sum).Sum))

$availableCash = (D 4010) + (D 2740) + (D 1376)
$minimumOperatingCash = D 3500
$excessCash = $availableCash - $minimumOperatingCash
$coverShares = D 50696802
$incrementalRSUs = D 112
$pointDilutedShares = $coverShares + $incrementalRSUs
Write-Output "`nBalance-sheet and share diagnostics"
Write-Output "Available cash/investments = 4,010 + 2,740 + 1,376 = $availableCash"
Write-Output "Judgmental minimum operating balance = $minimumOperatingCash; derived gross excess = $excessCash"
Write-Output "Point diluted shares = $coverShares + $incrementalRSUs = $pointDilutedShares"

# Discrete/non-recurring items that require period bridging.
$digitalImpairment2022 = (D 21) - (D 9) # cumulative impairment at 2022 less 2021
$ttmDigitalAssetResult = (D -10) + (D 0) - (D -13) # CF adjustment: negative=gain, positive=loss
$ttmLoanSaleGains = (D 2) + (D 28) - (D 1)
$recastRevenue2023 = (D 15107) - (D 14473)
$recastOperatingIncome2023 = (D 2207) - (D 1823)
Write-Output "`nDiscrete-item and recast diagnostics (USDm)"
Write-Output "2022 digital-asset impairment expense = cumulative 21 - cumulative 9 = $digitalImpairment2022"
Write-Output "TTM digital-asset CF adjustment = -10 + 0 - (-13) = $ttmDigitalAssetResult (positive means a loss)"
Write-Output "TTM loan-sale gains = 2 + 28 - 1 = $ttmLoanSaleGains"
Write-Output "2023 presentation recast: revenue +$recastRevenue2023; operating income +$recastOperatingIncome2023; net income unchanged"
