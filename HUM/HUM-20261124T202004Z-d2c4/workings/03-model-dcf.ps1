# Humana outcome DCF / recovery model
# All monetary inputs and outputs are USD millions except per-share values.
# Inputs are deliberately at the top so later stages can edit and rerun them.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Valuation constants
[decimal]$Treasury10Y = 0.0492
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0350
[decimal]$DilutedShares = 121.828
[decimal]$ExcessAssets = 900.0

# September 30, 2026 balance-sheet inputs
[decimal]$ReportedDebt = 12504.0
[decimal]$ReportedEquity = 18888.0
[decimal]$ReportedInvestedCapital = $ReportedDebt + $ReportedEquity
[decimal]$DebtShare = $ReportedDebt / $ReportedInvestedCapital
[decimal]$OpeningCurrentOperatingCapitalBeforeTender = 16506.0 # current assets less current liabilities excluding debt
[decimal]$OpeningNetLongTermOperatingAssetsBeforeExcess = 14886.0 # long-term assets less other LT liabilities
[decimal]$PostQ3JVLiabilityReduction = 1200.0 - 255.0 # approximate Oct. reversal of old net put liability, less new option liability

# November 18, 2026 debt tender: accepted principal and consideration per $1,000.
$Tender = @(
    @{ Principal = [decimal]'248.416'; Price = [decimal]'0.85268' },
    @{ Principal = [decimal]'172.052'; Price = [decimal]'0.94578' },
    @{ Principal = [decimal]'388.310'; Price = [decimal]'0.96564' },
    @{ Principal = [decimal]'210.634'; Price = [decimal]'0.98291' },
    @{ Principal = [decimal]'238.532'; Price = [decimal]'0.99393' },
    @{ Principal = [decimal]'109.877'; Price = [decimal]'0.99845' },
    @{ Principal = [decimal]'198.661'; Price = [decimal]'0.98992' }
)
[decimal]$TenderPrincipal = 0
[decimal]$TenderCash = 0
foreach ($Line in $Tender) {
    $TenderPrincipal += $Line.Principal
    $TenderCash += $Line.Principal * $Line.Price
}
[decimal]$OpeningDebt = $ReportedDebt - $TenderPrincipal
[decimal]$OpeningWorkingCapital = $OpeningCurrentOperatingCapitalBeforeTender - $TenderCash
[decimal]$OpeningNetLongTermOperatingAssets = $OpeningNetLongTermOperatingAssetsBeforeExcess - $ExcessAssets + $PostQ3JVLiabilityReduction

# FY2026 management guidance used in the period-1 calendar bridge.
[decimal]$FY2026InsuranceRevenue = 155000.0
[decimal]$FY2026CenterWellRevenue = 25000.0
[decimal]$FY2026EliminationsCorporateRevenue = -20000.0
[decimal]$DaysFromFY2026 = 37.0
[decimal]$DaysFromFY2027 = 328.0
[decimal]$DaysInPeriod = 365.0

# Historical return on invested capital comparison.
[decimal]$TTMOperatingIncome = 2381.0
[decimal]$NormalizedTaxRateForROIC = 0.248
[decimal]$December2025InvestedCapital = 12369.0 + 17737.0
[decimal]$September2026InvestedCapital = 12504.0 + 18888.0
[decimal]$AverageInvestedCapital = ($December2025InvestedCapital + $September2026InvestedCapital) / 2.0
[decimal]$TTMROIC = ($TTMOperatingIncome * (1.0 - $NormalizedTaxRateForROIC)) / $AverageInvestedCapital

function Decimals([string[]]$Values) {
    $Answer = @()
    foreach ($Value in $Values) { $Answer += [decimal]$Value }
    return ,$Answer
}

function Blend([decimal]$FY2026, [decimal]$FY2027) {
    return (($FY2026 * $DaysFromFY2026) + ($FY2027 * $DaysFromFY2027)) / $DaysInPeriod
}

function Fmt([decimal]$Value) { return $Value.ToString('N1') }
function Fmt2([decimal]$Value) { return $Value.ToString('N2') }
function Pct([decimal]$Value) { return ($Value * 100.0).ToString('N2') + '%' }

# Arrays run from period 1 through period 10. Growth at index 0 is unused because
# period 1 is the FY2026/FY2027 bridge. The pre-fade year for the ratio sensitivity is period 5.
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
        DebtRate=[decimal]'0.0600'; ReturnOnNewCapital=[decimal]'0.1400'; HasTerminalMoat=$true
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
        DebtRate=[decimal]'0.0625'; ReturnOnNewCapital=[decimal]'0.1050'; HasTerminalMoat=$true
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
        DebtRate=[decimal]'0.0750'; ReturnOnNewCapital=[decimal]'0.0'; HasTerminalMoat=$false
    }
)

function Build-Valuation($Scenario, [decimal]$Rate, [bool]$AllowBorrowing, [bool]$FreezeRatios) {
    $Rows = @()
    [decimal]$InsuranceRevenue = Blend $FY2026InsuranceRevenue $Scenario.FY2027Insurance
    [decimal]$CenterWellRevenue = Blend $FY2026CenterWellRevenue $Scenario.FY2027CenterWell
    [decimal]$ElimRevenue = Blend $FY2026EliminationsCorporateRevenue $Scenario.FY2027Elim
    [decimal]$PriorWorkingCapital = $OpeningWorkingCapital
    [decimal]$PriorNetLongTermAssets = $OpeningNetLongTermOperatingAssets
    [decimal]$PriorDebt = $OpeningDebt
    [decimal]$TaxLossCarryforward = 0.0
    [decimal]$DiscountAccumulator = 1.0
    [decimal]$PVExplicit = 0.0
    [decimal]$FrozenOperatingMargin = 0.0

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $InsuranceRevenue = $InsuranceRevenue * (1.0 + $Scenario.InsuranceGrowth[$i])
            $CenterWellRevenue = $CenterWellRevenue * (1.0 + $Scenario.CenterWellGrowth[$i])
            $ElimRevenue = -1.0 * $CenterWellRevenue * $Scenario.ElimRatio[$i]
        }
        [decimal]$Revenue = $InsuranceRevenue + $CenterWellRevenue + $ElimRevenue

        [decimal]$InsuranceOI = $InsuranceRevenue * $Scenario.InsuranceMargin[$i]
        [decimal]$CenterWellOI = $CenterWellRevenue * $Scenario.CenterWellMargin[$i]
        [decimal]$CorporateOI = -1.0 * $Revenue * $Scenario.CorporateCostRatio[$i]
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
        if ($PretaxIncome -lt 0.0) {
            $TaxLossCarryforward += -1.0 * $PretaxIncome
        }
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
        [decimal]$NetIncomeCommon = $PretaxIncome - $TaxExpense
        [decimal]$DA = $Revenue * $Scenario.DARatio[$RatioIndex]
        [decimal]$Capex = $Revenue * $Scenario.CapexRatio[$RatioIndex]
        [decimal]$TargetWorkingCapital = $Revenue * $Scenario.WorkingCapitalRatio[$RatioIndex]
        [decimal]$WorkingCapitalInvestment = $TargetWorkingCapital - $PriorWorkingCapital
        [decimal]$OtherReinvestment = $Revenue * $Scenario.OtherReinvestmentRatio[$i]
        [decimal]$NetInvestment = $Capex - $DA + $WorkingCapitalInvestment + $OtherReinvestment
        [decimal]$NetBorrowing = 0.0
        if ($AllowBorrowing) { $NetBorrowing = $DebtShare * $NetInvestment }
        [decimal]$ClosingDebt = $PriorDebt + $NetBorrowing
        [decimal]$OwnerCashFlow = $NetIncomeCommon + $DA - $Capex - $WorkingCapitalInvestment - $OtherReinvestment + $NetBorrowing
        [decimal]$ClosingNetLongTermAssets = $PriorNetLongTermAssets + $Capex - $DA + $OtherReinvestment
        [decimal]$ClosingInvestedCapital = $TargetWorkingCapital + $ClosingNetLongTermAssets
        [decimal]$ClosingCommonCapital = $ClosingInvestedCapital - $ClosingDebt
        [decimal]$SBC = $Revenue * $Scenario.SBCRatio[$i]

        $DiscountAccumulator = $DiscountAccumulator * (1.0 + $Rate)
        [decimal]$DiscountFactor = 1.0 / $DiscountAccumulator
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactor
        $PVExplicit += $PresentValue

        $Rows += [pscustomobject]@{
            Period=$i+1; EndDate=(Get-Date '2026-11-24').AddYears($i+1).ToString('yyyy-MM-dd');
            InsuranceRevenue=$InsuranceRevenue; CenterWellRevenue=$CenterWellRevenue; ElimRevenue=$ElimRevenue; Revenue=$Revenue;
            InsuranceOI=$InsuranceOI; CenterWellOI=$CenterWellOI; CorporateOI=$CorporateOI; OperatingIncome=$OperatingIncome;
            OpeningDebt=$PriorDebt; Interest=$InterestExpense; Pretax=$PretaxIncome; TaxRate=$TaxRate; TaxExpense=$TaxExpense; NOL=$TaxLossCarryforward; NetIncome=$NetIncomeCommon; SBC=$SBC;
            DA=$DA; Capex=$Capex; WCInvestment=$WorkingCapitalInvestment; OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment;
            NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow; WorkingCapital=$TargetWorkingCapital;
            NetLongTermAssets=$ClosingNetLongTermAssets; InvestedCapital=$ClosingInvestedCapital; ClosingDebt=$ClosingDebt;
            ClosingCommonCapital=$ClosingCommonCapital; DiscountFactor=$DiscountFactor; PV=$PresentValue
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
    [decimal]$Period11PretaxIncome = $Period11OperatingIncome - $Period11Interest
    [decimal]$Period11TaxableIncome = $Period11PretaxIncome
    if ($Last.NOL -gt 0.0) {
        [decimal]$Period11NOLUsed = $Period11TaxableIncome
        if ($Period11NOLUsed -gt $Last.NOL) { $Period11NOLUsed = $Last.NOL }
        $Period11TaxableIncome -= $Period11NOLUsed
    }
    [decimal]$Period11NetIncome = $Period11PretaxIncome - ($Period11TaxableIncome * $Last.TaxRate)
    [decimal]$Period11NOPAT = $Period11OperatingIncome * (1.0 - $Last.TaxRate)
    [decimal]$ReturnOnNewCapital = $Scenario.ReturnOnNewCapital
    if (-not $Scenario.HasTerminalMoat) { $ReturnOnNewCapital = $Rate }
    [decimal]$Period11NetInvestment = ($TerminalGrowth / $ReturnOnNewCapital) * $Period11NOPAT
    [decimal]$Period11Borrowing = 0.0
    if ($AllowBorrowing) { $Period11Borrowing = $DebtShare * $Period11NetInvestment }
    [decimal]$Period11OwnerCashFlow = $Period11NetIncome - $Period11NetInvestment + $Period11Borrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$PVTerminal = $TerminalValue * $Last.DiscountFactor
    [decimal]$UnflooredEquityValue = $PVExplicit + $PVTerminal + $ExcessAssets
    [decimal]$FlooredEquityValue = $UnflooredEquityValue
    if ($FlooredEquityValue -lt 0.0) { $FlooredEquityValue = 0.0 }
    [decimal]$PerShare = $FlooredEquityValue / $DilutedShares

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$Rows; Rate=$Rate; AllowBorrowing=$AllowBorrowing; FreezeRatios=$FreezeRatios;
        PVExplicit=$PVExplicit; ReturnOnNewCapital=$ReturnOnNewCapital; Period11NOPAT=$Period11NOPAT;
        Period11NetInvestment=$Period11NetInvestment; Period11OwnerCashFlow=$Period11OwnerCashFlow;
        TerminalValue=$TerminalValue; PVTerminal=$PVTerminal; UnflooredEquityValue=$UnflooredEquityValue;
        FlooredEquityValue=$FlooredEquityValue; PerShare=$PerShare; TerminalMargin=$TerminalMargin
    }
}

# Known decimal-arithmetic check and discount-factor repeated-multiplication check.
[decimal]$Known = [decimal]'0.10' + [decimal]'0.20'
if ($Known -ne [decimal]'0.30') { throw 'Known decimal check failed.' }
[decimal]$KnownAccumulator = 1.0
for ($KnownYear = 1; $KnownYear -le 2; $KnownYear++) { $KnownAccumulator *= [decimal]'1.10' }
if ($KnownAccumulator -ne [decimal]'1.2100') { throw 'Repeated multiplication check failed.' }

$Results = @{}
foreach ($Scenario in $Scenarios) {
    $Base = Build-Valuation $Scenario $DiscountRate $true $false
    $Minus100 = Build-Valuation $Scenario ($DiscountRate - [decimal]'0.0100') $true $false
    $Plus100 = Build-Valuation $Scenario ($DiscountRate + [decimal]'0.0100') $true $false
    $NoBorrowing = Build-Valuation $Scenario $DiscountRate $false $false
    $Frozen = Build-Valuation $Scenario $DiscountRate $true $true
    $Results[$Scenario.ID] = [pscustomobject]@{ Base=$Base; Minus100=$Minus100; Plus100=$Plus100; NoBorrowing=$NoBorrowing; Frozen=$Frozen }
}

# O4 recovery analysis. Equity is floored at zero; all recovery percentages and the
# unquantified shock are explicit judgments and therefore editable here.
[decimal]$PostTenderCashAndInvestments = 25715.0 - $TenderCash
[decimal]$RecoverCashInvestments = $PostTenderCashAndInvestments * 0.95
[decimal]$RecoverReceivables = 2865.0 * 0.90
[decimal]$RecoverOtherCurrentAssets = 11635.0 * 0.70
[decimal]$RecoverPPE = 2070.0 * 0.40
[decimal]$RecoverGentiva = 900.0 * 0.80
[decimal]$RecoverOtherLongTermAssets = 3832.0 * 0.50
[decimal]$RecoverGoodwill = 10547.0 * 0.0
[decimal]$RecoverableAssets = $RecoverCashInvestments + $RecoverReceivables + $RecoverOtherCurrentAssets + $RecoverPPE + $RecoverGentiva + $RecoverOtherLongTermAssets + $RecoverGoodwill
[decimal]$OperatingLiabilities = 25893.0 - $PostQ3JVLiabilityReduction
[decimal]$RegulatoryLegalShock = 5000.0
[decimal]$RestructuringCosts = 2000.0
[decimal]$O4UnflooredEquity = $RecoverableAssets - $OperatingLiabilities - $OpeningDebt - $RegulatoryLegalShock - $RestructuringCosts
[decimal]$O4FlooredEquity = $O4UnflooredEquity
if ($O4FlooredEquity -lt 0.0) { $O4FlooredEquity = 0.0 }
[decimal]$O4PerShare = $O4FlooredEquity / $DilutedShares

Write-Output ('CHECK decimal 0.10 + 0.20 = ' + $Known.ToString('0.00'))
Write-Output ('CHECK repeated multiplication 1.10 x 1.10 = ' + $KnownAccumulator.ToString('0.0000'))
Write-Output ('CONSTANTS r=' + (Pct $DiscountRate) + '; L=' + (Pct $DebtShare) + '; tender principal=' + (Fmt $TenderPrincipal) + '; tender cash=' + (Fmt $TenderCash) + '; opening debt=' + (Fmt $OpeningDebt) + '; opening operating capital=' + (Fmt ($OpeningWorkingCapital + $OpeningNetLongTermOperatingAssets)) + '; TTM ROIC=' + (Pct $TTMROIC))

foreach ($Scenario in $Scenarios) {
    $Val = $Results[$Scenario.ID].Base
    Write-Output ''
    Write-Output ('### ' + $Scenario.ID + ' ' + $Scenario.Name)
    Write-Output '| P | End | Insurance rev | CenterWell rev | Elim./corp rev | Total rev | Op. income | Op. margin | Interest | Tax | NI common | SBC expensed |'
    Write-Output '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($Row in $Val.Rows) {
        Write-Output ('| ' + $Row.Period + ' | ' + $Row.EndDate + ' | ' + (Fmt $Row.InsuranceRevenue) + ' | ' + (Fmt $Row.CenterWellRevenue) + ' | ' + (Fmt $Row.ElimRevenue) + ' | ' + (Fmt $Row.Revenue) + ' | ' + (Fmt $Row.OperatingIncome) + ' | ' + (Pct ($Row.OperatingIncome / $Row.Revenue)) + ' | ' + (Fmt $Row.Interest) + ' | ' + (Fmt $Row.TaxExpense) + ' | ' + (Fmt $Row.NetIncome) + ' | ' + (Fmt $Row.SBC) + ' |')
    }
    Write-Output ''
    Write-Output '| P | NI common | D&A | Capex | WC inv. | Other reinv. | Net investment | Net borrow | Owner CF | Working capital | Net LT op. assets | Invested capital | Debt | Common capital |'
    Write-Output '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($Row in $Val.Rows) {
        Write-Output ('| ' + $Row.Period + ' | ' + (Fmt $Row.NetIncome) + ' | ' + (Fmt $Row.DA) + ' | ' + (Fmt $Row.Capex) + ' | ' + (Fmt $Row.WCInvestment) + ' | ' + (Fmt $Row.OtherReinvestment) + ' | ' + (Fmt $Row.NetInvestment) + ' | ' + (Fmt $Row.NetBorrowing) + ' | ' + (Fmt $Row.OwnerCashFlow) + ' | ' + (Fmt $Row.WorkingCapital) + ' | ' + (Fmt $Row.NetLongTermAssets) + ' | ' + (Fmt $Row.InvestedCapital) + ' | ' + (Fmt $Row.ClosingDebt) + ' | ' + (Fmt $Row.ClosingCommonCapital) + ' |')
    }
    Write-Output ('VALUE P11 NOPAT=' + (Fmt $Val.Period11NOPAT) + '; P11 net investment=' + (Fmt $Val.Period11NetInvestment) + '; P11 owner CF=' + (Fmt $Val.Period11OwnerCashFlow) + '; explicit PV=' + (Fmt $Val.PVExplicit) + '; TV=' + (Fmt $Val.TerminalValue) + '; PV TV=' + (Fmt $Val.PVTerminal) + '; excess=' + (Fmt $ExcessAssets) + '; equity=' + (Fmt $Val.UnflooredEquityValue) + '; per share=' + (Fmt2 $Val.PerShare) + '; R=' + (Pct $Val.ReturnOnNewCapital) + '; reinvestment/NOPAT=' + (Pct ($TerminalGrowth / $Val.ReturnOnNewCapital)))
    Write-Output ('SENS minus100=' + (Fmt2 $Results[$Scenario.ID].Minus100.PerShare) + '; plus100=' + (Fmt2 $Results[$Scenario.ID].Plus100.PerShare) + '; no borrowing=' + (Fmt2 $Results[$Scenario.ID].NoBorrowing.PerShare) + '; ratios frozen=' + (Fmt2 $Results[$Scenario.ID].Frozen.PerShare))
}

Write-Output ''
Write-Output ('O4 RECOVERY recoverable assets=' + (Fmt $RecoverableAssets) + '; operating liabilities=' + (Fmt $OperatingLiabilities) + '; debt=' + (Fmt $OpeningDebt) + '; shock=' + (Fmt $RegulatoryLegalShock) + '; restructuring costs=' + (Fmt $RestructuringCosts) + '; unfloored equity=' + (Fmt $O4UnflooredEquity) + '; floored per share=' + (Fmt2 $O4PerShare))

[decimal]$ProbabilityCheck = [decimal]'0.25' + [decimal]'0.40' + [decimal]'0.30' + [decimal]'0.05'
if ($ProbabilityCheck -ne 1.00) { throw 'Probabilities do not sum to one.' }
[decimal]$WeightedValue = ($Results['O1'].Base.PerShare * [decimal]'0.25') + ($Results['O2'].Base.PerShare * [decimal]'0.40') + ($Results['O3'].Base.PerShare * [decimal]'0.30') + ($O4PerShare * [decimal]'0.05')
Write-Output ('WEIGHTED per share=' + (Fmt2 $WeightedValue) + '; probability check=' + $ProbabilityCheck.ToString('0.00'))
