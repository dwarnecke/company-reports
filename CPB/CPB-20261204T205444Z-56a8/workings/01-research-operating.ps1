# Historical operating, financing and scenario size calculations. All sums are USD millions unless indicated.
$Sales = [decimal[]]@(9744, 10253, 9636)
$Ebit = [decimal[]]@(852, 1124, 1000)
$MealsSales = [decimal[]]@(5928, 6179, 5381)
$MealsCost = [decimal[]]@(4163, 4225, 3610)
$MealsEbit = [decimal[]]@(943, 1098, 1000)
$SnacksSales = [decimal[]]@(3816, 4074, 4255)
$SnacksCost = [decimal[]]@(2795, 2885, 2985)
$SnacksEbit = [decimal[]]@(386, 538, 622)
$Capex = [decimal[]]@(361, 426, 517)
$Interest = [decimal[]]@(331, 345, 249)

$ReceivablesCash = [decimal[]]@(21, 26, -16)
$InventoryCash = [decimal[]]@(-89, -80, 11)
$OtherCurrentAssetsCash = [decimal[]]@(-3, -14, 4)
$PayablesAndAccrualsCash = [decimal[]]@(-90, -167, -128)
$RoutePurchases = [decimal[]]@(56, 144, 29)
$RouteProceeds = [decimal[]]@(53, 121, 34)
$CFO = [decimal[]]@(1039, 1131, 1185)
$Dividends = [decimal[]]@(470, 459, 445)
$Cash = [decimal]394
$CurrentDebt = [decimal]977
$LongDebt = [decimal]6160
$Revolver = [decimal]1850
$LettersOnRevolver = [decimal]1
$Depreciation = [decimal]413
$AdjustedEbit = [decimal]1181
$InvestedCapital26 = [decimal]7137 + 3852 + 304 - 394
$InvestedCapital25 = [decimal]6857 + 3904 - 132
$TaxRate = [decimal]0.238
$VIECash = [decimal]92
$VIEDebt = [decimal]105
$LatestBasicSharesMillions = [decimal]298.956460
$EmployeeDilutionMillions = [decimal]1
$BuybackCash = [decimal[]]@(26, 62, 67)
$BuybackShares = [decimal[]]@(0.805, 1.303, 1.56)

if (([decimal]3 * [decimal]0.1) -ne [decimal]0.3) { throw 'Decimal arithmetic check failed.' }
function Ratio([decimal]$Numerator, [decimal]$Denominator) {
    [decimal]::Round($Numerator / $Denominator, 4)
}
for ($Index = 0; $Index -lt $Sales.Count; $Index++) {
    [pscustomobject]@{
        FY = 2026 - $Index
        WorkingCapitalInvestment = -($ReceivablesCash[$Index] + $InventoryCash[$Index] + $OtherCurrentAssetsCash[$Index] + $PayablesAndAccrualsCash[$Index])
        NetRouteInvestment = $RoutePurchases[$Index] - $RouteProceeds[$Index]
        CashAfterPlantCapex = $CFO[$Index] - $Capex[$Index]
        CashAfterPlantCapexAndDividends = $CFO[$Index] - $Capex[$Index] - $Dividends[$Index]
        AverageBuybackCost = Ratio $BuybackCash[$Index] $BuybackShares[$Index]
        EBITMargin = Ratio $Ebit[$Index] $Sales[$Index]
        UnallocatedEBIT = $Ebit[$Index] - $MealsEbit[$Index] - $SnacksEbit[$Index]
        MealsCOGS = Ratio $MealsCost[$Index] $MealsSales[$Index]
        MealsEBITMargin = Ratio $MealsEbit[$Index] $MealsSales[$Index]
        SnacksCOGS = Ratio $SnacksCost[$Index] $SnacksSales[$Index]
        SnacksEBITMargin = Ratio $SnacksEbit[$Index] $SnacksSales[$Index]
        CapexToSales = Ratio $Capex[$Index] $Sales[$Index]
        EBITInterestCoverage = Ratio $Ebit[$Index] $Interest[$Index]
    }
}

[pscustomobject]@{
    GrossDebt = $CurrentDebt + $LongDebt
    ReportedNetDebt = $CurrentDebt + $LongDebt - $Cash
    UnusedRevolver = $Revolver - $LettersOnRevolver
    IllustrativeAdjustedCoverage = Ratio ($AdjustedEbit + $Depreciation) $Interest[0]
    ReportedEBITDACoverage = Ratio ($Ebit[0] + $Depreciation) $Interest[0]
    CashOutsideVIEs = $Cash - $VIECash
    DebtOutsideVIEs = $CurrentDebt + $LongDebt - $VIEDebt
    DilutedSharesCashSettlement = $LatestBasicSharesMillions + $EmployeeDilutionMillions
    AverageInvestedCapital = ($InvestedCapital26 + $InvestedCapital25) / 2
    ReportedROICProxy = Ratio ($Ebit[0] * (1 - $TaxRate)) (($InvestedCapital26 + $InvestedCapital25) / 2)
    AdjustedROICProxy = Ratio ($AdjustedEbit * (1 - $TaxRate)) (($InvestedCapital26 + $InvestedCapital25) / 2)
    AdjustedNetLeverageProxy = Ratio ($CurrentDebt + $LongDebt - $Cash) ($AdjustedEbit + $Depreciation)
}

