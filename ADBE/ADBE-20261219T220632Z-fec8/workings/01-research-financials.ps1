# Adobe FY2023-FY2026 historical inputs, USD millions unless noted.
# FY2026 annual income and Q4 cash flow: 8-K Exhibit 99.1, December 9, 2026.
# FY2026 YTD cash flow: Q3 10-Q, Item 1. Earlier years: FY2025 10-K, Item 8.
$Years = @(
    @{ Year=2023; Revenue=19409; Ebit=6650; Pretax=6799; Taxes=1371; Interest=113; Cfo=7302; Capex=360; Da=872; Sbc=1718; Acquisition=0; Buyback=4400; Bought=[decimal]11.5; Cash=7141; ShortInvestments=701; Debt=3634; Equity=16518; WorkingCash=@(-159,-818,-49,146,-11,536); OneOff=0 },
    @{ Year=2024; Revenue=21505; Ebit=6741; Pretax=6931; Taxes=1371; Interest=169; Cfo=8056; Capex=183; Da=857; Sbc=1833; Acquisition=0; Buyback=9500; Bought=[decimal]17.5; Cash=7613; ShortInvestments=273; Debt=5628; Equity=14105; WorkingCash=@(143,-616,44,196,68,309); OneOff=(1007+100-44) },
    @{ Year=2025; Revenue=23769; Ebit=8706; Pretax=8734; Taxes=1604; Interest=263; Cfo=10031; Capex=179; Da=818; Sbc=1942; Acquisition=17; Buyback=11281; Bought=[decimal]30.8; Cash=5431; ShortInvestments=1164; Debt=6210; Equity=11623; WorkingCash=@(-275,-90,64,180,-45,771); OneOff=0 },
    @{ Year=2026; Revenue=26642; Ebit=9428; Pretax=9393; Taxes=2100; Interest=260; Cfo=(7646+2802); Capex=(180+50); Da=(582+228); Sbc=(1582+520); Acquisition=(1560+296); Buyback=(6821+2024); Bought=[decimal]34.2; Cash=4726; ShortInvestments=1221; Debt=(1349+4743); Equity=12161; WorkingCash=@(278,-497,67,-196,3,71,235,-129); OneOff=(70+92+44) }
)
$CashTaxIndex = 4
$AdbeParDue2027 = [decimal]1350
$UnchangedNotePrincipal = [decimal]6150
$Fy25YearEndShares = [decimal]413
$Fy26ApproxOutstandingReduction = [decimal]0.07
$Fy26Q4Basic = [decimal]387
$Fy26Q4Diluted = [decimal]388
$CreativeCloudListPerMonth = [decimal]69.99
$SemrushConsideration = [decimal]1874
$SemrushPriorRevenue = [decimal]443.6
$SemrushPriorOperatingCash = [decimal]59.6
$DebtAndEquity = [decimal]0

if (([decimal]1.05 * [decimal]1.05) -ne [decimal]1.1025) {
    throw 'Decimal arithmetic check failed.'
}

$Results = foreach ($Year in $Years) {
    $WorkingCash = [decimal]0
    foreach ($Change in $Year.WorkingCash) { $WorkingCash += [decimal]$Change }
    $InvestedCapital = [decimal]$Year.Equity + $Year.Debt - $Year.Cash - $Year.ShortInvestments
    $NormalizationEbit = [decimal]$Year.Ebit + $Year.OneOff
    $TaxRate = [decimal]$Year.Taxes / $Year.Pretax
    $Nopat = $NormalizationEbit * (1 - $TaxRate)
    $ReturnOnCapital = $null
    if ($DebtAndEquity -gt 0) {
        $ReturnOnCapital = [decimal]::Round($Nopat / (($InvestedCapital + $DebtAndEquity) / 2) * 100, 1)
    }
    $WorkingCapitalExTax = $null
    if ($Year.Year -lt 2026) {
        $WorkingCapitalExTax = -$WorkingCash + [decimal]$Year.WorkingCash[$CashTaxIndex]
    }
    [pscustomobject]@{
        Year = $Year.Year
        Da = $Year.Da
        Capex = $Year.Capex
        Sbc = $Year.Sbc
        Acquisition = $Year.Acquisition
        WorkingCapital = -$WorkingCash
        WorkingCapitalExTax = $WorkingCapitalExTax
        Cfo = $Year.Cfo
        GaapOperatingMargin = [decimal]::Round([decimal]$Year.Ebit / $Year.Revenue * 100, 1)
        NormalizedEbit = $NormalizationEbit
        NormalizedEbitMargin = [decimal]::Round($NormalizationEbit / $Year.Revenue * 100, 1)
        TaxRate = [decimal]::Round($TaxRate * 100, 1)
        InterestCoverage = [decimal]::Round([decimal]$Year.Ebit / $Year.Interest, 1)
        InvestedCapital = $InvestedCapital
        BookRoic = $ReturnOnCapital
        CashBuybackPerShare = [decimal]::Round([decimal]$Year.Buyback / $Year.Bought, 2)
        CfoLessCapexAndSbc = $Year.Cfo - $Year.Capex - $Year.Sbc
        BuybackCash = $Year.Buyback
    }
    $DebtAndEquity = $InvestedCapital
}
$Results | Format-List
$Latest = $Years[-1]
[pscustomobject]@{
    NetCarryingDebt = $Latest.Debt - $Latest.Cash - $Latest.ShortInvestments
    NetParDebt = $UnchangedNotePrincipal - $Latest.Cash - $Latest.ShortInvestments
    CashOver2027Maturities = [decimal]::Round(([decimal]$Latest.Cash + $Latest.ShortInvestments) / $AdbeParDue2027, 1)
    LatestDilutedShareProxy = $Fy25YearEndShares * (1 - $Fy26ApproxOutstandingReduction) + ($Fy26Q4Diluted - $Fy26Q4Basic)
    AnnualCreativeCloudList = $CreativeCloudListPerMonth * 12
    SemrushPriceToPriorSales = [decimal]::Round($SemrushConsideration / $SemrushPriorRevenue, 1)
    SemrushPriorOcfToPricePercent = [decimal]::Round($SemrushPriorOperatingCash / $SemrushConsideration * 100, 1)
} | Format-List
