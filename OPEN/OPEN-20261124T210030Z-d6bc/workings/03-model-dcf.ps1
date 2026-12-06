# OPEN stage 3 model. All financial amounts are USD millions except per-share data.
# Decimal arithmetic is used throughout; discount factors are built by repeated division.

$ValuationDate = [datetime]'2026-11-24'
$TreasuryDate = [datetime]'2026-11-24'
$Treasury10Y = [decimal]'0.0491'
$DamodaranDate = [datetime]'2026-11-01'
$EquityRiskPremium = [decimal]'0.0441'
$DiscountRate = $Treasury10Y + $EquityRiskPremium
$TerminalGrowth = [decimal]'0.0400'
$DilutedShares = [decimal]'1346.426719'

# 2026-09-30 balance sheet and the valuation-date cash bridge.
$ReportedCash = [decimal]'910'
$DaysSinceBalanceSheet = [decimal]'55'
$DaysInQuarter = [decimal]'92'
$Q4AdjustedEbitdaLossMidpoint = ([decimal]'70' + [decimal]'85') / [decimal]'2'
$Q4PropertyFinancingInterest = [decimal]'36'
$Q4OtherInterest = [decimal]'4'
$Q4Capex = [decimal]'4'
$EstimatedCashUse = ($Q4AdjustedEbitdaLossMidpoint + $Q4PropertyFinancingInterest + $Q4OtherInterest + $Q4Capex) * $DaysSinceBalanceSheet / $DaysInQuarter
$ValuationDateCash = $ReportedCash - $EstimatedCashUse
$MinimumOperatingCash = [decimal]'300'
$ExcessAssets = $ValuationDateCash - $MinimumOperatingCash

# Inventory-backed facilities are operating and netted against inventory. Financing debt
# comprises the convertible notes and related interest payable.
$Inventory = [decimal]'2568'
$EscrowReceivable = [decimal]'14'
$OtherCurrentAssets = [decimal]'30'
$RestrictedCash = [decimal]'98'
$AccountsPayable = [decimal]'71'
$AssetBackedDebt = [decimal]'2364'
$OpeningNetWorkingCapital = $Inventory + $EscrowReceivable + $OtherCurrentAssets + $RestrictedCash - $AccountsPayable - $AssetBackedDebt
$PPE = [decimal]'25'
$ROUAssets = [decimal]'9'
$Goodwill = [decimal]'7'
$Intangibles = [decimal]'5'
$OtherAssets = [decimal]'74'
$OperatingLeaseLiabilities = [decimal]'8'
$OtherOperatingLiabilities = [decimal]'1'
$OpeningNetFixedAndOther = $PPE + $ROUAssets + $Goodwill + $Intangibles + $OtherAssets - $OperatingLeaseLiabilities - $OtherOperatingLiabilities
$OpeningFinancingDebt = [decimal]'704'
$ReportedEquity = [decimal]'592'
$DebtShare = $OpeningFinancingDebt / ($OpeningFinancingDebt + $ReportedEquity)
$OpeningModelEquity = $ValuationDateCash + $OpeningNetWorkingCapital + $OpeningNetFixedAndOther - $OpeningFinancingDebt

# Tax and terminal inputs.
$OpeningFederalNOL = [decimal]'3000'
$NormalizedTaxRate = [decimal]'0.25'
$NOLIncomeOffsetLimit = [decimal]'0.80'
$ConvertibleEffectiveRate = ([decimal]'59' * [decimal]'0.0948' + [decimal]'639' * [decimal]'0.0045') / ([decimal]'59' + [decimal]'639')
$RefinancingRate = [decimal]'0.0700'
$CarvanaNineMonthRevenue = [decimal]'21848'
$CarvanaNineMonthOperatingIncome = [decimal]'1975'
$CarvanaDebt = [decimal]'71' + [decimal]'283' + [decimal]'4874'
$CarvanaEquity = [decimal]'5653'
$CarvanaCash = [decimal]'3049'
$CarvanaOperatingMarginBenchmark = $CarvanaNineMonthOperatingIncome / $CarvanaNineMonthRevenue
$CarvanaTerminalReturnBenchmark = ($CarvanaNineMonthOperatingIncome * [decimal]'4' / [decimal]'3') * ([decimal]'1' - [decimal]'0.21') / ($CarvanaDebt + $CarvanaEquity - $CarvanaCash)
$OpenDoorTTMOperatingIncome = [decimal]'-640'
$OpenDoorTTMPropertyFinancing = [decimal]'102' + [decimal]'77' - [decimal]'81'
$PriorNetWorkingCapital = [decimal]'925' + [decimal]'4' + [decimal]'69' + [decimal]'339' - [decimal]'80' - [decimal]'1120'
$PriorNetFixedAndOther = [decimal]'27' + [decimal]'8' + [decimal]'3' + [decimal]'0' + [decimal]'70' - [decimal]'7' - [decimal]'1'
$AverageOperatingInvestedCapital = (($OpeningNetWorkingCapital + $OpeningNetFixedAndOther) + ($PriorNetWorkingCapital + $PriorNetFixedAndOther)) / [decimal]'2'
# No tax benefit is credited because the company carries a full valuation allowance.
$OpenDoorPastROICProxy = ($OpenDoorTTMOperatingIncome - $OpenDoorTTMPropertyFinancing) / $AverageOperatingInvestedCapital

# Calendarization: 37 days of management's Q4 floor plus 328 days of the outcome's FY27 run rate.
$Q42025Revenue = [decimal]'736'
$Q42026RevenueFloor = $Q42025Revenue * [decimal]'1.40'
$RemainingQ4Days = [decimal]'37'
$FY2027DaysInPeriod1 = [decimal]'328'
$DaysInYear = [decimal]'365'
$Q4Days = [decimal]'92'
$Period1Q4StubRevenue = $Q42026RevenueFloor * $RemainingQ4Days / $Q4Days

function DArray([string[]]$Values) {
    $out = @()
    foreach ($value in $Values) { $out += [decimal]$value }
    return ,$out
}

$Outcomes = @(
    [ordered]@{
        ID='O1'; Name='Scaled platform'; Probability=[decimal]'0.25'; FY2027Revenue=[decimal]'5200';
        PrincipalShareP1=[decimal]'0.98'; HomePriceP1=[decimal]'0.375'; ServiceFeeP1=[decimal]'0.012';
        HomeUnitGrowth=(DArray @('0','0.15','0.12','0.10','0.08','0.06','0.04','0.03','0.02','0.01'));
        HomePriceGrowth=(DArray @('0','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03'));
        ServiceTransactionGrowth=(DArray @('0','0.25','0.20','0.15','0.12','0.09','0.07','0.05','0.03','0.01'));
        ServiceFeeGrowth=(DArray @('0','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03'));
        OperatingMargin=(DArray @('-0.12','-0.05','0','0.03','0.05','0.06','0.065','0.07','0.07','0.07'));
        SBCPct=(DArray @('0.07','0.05','0.04','0.03','0.025','0.02','0.02','0.02','0.02','0.02'));
        DAPct=(DArray @('0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010'));
        CapexPct=(DArray @('0.012','0.012','0.011','0.010','0.010','0.010','0.010','0.010','0.010','0.010'));
        PropertyInterestPct=(DArray @('0.030','0.027','0.024','0.022','0.020','0.018','0.017','0.016','0.015','0.015'));
        OtherReinvestmentPct=(DArray @('0.005','0.005','0.004','0.003','0.002','0.002','0.001','0.001','0.001','0.001'));
        NWCPct=(DArray @('0.080','0.080','0.080','0.080','0.075','0.075','0.070','0.070','0.070','0.070'));
        HasDurableMoat=$true; ReturnOnNewCapital=[decimal]'0.14'
    },
    [ordered]@{
        ID='O2'; Name='Cyclical merchant'; Probability=[decimal]'0.45'; FY2027Revenue=[decimal]'4600';
        PrincipalShareP1=[decimal]'0.98'; HomePriceP1=[decimal]'0.375'; ServiceFeeP1=[decimal]'0.012';
        HomeUnitGrowth=(DArray @('0','0.05','0.04','0.03','0.03','0.02','0.02','0.015','0.01','0.01'));
        HomePriceGrowth=(DArray @('0','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03'));
        ServiceTransactionGrowth=(DArray @('0','0.08','0.06','0.05','0.04','0.03','0.02','0.015','0.01','0.01'));
        ServiceFeeGrowth=(DArray @('0','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03'));
        OperatingMargin=(DArray @('-0.14','-0.08','-0.04','-0.01','0.005','0.010','0.0125','0.015','0.015','0.015'));
        SBCPct=(DArray @('0.07','0.05','0.04','0.03','0.025','0.025','0.02','0.02','0.02','0.02'));
        DAPct=(DArray @('0.009','0.009','0.009','0.009','0.009','0.009','0.009','0.009','0.009','0.009'));
        CapexPct=(DArray @('0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008','0.008'));
        PropertyInterestPct=(DArray @('0.030','0.028','0.026','0.024','0.022','0.020','0.019','0.018','0.018','0.018'));
        OtherReinvestmentPct=(DArray @('0.002','0.002','0.001','0.001','0','0','0','0','0','0'));
        NWCPct=(DArray @('0.090','0.090','0.090','0.090','0.090','0.085','0.085','0.085','0.085','0.085'));
        HasDurableMoat=$false; ReturnOnNewCapital=$null
    },
    [ordered]@{
        ID='O3'; Name='Asset-light pivot'; Probability=[decimal]'0.20'; FY2027Revenue=[decimal]'3800';
        PrincipalShareP1=[decimal]'0.96'; HomePriceP1=[decimal]'0.375'; ServiceFeeP1=[decimal]'0.012';
        HomeUnitGrowth=(DArray @('0','-0.20','-0.20','-0.15','-0.10','-0.08','-0.05','-0.03','-0.01','0'));
        HomePriceGrowth=(DArray @('0','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03'));
        ServiceTransactionGrowth=(DArray @('0','0.35','0.30','0.25','0.20','0.15','0.10','0.07','0.04','0.01'));
        ServiceFeeGrowth=(DArray @('0','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03','0.03'));
        OperatingMargin=(DArray @('-0.16','-0.10','-0.05','-0.01','0.02','0.035','0.045','0.05','0.05','0.05'));
        SBCPct=(DArray @('0.09','0.08','0.06','0.05','0.04','0.03','0.025','0.02','0.02','0.02'));
        DAPct=(DArray @('0.012','0.012','0.012','0.011','0.011','0.010','0.010','0.010','0.010','0.010'));
        CapexPct=(DArray @('0.018','0.018','0.015','0.013','0.012','0.011','0.010','0.010','0.010','0.010'));
        PropertyInterestPct=(DArray @('0.030','0.025','0.020','0.015','0.010','0.007','0.005','0.004','0.003','0.003'));
        OtherReinvestmentPct=(DArray @('0.010','0.010','0.008','0.005','0.003','0.002','0.001','0.001','0.001','0.001'));
        NWCPct=(DArray @('0.070','0.060','0.050','0.040','0.035','0.030','0.025','0.025','0.025','0.025'));
        HasDurableMoat=$false; ReturnOnNewCapital=$null
    }
)

function MinDecimal([decimal]$A, [decimal]$B) { if ($A -lt $B) { return $A } return $B }

function Invoke-OutcomeModel {
    param(
        $Outcome,
        [decimal]$Rate,
        [Nullable[decimal]]$BorrowingShare,
        [bool]$HoldPreFadeRatios
    )
    $useL = if ($null -eq $BorrowingShare) { $DebtShare } else { [decimal]$BorrowingShare }
    $p1Revenue = $Period1Q4StubRevenue + $Outcome.FY2027Revenue * $FY2027DaysInPeriod1 / $DaysInYear
    $principalRevenue = $p1Revenue * $Outcome.PrincipalShareP1
    $serviceRevenue = $p1Revenue - $principalRevenue
    $homePrice = $Outcome.HomePriceP1
    $serviceFee = $Outcome.ServiceFeeP1
    $homeUnits = $principalRevenue / $homePrice
    $serviceTransactions = $serviceRevenue / $serviceFee

    $openingDebt = $OpeningFinancingDebt
    $debt = $OpeningFinancingDebt
    $equity = $OpeningModelEquity
    $nwc = $OpeningNetWorkingCapital
    $netFixed = $OpeningNetFixedAndOther
    $nol = $OpeningFederalNOL
    $discountFactor = [decimal]'1'
    $pvCashFlows = [decimal]'0'
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        if ($period -gt 1) {
            $homeUnits *= ([decimal]'1' + $Outcome.HomeUnitGrowth[$i])
            $homePrice *= ([decimal]'1' + $Outcome.HomePriceGrowth[$i])
            $serviceTransactions *= ([decimal]'1' + $Outcome.ServiceTransactionGrowth[$i])
            $serviceFee *= ([decimal]'1' + $Outcome.ServiceFeeGrowth[$i])
            $principalRevenue = $homeUnits * $homePrice
            $serviceRevenue = $serviceTransactions * $serviceFee
        }
        $revenue = $principalRevenue + $serviceRevenue
        $marginIndex = if ($HoldPreFadeRatios -and $period -gt 5) { 4 } else { $i }
        $ratioIndex = if ($HoldPreFadeRatios -and $period -gt 5) { 4 } else { $i }
        $operatingMargin = $Outcome.OperatingMargin[$marginIndex]
        $daPct = $Outcome.DAPct[$ratioIndex]
        $capexPct = $Outcome.CapexPct[$ratioIndex]
        $nwcPct = $Outcome.NWCPct[$ratioIndex]
        $sbcPct = $Outcome.SBCPct[$i]
        $propertyInterestPct = $Outcome.PropertyInterestPct[$i]
        $otherReinvestmentPct = $Outcome.OtherReinvestmentPct[$i]

        $ebit = $revenue * $operatingMargin
        $sbc = $revenue * $sbcPct
        $da = $revenue * $daPct
        $capex = $revenue * $capexPct
        $propertyInterest = $revenue * $propertyInterestPct
        $cashOperatingCosts = $revenue - $propertyInterest - $da - $sbc - $ebit
        $otherReinvestment = $revenue * $otherReinvestmentPct
        $newNWC = $revenue * $nwcPct
        $workingCapitalInvestment = $newNWC - $nwc
        $netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        $netBorrowing = $useL * $netInvestment

        $interestRate = if ($period -le 3) { $ConvertibleEffectiveRate } else { $RefinancingRate }
        $financingInterest = $openingDebt * $interestRate
        $pretaxIncome = $ebit - $financingInterest
        if ($pretaxIncome -gt [decimal]'0') {
            $allowableNOL = $pretaxIncome * $NOLIncomeOffsetLimit
            $nolUsed = MinDecimal $nol $allowableNOL
            $taxableIncome = $pretaxIncome - $nolUsed
            $cashTax = $taxableIncome * $NormalizedTaxRate
            $nol -= $nolUsed
        } else {
            $cashTax = [decimal]'0'
            $nol += -$pretaxIncome
        }
        $netIncome = $pretaxIncome - $cashTax
        $ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $debt = $openingDebt + $netBorrowing
        $netFixed += $capex - $da + $otherReinvestment
        $nwc = $newNWC
        $equity += $netIncome - $ownerCashFlow
        $balanceDifference = ($ValuationDateCash + $nwc + $netFixed) - ($debt + $equity)
        $absoluteBalanceDifference = $balanceDifference
        if ($absoluteBalanceDifference -lt [decimal]'0') { $absoluteBalanceDifference = -$absoluteBalanceDifference }
        if ($absoluteBalanceDifference -gt [decimal]'0.000001') {
            throw "Balance sheet failed to reconcile for $($Outcome.ID), period $($period): $balanceDifference"
        }

        $discountFactor /= ([decimal]'1' + $Rate)
        $pvOwnerCashFlow = $ownerCashFlow * $discountFactor
        $pvCashFlows += $pvOwnerCashFlow
        $growth = if ($period -eq 1) { $null } else { $revenue / $rows[$rows.Count - 1].Revenue - [decimal]'1' }
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; PrincipalRevenue=$principalRevenue; ServiceRevenue=$serviceRevenue;
            HomesSold=$homeUnits; ServiceTransactions=$serviceTransactions; Growth=$growth; OperatingMargin=$operatingMargin;
            EBIT=$ebit; PropertyInterest=$propertyInterest; CashOperatingCosts=$cashOperatingCosts; SBC=$sbc; DA=$da;
            FinancingInterest=$financingInterest; CashTax=$cashTax; NetIncome=$netIncome; Capex=$capex;
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment;
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow;
            NWC=$nwc; NetFixedAndOther=$netFixed; FinancingDebt=$debt; Equity=$equity;
            BalanceDifference=$balanceDifference; DiscountFactor=$discountFactor; PVOwnerCashFlow=$pvOwnerCashFlow; NOL=$nol
        }
        $openingDebt = $debt
    }

    $returnOnNewCapital = if ($Outcome.HasDurableMoat) { $Outcome.ReturnOnNewCapital } else { $Rate }
    $period10 = $rows[9]
    $period11Revenue = $period10.Revenue * ([decimal]'1' + $TerminalGrowth)
    $period11EBIT = $period11Revenue * $period10.OperatingMargin
    $period11NOPAT = $period11EBIT * ([decimal]'1' - $NormalizedTaxRate)
    $period11NetInvestment = ($TerminalGrowth / $returnOnNewCapital) * $period11NOPAT
    $period11NetBorrowing = $useL * $period11NetInvestment
    $period11FinancingInterest = $period10.FinancingDebt * $RefinancingRate
    $period11PretaxIncome = $period11EBIT - $period11FinancingInterest
    $period11NetIncome = $period11PretaxIncome * ([decimal]'1' - $NormalizedTaxRate)
    $period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11NetBorrowing
    $terminalValue = $period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    $pvTerminalValue = $terminalValue * $discountFactor
    $unflooredEquityValue = $pvCashFlows + $pvTerminalValue + $ExcessAssets
    $equityValue = if ($unflooredEquityValue -gt [decimal]'0') { $unflooredEquityValue } else { [decimal]'0' }
    $perShare = $equityValue / $DilutedShares
    $unflooredPerShare = $unflooredEquityValue / $DilutedShares

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Rows=$rows; Rate=$Rate; BorrowingShare=$useL;
        ReturnOnNewCapital=$returnOnNewCapital; ReinvestmentShareOfNOPAT=$TerminalGrowth/$returnOnNewCapital;
        Period11Revenue=$period11Revenue; Period11EBIT=$period11EBIT; Period11NOPAT=$period11NOPAT;
        Period11NetIncome=$period11NetIncome; Period11NetInvestment=$period11NetInvestment;
        Period11NetBorrowing=$period11NetBorrowing; Period11OwnerCashFlow=$period11OwnerCashFlow;
        TerminalValue=$terminalValue; PVCashFlows=$pvCashFlows; PVTerminalValue=$pvTerminalValue;
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue;
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

function F2([decimal]$Value) { return $Value.ToString('0.00') }
function F3([decimal]$Value) { return $Value.ToString('0.000') }
function FPct([decimal]$Value) { return ($Value * [decimal]'100').ToString('0.00') + '%' }

# A small known calculation: 100 discounted twice at 10% must be 82.644628099...
$KnownDF = [decimal]'1'
$KnownDF /= [decimal]'1.10'
$KnownDF /= [decimal]'1.10'
$KnownPV = [decimal]'100' * $KnownDF
$KnownDifference = $KnownPV - [decimal]'82.64462809917355371900826446'
if ($KnownDifference -lt [decimal]'0') { $KnownDifference = -$KnownDifference }
if ($KnownDifference -gt [decimal]'0.000000000000000000000001') {
    throw "Repeated-multiplication discount-factor check failed: $KnownPV"
}

$BaseResults = @{}
$SensitivityResults = @{}
foreach ($outcome in $Outcomes) {
    $base = Invoke-OutcomeModel -Outcome $outcome -Rate $DiscountRate -BorrowingShare $null -HoldPreFadeRatios $false
    $minus = Invoke-OutcomeModel -Outcome $outcome -Rate ($DiscountRate - [decimal]'0.01') -BorrowingShare $null -HoldPreFadeRatios $false
    $plus = Invoke-OutcomeModel -Outcome $outcome -Rate ($DiscountRate + [decimal]'0.01') -BorrowingShare $null -HoldPreFadeRatios $false
    $noBorrowing = Invoke-OutcomeModel -Outcome $outcome -Rate $DiscountRate -BorrowingShare ([decimal]'0') -HoldPreFadeRatios $false
    $hold = Invoke-OutcomeModel -Outcome $outcome -Rate $DiscountRate -BorrowingShare $null -HoldPreFadeRatios $true
    $BaseResults[$outcome.ID] = $base
    $SensitivityResults[$outcome.ID] = [pscustomobject]@{ Minus=$minus; Plus=$plus; NoBorrowing=$noBorrowing; Hold=$hold }
}

# O4 middle case: cash and liquidation proceeds after senior liabilities and wind-down cost.
$ReportedTotalAssets = [decimal]'3740'
$ReportedTotalLiabilities = [decimal]'3148'
$OtherAssetsForLiquidation = $ReportedTotalAssets - $ReportedCash - $RestrictedCash - $Inventory
$LiquidationGrossProceeds = $ValuationDateCash + $RestrictedCash + $Inventory * [decimal]'0.80' + $OtherAssetsForLiquidation * [decimal]'0.50'
$WindDownCost = $Inventory * [decimal]'0.05'
$O4UnflooredEquity = $LiquidationGrossProceeds - $ReportedTotalLiabilities - $WindDownCost
$O4UnflooredPerShare = $O4UnflooredEquity / $DilutedShares
$O4PerShare = if ($O4UnflooredPerShare -gt [decimal]'0') { $O4UnflooredPerShare } else { [decimal]'0' }

Write-Output "KNOWN CHECK | PV of 100 in two periods at 10% | $(F3 $KnownPV)"
Write-Output "CONSTANTS | valuation=$($ValuationDate.ToString('yyyy-MM-dd')) | Treasury=$($TreasuryDate.ToString('yyyy-MM-dd')) $(FPct $Treasury10Y) | ERP=$($DamodaranDate.ToString('yyyy-MM-dd')) $(FPct $EquityRiskPremium) | r=$(FPct $DiscountRate) | g=$(FPct $TerminalGrowth) | shares=$(F3 $DilutedShares) | cash=$(F3 $ValuationDateCash) | excess=$(F3 $ExcessAssets) | L=$(FPct $DebtShare) | pastROIC=$(FPct $OpenDoorPastROICProxy)"
Write-Output "CASH BRIDGE | reported=$(F3 $ReportedCash) | estimated use=$(F3 $EstimatedCashUse) | valuation-date=$(F3 $ValuationDateCash) | minimum=$(F3 $MinimumOperatingCash) | excess=$(F3 $ExcessAssets)"
Write-Output "OPENING BALANCE | cash=$(F3 $ValuationDateCash) | NWC=$(F3 $OpeningNetWorkingCapital) | net fixed/other=$(F3 $OpeningNetFixedAndOther) | debt=$(F3 $OpeningFinancingDebt) | equity=$(F3 $OpeningModelEquity)"
Write-Output "BENCHMARK | Carvana nine-month operating margin=$(FPct $CarvanaOperatingMarginBenchmark) | annualized after-tax ROIC proxy=$(FPct $CarvanaTerminalReturnBenchmark) | Opendoor past ROIC=$(FPct $OpenDoorPastROICProxy)"

foreach ($outcome in $Outcomes) {
    $result = $BaseResults[$outcome.ID]
    Write-Output "OUTCOME $($outcome.ID) | $($outcome.Name) | probability=$(FPct $outcome.Probability)"
    Write-Output "P | Revenue | Principal | Service | Homes | Service tx | Growth | Op margin | EBIT | Property int. | Cash op. costs | SBC | D&A | Financing int. | Cash tax | Net income | Capex | WC investment | Other reinv. | Net borrowing | Owner CF | NWC | Net fixed | Debt | Equity | Balance diff. | PV owner CF"
    foreach ($row in $result.Rows) {
        $growthText = if ($null -eq $row.Growth) { 'n/a' } else { FPct $row.Growth }
        Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} | {10} | {11} | {12} | {13} | {14} | {15} | {16} | {17} | {18} | {19} | {20} | {21} | {22} | {23} | {24} | {25} | {26}" -f `
            $row.Period,(F2 $row.Revenue),(F2 $row.PrincipalRevenue),(F2 $row.ServiceRevenue),(F2 $row.HomesSold),(F2 $row.ServiceTransactions),$growthText,(FPct $row.OperatingMargin),(F2 $row.EBIT),(F2 $row.PropertyInterest),(F2 $row.CashOperatingCosts),(F2 $row.SBC),(F2 $row.DA),(F2 $row.FinancingInterest),(F2 $row.CashTax),(F2 $row.NetIncome),(F2 $row.Capex),(F2 $row.WorkingCapitalInvestment),(F2 $row.OtherReinvestment),(F2 $row.NetBorrowing),(F2 $row.OwnerCashFlow),(F2 $row.NWC),(F2 $row.NetFixedAndOther),(F2 $row.FinancingDebt),(F2 $row.Equity),(F3 $row.BalanceDifference),(F2 $row.PVOwnerCashFlow))
    }
    Write-Output "TERMINAL $($outcome.ID) | R=$(FPct $result.ReturnOnNewCapital) | reinvest/NOPAT=$(FPct $result.ReinvestmentShareOfNOPAT) | P11 revenue=$(F2 $result.Period11Revenue) | P11 EBIT=$(F2 $result.Period11EBIT) | P11 NOPAT=$(F2 $result.Period11NOPAT) | P11 NI=$(F2 $result.Period11NetIncome) | P11 net investment=$(F2 $result.Period11NetInvestment) | P11 borrowing=$(F2 $result.Period11NetBorrowing) | P11 owner CF=$(F2 $result.Period11OwnerCashFlow) | TV=$(F2 $result.TerminalValue)"
    Write-Output "VALUE $($outcome.ID) | PV forecast=$(F2 $result.PVCashFlows) | PV terminal=$(F2 $result.PVTerminalValue) | excess=$(F2 $ExcessAssets) | unfloored equity=$(F2 $result.UnflooredEquityValue) | unfloored/share=$(F3 $result.UnflooredPerShare) | floored/share=$(F3 $result.PerShare)"
    $sens = $SensitivityResults[$outcome.ID]
    Write-Output "SENSITIVITY $($outcome.ID) | r-100bp=$(F3 $sens.Minus.PerShare) [$(F3 $sens.Minus.UnflooredPerShare)] | r+100bp=$(F3 $sens.Plus.PerShare) [$(F3 $sens.Plus.UnflooredPerShare)] | no borrowing=$(F3 $sens.NoBorrowing.PerShare) [$(F3 $sens.NoBorrowing.UnflooredPerShare)] | hold P5 ratios=$(F3 $sens.Hold.PerShare) [$(F3 $sens.Hold.UnflooredPerShare)]"
}

Write-Output "O4 LIQUIDATION | gross proceeds=$(F2 $LiquidationGrossProceeds) | liabilities=$(F2 $ReportedTotalLiabilities) | wind-down=$(F2 $WindDownCost) | unfloored equity=$(F2 $O4UnflooredEquity) | unfloored/share=$(F3 $O4UnflooredPerShare) | floored/share=$(F3 $O4PerShare)"
$ProbabilityTotal = ($Outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + [decimal]'0.10'
if ($ProbabilityTotal -ne [decimal]'1') { throw "Outcome probabilities do not sum to one: $ProbabilityTotal" }
$WeightedPerShare = [decimal]'0'
foreach ($outcome in $Outcomes) { $WeightedPerShare += $outcome.Probability * $BaseResults[$outcome.ID].PerShare }
$WeightedPerShare += [decimal]'0.10' * $O4PerShare
Write-Output "PORTFOLIO | probability total=$(FPct $ProbabilityTotal) | probability-weighted/share=$(F3 $WeightedPerShare)"
