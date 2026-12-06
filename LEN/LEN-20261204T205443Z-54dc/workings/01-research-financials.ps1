# Filed figures in USD thousands. Each array runs FY25, FY24, FY23, 9M26, 9M25.
$data = [ordered]@{
    Revenue = 34186934, 35441452, 34233366, 22605467, 24819325
    Costs = 31519110, 30671689, 28866807, 21531156, 22795426
    Pretax = 2813863, 5184908, 5202304, 1102719, 2130822
    NetIncome = 2108300, 3967655, 3961291, 826977, 1610344
    Attributable = 2078179, 3932533, 3938511, 818031, 1587942
    DepreciationAmortization = 134310, 115528, 110164, 104610, 99326
    Capex = 188629, 171503, 99799, 40829, 103424
    ReceivableCash = 66764, -129212, -329191, 333172, -10286
    InventoryCash = -150921, -285095, 2274083, -1738751, -1314933
    DepositCash = -1549664, -1631783, -295761, -794939, -1248390
    OtherAssetCash = -186071, -113276, -85005, -103469, -209892
    LoanHeldForSaleCash = 123733, -218393, -366728, 392267, 240394
    PayableOtherLiabilitiesCash = -690751, 380380, -625862, -371236, -978048
    ShareBasedCompensation = 163494, 176676, 160720, 117907, 138363
    CashAcquisitions = 254492, 0, 0, 0, 254492
    JVContributions = 253713, 425562, 201042, 87871, 203010
    JVCapitalDistributions = 281536, 231096, 99643, 182632, 235593
    JVEarningsDistributions = 36578, 155565, 53125, 52857, 28266
    InvestmentSecurityPurchases = 3456, 4519, 8000, 6218, 3456
    CashFromOperations = 216812, 2403379, 5179738, -822184, -1542675
    RealEstateAndOtherWriteOffs = 246220, 143265, 125338, 223922, 146893
}
$operatingIncome = for ($i = 0; $i -lt 5; $i++) {
    [decimal]$data.Revenue[$i] - [decimal]$data.Costs[$i]
}
$workingCapital = for ($i = 0; $i -lt 5; $i++) {
    -([decimal]$data.ReceivableCash[$i] + [decimal]$data.InventoryCash[$i] +
      [decimal]$data.DepositCash[$i] + [decimal]$data.OtherAssetCash[$i] +
      [decimal]$data.LoanHeldForSaleCash[$i] + [decimal]$data.PayableOtherLiabilitiesCash[$i])
}
$workingCapitalExLoans = for ($i = 0; $i -lt 5; $i++) {
    $workingCapital[$i] + [decimal]$data.LoanHeldForSaleCash[$i]
}
$data.OperatingIncome = $operatingIncome
$data.WorkingCapitalInvestment = $workingCapital
$data.WorkingCapitalExMortgageInventory = $workingCapitalExLoans
$result = foreach ($entry in $data.GetEnumerator()) {
    $v = $entry.Value
    [pscustomobject]@{
        Line = $entry.Key
        TTM = ([decimal]$v[0] + [decimal]$v[3] - [decimal]$v[4]) / 1000
        FY25 = [decimal]$v[0] / 1000
        FY24 = [decimal]$v[1] / 1000
        FY23 = [decimal]$v[2] / 1000
        M9FY26 = [decimal]$v[3] / 1000
        M9FY25 = [decimal]$v[4] / 1000
    }
}
$result | Format-Table -AutoSize
