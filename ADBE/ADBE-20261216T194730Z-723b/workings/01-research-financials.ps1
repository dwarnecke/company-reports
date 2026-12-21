# Adobe fiscal 2024–2026 baseline. All monetary inputs are USD millions.
# FY2026 sources: December 9 8-K ex. 99.1 and August 28 10-Q, Item 1.
# FY2024–25 sources: FY2025 10-K, Item 8. Buybacks: Note 14 and Q4 FY26 script p. 19.
[decimal]$knownDiscountFactor = 1.10
$knownDiscountFactor *= [decimal]1.10
if ([decimal]121 / $knownDiscountFactor -ne [decimal]100) { throw 'Decimal arithmetic check failed.' }

[decimal[]]$priorWcCash25 = -275,-90,64,180,-45,771
[decimal[]]$priorWcCash24 = 143,-616,44,196,68,309
[decimal[]]$nineMonthWcCash26 = 278,-497,67,-196,3,71
[decimal[]]$quarterWcCash26 = 235,-129
[decimal]$cash26 = 4726
[decimal]$shortInvestments26 = 1221
[decimal]$debtCurrent26 = 1349
[decimal]$debtNoncurrent26 = 4743
[decimal]$equity26 = 12161
[decimal]$cashAndShortInvestments25 = 6595
[decimal]$debt25 = 6210
[decimal]$equity25 = 11623
[decimal]$revenue26 = 26642
[decimal]$ebit26 = 9428
[decimal]$ebit25 = 8706
[decimal]$ebit24 = 6741
[decimal]$revenue25 = 23769
[decimal]$revenue24 = 21505
[decimal]$interest26 = 260
[decimal]$pretax26 = 9393
[decimal]$tax26 = 2100
[decimal]$buybackCash26 = 8840
[decimal]$buybackShares26 = 34.2
[decimal]$yearEndShares25 = 413
[decimal]$shareDecline26 = .07
[decimal]$incrementalDilutiveShareProxy = 1
[decimal[]]$da26Parts = 582,228
[decimal[]]$sbc26Parts = 1582,520
[decimal[]]$capex26Parts = 180,50
[decimal[]]$cfo26Parts = 7646,2802
[decimal[]]$acquisition26Parts = 1560,296
[decimal[]]$otherInvest26CashOut = 80,-2,-10
[decimal[]]$otherInvest25CashOut = 134,-3
[decimal[]]$otherInvest24CashOut = 108,-2
[decimal[]]$ebit26Adjustments = 70,92,47,44
[decimal[]]$ebit24Adjustments = 1007,100,-44
[decimal[]]$buyback26CfsParts = 6821,2024
[decimal]$buybackCash25 = 11281
[decimal]$buybackCash24 = 9500
[decimal]$buybackCash23 = 4400
[decimal]$buybackShares25 = 30.8
[decimal]$buybackShares24 = 17.5
[decimal]$buybackShares23 = 11.5
[decimal]$subscriptionRevenue26 = 25871
[decimal]$subscriptionRevenue25 = 22904
[decimal]$subscriptionCost26 = 2440
[decimal]$subscriptionCost25 = 2027
[decimal]$researchExpense26 = 4829
[decimal]$semrushPrice = 1874
[decimal]$semrushRevenue = 443.644
[decimal]$semrushArr = 471.4
[decimal]$notesPar26 = 6150
[decimal]$guide27Midpoint = 28000
[decimal]$guide27ExtraWeek = 520
[decimal]$groupSubscription26 = 25770
[decimal]$groupSubscription25 = 22800

function Sum-Decimal {
    param([decimal[]]$Amounts)
    [decimal]$total = 0
    foreach ($amount in $Amounts) { $total += $amount }
    return $total
}

$debt26 = $debtCurrent26 + $debtNoncurrent26
$cashAndShortInvestments26 = $cash26 + $shortInvestments26
$investedCapital26 = $equity26 + $debt26 - $cashAndShortInvestments26
$investedCapital25 = $equity25 + $debt25 - $cashAndShortInvestments25
$nopat26 = $ebit26 * (1 - $tax26 / $pretax26)

$results = [ordered]@{
    FY26_Notes_Par_Less_Liquid_Assets = $notesPar26 - $cashAndShortInvestments26
    FY27_Guidance_Midpoint_Ex_Extra_Week = $guide27Midpoint - $guide27ExtraWeek
    FY27_Guidance_Ex_Week_Growth_Pct = [decimal]::Round(100 * (($guide27Midpoint - $guide27ExtraWeek) / $revenue26 - 1), 2)
    FY26_Group_Revenue_Residual = $revenue26 - $groupSubscription26
    FY25_Group_Revenue_Residual = $revenue25 - $groupSubscription25
    FY26_Normalized_Operating_Income = $ebit26 + (Sum-Decimal $ebit26Adjustments)
    FY24_Normalized_Operating_Income = $ebit24 + (Sum-Decimal $ebit24Adjustments)
    DecimalCheck = [decimal]121 / $knownDiscountFactor
    FY26_WC_Investment = -(Sum-Decimal ($nineMonthWcCash26 + $quarterWcCash26))
    FY25_WC_Investment = -(Sum-Decimal $priorWcCash25)
    FY24_WC_Investment = -(Sum-Decimal $priorWcCash24)
    FY26_WC_Investment_Excluding_Deferred_Revenue = -(Sum-Decimal ($nineMonthWcCash26[0..4] + $quarterWcCash26[1]))
    FY25_WC_Investment_Excluding_Deferred_Revenue = -(Sum-Decimal $priorWcCash25[0..4])
    FY24_WC_Investment_Excluding_Deferred_Revenue = -(Sum-Decimal $priorWcCash24[0..4])
    FY26_DA_And_Accretion = Sum-Decimal $da26Parts
    FY26_SBC = Sum-Decimal $sbc26Parts
    FY26_Capex = Sum-Decimal $capex26Parts
    FY26_CFO = Sum-Decimal $cfo26Parts
    FY26_Acquisitions = Sum-Decimal $acquisition26Parts
    FY26_Other_Investing_Net_Outflow = Sum-Decimal $otherInvest26CashOut
    FY25_Other_Investing_Net_Outflow = Sum-Decimal $otherInvest25CashOut
    FY24_Other_Investing_Net_Outflow = Sum-Decimal $otherInvest24CashOut
    FY26_Cash_And_Short_Investments = $cashAndShortInvestments26
    FY26_Debt_Carrying_Value = $debt26
    FY26_Net_Debt_Carrying_Value = $debt26 - $cashAndShortInvestments26
    FY26_Cash_To_Current_Debt = [decimal]::Round($cashAndShortInvestments26 / $debtCurrent26, 2)
    FY26_Interest_Coverage = [decimal]::Round($ebit26 / $interest26, 2)
    FY26_Operating_Margin_Pct = [decimal]::Round(100 * $ebit26 / $revenue26, 2)
    FY25_Operating_Margin_Pct = [decimal]::Round(100 * $ebit25 / $revenue25, 2)
    FY24_Operating_Margin_Pct = [decimal]::Round(100 * $ebit24 / $revenue24, 2)
    FY26_Normalized_Operating_Margin_Pct = [decimal]::Round(100 * ($ebit26 + (Sum-Decimal $ebit26Adjustments)) / $revenue26, 2)
    FY24_Normalized_Operating_Margin_Pct = [decimal]::Round(100 * ($ebit24 + (Sum-Decimal $ebit24Adjustments)) / $revenue24, 2)
    FY26_Nopat = [decimal]::Round($nopat26, 2)
    FY26_Average_Book_Invested_Capital = ($investedCapital25 + $investedCapital26) / 2
    FY26_Book_ROIC_Pct = [decimal]::Round(200 * $nopat26 / ($investedCapital25 + $investedCapital26), 2)
    FY26_Buyback_Dollars_Per_Share = [decimal]::Round($buybackCash26 / $buybackShares26, 2)
    FY25_Cash_Per_Share_Delivered = [decimal]::Round($buybackCash25 / $buybackShares25, 2)
    FY24_Cash_Per_Share_Delivered = [decimal]::Round($buybackCash24 / $buybackShares24, 2)
    FY23_Cash_Per_Share_Delivered = [decimal]::Round($buybackCash23 / $buybackShares23, 2)
    Year_End_Diluted_Share_Proxy = $yearEndShares25 * (1 - $shareDecline26) + $incrementalDilutiveShareProxy
    FY26_Subscription_Revenue_Pct = [decimal]::Round(100 * $subscriptionRevenue26 / $revenue26, 2)
    FY26_Subscription_Gross_Margin_Pct = [decimal]::Round(100 * (1 - $subscriptionCost26 / $subscriptionRevenue26), 2)
    FY25_Subscription_Gross_Margin_Pct = [decimal]::Round(100 * (1 - $subscriptionCost25 / $subscriptionRevenue25), 2)
    FY26_RnD_Pct = [decimal]::Round(100 * $researchExpense26 / $revenue26, 2)
    FY26_SBC_Pct = [decimal]::Round(100 * (Sum-Decimal $sbc26Parts) / $revenue26, 2)
    FY26_Cash_Buybacks_CFS_Sum = Sum-Decimal $buyback26CfsParts
    Semrush_Gross_Purchase_Price_To_Revenue = [decimal]::Round($semrushPrice / $semrushRevenue, 2)
    Semrush_Gross_Purchase_Price_To_ARR = [decimal]::Round($semrushPrice / $semrushArr, 2)
}
$results.GetEnumerator() | Format-Table -AutoSize



