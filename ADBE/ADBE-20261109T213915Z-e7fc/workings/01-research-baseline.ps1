# Adobe Inc. (ADBE) research-stage calculations
# Units are USD millions except per-share amounts, shares, and percentages.
# Inputs are transcribed from Adobe's SEC filings; source locators are in the report.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Assert-DecimalEqual([string]$Label, [decimal]$Actual, [decimal]$Expected) {
    if ($Actual -ne $Expected) {
        throw "$Label failed: actual=$Actual expected=$Expected"
    }
}

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [math]::Round([decimal]100 * $Numerator / $Denominator, 2)
}

# Required arithmetic sanity check before the substantive calculations.
$known = [decimal]100 + [decimal]25 - [decimal]10
Assert-DecimalEqual 'Known arithmetic test' $known ([decimal]115)
Write-Output "Known arithmetic test: 100 + 25 - 10 = $known (PASS)"

# TTM = latest FY + current YTD - prior-year YTD.
$ttmInputs = [ordered]@{
    Revenue = @{ FY = [decimal]23769; CurrentYTD = [decimal]19776; PriorYTD = [decimal]17575 }
    NetIncome = @{ FY = [decimal]7130; CurrentYTD = [decimal]5428; PriorYTD = [decimal]5274 }
    DandA = @{ FY = [decimal]818; CurrentYTD = [decimal]582; PriorYTD = [decimal]634 }
    Capex = @{ FY = [decimal]179; CurrentYTD = [decimal]180; PriorYTD = [decimal]145 }
    SBCExpense = @{ FY = [decimal]1942; CurrentYTD = [decimal]1584; PriorYTD = [decimal]1453 }
    NetBorrowing = @{ FY = [decimal](1997-1500); CurrentYTD = [decimal](493-250); PriorYTD = [decimal](1997-1500) }
    AcquisitionCashReinvestment = @{ FY = [decimal]17; CurrentYTD = [decimal]1560; PriorYTD = [decimal]17 }
}

$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $x = $ttmInputs[$line]
    $ttm[$line] = [decimal]$x.FY + [decimal]$x.CurrentYTD - [decimal]$x.PriorYTD
}

Assert-DecimalEqual 'TTM revenue' $ttm.Revenue ([decimal]25970)
Assert-DecimalEqual 'TTM net income' $ttm.NetIncome ([decimal]7284)
Assert-DecimalEqual 'TTM D&A' $ttm.DandA ([decimal]766)
Assert-DecimalEqual 'TTM capex' $ttm.Capex ([decimal]214)
Assert-DecimalEqual 'TTM SBC expense' $ttm.SBCExpense ([decimal]2073)
Assert-DecimalEqual 'TTM net borrowing' $ttm.NetBorrowing ([decimal]243)
Assert-DecimalEqual 'TTM acquisition cash reinvestment' $ttm.AcquisitionCashReinvestment ([decimal]1560)

Write-Output "`nTTM bridge (FY + current YTD - prior YTD):"
foreach ($line in $ttmInputs.Keys) {
    $x = $ttmInputs[$line]
    Write-Output ("{0,-30} {1,8:N0} + {2,8:N0} - {3,8:N0} = {4,8:N0}" -f $line,$x.FY,$x.CurrentYTD,$x.PriorYTD,$ttm[$line])
}

# Working-capital source/(use) is the sum of Adobe's six cash-flow statement lines:
# receivables, prepaid/other assets, payables, accrued/other liabilities, income tax
# payable, and deferred revenue. Owner-cash-flow working-capital investment is its negative.
$wc = [ordered]@{
    FY2021 = @([decimal]-430,[decimal]-475,[decimal]-20,[decimal]162,[decimal]2,[decimal]1053)
    FY2022 = @([decimal]-198,[decimal]-94,[decimal]66,[decimal]7,[decimal]19,[decimal]536)
    FY2023 = @([decimal]-159,[decimal]-818,[decimal]-49,[decimal]146,[decimal]-11,[decimal]536)
    FY2024 = @([decimal]143,[decimal]-616,[decimal]44,[decimal]196,[decimal]68,[decimal]309)
    FY2025 = @([decimal]-275,[decimal]-90,[decimal]64,[decimal]180,[decimal]-45,[decimal]771)
    YTD2026 = @([decimal]278,[decimal]-497,[decimal]67,[decimal]-196,[decimal]3,[decimal]71)
    YTD2025 = @([decimal]-25,[decimal]-157,[decimal]-23,[decimal]-195,[decimal]-11,[decimal]275)
}

$wcSource = [ordered]@{}
$wcInvestment = [ordered]@{}
foreach ($period in $wc.Keys) {
    [decimal]$sum = 0
    foreach ($component in $wc[$period]) { $sum += $component }
    $wcSource[$period] = $sum
    $wcInvestment[$period] = -$sum
}
$ttmWCInvestment = [decimal]$wcInvestment.FY2025 + [decimal]$wcInvestment.YTD2026 - [decimal]$wcInvestment.YTD2025
Assert-DecimalEqual 'TTM working-capital investment' $ttmWCInvestment ([decimal]-467)

Write-Output "`nWorking capital (positive investment is a cash use; negative is a release):"
foreach ($period in $wc.Keys) {
    Write-Output ("{0,-10} CF source/(use)={1,8:N0}; investment={2,8:N0}" -f $period,$wcSource[$period],$wcInvestment[$period])
}
Write-Output ("TTM working-capital investment: -605 + 274 - 136 = {0:N0}" -f $ttmWCInvestment)

# Five-year history.
$history = @(
    [pscustomobject]@{ FY=2021; Revenue=[decimal]15785; GrossProfit=[decimal]13920; OperatingIncome=[decimal]5802; NetIncome=[decimal]4822; DandA=[decimal]788; Capex=[decimal]348; WCInvestment=$wcInvestment.FY2021; SBC=[decimal]1090; DilutedShares=[decimal]481.0; Buybacks=[decimal]3950 },
    [pscustomobject]@{ FY=2022; Revenue=[decimal]17606; GrossProfit=[decimal]15441; OperatingIncome=[decimal]6098; NetIncome=[decimal]4756; DandA=[decimal]856; Capex=[decimal]442; WCInvestment=$wcInvestment.FY2022; SBC=[decimal]1440; DilutedShares=[decimal]470.9; Buybacks=[decimal]6550 },
    [pscustomobject]@{ FY=2023; Revenue=[decimal]19409; GrossProfit=[decimal]17055; OperatingIncome=[decimal]6650; NetIncome=[decimal]5428; DandA=[decimal]872; Capex=[decimal]360; WCInvestment=$wcInvestment.FY2023; SBC=[decimal]1718; DilutedShares=[decimal]459.1; Buybacks=[decimal]4400 },
    [pscustomobject]@{ FY=2024; Revenue=[decimal]21505; GrossProfit=[decimal]19147; OperatingIncome=[decimal]6741; NetIncome=[decimal]5560; DandA=[decimal]857; Capex=[decimal]183; WCInvestment=$wcInvestment.FY2024; SBC=[decimal]1833; DilutedShares=[decimal]449.7; Buybacks=[decimal]9500 },
    [pscustomobject]@{ FY=2025; Revenue=[decimal]23769; GrossProfit=[decimal]21218; OperatingIncome=[decimal]8706; NetIncome=[decimal]7130; DandA=[decimal]818; Capex=[decimal]179; WCInvestment=$wcInvestment.FY2025; SBC=[decimal]1942; DilutedShares=[decimal]427.0; Buybacks=[decimal]11281 }
)

Write-Output "`nFive-year ratios (% of revenue):"
Write-Output 'FY    GrossM  OpM     NetM    D&A     Capex   WC inv  SBC'
foreach ($h in $history) {
    Write-Output ("{0}  {1,6:N2}  {2,6:N2}  {3,6:N2}  {4,6:N2}  {5,6:N2}  {6,6:N2}  {7,6:N2}" -f $h.FY,(Pct $h.GrossProfit $h.Revenue),(Pct $h.OperatingIncome $h.Revenue),(Pct $h.NetIncome $h.Revenue),(Pct $h.DandA $h.Revenue),(Pct $h.Capex $h.Revenue),(Pct $h.WCInvestment $h.Revenue),(Pct $h.SBC $h.Revenue))
}

# Raw owner-cash bridge. This is not normalized for one-offs or taxes. SBC is not added back.
$ownerCashBeforeOtherReinvestment = [decimal]$ttm.NetIncome + [decimal]$ttm.DandA - [decimal]$ttm.Capex - $ttmWCInvestment + [decimal]$ttm.NetBorrowing
$ownerCashAfterAcquisitionCash = $ownerCashBeforeOtherReinvestment - [decimal]$ttm.AcquisitionCashReinvestment
Assert-DecimalEqual 'Unnormalized owner cash before other reinvestment' $ownerCashBeforeOtherReinvestment ([decimal]8546)
Assert-DecimalEqual 'Unnormalized owner cash after acquisition cash' $ownerCashAfterAcquisitionCash ([decimal]6986)
Write-Output "`nRaw owner-cash bridge (not normalized):"
Write-Output ("Net income {0:N0} + D&A {1:N0} - capex {2:N0} - WC investment ({3:N0}) + net borrowing {4:N0} = {5:N0}" -f $ttm.NetIncome,$ttm.DandA,$ttm.Capex,$ttmWCInvestment,$ttm.NetBorrowing,$ownerCashBeforeOtherReinvestment)
Write-Output ("Less disclosed acquisition cash reinvestment {0:N0} = {1:N0}" -f $ttm.AcquisitionCashReinvestment,$ownerCashAfterAcquisitionCash)

# Balance sheet and share-count proxy at the valuation date.
$cashAndEquivalents = [decimal]4359
$shortTermInvestments = [decimal]1280
$liquidFunds = $cashAndEquivalents + $shortTermInvestments
$minimumOperatingCashJudgment = [decimal]3000
$excessLiquidAssets = $liquidFunds - $minimumOperatingCashJudgment
$carryingDebt = [decimal]1597 + [decimal]4766
$netDebtAfterExcessAssets = $carryingDebt - $excessLiquidAssets
$coverShares = [decimal]389.2
$dilutivePotentialShares = [decimal]0.5
$valuationShareProxy = $coverShares + $dilutivePotentialShares
Write-Output "`nBalance sheet and shares:"
Write-Output ("Liquid funds {0:N0}; minimum operating cash judgment {1:N0}; excess liquid assets {2:N0}" -f $liquidFunds,$minimumOperatingCashJudgment,$excessLiquidAssets)
Write-Output ("Carrying debt {0:N0}; net debt after excess assets {1:N0}" -f $carryingDebt,$netDebtAfterExcessAssets)
Write-Output ("Share proxy {0:N1} + {1:N1} = {2:N1} million" -f $coverShares,$dilutivePotentialShares,$valuationShareProxy)

# Aggregate FY2025 reported operating return on invested capital. All cash and
# short-term investments are subtracted; no goodwill or one-off adjustment is made.
$taxRate2025 = [decimal]1604 / [decimal]8734
$nopat2025 = [decimal]8706 * ([decimal]1 - $taxRate2025)
$investedCapital2024 = [decimal]14105 + [decimal](1499+4129) - [decimal](7613+273)
$investedCapital2025 = [decimal]11623 + [decimal]6210 - [decimal](5431+1164)
$averageInvestedCapital = ($investedCapital2024 + $investedCapital2025) / [decimal]2
$reportedROIC = Pct $nopat2025 $averageInvestedCapital
Write-Output "`nFY2025 aggregate reported ROIC diagnostic:"
Write-Output ("Tax rate={0:N2}%; NOPAT={1:N2}; IC FY2024={2:N0}; IC FY2025={3:N0}; average IC={4:N2}; ROIC={5:N2}%" -f (Pct 1604 8734),$nopat2025,$investedCapital2024,$investedCapital2025,$averageInvestedCapital,$reportedROIC)

# Capital allocation totals.
[decimal]$fiveYearBuybacks = 0
foreach ($h in $history) { $fiveYearBuybacks += $h.Buybacks }
$buybacksThroughYTD2026 = $fiveYearBuybacks + [decimal]6821
$dilutedShareReduction2021To2025 = [decimal]100 * ([decimal]481.0 - [decimal]427.0) / [decimal]481.0
Write-Output "`nCapital allocation:"
Write-Output ("FY2021-FY2025 repurchases={0:N0}; plus 9M FY2026={1:N0}; cumulative={2:N0}" -f $fiveYearBuybacks,6821,$buybacksThroughYTD2026)
Write-Output ("FY2021-FY2025 diluted weighted-average share reduction={0:N2}%" -f $dilutedShareReduction2021To2025)

# Mix and unit-economics diagnostics.
$ttmSubscriptionRevenue = [decimal]22904 + [decimal]19196 - [decimal]16915
$fy2025SubscriptionGrossProfit = [decimal]22904 - [decimal]2027
$fy2025DigitalMediaRevenue = [decimal]17649
$fy2025DigitalExperienceRevenue = [decimal]5864
$fy2025PublishingRevenue = [decimal]256
$ytd2026AverageRepurchasePrice = [decimal]6820 / [decimal]26.1
Assert-DecimalEqual 'TTM subscription revenue' $ttmSubscriptionRevenue ([decimal]25185)
Write-Output "`nMix and unit economics:"
Write-Output ("TTM subscription revenue={0:N0}, {1:N2}% of TTM revenue" -f $ttmSubscriptionRevenue,(Pct $ttmSubscriptionRevenue $ttm.Revenue))
Write-Output ("FY2025 subscription gross margin={0:N2}%" -f (Pct $fy2025SubscriptionGrossProfit 22904))
Write-Output ("FY2025 revenue mix: Digital Media={0:N2}%; Digital Experience={1:N2}%; Publishing & Advertising={2:N2}%" -f (Pct $fy2025DigitalMediaRevenue 23769),(Pct $fy2025DigitalExperienceRevenue 23769),(Pct $fy2025PublishingRevenue 23769))
Write-Output ("9M FY2026 average open-market repurchase price={0:N2} per share" -f $ytd2026AverageRepurchasePrice)
