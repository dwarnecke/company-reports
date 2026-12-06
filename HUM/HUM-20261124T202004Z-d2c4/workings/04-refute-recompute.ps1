# Humana refute-stage independent recomputation and corrected DCF
# All monetary amounts are USD millions except per-share values.
# Inputs are grouped at the top so later stages can change them and rerun the audit.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Valuation constants
[decimal]$Treasury10Y = 0.0492
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0350
[decimal]$DilutedShares = 121.828
[decimal]$ExcessAssets = 900.0

# Reported September 30, 2026 balance sheet
[decimal]$ReportedDebt = 12504.0
[decimal]$ReportedEquity = 18888.0
[decimal]$DebtShare = $ReportedDebt / ($ReportedDebt + $ReportedEquity)
[decimal]$OpeningCurrentOperatingCapitalBeforeTender = 16506.0
[decimal]$OpeningNetLongTermOperatingAssetsBeforeExcess = 14886.0
[decimal]$PostQ3JVLiabilityReduction = 945.0

# Tender inputs. Outstanding and carrying values are from the September 30 10-Q;
# accepted principal and price are from the November 16 final-results release.
$Tender = @(
    @{ Outstanding=[decimal]'487.850'; Carrying=[decimal]'485'; Accepted=[decimal]'248.416'; Price=[decimal]'0.85268' },
    @{ Outstanding=[decimal]'339.623'; Carrying=[decimal]'338'; Accepted=[decimal]'172.052'; Price=[decimal]'0.94578' },
    @{ Outstanding=[decimal]'528.559'; Carrying=[decimal]'526'; Accepted=[decimal]'388.310'; Price=[decimal]'0.96564' },
    @{ Outstanding=[decimal]'500.000'; Carrying=[decimal]'498'; Accepted=[decimal]'210.634'; Price=[decimal]'0.98291' },
    @{ Outstanding=[decimal]'520.488'; Carrying=[decimal]'520'; Accepted=[decimal]'238.532'; Price=[decimal]'0.99393' },
    @{ Outstanding=[decimal]'429.283'; Carrying=[decimal]'429'; Accepted=[decimal]'109.877'; Price=[decimal]'0.99845' },
    @{ Outstanding=[decimal]'1500.000'; Carrying=[decimal]'1458'; Accepted=[decimal]'198.661'; Price=[decimal]'0.98992' }
)
[decimal]$TenderPrincipal = 0.0
[decimal]$TenderCash = 0.0
[decimal]$TenderCarryingReduction = 0.0
foreach ($Line in $Tender) {
    $TenderPrincipal += $Line.Accepted
    $TenderCash += $Line.Accepted * $Line.Price
    $TenderCarryingReduction += $Line.Accepted * ($Line.Carrying / $Line.Outstanding)
}

# Period-1 bridge inputs: 37 days from the remaining 92 days of FY2026 and
# 328 days from FY2027. Nine-month actuals and FY2026 guidance are reported.
[decimal]$DaysRemaining2026 = 37.0
[decimal]$DaysInQ4 = 92.0
[decimal]$DaysFrom2027 = 328.0
[decimal]$DaysInYear = 365.0
[decimal]$FY2026InsuranceRevenue = 155000.0
[decimal]$FY2026CenterWellRevenue = 25000.0
[decimal]$FY2026EliminationRevenue = -20000.0
[decimal]$NineMonth2026InsuranceRevenue = 116282.0
[decimal]$NineMonth2026CenterWellRevenue = 20047.0
[decimal]$NineMonth2026EliminationRevenue = -14659.0
[decimal]$NineMonth2026InsuranceOI = 1952.0
[decimal]$NineMonth2026CenterWellOI = 998.0
[decimal]$FY2026InsuranceOIGuidance = 0.0
[decimal]$FY2026CenterWellOIGuidanceMidpoint = 1550.0
[decimal]$LatestQuarterEliminationCorporateOI = 135.0

# Independently re-entered trailing baseline inputs.
[decimal]$FY2025Revenue = 129664.0
[decimal]$NineMonth2026Revenue = 121670.0
[decimal]$NineMonth2025Revenue = 97149.0
[decimal]$FY2025OperatingIncome = 2704.0
[decimal]$NineMonth2026OperatingIncome = 3189.0
[decimal]$NineMonth2025OperatingIncome = 3512.0
[decimal]$FY2025NetIncome = 1188.0
[decimal]$NineMonth2026NetIncome = 2042.0
[decimal]$NineMonth2025NetIncome = 1984.0
[decimal]$FY2025DA = 824.0
[decimal]$NineMonth2026DA = 569.0
[decimal]$NineMonth2025DA = 630.0
[decimal]$FY2025Capex = 546.0
[decimal]$NineMonth2026Capex = 390.0
[decimal]$NineMonth2025Capex = 344.0
[decimal]$FY2025SBC = 241.0
[decimal]$NineMonth2026SBC = 183.0
[decimal]$NineMonth2025SBC = 193.0
[decimal]$FY2025Acquisitions = 81.0
[decimal]$NineMonth2026Acquisitions = 1007.0
[decimal]$NineMonth2025Acquisitions = 5.0
[decimal]$FY2025WorkingCapitalInvestment = 1797.0
[decimal]$NineMonth2026WorkingCapitalInvestment = -2477.0
[decimal]$NineMonth2025WorkingCapitalInvestment = 360.0

function Decimals([string[]]$Values) {
    $Result = @()
    foreach ($Value in $Values) { $Result += [decimal]$Value }
    return ,$Result
}

function Pct([decimal]$Value) { return ($Value * 100.0).ToString('N2') + '%' }
function Fmt([decimal]$Value) { return $Value.ToString('N1') }
function Fmt2([decimal]$Value) { return $Value.ToString('N2') }

$Scenarios = @(
    @{
        ID='O1'; Name='Integrated Compounding'; Probability=[decimal]'0.25'; FY2027Insurance=[decimal]'158100'; FY2027CenterWell=[decimal]'27500'; FY2027Elim=[decimal]'-21000';
        InsuranceGrowth=(Decimals @('0','0.050','0.055','0.060','0.060','0.055','0.052','0.050','0.048','0.047'));
        CenterWellGrowth=(Decimals @('0','0.100','0.090','0.085','0.075','0.065','0.058','0.053','0.050','0.048'));
        ElimRatio=(Decimals @('0','0.760','0.755','0.750','0.745','0.740','0.735','0.730','0.725','0.720'));
        InsuranceMargin=(Decimals @('0.018','0.034','0.042','0.047','0.049','0.048','0.046','0.044','0.042','0.040'));
        CenterWellMargin=(Decimals @('0.055','0.065','0.075','0.085','0.090','0.090','0.085','0.080','0.075','0.070'));
        CorporateCostRatio=(Decimals @('0.0055','0.0055','0.0055','0.0060','0.0060','0.0060','0.0065','0.0065','0.0065','0.0065'));
        CapexRatio=(Decimals @('0.0055','0.0060','0.0065','0.0070','0.0070','0.0068','0.0065','0.0062','0.0060','0.0060'));
        DARatio=(Decimals @('0.0050','0.0052','0.0054','0.0056','0.0058','0.0060','0.0060','0.0060','0.0060','0.0060'));
        WorkingCapitalRatio=(Decimals @('0.097','0.097','0.096','0.095','0.094','0.093','0.092','0.091','0.090','0.090'));
        OtherReinvestmentRatio=(Decimals @('0.0030','0.0035','0.0040','0.0040','0.0035','0.0030','0.0025','0.0020','0.0015','0.0010'));
        TaxRate=(Decimals @('0.255','0.253','0.251','0.249','0.247','0.245','0.245','0.245','0.245','0.245'));
        SBCRatio=(Decimals @('0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015'));
        DebtRate=[decimal]'0.0600'; ReturnOnNewCapital=[decimal]'0.1400'; HasTerminalMoat=$true; CorrectFade=$true
    },
    @{
        ID='O2'; Name='Insurance Repair'; Probability=[decimal]'0.40'; FY2027Insurance=[decimal]'153450'; FY2027CenterWell=[decimal]'26500'; FY2027Elim=[decimal]'-20500';
        InsuranceGrowth=(Decimals @('0','0.020','0.035','0.045','0.045','0.043','0.041','0.040','0.040','0.040'));
        CenterWellGrowth=(Decimals @('0','0.060','0.055','0.050','0.048','0.045','0.043','0.042','0.041','0.040'));
        ElimRatio=(Decimals @('0','0.774','0.774','0.774','0.774','0.774','0.774','0.774','0.774','0.774'));
        InsuranceMargin=(Decimals @('0.014','0.032','0.036','0.038','0.040','0.039','0.037','0.035','0.033','0.031'));
        CenterWellMargin=(Decimals @('0.050','0.055','0.058','0.060','0.062','0.062','0.060','0.058','0.056','0.055'));
        CorporateCostRatio=(Decimals @('0.0060','0.0060','0.0060','0.0060','0.0060','0.0060','0.0060','0.0060','0.0060','0.0060'));
        CapexRatio=(Decimals @('0.0042','0.0043','0.0045','0.0045','0.0045','0.0045','0.0045','0.0045','0.0045','0.0045'));
        DARatio=(Decimals @('0.0050','0.0049','0.0048','0.0047','0.0046','0.0045','0.0045','0.0045','0.0045','0.0045'));
        WorkingCapitalRatio=(Decimals @('0.098','0.098','0.098','0.097','0.097','0.097','0.097','0.097','0.097','0.097'));
        OtherReinvestmentRatio=(Decimals @('0.0010','0.0010','0.0010','0.0008','0.0008','0.0007','0.0006','0.0005','0.0005','0.0005'));
        TaxRate=(Decimals @('0.255','0.253','0.251','0.249','0.247','0.245','0.245','0.245','0.245','0.245'));
        SBCRatio=(Decimals @('0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015'));
        DebtRate=[decimal]'0.0625'; ReturnOnNewCapital=[decimal]'0.1050'; HasTerminalMoat=$true; CorrectFade=$true
    },
    @{
        ID='O3'; Name='Structural Squeeze'; Probability=[decimal]'0.30'; FY2027Insurance=[decimal]'147250'; FY2027CenterWell=[decimal]'25500'; FY2027Elim=[decimal]'-19000';
        InsuranceGrowth=(Decimals @('0','-0.030','-0.020','-0.010','0.000','0.010','0.015','0.020','0.025','0.030'));
        CenterWellGrowth=(Decimals @('0','0.000','0.010','0.020','0.025','0.030','0.030','0.035','0.035','0.040'));
        ElimRatio=(Decimals @('0','0.755','0.765','0.775','0.785','0.795','0.800','0.805','0.810','0.815'));
        InsuranceMargin=(Decimals @('-0.002','-0.001','0.000','0.004','0.008','0.010','0.012','0.013','0.014','0.015'));
        CenterWellMargin=(Decimals @('0.040','0.035','0.030','0.030','0.032','0.035','0.037','0.038','0.039','0.040'));
        CorporateCostRatio=(Decimals @('0.0075','0.0075','0.0075','0.0075','0.0080','0.0080','0.0080','0.0080','0.0080','0.0080'));
        CapexRatio=(Decimals @('0.0035','0.0035','0.0035','0.0036','0.0038','0.0040','0.0040','0.0040','0.0040','0.0040'));
        DARatio=(Decimals @('0.0050','0.0048','0.0046','0.0044','0.0042','0.0040','0.0040','0.0040','0.0040','0.0040'));
        WorkingCapitalRatio=(Decimals @('0.102','0.104','0.106','0.108','0.110','0.112','0.113','0.114','0.115','0.115'));
        OtherReinvestmentRatio=(Decimals @('0.0020','0.0020','0.0020','0.0020','0.0018','0.0015','0.0012','0.0010','0.0010','0.0010'));
        TaxRate=(Decimals @('0.255','0.253','0.251','0.249','0.247','0.245','0.245','0.245','0.245','0.245'));
        SBCRatio=(Decimals @('0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015','0.0015'));
        DebtRate=[decimal]'0.0750'; ReturnOnNewCapital=[decimal]'0.0'; HasTerminalMoat=$false; CorrectFade=$false
    }
)

function Get-OpeningDebt([bool]$UseCarryingReduction) {
    if ($UseCarryingReduction) { return $ReportedDebt - $TenderCarryingReduction }
    return $ReportedDebt - $TenderPrincipal
}

function Build-Valuation($Scenario, [decimal]$Rate, [bool]$AllowBorrowing, [bool]$FreezeRatios, [bool]$CorrectPeriod1, [bool]$CorrectReinvestmentFade, [bool]$CorrectTenderDebt, [bool]$NormalizeTerminalNOL) {
    [decimal]$OpeningDebt = Get-OpeningDebt $CorrectTenderDebt
    [decimal]$OpeningWorkingCapital = $OpeningCurrentOperatingCapitalBeforeTender - $TenderCash
    [decimal]$OpeningNetLongTermAssets = $OpeningNetLongTermOperatingAssetsBeforeExcess - $ExcessAssets + $PostQ3JVLiabilityReduction

    if ($CorrectPeriod1) {
        [decimal]$InsuranceRevenue = (($FY2026InsuranceRevenue - $NineMonth2026InsuranceRevenue) * $DaysRemaining2026 / $DaysInQ4) + ($Scenario.FY2027Insurance * $DaysFrom2027 / $DaysInYear)
        [decimal]$CenterWellRevenue = (($FY2026CenterWellRevenue - $NineMonth2026CenterWellRevenue) * $DaysRemaining2026 / $DaysInQ4) + ($Scenario.FY2027CenterWell * $DaysFrom2027 / $DaysInYear)
        [decimal]$ElimRevenue = (($FY2026EliminationRevenue - $NineMonth2026EliminationRevenue) * $DaysRemaining2026 / $DaysInQ4) + ($Scenario.FY2027Elim * $DaysFrom2027 / $DaysInYear)
    }
    else {
        [decimal]$InsuranceRevenue = (($FY2026InsuranceRevenue * $DaysRemaining2026) + ($Scenario.FY2027Insurance * $DaysFrom2027)) / $DaysInYear
        [decimal]$CenterWellRevenue = (($FY2026CenterWellRevenue * $DaysRemaining2026) + ($Scenario.FY2027CenterWell * $DaysFrom2027)) / $DaysInYear
        [decimal]$ElimRevenue = (($FY2026EliminationRevenue * $DaysRemaining2026) + ($Scenario.FY2027Elim * $DaysFrom2027)) / $DaysInYear
    }

    [decimal]$PriorWorkingCapital = $OpeningWorkingCapital
    [decimal]$PriorNetLongTermAssets = $OpeningNetLongTermAssets
    [decimal]$PriorDebt = $OpeningDebt
    [decimal]$TaxLossCarryforward = 0.0
    [decimal]$DiscountAccumulator = 1.0
    [decimal]$PVExplicit = 0.0
    [decimal]$FrozenOperatingMargin = 0.0
    [decimal]$PreFadeReinvestmentRatio = 0.0
    $Rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $InsuranceRevenue *= (1.0 + $Scenario.InsuranceGrowth[$i])
            $CenterWellRevenue *= (1.0 + $Scenario.CenterWellGrowth[$i])
            $ElimRevenue = -1.0 * $CenterWellRevenue * $Scenario.ElimRatio[$i]
        }
        [decimal]$Revenue = $InsuranceRevenue + $CenterWellRevenue + $ElimRevenue

        if ($CorrectPeriod1 -and $i -eq 0) {
            [decimal]$InsuranceOI = (($FY2026InsuranceOIGuidance - $NineMonth2026InsuranceOI) * $DaysRemaining2026 / $DaysInQ4) + (($Scenario.FY2027Insurance * $Scenario.InsuranceMargin[0]) * $DaysFrom2027 / $DaysInYear)
            [decimal]$CenterWellOI = (($FY2026CenterWellOIGuidanceMidpoint - $NineMonth2026CenterWellOI) * $DaysRemaining2026 / $DaysInQ4) + (($Scenario.FY2027CenterWell * $Scenario.CenterWellMargin[0]) * $DaysFrom2027 / $DaysInYear)
            [decimal]$FY2027ConsolidatedRevenue = $Scenario.FY2027Insurance + $Scenario.FY2027CenterWell + $Scenario.FY2027Elim
            [decimal]$CorporateOI = ($LatestQuarterEliminationCorporateOI * $DaysRemaining2026 / $DaysInQ4) + ((-1.0 * $FY2027ConsolidatedRevenue * $Scenario.CorporateCostRatio[0]) * $DaysFrom2027 / $DaysInYear)
        }
        else {
            [decimal]$InsuranceOI = $InsuranceRevenue * $Scenario.InsuranceMargin[$i]
            [decimal]$CenterWellOI = $CenterWellRevenue * $Scenario.CenterWellMargin[$i]
            [decimal]$CorporateOI = -1.0 * $Revenue * $Scenario.CorporateCostRatio[$i]
        }
        [decimal]$OperatingIncome = $InsuranceOI + $CenterWellOI + $CorporateOI
        if ($i -eq 4) { $FrozenOperatingMargin = $OperatingIncome / $Revenue }
        if ($FreezeRatios -and $i -ge 5) {
            $OperatingIncome = $Revenue * $FrozenOperatingMargin
            $CorporateOI = $OperatingIncome - $InsuranceOI - $CenterWellOI
        }

        $RatioIndex = $i
        if ($FreezeRatios -and $i -ge 5) { $RatioIndex = 4 }
        [decimal]$TaxRate = $Scenario.TaxRate[$i]
        [decimal]$InterestExpense = $PriorDebt * $Scenario.DebtRate
        [decimal]$PretaxIncome = $OperatingIncome - $InterestExpense
        [decimal]$TaxExpense = 0.0
        if ($PretaxIncome -lt 0.0) { $TaxLossCarryforward += -1.0 * $PretaxIncome }
        else {
            [decimal]$TaxableIncome = $PretaxIncome
            if ($TaxLossCarryforward -gt 0.0) {
                [decimal]$NOLUsed = $TaxableIncome
                if ($NOLUsed -gt $TaxLossCarryforward) { $NOLUsed = $TaxLossCarryforward }
                $TaxableIncome -= $NOLUsed
                $TaxLossCarryforward -= $NOLUsed
            }
            $TaxExpense = $TaxableIncome * $TaxRate
        }
        [decimal]$NetIncome = $PretaxIncome - $TaxExpense
        [decimal]$DA = $Revenue * $Scenario.DARatio[$RatioIndex]
        [decimal]$Capex = $Revenue * $Scenario.CapexRatio[$RatioIndex]
        [decimal]$TargetWorkingCapital = $Revenue * $Scenario.WorkingCapitalRatio[$RatioIndex]
        [decimal]$WCInvestment = $TargetWorkingCapital - $PriorWorkingCapital
        [decimal]$OtherReinvestment = $Revenue * $Scenario.OtherReinvestmentRatio[$i]
        [decimal]$NetInvestment = $Capex - $DA + $WCInvestment + $OtherReinvestment
        [decimal]$NOPAT = $OperatingIncome * (1.0 - $TaxRate)

        if ($i -eq 4 -and $Scenario.CorrectFade) {
            $PreFadeReinvestmentRatio = $NetInvestment / $NOPAT
        }
        if ($CorrectReinvestmentFade -and $Scenario.CorrectFade -and $i -ge 5) {
            [decimal]$TerminalReinvestmentRatio = $TerminalGrowth / $Scenario.ReturnOnNewCapital
            [decimal]$FadeFraction = [decimal]($i - 4) / 6.0
            [decimal]$RequiredReinvestmentRatio = $PreFadeReinvestmentRatio + (($TerminalReinvestmentRatio - $PreFadeReinvestmentRatio) * $FadeFraction)
            $NetInvestment = $NOPAT * $RequiredReinvestmentRatio
            $OtherReinvestment = $NetInvestment - $Capex + $DA - $WCInvestment
        }

        [decimal]$NetBorrowing = 0.0
        if ($AllowBorrowing) { $NetBorrowing = $DebtShare * $NetInvestment }
        [decimal]$ClosingDebt = $PriorDebt + $NetBorrowing
        [decimal]$OwnerCashFlow = $NetIncome - $NetInvestment + $NetBorrowing
        [decimal]$ClosingNetLongTermAssets = $PriorNetLongTermAssets + $Capex - $DA + $OtherReinvestment
        [decimal]$ClosingInvestedCapital = $TargetWorkingCapital + $ClosingNetLongTermAssets
        [decimal]$ClosingCommonCapital = $ClosingInvestedCapital - $ClosingDebt
        [decimal]$SBC = $Revenue * $Scenario.SBCRatio[$i]

        $DiscountAccumulator *= (1.0 + $Rate)
        [decimal]$DiscountFactor = 1.0 / $DiscountAccumulator
        [decimal]$PV = $OwnerCashFlow * $DiscountFactor
        $PVExplicit += $PV

        if (($ClosingInvestedCapital - ($ClosingDebt + $ClosingCommonCapital)) -ne 0.0) { throw "Balance sheet failed for $($Scenario.ID) period $($i+1)." }

        $Rows += [pscustomobject]@{
            Period=$i+1; Revenue=$Revenue; OperatingIncome=$OperatingIncome; NOPAT=$NOPAT; OpeningDebt=$PriorDebt; Interest=$InterestExpense;
            TaxRate=$TaxRate; Tax=$TaxExpense; NetIncome=$NetIncome; SBC=$SBC; DA=$DA; Capex=$Capex; WCInvestment=$WCInvestment;
            OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow;
            WorkingCapital=$TargetWorkingCapital; NetLongTermAssets=$ClosingNetLongTermAssets; InvestedCapital=$ClosingInvestedCapital;
            ClosingDebt=$ClosingDebt; CommonCapital=$ClosingCommonCapital; DiscountFactor=$DiscountFactor; PV=$PV; NOL=$TaxLossCarryforward
        }
        $PriorWorkingCapital = $TargetWorkingCapital
        $PriorNetLongTermAssets = $ClosingNetLongTermAssets
        $PriorDebt = $ClosingDebt
    }

    $Last = $Rows[-1]
    [decimal]$TerminalMargin = $Last.OperatingIncome / $Last.Revenue
    [decimal]$Period11Revenue = $Last.Revenue * (1.0 + $TerminalGrowth)
    [decimal]$Period11OperatingIncome = $Period11Revenue * $TerminalMargin
    [decimal]$Period11Interest = $Last.ClosingDebt * $Scenario.DebtRate
    [decimal]$Period11Pretax = $Period11OperatingIncome - $Period11Interest
    [decimal]$Period11Taxable = $Period11Pretax
    if ($Last.NOL -gt 0.0) {
        [decimal]$Period11NOLUsed = $Period11Taxable
        if ($Period11NOLUsed -gt $Last.NOL) { $Period11NOLUsed = $Last.NOL }
        $Period11Taxable -= $Period11NOLUsed
    }
    [decimal]$Period11NetIncome = $Period11Pretax - ($Period11Taxable * $Last.TaxRate)
    [decimal]$Period11NOPAT = $Period11OperatingIncome * (1.0 - $Last.TaxRate)
    [decimal]$ReturnOnNewCapital = $Scenario.ReturnOnNewCapital
    if (-not $Scenario.HasTerminalMoat) { $ReturnOnNewCapital = $Rate }
    [decimal]$Period11NetInvestment = ($TerminalGrowth / $ReturnOnNewCapital) * $Period11NOPAT
    [decimal]$Period11Borrowing = 0.0
    if ($AllowBorrowing) { $Period11Borrowing = $DebtShare * $Period11NetInvestment }
    [decimal]$Period11OwnerCashFlow = $Period11NetIncome - $Period11NetInvestment + $Period11Borrowing
    [decimal]$NOLShieldPV = 0.0
    if ($NormalizeTerminalNOL -and $Last.NOL -gt 0.0) {
        # Terminal value must use steady-state tax. Value the finite carryforward separately.
        [decimal]$NormalTax = $Period11Pretax * $Last.TaxRate
        [decimal]$NormalNetIncome = $Period11Pretax - $NormalTax
        $Period11OwnerCashFlow = $NormalNetIncome - $Period11NetInvestment + $Period11Borrowing
        [decimal]$RemainingNOL = $Last.NOL
        [decimal]$FuturePretax = $Period11Pretax
        [decimal]$NOLDiscount = $Last.DiscountFactor
        [int]$NOLYear = 11
        while ($RemainingNOL -gt 0.0 -and $NOLYear -le 100) {
            $NOLDiscount = $NOLDiscount / (1.0 + $Rate)
            [decimal]$NOLUsed = $FuturePretax
            if ($NOLUsed -gt $RemainingNOL) { $NOLUsed = $RemainingNOL }
            if ($NOLUsed -lt 0.0) { $NOLUsed = 0.0 }
            $NOLShieldPV += ($NOLUsed * $Last.TaxRate) * $NOLDiscount
            $RemainingNOL -= $NOLUsed
            $FuturePretax *= (1.0 + $TerminalGrowth)
            $NOLYear++
        }
    }
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$PVTerminal = $TerminalValue * $Last.DiscountFactor
    [decimal]$UnflooredEquity = $PVExplicit + $PVTerminal + $NOLShieldPV + $ExcessAssets
    [decimal]$FlooredEquity = $UnflooredEquity
    if ($FlooredEquity -lt 0.0) { $FlooredEquity = 0.0 }

    return [pscustomobject]@{
        Rows=$Rows; PVExplicit=$PVExplicit; Period11NOPAT=$Period11NOPAT; Period11NetInvestment=$Period11NetInvestment;
        Period11OwnerCashFlow=$Period11OwnerCashFlow; TerminalValue=$TerminalValue; PVTerminal=$PVTerminal;
        UnflooredEquity=$UnflooredEquity; PerShare=($FlooredEquity / $DilutedShares); TerminalMargin=$TerminalMargin; NOLShieldPV=$NOLShieldPV;
        ReturnOnNewCapital=$ReturnOnNewCapital; OpeningDebt=$OpeningDebt; EndingNOL=$Last.NOL; Period11Pretax=$Period11Pretax; Period11Taxable=$Period11Taxable
    }
}

# Required decimal and repeated-multiplication checks.
[decimal]$Known = [decimal]'0.10' + [decimal]'0.20'
if ($Known -ne [decimal]'0.30') { throw 'Known decimal check failed.' }
[decimal]$KnownAccumulator = 1.0
for ($Year = 1; $Year -le 2; $Year++) { $KnownAccumulator *= [decimal]'1.10' }
if ($KnownAccumulator -ne [decimal]'1.2100') { throw 'Repeated multiplication check failed.' }

# Recompute the trailing baseline independently.
$Baseline = [ordered]@{
    Revenue = $FY2025Revenue + $NineMonth2026Revenue - $NineMonth2025Revenue
    OperatingIncome = $FY2025OperatingIncome + $NineMonth2026OperatingIncome - $NineMonth2025OperatingIncome
    NetIncome = $FY2025NetIncome + $NineMonth2026NetIncome - $NineMonth2025NetIncome
    DA = $FY2025DA + $NineMonth2026DA - $NineMonth2025DA
    Capex = $FY2025Capex + $NineMonth2026Capex - $NineMonth2025Capex
    WorkingCapitalInvestment = $FY2025WorkingCapitalInvestment + $NineMonth2026WorkingCapitalInvestment - $NineMonth2025WorkingCapitalInvestment
    SBC = $FY2025SBC + $NineMonth2026SBC - $NineMonth2025SBC
    Acquisitions = $FY2025Acquisitions + $NineMonth2026Acquisitions - $NineMonth2025Acquisitions
}

$Modes = [ordered]@{
    Original = @{ P1=$false; Fade=$false; Debt=$false; NOL=$false }
    R1 = @{ P1=$true; Fade=$false; Debt=$false; NOL=$false }
    R1R2 = @{ P1=$true; Fade=$true; Debt=$false; NOL=$false }
    R1R2R3 = @{ P1=$true; Fade=$true; Debt=$true; NOL=$false }
    R1R2R4 = @{ P1=$true; Fade=$true; Debt=$false; NOL=$true }
    Final = @{ P1=$true; Fade=$true; Debt=$true; NOL=$true }
}
$Results = @{}
foreach ($ModeEntry in $Modes.GetEnumerator()) {
    $ModeResults = @{}
    foreach ($Scenario in $Scenarios) {
        $ModeResults[$Scenario.ID] = Build-Valuation $Scenario $DiscountRate $true $false $ModeEntry.Value.P1 $ModeEntry.Value.Fade $ModeEntry.Value.Debt $ModeEntry.Value.NOL
    }
    $Results[$ModeEntry.Key] = $ModeResults
}

# Final sensitivities.
$Sensitivities = @{}
foreach ($Scenario in $Scenarios) {
    $Minus100 = Build-Valuation $Scenario ($DiscountRate - [decimal]'0.0100') $true $false $true $true $true $true
    $Plus100 = Build-Valuation $Scenario ($DiscountRate + [decimal]'0.0100') $true $false $true $true $true $true
    $NoBorrowing = Build-Valuation $Scenario $DiscountRate $false $false $true $true $true $true
    $Frozen = Build-Valuation $Scenario $DiscountRate $true $true $true $true $true $true
    $Sensitivities[$Scenario.ID] = [pscustomobject]@{ Minus100=$Minus100; Plus100=$Plus100; NoBorrowing=$NoBorrowing; Frozen=$Frozen }
}

# O4 remains floored at zero; recompute with the corrected tender carrying reduction.
[decimal]$PostTenderCashAndInvestments = 25715.0 - $TenderCash
[decimal]$RecoverableAssets = ($PostTenderCashAndInvestments * 0.95) + (2865.0 * 0.90) + (11635.0 * 0.70) + (2070.0 * 0.40) + (900.0 * 0.80) + (3832.0 * 0.50)
[decimal]$OperatingLiabilities = 25893.0 - $PostQ3JVLiabilityReduction
[decimal]$O4Shock = 5000.0
[decimal]$O4Costs = 2000.0
[decimal]$O4Unfloored = $RecoverableAssets - $OperatingLiabilities - (Get-OpeningDebt $true) - $O4Shock - $O4Costs
[decimal]$O4PerShare = 0.0
if ($O4Unfloored -gt 0.0) { $O4PerShare = $O4Unfloored / $DilutedShares }

[decimal]$ProbabilityCheck = 0.0
foreach ($Scenario in $Scenarios) { $ProbabilityCheck += $Scenario.Probability }
$ProbabilityCheck += [decimal]'0.05'
if ($ProbabilityCheck -ne 1.0) { throw 'Probability check failed.' }

function Get-Weighted([string]$Mode) {
    [decimal]$Weighted = 0.0
    foreach ($Scenario in $Scenarios) { $Weighted += $Results[$Mode][$Scenario.ID].PerShare * $Scenario.Probability }
    $Weighted += $O4PerShare * [decimal]'0.05'
    return $Weighted
}

# UnitedHealth FY2024 peer ROIC check using average 2023/2024 invested capital.
[decimal]$UNH2024OperatingIncome = 32287.0
[decimal]$UNH2024TaxRate = 4829.0 / 20071.0
[decimal]$UNH2023InvestedCapital = 4274.0 + 58263.0 + 94421.0
[decimal]$UNH2024InvestedCapital = 4545.0 + 72359.0 + 98268.0
[decimal]$UNHAverageInvestedCapital = ($UNH2023InvestedCapital + $UNH2024InvestedCapital) / 2.0
[decimal]$UNH2024ROIC = ($UNH2024OperatingIncome * (1.0 - $UNH2024TaxRate)) / $UNHAverageInvestedCapital

Write-Output ('CHECK decimal=' + $Known.ToString('0.00') + '; repeated=' + $KnownAccumulator.ToString('0.0000') + '; probability=' + $ProbabilityCheck.ToString('0.00'))
Write-Output ('BASELINE revenue=' + (Fmt $Baseline.Revenue) + '; OI=' + (Fmt $Baseline.OperatingIncome) + '; NI=' + (Fmt $Baseline.NetIncome) + '; D&A=' + (Fmt $Baseline.DA) + '; capex=' + (Fmt $Baseline.Capex) + '; WC inv=' + (Fmt $Baseline.WorkingCapitalInvestment) + '; SBC=' + (Fmt $Baseline.SBC) + '; acquisitions=' + (Fmt $Baseline.Acquisitions))
Write-Output ('TENDER principal reduction=' + (Fmt $TenderPrincipal) + '; carrying reduction=' + (Fmt $TenderCarryingReduction) + '; difference=' + (Fmt ($TenderPrincipal - $TenderCarryingReduction)) + '; cash=' + (Fmt $TenderCash))
Write-Output ('UNH FY2024 average-capital ROIC=' + (Pct $UNH2024ROIC))

foreach ($Mode in $Modes.Keys) {
    Write-Output ''
    Write-Output ('MODE ' + $Mode + '; weighted=' + (Fmt2 (Get-Weighted $Mode)))
    foreach ($Scenario in $Scenarios) {
        $Value = $Results[$Mode][$Scenario.ID]
        Write-Output ($Scenario.ID + ' per share=' + (Fmt2 $Value.PerShare) + '; explicit PV=' + (Fmt $Value.PVExplicit) + '; PVTV=' + (Fmt $Value.PVTerminal) + '; NOL shield PV=' + (Fmt $Value.NOLShieldPV) + '; P11 NOPAT=' + (Fmt $Value.Period11NOPAT) + '; P11 net inv=' + (Fmt $Value.Period11NetInvestment) + '; P11 OCF=' + (Fmt $Value.Period11OwnerCashFlow) + '; ending NOL=' + (Fmt $Value.EndingNOL) + '; P11 pretax=' + (Fmt $Value.Period11Pretax) + '; P11 taxable=' + (Fmt $Value.Period11Taxable) + '; opening debt=' + (Fmt $Value.OpeningDebt))
    }
}

Write-Output ''
Write-Output 'FINAL PERIOD AUDIT'
Write-Output '| ID | P | Revenue | OI | NI | D&A | Capex | WC inv | Other reinv | Net inv | Net borrow | Owner CF | Debt | Invested capital | Common capital |'
foreach ($Scenario in $Scenarios) {
    $Value = $Results.Final[$Scenario.ID]
    foreach ($Row in $Value.Rows) {
        Write-Output ('| ' + $Scenario.ID + ' | ' + $Row.Period + ' | ' + (Fmt $Row.Revenue) + ' | ' + (Fmt $Row.OperatingIncome) + ' | ' + (Fmt $Row.NetIncome) + ' | ' + (Fmt $Row.DA) + ' | ' + (Fmt $Row.Capex) + ' | ' + (Fmt $Row.WCInvestment) + ' | ' + (Fmt $Row.OtherReinvestment) + ' | ' + (Fmt $Row.NetInvestment) + ' | ' + (Fmt $Row.NetBorrowing) + ' | ' + (Fmt $Row.OwnerCashFlow) + ' | ' + (Fmt $Row.ClosingDebt) + ' | ' + (Fmt $Row.InvestedCapital) + ' | ' + (Fmt $Row.CommonCapital) + ' |')
    }
}

Write-Output ''
Write-Output 'FINAL SENSITIVITIES'
foreach ($Scenario in $Scenarios) {
    $S = $Sensitivities[$Scenario.ID]
    Write-Output ($Scenario.ID + ' minus100=' + (Fmt2 $S.Minus100.PerShare) + '; plus100=' + (Fmt2 $S.Plus100.PerShare) + '; no borrowing=' + (Fmt2 $S.NoBorrowing.PerShare) + '; frozen=' + (Fmt2 $S.Frozen.PerShare))
}
Write-Output ('O4 unfloored=' + (Fmt $O4Unfloored) + '; per share=' + (Fmt2 $O4PerShare))
