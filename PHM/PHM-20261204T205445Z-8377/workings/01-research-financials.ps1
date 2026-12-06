$annual = [ordered]@{
    Revenue = @(17311953,17946950,16061578,11365375,12701205)
    HomeCost = @(12507462,12501659,11154813,8358966,9097616)
    FinanceCost = @(231887,224086,187280,181306,173478)
    SGA = @(1573928,1321276,1312642,1160497,1184472)
    Pretax = @(2911321,4005879,3449267,1697041,2256082)
    NetIncome = @(2218730,3083262,2602372,1294726,1717115)
    DA = @(112507,89162,80824,76626,75549)
    Capex = @(122716,118545,92201,78221,91401)
    InventoryUse = @(213372,787475,354016,1149355,635860)
    LoansUse = @(-15917,113327,-160934,-179718,-143516)
    OtherAssetsUse = @(293904,489623,290631,127060,203007)
    PayablesUse = @(239713,286460,196884,-244207,161132)
    SBC = @(54823,54690,48200,44718,43221)
    VentureInvestment = @(15744,16037,23403,45773,9171)
    VentureCapitalReturned = @(63743,9179,3265,21564,45669)
    CFO = @(1871249,1680794,2196762,636966,1100122)
    LandCharges = @(126914,34572,43115,65030,69811)
}
# Inputs are USD thousands, in order FY25, FY24, FY23, 9M26, 9M25.
$calculated = foreach ($index in 0..4) {
    $period = [ordered]@{}
    foreach ($line in $annual.Keys) { $period[$line] = [decimal]$annual[$line][$index] }
    $period['Operating'] = $period.Revenue - $period.HomeCost - $period.FinanceCost - $period.SGA
    $period['WorkingCapitalUse'] = $period.InventoryUse + $period.LoansUse + $period.OtherAssetsUse + $period.PayablesUse
    $period
}
foreach ($line in $calculated[0].Keys) {
    $ttm = $calculated[0][$line] + $calculated[3][$line] - $calculated[4][$line]
    [pscustomobject]@{ Line=$line; TTM=$ttm; FY25=$calculated[0][$line]; FY24=$calculated[1][$line]; FY23=$calculated[2][$line]; M9FY26=$calculated[3][$line]; M9FY25=$calculated[4][$line] }
}
