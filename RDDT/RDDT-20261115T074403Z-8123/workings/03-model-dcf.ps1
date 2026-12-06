# Reddit, Inc. (RDDT) outcome DCF model
# Valuation date: 2026-11-15
# Units: USD millions except per-share data, rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { return [decimal]$Value }
function F([decimal]$Value, [int]$Places = 3) { return $Value.ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$Value, [int]$Places = 2) { return ($Value * (D '100')).ToString("N$Places", [Globalization.CultureInfo]::InvariantCulture) + '%' }

# Calculation-tool check and common hurdle rate, set before any schedule.
$KnownCheck = (D '1') / (D '8')
$Treasury10Y = (D '5.15') / (D '100')
$ImpliedErp = (D '4.41') / (D '100')
$R = $Treasury10Y + $ImpliedErp

# Research-stage constants.
$ValuationDate = [datetime]'2026-11-15'
$Shares = D '206.3'
$ReportedExcessAssets = D '2433.432'
$MinimumOperatingCash = D '600.000'
$OpeningDebt = D '0'
$BaseAdRevenue = D '2923.014'
$BaseOtherRevenue = D '165.866'
$BaseRevenue = D '3088.880'

# September 30, 2026 operating balance sheet.
$AccountsReceivable = D '730.083'
$PrepaidsAndOtherCurrent = D '93.009'
$AccountsPayable = D '110.246'
$AccruedAndOtherCurrent = D '238.598'
$PpeNet = D '11.489'
$OperatingRou = D '28.030'
$IntangiblesNet = D '10.086'
$Goodwill = D '42.174'
$OtherNoncurrentAssets = D '13.726'
$LeaseCurrent = D '8.364'
$LeaseNoncurrent = D '23.045'
$OtherNoncurrentLiabilities = D '0.068'
$BaseOperatingNwc = $AccountsReceivable + $PrepaidsAndOtherCurrent - $AccountsPayable - $AccruedAndOtherCurrent
$BaseNetFixedOther = $PpeNet + $OperatingRou + $IntangiblesNet + $Goodwill + $OtherNoncurrentAssets - $LeaseCurrent - $LeaseNoncurrent - $OtherNoncurrentLiabilities
$BaseInvestedCapital = $MinimumOperatingCash + $BaseOperatingNwc + $BaseNetFixedOther
$L = if ($BaseInvestedCapital -ne (D '0')) { $OpeningDebt / $BaseInvestedCapital } else { D '0' }

# Estimate cash earned from 2026-10-01 through 2026-11-15 so the 2026-09-30
# excess-asset balance is aligned with the valuation date. Exactly half of Q4
# elapsed (46 of 92 days); the estimate uses the Q4 guidance midpoint.
$Q4RevenueMid = D '1015.000'
$Q4AdjustedEbitdaMid = D '495.000'
$Q3SbcPlusTax = D '136.419'
$Q3Revenue = D '894.957'
$Q4SbcPlusTaxRate = $Q3SbcPlusTax / $Q3Revenue
$Q4DaRate = D '0.0050'
$Q4CapexRate = D '0.0035'
$Q4CashTaxRate = D '0.05'
$Q4PriorRevenue = D '725.607'
$Q4WcCoefficient = D '0.16'
$Q4Da = $Q4RevenueMid * $Q4DaRate
$Q4Capex = $Q4RevenueMid * $Q4CapexRate
$Q4WcInvestment = ($Q4RevenueMid - $Q4PriorRevenue) * $Q4WcCoefficient
$Q4OperatingIncomeProxy = $Q4AdjustedEbitdaMid - ($Q4RevenueMid * $Q4SbcPlusTaxRate) - $Q4Da
$Q4Tax = $Q4OperatingIncomeProxy * $Q4CashTaxRate
$Q4NetIncomeExCashInterest = $Q4OperatingIncomeProxy - $Q4Tax
$Q4OwnerCash = $Q4NetIncomeExCashInterest + $Q4Da - $Q4Capex - $Q4WcInvestment
$PreValuationOwnerCash = $Q4OwnerCash * (D '0.5')
$ValuationDateExcessAssets = $ReportedExcessAssets + $PreValuationOwnerCash

# Period-one component inputs. Period 1 is 2026-11-16 through 2027-11-15:
# half of guided Q4 2026, Q1-Q3 2027, and half of Q4 2027.
$Q1_2026 = D '663.411'
$Q2_2026 = D '804.905'
$Q3_2026 = D '894.957'
$FutureHalfQ4_2026 = $Q4RevenueMid * (D '0.5')

# Latest-quarter annualized comparison inputs.
$Q3AnnualizedRevenue = $Q3Revenue * (D '4')
$Q3OperatingIncome = D '261.586'
$Q3OperatingMargin = $Q3OperatingIncome / $Q3Revenue
$Q3AdjustedEbitda = D '402.265'
$Q3AdjustedEbitdaMargin = $Q3AdjustedEbitda / $Q3Revenue
$Q3CapexAnnualized = (D '1.229') * (D '4')
$Q3DaAnnualized = (D '4.260') * (D '4')
$Q3TaxAnnualized = (D '5.785') * (D '4')
$Q3TaxRate = (D '5.785') / ((D '261.586') + (D '27.463'))

# Historical operating-return proxies, deliberately not treated as economic
# returns because R&D, marketing and cloud infrastructure are expensed.
$Fy2025OperatingIncome = D '441.984'
$NormalizedTaxRate = D '0.24'
$Fy2025NopatProxy = $Fy2025OperatingIncome * ((D '1') - $NormalizedTaxRate)
$Fy2025Nwc = (D '590.162') + (D '69.012') - (D '62.929') - (D '201.331')
$Fy2025NetFixedOther = (D '12.710') + (D '20.788') + (D '15.521') + (D '42.174') + (D '11.995') - (D '7.023') - (D '16.191') - (D '22.661')
$Fy2025InvestedCapital = $MinimumOperatingCash + $Fy2025Nwc + $Fy2025NetFixedOther
$Fy2025ReturnProxy = $Fy2025NopatProxy / $Fy2025InvestedCapital
$TtmOperatingIncome = $BaseRevenue - (D '2180.838')
$TtmNopatProxy = $TtmOperatingIncome * ((D '1') - $NormalizedTaxRate)
$TtmReturnProxy = $TtmNopatProxy / $BaseInvestedCapital

function A([string[]]$Values) {
    [decimal[]]$Out = @()
    foreach ($Value in $Values) { $Out += D $Value }
    return $Out
}

$Scenarios = @(
    [ordered]@{
        Id='O1'; Name='Direct Destination'; Probability=(D '0.34')
        QuarterGrowth=(A @('0.35','0.30','0.26','0.22')); P1Other=(D '190')
        AdVolume=(A @('0.14','0.08','0.07','0.06','0.05','0.06','0.05','0.04','0.035','0.03'))
        AdPrice=(A @('0','0.05','0.04','0.03','0.025','0.04','0.04','0.04','0.035','0.03'))
        OtherGrowth=(A @('0','0.10','0.08','0.06','0.05','0.06','0.05','0.05','0.04','0.04'))
        GrossMargin=(A @('0.915','0.917','0.919','0.920','0.921','0.922','0.923','0.924','0.925','0.925'))
        OperatingMargin=(A @('0.300','0.330','0.350','0.370','0.380','0.380','0.382','0.384','0.385','0.385'))
        CashTaxRate=(A @('0.05','0.12','0.18','0.22','0.24','0.24','0.24','0.24','0.24','0.24'))
        SbcRate=(A @('0.150','0.130','0.120','0.110','0.100','0.100','0.095','0.095','0.090','0.090'))
        DaRate=(A @('0.0055','0.0054','0.0053','0.0052','0.0051','0.0050','0.0050','0.0050','0.0050','0.0050'))
        CapexRate=(A @('0.0035','0.0038','0.0040','0.0042','0.0045','0.0047','0.0049','0.0051','0.0053','0.0055'))
        WcCoefficient=(D '0.16'); TerminalGrowth=(D '0.04'); PreFadeYear=6
    },
    [ordered]@{
        Id='O2'; Name='Search Symbiosis'; Probability=(D '0.31')
        QuarterGrowth=(A @('0.20','0.16','0.12','0.10')); P1Other=(D '175')
        AdVolume=(A @('0.05','0.03','0.025','0.02','0.015','0.015','0.015','0.01','0.01','0.01'))
        AdPrice=(A @('0','0.05','0.045','0.04','0.035','0.035','0.035','0.035','0.035','0.035'))
        OtherGrowth=(A @('0','0.05','0.04','0.03','0.03','0.03','0.03','0.03','0.03','0.03'))
        GrossMargin=(A @('0.912','0.912','0.913','0.913','0.914','0.914','0.914','0.915','0.915','0.915'))
        OperatingMargin=(A @('0.290','0.290','0.290','0.290','0.290','0.292','0.294','0.296','0.298','0.300'))
        CashTaxRate=(A @('0.05','0.10','0.15','0.20','0.23','0.24','0.24','0.24','0.24','0.24'))
        SbcRate=(A @('0.150','0.140','0.130','0.120','0.115','0.110','0.105','0.105','0.100','0.100'))
        DaRate=(A @('0.0055','0.0054','0.0053','0.0052','0.0051','0.0050','0.0050','0.0050','0.0050','0.0050'))
        CapexRate=(A @('0.0035','0.0037','0.0039','0.0041','0.0043','0.0045','0.0047','0.0048','0.0049','0.0050'))
        WcCoefficient=(D '0.15'); TerminalGrowth=(D '0.03'); PreFadeYear=5
    },
    [ordered]@{
        Id='O3'; Name='Data Utility'; Probability=(D '0.11')
        QuarterGrowth=(A @('0.40','0.35','0.30','0.28')); P1Other=(D '280')
        AdVolume=(A @('0.12','0.08','0.07','0.06','0.05','0.05','0.04','0.035','0.03','0.025'))
        AdPrice=(A @('0','0.0556','0.0467','0.0377','0.0286','0.05','0.05','0.045','0.035','0.035'))
        OtherGrowth=(A @('0','0.50','0.45','0.40','0.35','0.25','0.20','0.15','0.10','0.06'))
        GrossMargin=(A @('0.920','0.923','0.927','0.930','0.932','0.934','0.936','0.938','0.940','0.940'))
        OperatingMargin=(A @('0.310','0.340','0.370','0.400','0.420','0.430','0.435','0.435','0.435','0.435'))
        CashTaxRate=(A @('0.08','0.15','0.20','0.24','0.24','0.24','0.24','0.24','0.24','0.24'))
        SbcRate=(A @('0.150','0.130','0.110','0.100','0.090','0.085','0.080','0.080','0.080','0.080'))
        DaRate=(A @('0.0060','0.0059','0.0058','0.0057','0.0056','0.0055','0.0055','0.0055','0.0055','0.0055'))
        CapexRate=(A @('0.0040','0.0043','0.0046','0.0050','0.0054','0.0058','0.0062','0.0065','0.0068','0.0070'))
        WcCoefficient=(D '0.16'); TerminalGrowth=(D '0.04'); PreFadeYear=5
    },
    [ordered]@{
        Id='O4'; Name='Extracted Forum'; Probability=(D '0.24')
        QuarterGrowth=(A @('0.05','0.00','-0.05','-0.08')); P1Other=(D '100')
        AdVolume=(A @('-0.05','-0.08','-0.06','-0.04','0.00','0.01','0.015','0.02','0.02','0.02'))
        AdPrice=(A @('0','0.02','0.02','0.02','0.01','0.01','0.01','0.01','0.01','0.01'))
        OtherGrowth=(A @('0','-0.40','-0.20','0.00','0.02','0.02','0.02','0.02','0.02','0.02'))
        GrossMargin=(A @('0.900','0.895','0.890','0.880','0.870','0.870','0.872','0.875','0.880','0.880'))
        OperatingMargin=(A @('0.230','0.150','0.100','0.070','0.085','0.100','0.115','0.125','0.132','0.135'))
        CashTaxRate=(A @('0.00','0.00','0.00','0.05','0.10','0.15','0.20','0.22','0.23','0.24'))
        SbcRate=(A @('0.150','0.140','0.130','0.120','0.110','0.100','0.090','0.090','0.090','0.090'))
        DaRate=(A @('0.0055','0.0052','0.0049','0.0046','0.0043','0.0040','0.0038','0.0036','0.0035','0.0035'))
        CapexRate=(A @('0.0020','0.0018','0.0018','0.0020','0.0024','0.0027','0.0030','0.0032','0.0034','0.0035'))
        WcCoefficient=(D '0.10'); TerminalGrowth=(D '0.025'); PreFadeYear=5
    }
)

function Get-P1Revenue($Scenario) {
    $G = $Scenario.QuarterGrowth
    return $FutureHalfQ4_2026 +
        ($Q1_2026 * ((D '1') + $G[0])) +
        ($Q2_2026 * ((D '1') + $G[1])) +
        ($Q3_2026 * ((D '1') + $G[2])) +
        (($Q4RevenueMid * ((D '1') + $G[3])) * (D '0.5'))
}

function Discount-Value([decimal[]]$OwnerCash, [decimal]$TerminalOwnerCash, [decimal]$Rate, [decimal]$Growth) {
    [decimal]$Factor = D '1'
    [decimal]$PvCash = D '0'
    for ($I=0; $I -lt $OwnerCash.Count; $I++) {
        $Factor = $Factor * ((D '1') + $Rate)
        $PvCash += $OwnerCash[$I] / $Factor
    }
    $TerminalValue = $TerminalOwnerCash / ($Rate - $Growth)
    return [ordered]@{
        PvCash=$PvCash
        TerminalValue=$TerminalValue
        PvTerminal=$TerminalValue/$Factor
        OperatingValue=$PvCash+($TerminalValue/$Factor)
    }
}

function Get-NoFadeSensitivity($Scenario, $Rows) {
    $K = [int]$Scenario.PreFadeYear - 1
    [decimal[]]$OwnerCash = @()
    for ($I=0; $I -le $K; $I++) { $OwnerCash += [decimal]$Rows[$I].OwnerCash }
    $Revenue = [decimal]$Rows[$K].Revenue
    $HeldGrowth = [decimal]$Rows[$K].RevenueGrowth
    $HeldMargin = [decimal]$Scenario.OperatingMargin[$K]
    $HeldDaRate = [decimal]$Scenario.DaRate[$K]
    $HeldCapexRate = [decimal]$Scenario.CapexRate[$K]
    for ($I=$K+1; $I -lt 10; $I++) {
        $PriorRevenue = $Revenue
        $Revenue = $PriorRevenue * ((D '1') + $HeldGrowth)
        $NetIncome = ($Revenue * $HeldMargin) * ((D '1') - [decimal]$Scenario.CashTaxRate[$I])
        $Da = $Revenue * $HeldDaRate
        $Capex = $Revenue * $HeldCapexRate
        $Wc = ($Revenue - $PriorRevenue) * [decimal]$Scenario.WcCoefficient
        $OwnerCash += $NetIncome + $Da - $Capex - $Wc
    }
    $TerminalRevenue = $Revenue * ((D '1') + [decimal]$Scenario.TerminalGrowth)
    $TerminalNetIncome = ($TerminalRevenue * $HeldMargin) * ((D '1') - $NormalizedTaxRate)
    $TerminalDa = $TerminalRevenue * $HeldDaRate
    $TerminalCapex = $TerminalRevenue * $HeldCapexRate
    $TerminalWc = ($TerminalRevenue - $Revenue) * [decimal]$Scenario.WcCoefficient
    $TerminalOwnerCash = $TerminalNetIncome + $TerminalDa - $TerminalCapex - $TerminalWc
    $Discounted = Discount-Value $OwnerCash $TerminalOwnerCash $R ([decimal]$Scenario.TerminalGrowth)
    $PerShare = ([decimal]$Discounted.OperatingValue + $ValuationDateExcessAssets) / $Shares
    return [ordered]@{ HeldGrowth=$HeldGrowth; PerShare=$PerShare }
}

$Results = @()
foreach ($Scenario in $Scenarios) {
    $P1Revenue = Get-P1Revenue $Scenario
    [decimal[]]$Revenue = @()
    [decimal[]]$AdRevenue = @()
    [decimal[]]$OtherRevenue = @()
    [decimal[]]$OwnerCash = @()
    $Rows = @()

    $P1Ad = $P1Revenue - [decimal]$Scenario.P1Other
    $Scenario.AdPrice[0] = (($P1Ad / $BaseAdRevenue) / ((D '1') + [decimal]$Scenario.AdVolume[0])) - (D '1')

    [decimal]$CumulativeWc = D '0'
    [decimal]$CumulativeFixedInvestment = D '0'
    [decimal]$Factor = D '1'
    for ($I=0; $I -lt 10; $I++) {
        if ($I -eq 0) {
            $Ad = $P1Ad
            $Other = [decimal]$Scenario.P1Other
            $TotalRevenue = $P1Revenue
            $PriorRevenue = $BaseRevenue
        } else {
            $Ad = $AdRevenue[$I-1] * ((D '1') + [decimal]$Scenario.AdVolume[$I]) * ((D '1') + [decimal]$Scenario.AdPrice[$I])
            $Other = $OtherRevenue[$I-1] * ((D '1') + [decimal]$Scenario.OtherGrowth[$I])
            $TotalRevenue = $Ad + $Other
            $PriorRevenue = $Revenue[$I-1]
        }
        $Revenue += $TotalRevenue
        $AdRevenue += $Ad
        $OtherRevenue += $Other

        $GrossProfit = $TotalRevenue * [decimal]$Scenario.GrossMargin[$I]
        $CostOfRevenue = $TotalRevenue - $GrossProfit
        $OperatingIncome = $TotalRevenue * [decimal]$Scenario.OperatingMargin[$I]
        $OperatingExpense = $GrossProfit - $OperatingIncome
        $Sbc = $TotalRevenue * [decimal]$Scenario.SbcRate[$I]
        $Interest = D '0'
        $Tax = if ($OperatingIncome -gt (D '0')) { ($OperatingIncome - $Interest) * [decimal]$Scenario.CashTaxRate[$I] } else { D '0' }
        $NetIncome = $OperatingIncome - $Interest - $Tax
        $Da = $TotalRevenue * [decimal]$Scenario.DaRate[$I]
        $Capex = $TotalRevenue * [decimal]$Scenario.CapexRate[$I]
        $WcInvestment = ($TotalRevenue - $PriorRevenue) * [decimal]$Scenario.WcCoefficient
        $OtherReinvestment = D '0'
        $NetInvestment = $Capex - $Da + $WcInvestment + $OtherReinvestment
        $NetBorrowing = $L * $NetInvestment
        $CashFlow = $NetIncome + $Da - $Capex - $WcInvestment - $OtherReinvestment + $NetBorrowing
        $OwnerCash += $CashFlow

        $CumulativeWc += $WcInvestment
        $CumulativeFixedInvestment += ($Capex - $Da + $OtherReinvestment)
        $OperatingNwc = $BaseOperatingNwc + $CumulativeWc
        $NetFixedOther = $BaseNetFixedOther + $CumulativeFixedInvestment
        $InvestedCapital = $MinimumOperatingCash + $OperatingNwc + $NetFixedOther
        $Factor = $Factor * ((D '1') + $R)
        $PvOwnerCash = $CashFlow / $Factor
        $EndDate = $ValuationDate.AddYears($I + 1).ToString('yyyy-MM-dd')
        $RevenueGrowth = ($TotalRevenue / $PriorRevenue) - (D '1')

        $Rows += [pscustomobject]@{
            Period=$I+1; EndDate=$EndDate; AdRevenue=$Ad; OtherRevenue=$Other; Revenue=$TotalRevenue; RevenueGrowth=$RevenueGrowth
            AdVolume=[decimal]$Scenario.AdVolume[$I]; AdPrice=[decimal]$Scenario.AdPrice[$I]; OtherGrowth=[decimal]$Scenario.OtherGrowth[$I]
            GrossMargin=[decimal]$Scenario.GrossMargin[$I]; CostOfRevenue=$CostOfRevenue; GrossProfit=$GrossProfit; OperatingExpense=$OperatingExpense; OperatingIncome=$OperatingIncome; OperatingMargin=[decimal]$Scenario.OperatingMargin[$I]
            Sbc=$Sbc; Interest=$Interest; Tax=$Tax; CashTaxRate=[decimal]$Scenario.CashTaxRate[$I]; NetIncome=$NetIncome
            Da=$Da; Capex=$Capex; WcInvestment=$WcInvestment; OtherReinvestment=$OtherReinvestment; NetBorrowing=$NetBorrowing
            OwnerCash=$CashFlow; OwnerCashMargin=$CashFlow/$TotalRevenue; DiscountFactor=$Factor; PvOwnerCash=$PvOwnerCash
            OperatingCash=$MinimumOperatingCash; OperatingNwc=$OperatingNwc; NetFixedOther=$NetFixedOther; InvestedCapital=$InvestedCapital; Debt=D '0'
        }
    }

    # Terminal year (period 11 cash flow used in the period-10 Gordon value).
    $Last = $Rows[9]
    $TerminalRevenue = [decimal]$Last.Revenue * ((D '1') + [decimal]$Scenario.TerminalGrowth)
    $TerminalOperatingIncome = $TerminalRevenue * [decimal]$Scenario.OperatingMargin[9]
    $TerminalTax = $TerminalOperatingIncome * $NormalizedTaxRate
    $TerminalNetIncome = $TerminalOperatingIncome - $TerminalTax
    $TerminalDa = $TerminalRevenue * [decimal]$Scenario.DaRate[9]
    $TerminalCapex = $TerminalRevenue * [decimal]$Scenario.CapexRate[9]
    $TerminalWc = ($TerminalRevenue - [decimal]$Last.Revenue) * [decimal]$Scenario.WcCoefficient
    $TerminalOtherReinvestment = D '0'
    $TerminalNetInvestment = $TerminalCapex - $TerminalDa + $TerminalWc + $TerminalOtherReinvestment
    $TerminalNetBorrowing = $L * $TerminalNetInvestment
    $TerminalOwnerCash = $TerminalNetIncome + $TerminalDa - $TerminalCapex - $TerminalWc - $TerminalOtherReinvestment + $TerminalNetBorrowing
    $TerminalReinvestmentRate = $TerminalNetInvestment / $TerminalNetIncome
    $ImpliedRonic = [decimal]$Scenario.TerminalGrowth / $TerminalReinvestmentRate
    $TerminalInvestedCapital = [decimal]$Last.InvestedCapital + $TerminalNetInvestment
    $BalanceSheetRonic = ($TerminalNetIncome - [decimal]$Last.NetIncome) / ($TerminalInvestedCapital - [decimal]$Last.InvestedCapital)

    $BaseValue = Discount-Value $OwnerCash $TerminalOwnerCash $R ([decimal]$Scenario.TerminalGrowth)
    $LowRateValue = Discount-Value $OwnerCash $TerminalOwnerCash ($R - (D '0.01')) ([decimal]$Scenario.TerminalGrowth)
    $HighRateValue = Discount-Value $OwnerCash $TerminalOwnerCash ($R + (D '0.01')) ([decimal]$Scenario.TerminalGrowth)
    $EquityValue = [decimal]$BaseValue.OperatingValue + $ValuationDateExcessAssets - $OpeningDebt
    $UnflooredPerShare = $EquityValue / $Shares
    $PerShare = if ($UnflooredPerShare -gt (D '0')) { $UnflooredPerShare } else { D '0' }
    $LowRatePerShare = ([decimal]$LowRateValue.OperatingValue + $ValuationDateExcessAssets) / $Shares
    $HighRatePerShare = ([decimal]$HighRateValue.OperatingValue + $ValuationDateExcessAssets) / $Shares
    $NoFade = Get-NoFadeSensitivity $Scenario $Rows

    $Results += [pscustomobject]@{
        Id=$Scenario.Id; Name=$Scenario.Name; Probability=[decimal]$Scenario.Probability; Rows=$Rows
        P1Revenue=$P1Revenue; P1Ad=$P1Ad; P1Other=[decimal]$Scenario.P1Other
        TerminalRevenue=$TerminalRevenue; TerminalOperatingMargin=[decimal]$Scenario.OperatingMargin[9]; TerminalNetIncome=$TerminalNetIncome
        TerminalDa=$TerminalDa; TerminalCapex=$TerminalCapex; TerminalWc=$TerminalWc; TerminalNetInvestment=$TerminalNetInvestment
        TerminalReinvestmentRate=$TerminalReinvestmentRate; ImpliedRonic=$ImpliedRonic; BalanceSheetRonic=$BalanceSheetRonic
        TerminalOwnerCash=$TerminalOwnerCash; TerminalValue=[decimal]$BaseValue.TerminalValue; PvExplicit=[decimal]$BaseValue.PvCash
        PvTerminal=[decimal]$BaseValue.PvTerminal; OperatingValue=[decimal]$BaseValue.OperatingValue; EquityValue=$EquityValue
        UnflooredPerShare=$UnflooredPerShare; PerShare=$PerShare; NoBorrowingPerShare=$PerShare
        LowRatePerShare=$LowRatePerShare; HighRatePerShare=$HighRatePerShare
        NoFadePerShare=[decimal]$NoFade.PerShare; NoFadeHeldGrowth=[decimal]$NoFade.HeldGrowth
    }
}

$ProbabilitySum = ($Results | ForEach-Object { [decimal]$_.Probability } | Measure-Object -Sum).Sum
$WeightedPerShare = D '0'
foreach ($Result in $Results) { $WeightedPerShare += [decimal]$Result.Probability * [decimal]$Result.PerShare }

Write-Output "CHECK known 1/8 = $(F $KnownCheck 3)"
Write-Output "RATE treasury=$(P $Treasury10Y 2) erp=$(P $ImpliedErp 2) r=$(P $R 2)"
Write-Output "BASE operating NWC=$(F $BaseOperatingNwc) net fixed/other=$(F $BaseNetFixedOther) operating cash=$(F $MinimumOperatingCash) invested capital=$(F $BaseInvestedCapital) debt=$(F $OpeningDebt) L=$(P $L 4)"
Write-Output "PRE-DATE Q4 owner cash=$(F $Q4OwnerCash) half elapsed=$(F $PreValuationOwnerCash) valuation-date excess assets=$(F $ValuationDateExcessAssets)"
Write-Output "HISTORY FY2025 invested-capital return proxy=$(P $Fy2025ReturnProxy 2) TTM proxy=$(P $TtmReturnProxy 2)"
Write-Output "PROBABILITY SUM=$(F ([decimal]$ProbabilitySum) 9) WEIGHTED PER SHARE=$(F $WeightedPerShare 2)"

foreach ($Result in $Results) {
    Write-Output ""
    Write-Output "## $($Result.Id) $($Result.Name)"
    Write-Output "| End date | Ad rev | Other rev | Revenue | Rev growth | Ad volume | Ad price | Gross margin | Cost of revenue | Gross profit | Operating expense | Operating income | Op margin | SBC in expense | Cash tax | Net income | D&A | Capex | WC investment | Net borrowing | Owner cash | Owner-cash margin | Discount factor | PV owner cash |"
    Write-Output "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    foreach ($Row in $Result.Rows) {
        Write-Output "| $($Row.EndDate) | $(F $Row.AdRevenue) | $(F $Row.OtherRevenue) | $(F $Row.Revenue) | $(P $Row.RevenueGrowth) | $(P $Row.AdVolume) | $(P $Row.AdPrice) | $(P $Row.GrossMargin) | $(F $Row.CostOfRevenue) | $(F $Row.GrossProfit) | $(F $Row.OperatingExpense) | $(F $Row.OperatingIncome) | $(P $Row.OperatingMargin) | $(F $Row.Sbc) | $(F $Row.Tax) | $(F $Row.NetIncome) | $(F $Row.Da) | $(F $Row.Capex) | $(F $Row.WcInvestment) | $(F $Row.NetBorrowing) | $(F $Row.OwnerCash) | $(P $Row.OwnerCashMargin) | $(F $Row.DiscountFactor 6) | $(F $Row.PvOwnerCash) |"
    }
    Write-Output "BALANCE SHEET"
    Write-Output "| End date | Operating cash | Operating NWC | Net fixed/other | Invested capital | Debt |"
    Write-Output "|---|---:|---:|---:|---:|---:|"
    foreach ($Row in $Result.Rows) {
        Write-Output "| $($Row.EndDate) | $(F $Row.OperatingCash) | $(F $Row.OperatingNwc) | $(F $Row.NetFixedOther) | $(F $Row.InvestedCapital) | $(F $Row.Debt) |"
    }
    Write-Output "TERMINAL revenue=$(F $Result.TerminalRevenue) opmargin=$(P $Result.TerminalOperatingMargin) netincome=$(F $Result.TerminalNetIncome) DA=$(F $Result.TerminalDa) capex=$(F $Result.TerminalCapex) WC=$(F $Result.TerminalWc) netinvestment=$(F $Result.TerminalNetInvestment) reinvestmentrate=$(P $Result.TerminalReinvestmentRate) impliedRONIC=$(P $Result.ImpliedRonic) balanceRONIC=$(P $Result.BalanceSheetRonic) ownercash=$(F $Result.TerminalOwnerCash)"
    Write-Output "VALUE explicitPV=$(F $Result.PvExplicit) terminal=$(F $Result.TerminalValue) terminalPV=$(F $Result.PvTerminal) operating=$(F $Result.OperatingValue) excess=$(F $ValuationDateExcessAssets) equity=$(F $Result.EquityValue) perShare=$(F $Result.PerShare 2) unfloored=$(F $Result.UnflooredPerShare 2) noBorrowing=$(F $Result.NoBorrowingPerShare 2) r-100bp=$(F $Result.LowRatePerShare 2) r+100bp=$(F $Result.HighRatePerShare 2) noFade=$(F $Result.NoFadePerShare 2) heldGrowth=$(P $Result.NoFadeHeldGrowth)"
}

Write-Output ""
Write-Output "OUTCOME TABLE"
Write-Output "| ID | Name | Probability | Per-share value | Weighted contribution |"
Write-Output "|---|---|---:|---:|---:|"
foreach ($Result in $Results) {
    $Contribution = [decimal]$Result.Probability * [decimal]$Result.PerShare
    Write-Output "| $($Result.Id) | $($Result.Name) | $(P $Result.Probability 0) | $(F ([decimal]$Result.PerShare) 2) | $(F $Contribution 2) |"
}
Write-Output "| Total | Scenario value | $(P ([decimal]$ProbabilitySum) 0) | $(F $WeightedPerShare 2) | $(F $WeightedPerShare 2) |"
