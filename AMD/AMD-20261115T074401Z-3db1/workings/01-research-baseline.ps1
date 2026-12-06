# AMD research-stage baseline calculations. Currency figures are USD millions
# unless the variable name or printed label says otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Ttm([decimal]$fy, [decimal]$currentYtd, [decimal]$priorYtd) {
    return $fy + $currentYtd - $priorYtd
}

function Pct([decimal]$numerator, [decimal]$denominator) {
    return [math]::Round(($numerator / $denominator) * 100, 2)
}

function WorkingCapitalInvestment(
    [decimal]$accountsReceivableChange,
    [decimal]$inventoryChange,
    [decimal]$otherCurrentAssetChange,
    [decimal]$accountsPayableChange,
    [decimal]$accruedLiabilityChange,
    [decimal]$relatedReceivableChange = 0,
    [decimal]$relatedPayableChange = 0
) {
    # Cash-flow statement signs are used. Investment is the negative of their sum.
    return -($accountsReceivableChange + $inventoryChange + $otherCurrentAssetChange +
        $accountsPayableChange + $accruedLiabilityChange +
        $relatedReceivableChange + $relatedPayableChange)
}

# Small known arithmetic test required by the analytical policy.
$arithmeticTest = [decimal]2 + [decimal]3
if ($arithmeticTest -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

# Latest fiscal year (FY2025), current YTD (nine months ended 2026-09-26), and
# comparable prior YTD (nine months ended 2025-09-27).
$baseline = [ordered]@{
    Revenue =                  @([decimal]34639, [decimal]35166, [decimal]24369)
    NetIncome =                @([decimal]4335,  [decimal]6108,  [decimal]2824)
    NetIncomeContinuing =      @([decimal]4269,  [decimal]6105,  [decimal]2649)
    DepreciationAmortization = @([decimal]3004,  [decimal]2295,  [decimal]2253)
    CapitalExpenditures =      @([decimal]1012,  [decimal]1845,  [decimal]782)
    WorkingCapitalInvestment = @([decimal]2378,  [decimal]3631,  [decimal]1845)
    StockCompensation =        @([decimal]1638,  [decimal]1513,  [decimal]1152)
    ResearchAndDevelopment =   @([decimal]8091,  [decimal]7728,  [decimal]5761)
    OperatingIncome =          @([decimal]3694,  [decimal]6298,  [decimal]1942)
    GrossProfit =              @([decimal]17152, [decimal]18829, [decimal]11575)
}

$ttm = [ordered]@{}
foreach ($line in $baseline.Keys) {
    $v = $baseline[$line]
    $ttm[$line] = Ttm $v[0] $v[1] $v[2]
}

# Recheck working-capital investment directly from the cash-flow statement lines.
$wc2025 = WorkingCapitalInvestment -121 -2189 -11 410 -467
$wc2026Ytd = WorkingCapitalInvestment -2894 -3543 -2061 4483 384
$wc2025Ytd = WorkingCapitalInvestment -7 -1579 -259 998 -998
if ($wc2025 -ne $baseline.WorkingCapitalInvestment[0] -or
    $wc2026Ytd -ne $baseline.WorkingCapitalInvestment[1] -or
    $wc2025Ytd -ne $baseline.WorkingCapitalInvestment[2]) {
    throw 'Working-capital recheck failed.'
}

# Five-year filed history. D&A includes acquired-intangible amortization.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]16434; GrossProfit=[decimal]7929; OperatingIncome=[decimal]3648; NetIncome=[decimal]3162; DandA=[decimal]407;  Capex=[decimal]301;  WcInvestment=[decimal]774;  Sbc=[decimal]379;  RAndD=[decimal]2845 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]23601; GrossProfit=[decimal]10603;OperatingIncome=[decimal]1264; NetIncome=[decimal]1320; DandA=[decimal]4174; Capex=[decimal]450;  WcInvestment=[decimal]1846; Sbc=[decimal]1081; RAndD=[decimal]5005 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]22680; GrossProfit=[decimal]10460;OperatingIncome=[decimal]401;  NetIncome=[decimal]854;  DandA=[decimal]3453; Capex=[decimal]546;  WcInvestment=[decimal]3049; Sbc=[decimal]1384; RAndD=[decimal]5872 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]25785; GrossProfit=[decimal]12725;OperatingIncome=[decimal]1900; NetIncome=[decimal]1641; DandA=[decimal]3064; Capex=[decimal]636;  WcInvestment=[decimal]2098; Sbc=[decimal]1407; RAndD=[decimal]6456 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]34639; GrossProfit=[decimal]17152;OperatingIncome=[decimal]3694; NetIncome=[decimal]4335; DandA=[decimal]3004; Capex=[decimal]1012; WcInvestment=[decimal]2378; Sbc=[decimal]1638; RAndD=[decimal]8091 }
)

$segments = @(
    [pscustomobject]@{ Segment='Data Center';      Revenue2025=[decimal]16635; Revenue2024=[decimal]12579; OperatingIncome2025=[decimal]3603;  OperatingIncome2024=[decimal]3482 },
    [pscustomobject]@{ Segment='Client and Gaming';Revenue2025=[decimal]14550; Revenue2024=[decimal]9649;  OperatingIncome2025=[decimal]2855;  OperatingIncome2024=[decimal]1187 },
    [pscustomobject]@{ Segment='Embedded';         Revenue2025=[decimal]3454;  Revenue2024=[decimal]3557;  OperatingIncome2025=[decimal]1243;  OperatingIncome2024=[decimal]1421 },
    [pscustomobject]@{ Segment='All Other';        Revenue2025=[decimal]0;     Revenue2024=[decimal]0;     OperatingIncome2025=[decimal]-4007; OperatingIncome2024=[decimal]-4190 }
)

# Reported owner-cash-flow bridge. This is deliberately not normalized here.
$debtProceedsTtm = Ttm 2441 4726 2441
$debtRepaymentsTtm = Ttm 950 875 950
$netBorrowingTtm = $debtProceedsTtm - $debtRepaymentsTtm
$reportedOwnerCashFlowBeforeOtherReinvestment = $ttm.NetIncome + $ttm.DepreciationAmortization -
    $ttm.CapitalExpenditures - $ttm.WorkingCapitalInvestment + $netBorrowingTtm
$longTermInvestmentPurchasesTtm = Ttm 502 1082 432
$cashAcquisitionsTtm = Ttm 1760 129 1716
$reportedOwnerCashFlowAfterIdentifiedOtherReinvestment =
    $reportedOwnerCashFlowBeforeOtherReinvestment - $longTermInvestmentPurchasesTtm - $cashAcquisitionsTtm

# Balance-sheet and share-count calculations at 2026-09-26 unless noted.
$cash = [decimal]7404
$shortTermInvestments = [decimal]8372
$liquidAssets = $cash + $shortTermInvestments
$minimumOperatingLiquidity = [decimal]9000 # Judgment; explained in the report.
$excessLiquidAssets = $liquidAssets - $minimumOperatingLiquidity
$debtPrincipal = [decimal]7125
$coverSharesMillions = [decimal]1640.087251 # 1,640,087,251 on 2026-10-28.
$incrementalEmployeeAwardsMillions = [decimal]25 # Q3 2026 diluted EPS denominator.
$dilutedShareProxyMillions = $coverSharesMillions + $incrementalEmployeeAwardsMillions
$maximumCustomerWarrantSharesMillions = [decimal]320
$maximumContractualFullyDilutedProxyMillions = $dilutedShareProxyMillions + $maximumCustomerWarrantSharesMillions

Write-Output "Decimal arithmetic test: 2 + 3 = $arithmeticTest"
Write-Output ''
Write-Output 'Baseline (USD millions)'
Write-Output ('{0,-30} {1,12} {2,12} {3,12} {4,12}' -f 'Line','FY2025','9M2026','9M2025','TTM')
foreach ($line in $baseline.Keys) {
    $v = $baseline[$line]
    Write-Output ('{0,-30} {1,12:N0} {2,12:N0} {3,12:N0} {4,12:N0}' -f $line,$v[0],$v[1],$v[2],$ttm[$line])
}

Write-Output ''
Write-Output 'Working-capital direct recheck (USD millions of investment)'
Write-Output "FY2025=$wc2025; 9M2026=$wc2026Ytd; 9M2025=$wc2025Ytd; TTM=$(Ttm $wc2025 $wc2026Ytd $wc2025Ytd)"

Write-Output ''
Write-Output 'Five-year ratios'
Write-Output ('{0,6} {1,9} {2,9} {3,9} {4,9} {5,9} {6,9} {7,9} {8,9}' -f 'Year','Gross%','Op%','Net%','D&A%','Capex%','WC inv%','SBC%','R&D%')
foreach ($h in $history) {
    Write-Output ('{0,6} {1,9:N2} {2,9:N2} {3,9:N2} {4,9:N2} {5,9:N2} {6,9:N2} {7,9:N2} {8,9:N2}' -f
        $h.Year,(Pct $h.GrossProfit $h.Revenue),(Pct $h.OperatingIncome $h.Revenue),
        (Pct $h.NetIncome $h.Revenue),(Pct $h.DandA $h.Revenue),(Pct $h.Capex $h.Revenue),
        (Pct $h.WcInvestment $h.Revenue),(Pct $h.Sbc $h.Revenue),(Pct $h.RAndD $h.Revenue))
}
Write-Output ('{0,6} {1,9:N2} {2,9:N2} {3,9:N2} {4,9:N2} {5,9:N2} {6,9:N2} {7,9:N2} {8,9:N2}' -f
    'TTM',(Pct $ttm.GrossProfit $ttm.Revenue),(Pct $ttm.OperatingIncome $ttm.Revenue),
    (Pct $ttm.NetIncome $ttm.Revenue),(Pct $ttm.DepreciationAmortization $ttm.Revenue),
    (Pct $ttm.CapitalExpenditures $ttm.Revenue),(Pct $ttm.WorkingCapitalInvestment $ttm.Revenue),
    (Pct $ttm.StockCompensation $ttm.Revenue),(Pct $ttm.ResearchAndDevelopment $ttm.Revenue))

Write-Output ''
Write-Output 'Segment operating margins'
Write-Output ('{0,-20} {1,12} {2,12}' -f 'Segment','FY2025 %','FY2024 %')
foreach ($s in $segments) {
    if ($s.Revenue2025 -eq 0) {
        Write-Output ('{0,-20} {1,12} {2,12}' -f $s.Segment,'n/m','n/m')
    } else {
        Write-Output ('{0,-20} {1,12:N2} {2,12:N2}' -f $s.Segment,
            (Pct $s.OperatingIncome2025 $s.Revenue2025),(Pct $s.OperatingIncome2024 $s.Revenue2024))
    }
}

Write-Output ''
Write-Output 'Reported owner-cash-flow bridge (USD millions; not normalized)'
Write-Output "Net income=$($ttm.NetIncome)"
Write-Output "Plus D&A=$($ttm.DepreciationAmortization)"
Write-Output "Less capex=$($ttm.CapitalExpenditures)"
Write-Output "Less working-capital investment=$($ttm.WorkingCapitalInvestment)"
Write-Output "Plus net borrowing=$netBorrowingTtm (proceeds $debtProceedsTtm less repayments $debtRepaymentsTtm)"
Write-Output "Owner cash flow before other identified reinvestment=$reportedOwnerCashFlowBeforeOtherReinvestment"
Write-Output "Less long-term investment purchases=$longTermInvestmentPurchasesTtm"
Write-Output "Less cash acquisitions=$cashAcquisitionsTtm"
Write-Output "Owner cash flow after identified other reinvestment=$reportedOwnerCashFlowAfterIdentifiedOtherReinvestment"

Write-Output ''
Write-Output 'Balance sheet and shares'
Write-Output "Cash + short-term investments=$liquidAssets"
Write-Output "Minimum operating liquidity judgment=$minimumOperatingLiquidity"
Write-Output "Excess liquid assets=$excessLiquidAssets"
Write-Output "Debt principal=$debtPrincipal"
Write-Output "Cover shares (millions)=$coverSharesMillions"
Write-Output "Diluted-share proxy (millions)=$dilutedShareProxyMillions"
Write-Output "Maximum customer-warrant shares (millions)=$maximumCustomerWarrantSharesMillions"
Write-Output "Maximum contractual fully diluted proxy (millions)=$maximumContractualFullyDilutedProxyMillions"
Write-Output "Warrant maximum as % of diluted proxy=$(Pct $maximumCustomerWarrantSharesMillions $dilutedShareProxyMillions)%"
