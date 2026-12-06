$ErrorActionPreference = 'Stop'

# SAP model-stage DCF. EUR millions except per-share values and percentages.
# Valuation date: 2026-11-15. Cash flows arrive at each annual period end.

function Interpolate-ThreePoint {
    param(
        [decimal]$Year1,
        [decimal]$Year5,
        [decimal]$Year10,
        [int]$Year
    )
    if ($Year -le 5) {
        return $Year1 + ($Year5 - $Year1) * ([decimal]($Year - 1) / [decimal]4)
    }
    return $Year5 + ($Year10 - $Year5) * ([decimal]($Year - 5) / [decimal]5)
}

function New-Model {
    param(
        [pscustomobject]$Outcome,
        [decimal]$FinancingShare,
        [bool]$HoldYear5Ratios
    )

    $modelRows = [System.Collections.Generic.List[object]]::new()
    $priorRevenue = $script:TrailingRevenue
    $priorCoreRevenue = $script:TrailingCoreRevenue
    $priorInvestedCapital = $script:OpeningInvestedCapital
    $priorDebt = $script:OpeningDebt
    $priorNopat = [decimal]0

    for ($year = 1; $year -le 10; $year++) {
        if ($year -eq 1) {
            $revenue = $Outcome.Period1Revenue
            $coreRevenue = $revenue * $Outcome.Period1CoreShare
        }
        else {
            $revenue = $priorRevenue * (1 + $Outcome.RevenueGrowth[$year - 2])
            $coreRevenue = $priorCoreRevenue * (1 + $Outcome.CoreGrowth[$year - 2])
        }
        $atsRevenue = $revenue - $coreRevenue
        $revenueGrowth = $revenue / $priorRevenue - 1

        $ratioYear = $year
        if ($HoldYear5Ratios -and $year -gt 5) { $ratioYear = 5 }
        $grossMargin = Interpolate-ThreePoint $Outcome.GrossMargin[0] $Outcome.GrossMargin[1] $Outcome.GrossMargin[2] $ratioYear
        $operatingMargin = Interpolate-ThreePoint $Outcome.OperatingMargin[0] $Outcome.OperatingMargin[1] $Outcome.OperatingMargin[2] $ratioYear
        $daRatio = Interpolate-ThreePoint $Outcome.DARatio[0] $Outcome.DARatio[1] $Outcome.DARatio[2] $ratioYear
        $capexRatio = Interpolate-ThreePoint $Outcome.CapexRatio[0] $Outcome.CapexRatio[1] $Outcome.CapexRatio[2] $ratioYear
        $otherRatio = Interpolate-ThreePoint $Outcome.OtherReinvestmentRatio[0] $Outcome.OtherReinvestmentRatio[1] $Outcome.OtherReinvestmentRatio[2] $ratioYear
        $sbcRatio = Interpolate-ThreePoint $Outcome.SBCRatio[0] $Outcome.SBCRatio[1] $Outcome.SBCRatio[2] $ratioYear
        $taxRate = Interpolate-ThreePoint $Outcome.TaxRate[0] $Outcome.TaxRate[1] $Outcome.TaxRate[2] $ratioYear

        $grossProfit = $revenue * $grossMargin
        $operatingProfit = $revenue * $operatingMargin
        $interestRate = $script:InterestRates[$year - 1]
        $interestExpense = $priorDebt * $interestRate
        $profitBeforeTax = $operatingProfit - $interestExpense
        $taxExpense = $profitBeforeTax * $taxRate
        $profitAfterTax = $profitBeforeTax - $taxExpense
        $nci = $revenue * $script:NciRevenueRatio
        $netIncomeCommon = $profitAfterTax - $nci
        $nopat = $operatingProfit * (1 - $taxRate)

        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $workingCapitalInvestment = ($revenue - $priorRevenue) * $Outcome.WorkingCapitalIncrementRatio
        $otherReinvestment = $revenue * $otherRatio
        $netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        $netBorrowing = $FinancingShare * $netInvestment
        $ownerCash = $netIncomeCommon + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $closingInvestedCapital = $priorInvestedCapital + $netInvestment
        $closingDebt = $priorDebt + $netBorrowing
        $closingOperatingEquity = $closingInvestedCapital - $closingDebt
        $sbc = $revenue * $sbcRatio

        $modelRows.Add([pscustomobject]@{
            Year=$year
            PeriodEnd=$script:ValuationDate.AddYears($year).ToString('yyyy-MM-dd')
            ATSRevenue=$atsRevenue
            CoreRevenue=$coreRevenue
            Revenue=$revenue
            RevenueGrowth=$revenueGrowth
            GrossMargin=$grossMargin
            GrossProfit=$grossProfit
            OperatingMargin=$operatingMargin
            OperatingProfit=$operatingProfit
            InterestRate=$interestRate
            InterestExpense=$interestExpense
            ProfitBeforeTax=$profitBeforeTax
            TaxRate=$taxRate
            TaxExpense=$taxExpense
            ProfitAfterTax=$profitAfterTax
            NCI=$nci
            NetIncomeCommon=$netIncomeCommon
            SBC=$sbc
            DA=$da
            Capex=$capex
            WCInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash
            OpeningInvestedCapital=$priorInvestedCapital
            ClosingInvestedCapital=$closingInvestedCapital
            OpeningDebt=$priorDebt
            ClosingDebt=$closingDebt
            ClosingOperatingEquity=$closingOperatingEquity
            NOPAT=$nopat
        })

        $priorRevenue = $revenue
        $priorCoreRevenue = $coreRevenue
        $priorInvestedCapital = $closingInvestedCapital
        $priorDebt = $closingDebt
        $priorNopat = $nopat
    }

    $year10 = $modelRows[9]
    $terminalRatioYear = 10
    if ($HoldYear5Ratios) { $terminalRatioYear = 5 }
    $terminalRevenue = $year10.Revenue * (1 + $Outcome.TerminalGrowth)
    $terminalOperatingMargin = Interpolate-ThreePoint $Outcome.OperatingMargin[0] $Outcome.OperatingMargin[1] $Outcome.OperatingMargin[2] $terminalRatioYear
    $terminalDARatio = Interpolate-ThreePoint $Outcome.DARatio[0] $Outcome.DARatio[1] $Outcome.DARatio[2] $terminalRatioYear
    $terminalCapexRatio = Interpolate-ThreePoint $Outcome.CapexRatio[0] $Outcome.CapexRatio[1] $Outcome.CapexRatio[2] $terminalRatioYear
    $terminalOtherRatio = Interpolate-ThreePoint $Outcome.OtherReinvestmentRatio[0] $Outcome.OtherReinvestmentRatio[1] $Outcome.OtherReinvestmentRatio[2] $terminalRatioYear
    $terminalTaxRate = Interpolate-ThreePoint $Outcome.TaxRate[0] $Outcome.TaxRate[1] $Outcome.TaxRate[2] $terminalRatioYear
    $terminalOperatingProfit = $terminalRevenue * $terminalOperatingMargin
    $terminalInterest = $year10.ClosingDebt * $script:InterestRates[9]
    $terminalProfitBeforeTax = $terminalOperatingProfit - $terminalInterest
    $terminalTax = $terminalProfitBeforeTax * $terminalTaxRate
    $terminalNci = $terminalRevenue * $script:NciRevenueRatio
    $terminalNetIncome = $terminalProfitBeforeTax - $terminalTax - $terminalNci
    $terminalNopat = $terminalOperatingProfit * (1 - $terminalTaxRate)
    $terminalDA = $terminalRevenue * $terminalDARatio
    $terminalCapex = $terminalRevenue * $terminalCapexRatio
    $terminalWCInvestment = ($terminalRevenue - $year10.Revenue) * $Outcome.WorkingCapitalIncrementRatio
    $terminalOtherReinvestment = $terminalRevenue * $terminalOtherRatio
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOtherReinvestment
    $terminalNetBorrowing = $FinancingShare * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    $terminalClosingInvestedCapital = $year10.ClosingInvestedCapital + $terminalNetInvestment
    $terminalReinvestmentRate = $terminalNetInvestment / $terminalNopat
    $terminalImpliedReturn = $Outcome.TerminalGrowth / $terminalReinvestmentRate
    $terminalIncrementalReturn = ($terminalNopat - $year10.NOPAT) / $terminalNetInvestment
    $terminalOverallRoic = $terminalNopat / (($year10.ClosingInvestedCapital + $terminalClosingInvestedCapital) / 2)

    [pscustomobject]@{
        Rows=$modelRows
        Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue
            RevenueGrowth=$Outcome.TerminalGrowth
            OperatingMargin=$terminalOperatingMargin
            OperatingProfit=$terminalOperatingProfit
            TaxRate=$terminalTaxRate
            NOPAT=$terminalNopat
            NetIncomeCommon=$terminalNetIncome
            DA=$terminalDA
            Capex=$terminalCapex
            WCInvestment=$terminalWCInvestment
            OtherReinvestment=$terminalOtherReinvestment
            NetInvestment=$terminalNetInvestment
            NetBorrowing=$terminalNetBorrowing
            OwnerCash=$terminalOwnerCash
            OpeningInvestedCapital=$year10.ClosingInvestedCapital
            ClosingInvestedCapital=$terminalClosingInvestedCapital
            ReinvestmentRate=$terminalReinvestmentRate
            ImpliedReturn=$terminalImpliedReturn
            IncrementalReturn=$terminalIncrementalReturn
            OverallROIC=$terminalOverallRoic
        }
    }
}

function Get-DCFValue {
    param(
        [pscustomobject]$Model,
        [decimal]$DiscountRate,
        [decimal]$TerminalGrowth,
        [decimal]$ExcessAssets,
        [decimal]$Shares
    )
    $discountFactor = [decimal]1
    $pvForecast = [decimal]0
    foreach ($row in $Model.Rows) {
        $discountFactor = $discountFactor * (1 + $DiscountRate)
        $pvForecast += $row.OwnerCash / $discountFactor
    }
    $terminalValue = $Model.Terminal.OwnerCash / ($DiscountRate - $TerminalGrowth)
    $pvTerminal = $terminalValue / $discountFactor
    $unflooredEquityValue = $pvForecast + $pvTerminal + $ExcessAssets
    $reportedEquityValue = $unflooredEquityValue
    if ($reportedEquityValue -lt 0) { $reportedEquityValue = [decimal]0 }
    [pscustomobject]@{
        PVForecast=$pvForecast
        TerminalValue=$terminalValue
        PVTerminal=$pvTerminal
        ExcessAssets=$ExcessAssets
        UnflooredEquityValue=$unflooredEquityValue
        EquityValue=$reportedEquityValue
        PerShare=$reportedEquityValue / $Shares
        UnflooredPerShare=$unflooredEquityValue / $Shares
    }
}

function Show-Schedule {
    param([string]$ID, [pscustomobject]$Model)
    ''
    "$ID INCOME STATEMENT AND SEGMENT DRIVERS"
    'Yr End        ATS rev Core rev Total rev Growth Gross profit Gross% Op profit Op% Interest PBT Tax exp NCI NI common SBC'
    foreach ($row in $Model.Rows) {
        '{0,2} {1} {2,8:N0} {3,8:N0} {4,9:N0} {5,6:P1} {6,12:N0} {7,6:P1} {8,9:N0} {9,5:P1} {10,8:N0} {11,8:N0} {12,7:N0} {13,4:N0} {14,9:N0} {15,8:N0}' -f $row.Year,$row.PeriodEnd,$row.ATSRevenue,$row.CoreRevenue,$row.Revenue,$row.RevenueGrowth,$row.GrossProfit,$row.GrossMargin,$row.OperatingProfit,$row.OperatingMargin,$row.InterestExpense,$row.ProfitBeforeTax,$row.TaxExpense,$row.NCI,$row.NetIncomeCommon,$row.SBC
    }
    ''
    "$ID OWNER-CASH BRIDGE"
    'Yr NI common +D&A -Capex -WC invest -Other reinvest +Net borrow =Owner cash OCF margin'
    foreach ($row in $Model.Rows) {
        '{0,2} {1,9:N0} {2,7:N0} {3,7:N0} {4,10:N0} {5,15:N0} {6,11:N0} {7,11:N0} {8,9:P1}' -f $row.Year,$row.NetIncomeCommon,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,($row.OwnerCash/$row.Revenue)
    }
    ''
    "$ID OPERATING BALANCE SHEET"
    'Yr Opening IC Net investment Closing IC Opening debt Net borrowing Closing debt Closing operating equity'
    foreach ($row in $Model.Rows) {
        '{0,2} {1,10:N0} {2,14:N0} {3,10:N0} {4,12:N0} {5,13:N0} {6,12:N0} {7,24:N0}' -f $row.Year,$row.OpeningInvestedCapital,$row.NetInvestment,$row.ClosingInvestedCapital,$row.OpeningDebt,$row.NetBorrowing,$row.ClosingDebt,$row.ClosingOperatingEquity
    }
}

'KNOWN DECIMAL TEST'
$knownDecimal = [decimal]10 / [decimal]4
'10 / 4 = {0}' -f $knownDecimal
if ($knownDecimal -ne [decimal]2.5) { throw 'Decimal arithmetic test failed.' }

# Common constants and calculation inputs.
$script:ValuationDate = [datetime]'2026-11-15'
$treasury10Year = [decimal]0.0515
$impliedErp = [decimal]0.0441
$discountRate = $treasury10Year + $impliedErp
$shares = [decimal]1151.677
$researchExcessLiquidAssets = [decimal]6260
$researchEquityInvestments = [decimal]6716
$researchExcessAssets = $researchExcessLiquidAssets + $researchEquityInvestments
$postBalanceSheetBuybacks = [decimal](1.866261 + 1.862771 + 1.863214 + 1.888545 + 1.873055 + 1.877576 + 1.913519 + 1.938202 + 1.960188 + 1.976736 + 1.63898088 + 2.020080 + 1.993506 + 2.015686 + 2.058571 + 0.59070482 + 2.134734 + 2.148032 + 2.140349 + 2.119346 + 2.093269 + 2.124310 + 2.095977 + 87.76683512 + 1.26671569 + 2.176284 + 2.102437)
$valuationExcessAssets = $researchExcessAssets - $postBalanceSheetBuybacks

$script:OpeningDebt = [decimal](8550 + 1684)
$openingEquity = [decimal]46461
$script:OpeningInvestedCapital = $openingEquity + $script:OpeningDebt - $researchExcessAssets
$lenderShare = $script:OpeningDebt / $script:OpeningInvestedCapital
$script:TrailingRevenue = [decimal]39387
$script:TrailingCoreRevenue = [decimal]4121
$script:NciRevenueRatio = [decimal]0.002
$script:InterestRates = [decimal[]]@(0.035,0.0375,0.0375,0.040,0.040,0.040,0.040,0.040,0.040,0.040)

# Period 1 is 46/92 of implied Q4 2026 plus 319/365 of the outcome's FY2027.
$fy2025Revenue = [decimal]36800
$guidedFy2026Revenue = $fy2025Revenue * (1 + [decimal]0.106)
$actualNineMonth2026Revenue = [decimal]29703
$guidedQ42026Revenue = $guidedFy2026Revenue - $actualNineMonth2026Revenue
$futureQ42026Revenue = $guidedQ42026Revenue * ([decimal]46 / [decimal]92)
$fy2027O1 = $guidedFy2026Revenue * (1 + [decimal]0.10)
$fy2027O2 = $guidedFy2026Revenue * (1 + [decimal]0.06)
$fy2027O3 = $guidedFy2026Revenue * (1 + [decimal]0.13)
$fy2027O4 = $guidedFy2026Revenue * (1 + [decimal]0.01)
$guidedOperatingMarginProxy = [decimal]12000 / $guidedFy2026Revenue
$q3AnnualizedRevenue = [decimal]10270 * [decimal]4
$q3AnnualizedCapex = ([decimal]521 - [decimal]354) * [decimal]4
$q3AnnualizedDA = ([decimal]954 - [decimal]621) * [decimal]4
$q3AnnualizedCapexRatio = $q3AnnualizedCapex / $q3AnnualizedRevenue
$q3AnnualizedDARatio = $q3AnnualizedDA / $q3AnnualizedRevenue

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Suite migration compounding'; Probability=[decimal]0.47
        Period1Revenue=$futureQ42026Revenue + $fy2027O1 * ([decimal]319/[decimal]365); Period1CoreShare=[decimal]0.095
        RevenueGrowth=[decimal[]]@(0.10,0.10,0.08,0.08,0.06,0.06,0.06,0.06,0.05)
        CoreGrowth=[decimal[]]@(-0.04,-0.04,-0.03,-0.02,-0.01,0.00,0.005,0.01,0.01)
        GrossMargin=[decimal[]]@(0.731,0.750,0.765); OperatingMargin=[decimal[]]@(0.270,0.315,0.325)
        DARatio=[decimal[]]@(0.032,0.025,0.020); CapexRatio=[decimal[]]@(0.021,0.020,0.018)
        OtherReinvestmentRatio=[decimal[]]@(0.030,0.025,0.029); SBCRatio=[decimal[]]@(0.045,0.040,0.035)
        TaxRate=[decimal[]]@(0.290,0.280,0.280); WorkingCapitalIncrementRatio=[decimal]0.05; TerminalGrowth=[decimal]0.030
    },
    [pscustomobject]@{
        ID='O2'; Name='Migration deferral'; Probability=[decimal]0.25
        Period1Revenue=$futureQ42026Revenue + $fy2027O2 * ([decimal]319/[decimal]365); Period1CoreShare=[decimal]0.105
        RevenueGrowth=[decimal[]]@(0.06,0.06,0.04,0.04,0.03,0.03,0.03,0.03,0.03)
        CoreGrowth=[decimal[]]@(-0.05,-0.05,-0.04,-0.03,-0.02,-0.01,0.00,0.00,0.00)
        GrossMargin=[decimal[]]@(0.725,0.720,0.730); OperatingMargin=[decimal[]]@(0.240,0.245,0.260)
        DARatio=[decimal[]]@(0.033,0.030,0.025); CapexRatio=[decimal[]]@(0.022,0.022,0.020)
        OtherReinvestmentRatio=[decimal[]]@(0.030,0.030,0.036); SBCRatio=[decimal[]]@(0.050,0.048,0.045)
        TaxRate=[decimal[]]@(0.290,0.280,0.280); WorkingCapitalIncrementRatio=[decimal]0.02; TerminalGrowth=[decimal]0.025
    },
    [pscustomobject]@{
        ID='O3'; Name='AI platform breakout'; Probability=[decimal]0.18
        Period1Revenue=$futureQ42026Revenue + $fy2027O3 * ([decimal]319/[decimal]365); Period1CoreShare=[decimal]0.085
        RevenueGrowth=[decimal[]]@(0.13,0.13,0.11,0.11,0.10,0.10,0.09,0.08,0.05)
        CoreGrowth=[decimal[]]@(-0.08,-0.08,-0.07,-0.06,-0.05,-0.04,-0.03,-0.02,0.00)
        GrossMargin=[decimal[]]@(0.740,0.780,0.800); OperatingMargin=[decimal[]]@(0.290,0.360,0.390)
        DARatio=[decimal[]]@(0.033,0.025,0.020); CapexRatio=[decimal[]]@(0.025,0.022,0.022)
        OtherReinvestmentRatio=[decimal[]]@(0.040,0.035,0.028); SBCRatio=[decimal[]]@(0.050,0.045,0.040)
        TaxRate=[decimal[]]@(0.290,0.280,0.280); WorkingCapitalIncrementRatio=[decimal]0.08; TerminalGrowth=[decimal]0.035
    },
    [pscustomobject]@{
        ID='O4'; Name='Agent disintermediation'; Probability=[decimal]0.10
        Period1Revenue=$futureQ42026Revenue + $fy2027O4 * ([decimal]319/[decimal]365); Period1CoreShare=[decimal]0.115
        RevenueGrowth=[decimal[]]@(0.01,-0.02,-0.02,-0.02,-0.04,-0.04,-0.03,-0.015,0.005)
        CoreGrowth=[decimal[]]@(-0.06,-0.06,-0.06,-0.06,-0.05,-0.04,-0.03,-0.02,0.00)
        GrossMargin=[decimal[]]@(0.700,0.630,0.580); OperatingMargin=[decimal[]]@(0.200,0.150,0.110)
        DARatio=[decimal[]]@(0.035,0.035,0.030); CapexRatio=[decimal[]]@(0.025,0.025,0.022)
        OtherReinvestmentRatio=[decimal[]]@(0.030,0.025,0.0203); SBCRatio=[decimal[]]@(0.055,0.055,0.050)
        TaxRate=[decimal[]]@(0.290,0.270,0.270); WorkingCapitalIncrementRatio=[decimal]0.02; TerminalGrowth=[decimal]0.015
    }
)

''
'COMMON CONSTANTS'
'Treasury 10Y={0:P2}; implied ERP={1:P2}; r={2:P2}' -f $treasury10Year,$impliedErp,$discountRate
'Research excess assets={0:N3}; post-balance buybacks={1:N6}; valuation excess assets={2:N6}' -f $researchExcessAssets,$postBalanceSheetBuybacks,$valuationExcessAssets
'Debt={0:N3}; equity={1:N3}; excess assets={2:N3}; operating IC={3:N3}; L={4:P6}; shares={5:N3}' -f $script:OpeningDebt,$openingEquity,$researchExcessAssets,$script:OpeningInvestedCapital,$lenderShare,$shares
'FY26 guided revenue proxy={0:N3}; implied Q4={1:N3}; future Q4 after valuation date={2:N3}' -f $guidedFy2026Revenue,$guidedQ42026Revenue,$futureQ42026Revenue
'FY26 midpoint op-margin proxy={0:P4}; Q3 annualized revenue={1:N3}; capex={2:N3} ({3:P4}); D&A={4:N3} ({5:P4})' -f $guidedOperatingMarginProxy,$q3AnnualizedRevenue,$q3AnnualizedCapex,$q3AnnualizedCapexRatio,$q3AnnualizedDA,$q3AnnualizedDARatio

$allResults = [System.Collections.Generic.List[object]]::new()
$probabilitySum = [decimal]0
$weightedValue = [decimal]0
$weightedZeroBorrowValue = [decimal]0
$weightedHoldRatiosValue = [decimal]0
$weightedLowRateValue = [decimal]0
$weightedHighRateValue = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $baseModel = New-Model $outcome $lenderShare $false
    $zeroBorrowModel = New-Model $outcome ([decimal]0) $false
    $holdRatiosModel = New-Model $outcome $lenderShare $true
    $baseValue = Get-DCFValue $baseModel $discountRate $outcome.TerminalGrowth $valuationExcessAssets $shares
    $zeroBorrowValue = Get-DCFValue $zeroBorrowModel $discountRate $outcome.TerminalGrowth $valuationExcessAssets $shares
    $holdRatiosValue = Get-DCFValue $holdRatiosModel $discountRate $outcome.TerminalGrowth $valuationExcessAssets $shares
    $lowRateValue = Get-DCFValue $baseModel ($discountRate - [decimal]0.01) $outcome.TerminalGrowth $valuationExcessAssets $shares
    $highRateValue = Get-DCFValue $baseModel ($discountRate + [decimal]0.01) $outcome.TerminalGrowth $valuationExcessAssets $shares
    $weightedValue += $outcome.Probability * $baseValue.PerShare
    $weightedZeroBorrowValue += $outcome.Probability * $zeroBorrowValue.PerShare
    $weightedHoldRatiosValue += $outcome.Probability * $holdRatiosValue.PerShare
    $weightedLowRateValue += $outcome.Probability * $lowRateValue.PerShare
    $weightedHighRateValue += $outcome.Probability * $highRateValue.PerShare
    $allResults.Add([pscustomobject]@{
        Outcome=$outcome; BaseModel=$baseModel; BaseValue=$baseValue
        ZeroBorrowModel=$zeroBorrowModel; ZeroBorrowValue=$zeroBorrowValue
        HoldRatiosModel=$holdRatiosModel; HoldRatiosValue=$holdRatiosValue
        LowRateValue=$lowRateValue; HighRateValue=$highRateValue
    })
    Show-Schedule $outcome.ID $baseModel
    ''
    "$($outcome.ID) TERMINAL AND VALUE"
    'Terminal rev={0:N0}; op margin={1:P2}; NI common={2:N0}; D&A={3:N0}; capex={4:N0}; WC={5:N0}; other={6:N0}; net investment={7:N0}; net borrowing={8:N0}; owner cash={9:N0}' -f $baseModel.Terminal.Revenue,$baseModel.Terminal.OperatingMargin,$baseModel.Terminal.NetIncomeCommon,$baseModel.Terminal.DA,$baseModel.Terminal.Capex,$baseModel.Terminal.WCInvestment,$baseModel.Terminal.OtherReinvestment,$baseModel.Terminal.NetInvestment,$baseModel.Terminal.NetBorrowing,$baseModel.Terminal.OwnerCash
    'Reinvestment rate={0:P2}; g/reinvestment={1:P2}; incremental BS return={2:P2}; overall terminal ROIC={3:P2}' -f $baseModel.Terminal.ReinvestmentRate,$baseModel.Terminal.ImpliedReturn,$baseModel.Terminal.IncrementalReturn,$baseModel.Terminal.OverallROIC
    'PV forecast={0:N0}; terminal value at t10={1:N0}; PV terminal={2:N0}; excess assets={3:N0}; unfloored equity={4:N0}; per share={5:N2}' -f $baseValue.PVForecast,$baseValue.TerminalValue,$baseValue.PVTerminal,$baseValue.ExcessAssets,$baseValue.UnflooredEquityValue,$baseValue.PerShare
    'Per share zero net borrowing={0:N2}; ratios held at Y5={1:N2}; r-100bp={2:N2}; r+100bp={3:N2}' -f $zeroBorrowValue.PerShare,$holdRatiosValue.PerShare,$lowRateValue.PerShare,$highRateValue.PerShare
}

''
'CHECKS AND SUMMARY'
'Probability sum={0}; difference from one={1}' -f $probabilitySum,([decimal]1-$probabilitySum)
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) { throw 'Probabilities do not sum to one.' }
'Probability-weighted scenario value per share={0:N2}' -f $weightedValue
'Weighted zero-borrow={0:N2}; hold-Y5={1:N2}; r-100bp={2:N2}; r+100bp={3:N2}' -f $weightedZeroBorrowValue,$weightedHoldRatiosValue,$weightedLowRateValue,$weightedHighRateValue
'ID Probability PerShare ZeroBorrow HoldY5 r-100bp r+100bp Y10Revenue Y10OCF TerminalGrowth TerminalROIC'
foreach ($result in $allResults) {
    $o = $result.Outcome
    $row10 = $result.BaseModel.Rows[9]
    '{0} {1:P1} {2,8:N2} {3,10:N2} {4,8:N2} {5,8:N2} {6,8:N2} {7,10:N0} {8,9:N0} {9,7:P1} {10,8:P2}' -f $o.ID,$o.Probability,$result.BaseValue.PerShare,$result.ZeroBorrowValue.PerShare,$result.HoldRatiosValue.PerShare,$result.LowRateValue.PerShare,$result.HighRateValue.PerShare,$row10.Revenue,$row10.OwnerCash,$o.TerminalGrowth,$result.BaseModel.Terminal.OverallROIC
}
