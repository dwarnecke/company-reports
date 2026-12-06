# IREN research-stage capital structure, one-off, and peer calculations
# Units: USD millions unless otherwise stated. Inputs are transcribed from cited filings.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Test decimal arithmetic before material calculations.
$test = ([decimal]1.25 + [decimal]2.75) / [decimal]2
if ($test -ne [decimal]2) { throw "Decimal arithmetic test failed" }
"Decimal arithmetic test: (1.25 + 2.75) / 2 = $test"

# September 30, 2026 debt principal by instrument.
$debt = [ordered]@{
    Convertible2030 = [decimal]212
    Convertible2029 = [decimal]233
    Convertible2031 = [decimal]1000
    Convertible2032 = [decimal]1150
    ConvertibleJune2033 = [decimal]1150
    ConvertibleDecember2033 = [decimal]3000
    GPUFinancing20 = [decimal]947
    GPUFinancing30 = [decimal]355
    OtherRecourse = [decimal]14
    NonRecourseDDTL = [decimal]409
    NonRecourseUSPP = [decimal]1571
}
$recourse = $debt.Convertible2030 + $debt.Convertible2029 + $debt.Convertible2031 +
    $debt.Convertible2032 + $debt.ConvertibleJune2033 + $debt.ConvertibleDecember2033 +
    $debt.GPUFinancing20 + $debt.GPUFinancing30 + $debt.OtherRecourse
$nonRecourse = $debt.NonRecourseDDTL + $debt.NonRecourseUSPP
$principal = $recourse + $nonRecourse
$unamortizedIssuanceCosts = [decimal]144
$carryingDebt = $principal - $unamortizedIssuanceCosts
$financeLeases = [decimal]311
$debtIncludingLeases = $carryingDebt + $financeLeases
$unrestrictedCash = [decimal]3522
$restrictedCash = [decimal]2256
$reportedNetDebtIncludingRestricted = $debtIncludingLeases - $unrestrictedCash - $restrictedCash
$economicNetDebtExcludingRestricted = $debtIncludingLeases - $unrestrictedCash

"`nDebt bridge at September 30, 2026"
"Recourse principal=$recourse"
"Non-recourse principal=$nonRecourse"
"Total principal=$principal"
"Less unamortized issuance costs=$unamortizedIssuanceCosts"
"Carrying debt=$carryingDebt"
"Finance leases=$financeLeases"
"Debt including finance leases=$debtIncludingLeases"
"Company net debt after unrestricted and restricted cash=$reportedNetDebtIncludingRestricted"
"Net debt excluding restricted cash from available liquidity=$economicNetDebtExcludingRestricted"

$maturities = [ordered]@{
    RemainderFY2027 = [decimal]723
    FY2028 = [decimal]1059
    FY2029 = [decimal]821
    FY2030 = [decimal]733
    FY2031 = [decimal]274
    Thereafter = [decimal]6431
}
$maturityTotal = ($maturities.Values | Measure-Object -Sum).Sum
"Debt maturity total=$maturityTotal"

# FY2026 capital sources and uses from the cash-flow statement.
$fy26EquityProceeds = [decimal]4743.0
$fy26ConvertibleProceeds = [decimal]6300.0
$fy26GPUFinancingProceeds = [decimal]938.0
$fy26DebtRepayments = [decimal]1641.0
$fy26CappedCallPurchases = [decimal]448.9
$fy26NetBorrowing = $fy26ConvertibleProceeds + $fy26GPUFinancingProceeds - $fy26DebtRepayments
"`nFY2026 selected capital flows"
"Equity proceeds=$fy26EquityProceeds"
"Gross debt proceeds=$($fy26ConvertibleProceeds+$fy26GPUFinancingProceeds)"
"Debt repayments=$fy26DebtRepayments"
"Net borrowing=$fy26NetBorrowing"
"Capped-call purchases=$fy26CappedCallPurchases"

# Share-count expansion since the first year in the five-year history.
$fy22OrdinaryShares = [decimal]53028867
$oct2026OrdinaryShares = [decimal]424357381
$shareMultiple = $oct2026OrdinaryShares / $fy22OrdinaryShares
$shareIncreasePercent = (($oct2026OrdinaryShares / $fy22OrdinaryShares) - [decimal]1) * [decimal]100
"`nOrdinary-share count expansion"
"June 30, 2022 shares=$fy22OrdinaryShares"
"October 30, 2026 shares=$oct2026OrdinaryShares"
"Multiple={0:N2}x; increase={1:N2}%" -f $shareMultiple,$shareIncreasePercent

# One-off and fair-value history. Expense/loss is positive, gain is negative.
$oneOffs = @(
    [pscustomobject]@{FY=2022; Item='Embedded derivative fair-value loss'; Amount=[decimal]390.743},
    [pscustomobject]@{FY=2022; Item='Impairment'; Amount=[decimal]0.167},
    [pscustomobject]@{FY=2022; Item='PPE disposal gain'; Amount=[decimal]-0.012},
    [pscustomobject]@{FY=2022; Item='Capital-raising expense'; Amount=[decimal]4.212},
    [pscustomobject]@{FY=2023; Item='Impairment'; Amount=[decimal]105.172},
    [pscustomobject]@{FY=2023; Item='PPE disposal loss'; Amount=[decimal]6.628},
    [pscustomobject]@{FY=2023; Item='Subsidiary disposal gain'; Amount=[decimal]-3.258},
    [pscustomobject]@{FY=2023; Item='Other asset disposal gain'; Amount=[decimal]-3.117},
    [pscustomobject]@{FY=2024; Item='PPE disposal gain'; Amount=[decimal]-0.043},
    [pscustomobject]@{FY=2024; Item='Realized financial-instrument gain'; Amount=[decimal]-4.121},
    [pscustomobject]@{FY=2024; Item='Unrealized financial-instrument loss'; Amount=[decimal]3.448},
    [pscustomobject]@{FY=2025; Item='Impairment'; Amount=[decimal]7.223},
    [pscustomobject]@{FY=2025; Item='PPE disposal gain'; Amount=[decimal]-4.002},
    [pscustomobject]@{FY=2025; Item='Held-for-sale fair-value loss'; Amount=[decimal]2.160},
    [pscustomobject]@{FY=2025; Item='Realized financial-instrument loss'; Amount=[decimal]4.215},
    [pscustomobject]@{FY=2025; Item='Unrealized financial-instrument gain'; Amount=[decimal]-77.518},
    [pscustomobject]@{FY=2025; Item='Debt extinguishment gain'; Amount=[decimal]-9.093},
    [pscustomobject]@{FY=2026; Item='Impairment'; Amount=[decimal]638.805},
    [pscustomobject]@{FY=2026; Item='PPE disposal loss'; Amount=[decimal]24.908},
    [pscustomobject]@{FY=2026; Item='Held-for-sale fair-value loss'; Amount=[decimal]110.622},
    [pscustomobject]@{FY=2026; Item='Realized financial-instrument loss'; Amount=[decimal]9.269},
    [pscustomobject]@{FY=2026; Item='Unrealized financial-instrument gain'; Amount=[decimal]-558.541},
    [pscustomobject]@{FY=2026; Item='Debt conversion inducement'; Amount=[decimal]111.799},
    [pscustomobject]@{FY=2026; Item='Capped-call transaction costs'; Amount=[decimal]10.900},
    [pscustomobject]@{FY=2026; Item='Acquisition professional fees'; Amount=[decimal]4.200}
)
"`nOne-off and fair-value history (expense/loss positive; gain negative)"
$oneOffs | Format-Table -AutoSize

# Latest-quarter segment/unit comparisons.
$irenQ1AiRevenue = [decimal]200
$irenQ1AiCashCost = [decimal]28
$irenQ1AiGrossProfit = $irenQ1AiRevenue - $irenQ1AiCashCost
$irenQ1AiGrossMargin = $irenQ1AiGrossProfit / $irenQ1AiRevenue

$coreweaveQ3Revenue = [decimal]3661
$coreweaveQ3CostOfRevenue = [decimal]1183
$coreweaveQ3OperatingIncome = [decimal]207
$coreweaveQ3NetLoss = [decimal]-709
$coreweaveQ3GrossSpread = ($coreweaveQ3Revenue-$coreweaveQ3CostOfRevenue)/$coreweaveQ3Revenue

$nebiusQ2Revenue = [decimal]582.3
$nebiusQ2CostOfRevenue = [decimal]133.6
$nebiusQ2DA = [decimal]259.7
$nebiusQ2OperatingLoss = $nebiusQ2Revenue - [decimal]758.2

"`nLatest-quarter segment/peer arithmetic"
"IREN AI Cloud gross profit excluding D&A and site costs=$irenQ1AiGrossProfit; margin={0:N2}%" -f ($irenQ1AiGrossMargin*100)
"CoreWeave Q3 gross spread before separately presented technology/infrastructure and other opex=$($coreweaveQ3Revenue-$coreweaveQ3CostOfRevenue); margin={0:N2}%" -f ($coreweaveQ3GrossSpread*100)
"CoreWeave Q3 operating margin={0:N2}%; net margin={1:N2}%" -f (($coreweaveQ3OperatingIncome/$coreweaveQ3Revenue)*100),(($coreweaveQ3NetLoss/$coreweaveQ3Revenue)*100)
"Nebius Q2 operating loss=$nebiusQ2OperatingLoss; D&A/revenue={0:N2}%" -f (($nebiusQ2DA/$nebiusQ2Revenue)*100)

# Company target intensity; both inputs are rounded company operating targets, not GAAP results.
$targetArr = [decimal]4000
$targetItMw = [decimal]300
$targetArrPerMw = $targetArr / $targetItMw
'IREN >$4bn ARR / 0.3GW IT target implies more than approximately {0:N2} USDm ARR per IT-MW' -f $targetArrPerMw
