# USD millions unless indicated. FY rows are 2025, 2024, 2023. Interim rows are nine months to Sep 2026 and 2025.
$history = [ordered]@{
    Revenue = @(28893,20777,15107,29764,20134)
    CommerceRevenue = @(16294,12159,8201,16771,11316)
    FintechRevenue = @(12599,8618,6906,12993,8818)
    OperatingIncome = @(3201,2631,2207,1970,2312)
    NetIncome = @(1997,1911,987,1331,1438)
    DepreciationAmortization = @(818,617,524,844,580)
    CapitalExpenditure = @(1327,860,509,1215,900)
    CombinedCapitalPurchases = @(1343,860,509,1215,916)
    EquityCreditForRestrictedShares = @(1,0,1,1,1)
    RetentionProgramAccrual = @(303,261,167,235,252)
    TechDevelopmentExpense = @(2269,1934,1831,2173,1685)
    AcquisitionSpend = @(0,6,0,0,0)
    NetCreditDeployment = @(6659,4688,2047,6212,4586)
    LossProvision = @(3091,1858,1050,3862,2108)
    ReceivablesUse = @(1508,2687,1413,2173,1103)
    InventoryUse = @(235,113,69,444,187)
    OtherAssetsUse = @(491,308,55,434,234)
    TradePayablesSource = @(1487,1595,1225,1612,718)
    OtherLiabilitiesSource = @(145,75,80,-33,256)
    CustomerFundsSource = @(5341,3605,1502,3816,2607)
    CardPayablesSource = @(1592,1213,693,1648,766)
    OperatingLeaseLiabilityUse = @(408,189,168,403,276)
    OperatingCashFlow = @(12116,7918,5140,8687,6907)
    BelowOperatingInterestAndLosses = @(160,165,174,185,110)
    GrossMerchandiseVolume = @(65037,51467,44749,63694,45131)
    GrossPaymentVolume = @(277823,196660,146738,296939,194129)
    AcquiringPaymentVolume = @(188105,142200,115953,188351,132394)
    ItemsSoldMillions = @(2429,1787,1404,2384,1677)
}
$basicShares = [decimal]50696802
$incrementalDirectorShares = [decimal]112
$equity2024 = [decimal]4351
$equity2025 = [decimal]6748
$equitySep2025 = [decimal]6218
$equitySep2026 = [decimal]8200
$fy2025ActiveBuyersMillions = [decimal]121
$shortTermLoans = [decimal]6909
$shortTermLiquidity = [decimal]6902
$revolver = [decimal]400
$forresterOnlineRetail2028 = [decimal]192 # Forrester 2028 online retail, USD bn
$forresterOnlineShare2028 = [decimal]0.109
$workingNominalRetailGrowth = [decimal]0.04
$workingMarketBase = [decimal]1650 # USD bn, rounded six-market proxy
$scenarios = @(
    [pscustomobject]@{ ID='A'; Revenue5=75; Revenue10=125; Commerce10=72; GMV10=330; Probability=[decimal]0.50 }
    [pscustomobject]@{ ID='B'; Revenue5=89; Revenue10=158; Commerce10=82; GMV10=355; Probability=[decimal]0.20 }
    [pscustomobject]@{ ID='C'; Revenue5=63; Revenue10=87; Commerce10=47; GMV10=230; Probability=[decimal]0.15 }
    [pscustomobject]@{ ID='D'; Revenue5=68; Revenue10=108; Commerce10=69; GMV10=320; Probability=[decimal]0.10 }
    [pscustomobject]@{ ID='E'; Revenue5=$null; Revenue10=$null; Commerce10=$null; GMV10=$null; Probability=[decimal]0.05 }
)
function Get-GrowthFactor([decimal]$rate,[int]$years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $years; $year++) { $factor *= (1 + $rate) }
    $factor
}
function Get-Cagr([decimal]$start,[decimal]$finish,[int]$years) {
    $low = [decimal]-0.999
    $high = [decimal]4
    for ($i = 0; $i -lt 80; $i++) {
        $mid = ($low + $high) / 2
        if ($start * (Get-GrowthFactor $mid $years) -lt $finish) { $low = $mid } else { $high = $mid }
    }
    [decimal]::Round(100 * ($low + $high) / 2,2)
}
if ((Get-GrowthFactor 0.1 2) -ne [decimal]1.21 -or (Get-Cagr 100 121 2) -ne [decimal]10) {
    throw 'Decimal compound-growth check failed'
}
$ttm = @{}
$financialRows = foreach ($line in $history.Keys) {
    [decimal[]]$values = $history[$line]
    $ttm[$line] = $values[0] + $values[3] - $values[4]
    [pscustomobject]@{Line=$line; TTM=$ttm[$line]; FY2025=$values[0]; FY2024=$values[1]; FY2023=$values[2]}
}
$workingCapital = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$history.ReceivablesUse[$i] + $history.InventoryUse[$i] + $history.OtherAssetsUse[$i] -
        $history.TradePayablesSource[$i] - $history.OtherLiabilitiesSource[$i]
}
$financialRows | Format-Table -AutoSize
"Working capital investment: TTM $($workingCapital[0]+$workingCapital[3]-$workingCapital[4]), FYs and YTDs $workingCapital"
"TTM margin: $([decimal]::Round(100*$ttm.OperatingIncome/$ttm.Revenue,2))%"
"FY23 to FY25 CAGR: $(Get-Cagr $history.Revenue[2] $history.Revenue[0] 2)%"
"FY24 and FY25 growth: $(Get-Cagr $history.Revenue[2] $history.Revenue[1] 1)%, $(Get-Cagr $history.Revenue[1] $history.Revenue[0] 1)%"
"TTM corporate interest-line coverage: $([decimal]::Round($ttm.OperatingIncome/$ttm.BelowOperatingInterestAndLosses,2))"
"FY25 and TTM book ROE: $([decimal]::Round(200*$history.NetIncome[0]/($equity2024+$equity2025),2))%, $([decimal]::Round(200*$ttm.NetIncome/($equitySep2025+$equitySep2026),2))%"
"FY25 revenue / active buyer and items / active buyer: $([decimal]::Round([decimal]$history.CommerceRevenue[0]/$fy2025ActiveBuyersMillions,2)), $([decimal]::Round([decimal]$history.ItemsSoldMillions[0]/$fy2025ActiveBuyersMillions,2))"
"FY25 and TTM merchandise per item: $([decimal]::Round([decimal]$history.GrossMerchandiseVolume[0]/$history.ItemsSoldMillions[0],2)), $([decimal]::Round($ttm.GrossMerchandiseVolume/$ttm.ItemsSoldMillions,2))"
"Latest estimated diluted shares: $($basicShares+$incrementalDirectorShares)"
"Short liquidity including revolver / short loans: $([decimal]::Round(($shortTermLiquidity+$revolver)/$shortTermLoans,2))"
$market2028 = $forresterOnlineRetail2028 / $forresterOnlineShare2028
$market10 = $workingMarketBase * (Get-GrowthFactor $workingNominalRetailGrowth 10)
"Forrester implied 2028 all-retail and 2026 backcast in USD bn: $([decimal]::Round($market2028,2)), $([decimal]::Round($market2028/(Get-GrowthFactor $workingNominalRetailGrowth 2),2))"
"Working market period 10 USD bn: $([decimal]::Round($market10,2))"
"Proxy retail share now: $([decimal]::Round(100*$ttm.GrossMerchandiseVolume/1000/$workingMarketBase,2))%"
$probabilitySum = [decimal]0
foreach ($scenario in $scenarios) {
    $probabilitySum += $scenario.Probability
    if ($null -eq $scenario.Revenue10) { continue }
    $base = $ttm.Revenue/1000
    [pscustomobject]@{
        ID=$scenario.ID
        Revenue5=$scenario.Revenue5
        Revenue10=$scenario.Revenue10
        Cagr5=(Get-Cagr $base $scenario.Revenue5 5)
        Cagr10=(Get-Cagr $base $scenario.Revenue10 10)
        CagrYears6To10=(Get-Cagr $scenario.Revenue5 $scenario.Revenue10 5)
        GMV10=$scenario.GMV10
        GMVShare10=[decimal]::Round(100*$scenario.GMV10/$market10,2)
        CommerceShareOfRevenue10=[decimal]::Round(100*[decimal]$scenario.Commerce10/$scenario.Revenue10,2)
    }
}
if ($probabilitySum -ne [decimal]1) { throw "Probability total is $probabilitySum" }
"Probability total: $probabilitySum"

