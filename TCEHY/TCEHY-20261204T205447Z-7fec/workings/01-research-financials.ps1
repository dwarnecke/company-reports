$YuanPerUsd = [decimal]'6.7050'
$HongKongDollarInUsd = [decimal]'0.85596' / $YuanPerUsd

# Amounts in CNY millions. Columns are FY2025, FY2024, FY2023, 9M2026, 9M2025.
$History = [ordered]@{
    Revenue                 = @(751766, 660257, 609015, 608579, 557395)
    GrossProfit             = @(422593, 349246, 293109, 345609, 314304)
    OperatingProfit         = @(241562, 208099, 160074, 193798, 181224)
    NetIncome               = @(229801, 196467, 118048, 182508, 170712)
    ParentNetIncome         = @(224842, 194073, 115216, 177727, 166582)
    Depreciation            = @(32799, 27332, 26305, 34763, 23249)
    Amortization            = @(33229, 28881, 32703, 21221, 24676)
    EquitySettledSbc        = @(25660, 20702, 21073, 16500, 19738)
    CapexExMedia            = @(79198, 76760, 23893, 166153, 59566)
    OperatingCashFlow       = @(303052, 258521, 221962, 156713, 236577)
    InterestAndRelated      = @(13456, 12447, 11885, 10018, 10133)
    CashPlantAndFacilities  = @(87482, 62927, 21008, $null, $null)
    CashPurchasedIntangible = @(25399, 26394, 26042, $null, $null)
    CashLandUseRights       = @(-6, 6727, 357, $null, $null)
    CashBusinessCombination = @(11541, 7847, 7633, $null, $null)
    CashAssociatesAndJvs    = @(24647, 1989, 5650, $null, $null)
    VAS                     = @(369281, 319168, $null, 292850, 279361)
    Marketing               = @(144973, 121374, $null, 124785, 103857)
    FinTechBusiness         = @(229435, 211956, $null, 183826, 168617)
    OtherRevenue            = @(8077, 7759, $null, 7118, 5560)
}
$WorkingCapitalCashFlows = @(
    ,@(-1242,-89,17007,13741,-18745,-331,6143)
    ,@(-1048,20,2632,10872,-6765,-363,16533)
    ,@(-1010,1882,5469,8044,1349,-322,3821)
)
$AnnualSegmentGross = @(222296,83389,116616,292)
$ReportedCash = [decimal]231717
$DepositsAndOther = [decimal]294010
$BankDebt = [decimal]380101
$Notes = [decimal]159328
$CurrentDebt = [decimal]88722
$OctoberCnyNotes = [decimal]26000
$OctoberUsdNotesBillion = [decimal]'1.8'
$Q3BuybackHkd = [decimal]'7032259517.04'
$Q3BuybackShares = [decimal]15867600
$FY25BuybackHkd = [decimal]80000000000
$FY25BuybackShares = [decimal]153415000

function Convert-UsdBillion($amount) {
    if ($null -eq $amount) { return 'n/d' }
    return '{0:N2}' -f ([decimal]$amount / $YuanPerUsd / [decimal]1000)
}
function Get-Trailing($row) {
    if (($null -eq $row[3]) -or ($null -eq $row[4])) { return $null }
    return [decimal]$row[0] + [decimal]$row[3] - [decimal]$row[4]
}
if (([decimal]'13.41' / $YuanPerUsd) -ne [decimal]2) { throw 'FX check failed' }

$History['DA'] = @(for ($i=0; $i -lt 5; $i++) {
    [decimal]$History.Depreciation[$i] + [decimal]$History.Amortization[$i]
})
$History['WorkingCapitalInvestment'] = @(
    foreach ($year in $WorkingCapitalCashFlows) {
        $total = [decimal]0
        foreach ($cashFlow in $year) { $total -= [decimal]$cashFlow }
        $total
    }
) + @($null, $null)

'Line | TTM | FY2025 | FY2024 | FY2023'
foreach ($key in $History.Keys) {
    $row = $History[$key]
    $amounts = @((Get-Trailing $row), $row[0], $row[1], $row[2])
    "$key | " + (($amounts | ForEach-Object { Convert-UsdBillion $_ }) -join ' | ')
}
'FY2025 segment gross profits: ' + (($AnnualSegmentGross | ForEach-Object { Convert-UsdBillion $_ }) -join ', ')
'FY2025 unallocated operating costs, net: ' + (Convert-UsdBillion ($History.OperatingProfit[0] - $History.GrossProfit[0]))
'September cash, treasury liquidity, gross debt, current debt and net debt: ' + ((@(
    $ReportedCash
    ($ReportedCash + $DepositsAndOther)
    ($BankDebt + $Notes)
    $CurrentDebt
    ($BankDebt + $Notes - $ReportedCash - $DepositsAndOther)
) | ForEach-Object { Convert-UsdBillion $_ }) -join ', ')
"TTM EBIT/interest: $('{0:N2}' -f ((Get-Trailing $History.OperatingProfit) / (Get-Trailing $History.InterestAndRelated)))"
"October issued principal USD bn: $($OctoberUsdNotesBillion + $OctoberCnyNotes / $YuanPerUsd / [decimal]1000)"
"Buyback average USD/share FY2025 and Q3 2026: $('{0:N2}' -f ($FY25BuybackHkd * $HongKongDollarInUsd / $FY25BuybackShares)), $('{0:N2}' -f ($Q3BuybackHkd * $HongKongDollarInUsd / $Q3BuybackShares))"
'Q3 2026 compute prepayments: ' + (Convert-UsdBillion ([decimal]16900 + [decimal]69100))

# Balance sheet proxy, September 2026 and September 2025.
# Include prepayments and deferred revenue of both maturities.
$WorkingCapitalAssetLines = @(@(727,50062,160469,162901), @(550,52357,103016,24556))
$WorkingCapitalLiabilityLines = @(@(199176,92438,5474,129400,1994), @(128749,83354,4601,122039,3852))
$WorkingCapitalBalances = @(for ($period = 0; $period -lt 2; $period++) {
    $balance = [decimal]0
    foreach ($asset in $WorkingCapitalAssetLines[$period]) { $balance += [decimal]$asset }
    foreach ($liability in $WorkingCapitalLiabilityLines[$period]) { $balance -= [decimal]$liability }
    $balance
})
'Cash-basis capex (TTM, FY25, FY24, FY23): ' + ((@(183800,88300,72100,22700) | ForEach-Object { Convert-UsdBillion $_ }) -join ', ')
'Gross prepayments balance increase, proxy WC investment: ' + ((@(
    ([decimal]160469 + [decimal]162901 - [decimal]103016 - [decimal]24556)
    ($WorkingCapitalBalances[0] - $WorkingCapitalBalances[1])
) | ForEach-Object { Convert-UsdBillion $_ }) -join ', ')

# Supplemental FY2022 and FY2021 from FY2025 Financial Summary and FY2022 cash flow disclosures.
$EarlierFigures = [ordered]@{
    Revenue = @(554552,560118)
    OperatingProfit = @(110827,124656)
    NetIncome = @(188709,227810)
    DA = @((28444+32772),(26166+31504))
    EquitySettledSbc = @(24949,21625)
    CapexExMedia = @(18014,33392)
    WorkingCapitalInvestment = @(18472,(-(-4026+1297-17782+20598-1184-305+2293)))
    OperatingCashFlow = @(146091,175186)
    CashPurchasedIntangible = @(27645,31159)
    CashBusinessCombination = @(12267,21944)
    CashAssociatesAndJvs = @(11622,50455)
}
'Additional China games cycle years, FY2022 and FY2021'
foreach ($key in $EarlierFigures.Keys) {
    "$key | " + (($EarlierFigures[$key] | ForEach-Object { Convert-UsdBillion $_ }) -join ' | ')
}
