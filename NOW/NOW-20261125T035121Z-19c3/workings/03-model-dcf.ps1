# ServiceNow (NOW) outcome DCF as of 2026-11-24
# All monetary inputs and outputs are USD millions except per-share values.
# All financial arithmetic is System.Decimal. Discount factors are built by
# repeated multiplication; [math]::Pow is not used.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Text) {
    return [decimal]::Parse($Text, [Globalization.CultureInfo]::InvariantCulture)
}

function DecArray([string[]]$Items) {
    [decimal[]]$Result = @()
    foreach ($Item in $Items) { $Result += (D $Item) }
    return $Result
}

function LinearArray([decimal]$Start, [decimal]$End) {
    [decimal[]]$Result = @()
    [decimal]$Step = ($End - $Start) / (D '9')
    for ($i = 0; $i -lt 10; $i++) {
        $Result += ($Start + ([decimal]$i * $Step))
    }
    return $Result
}

function Pct([decimal]$Value) { return ('{0:N2}%' -f [decimal]::Round($Value * (D '100'), 2)) }
function Num([decimal]$Value) { return ('{0:N1}' -f [decimal]::Round($Value, 1)) }
function PerShare([decimal]$Value) { return ('$' + ('{0:N2}' -f [decimal]::Round($Value, 2))) }

# ------------------------- Inputs -------------------------------------------
[decimal]$Treasury10Y = D '0.0491'      # Treasury daily par yield, 2026-11-24
[decimal]$EquityRiskPremium = D '0.0441' # Damodaran adjusted-payout TTM ERP, 2026-11-01
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = D '0.0375'
[decimal]$TaxRate = D '0.24'
[decimal]$DilutedShares = D '1043.011'

# September 30, 2026 financial position.
[decimal]$Cash = D '2393'
[decimal]$CurrentMarketable = D '2214'
[decimal]$LongTermMarketable = D '2354'
[decimal]$StrategicInvestments = D '2050'
[decimal]$Debt = D '7524'
[decimal]$Equity = D '13096'
[decimal]$TtmRevenue = D '15431'
[decimal]$TtmOperatingIncome = D '1493'
[decimal]$TtmDA = D '1267'
[decimal]$MinimumOperatingCash = ($TtmRevenue - $TtmOperatingIncome - $TtmDA) / (D '12')
[decimal]$ExcessAssets = $Cash + $CurrentMarketable + $LongTermMarketable + $StrategicInvestments - $MinimumOperatingCash
[decimal]$OpeningInvestedCapital = $Debt + $Equity - $Cash - $CurrentMarketable - $LongTermMarketable - $StrategicInvestments
[decimal]$DebtShare = $Debt / $OpeningInvestedCapital
[decimal]$PriorInvestedCapital = (D '1491') + (D '12964') - (D '3726') - (D '2558') - (D '3771') - (D '1542')
[decimal]$TtmNOPAT = $TtmOperatingIncome * ((D '1') - $TaxRate)
[decimal]$TtmROICOnEndingCapital = $TtmNOPAT / $OpeningInvestedCapital
[decimal]$TtmROICOnAverageCapital = $TtmNOPAT / (($PriorInvestedCapital + $OpeningInvestedCapital) / (D '2'))

# Effective rate weighted by principal: six senior-note tranches plus CP.
[decimal]$DebtRate = (
    (D '1500') * (D '0.0153') +
    (D '750')  * (D '0.0468') +
    (D '600')  * (D '0.0500') +
    (D '650')  * (D '0.0536') +
    (D '1250') * (D '0.0568') +
    (D '750')  * (D '0.0657') +
    (D '2100') * (D '0.0405')
) / (D '7600')

# Opening operating balance sheet, September 30, 2026.
[decimal]$OpenAR = D '2222'
[decimal]$OpenDeferredCommissions = D '1764'
[decimal]$OpenPrepaids = D '1042'
[decimal]$OpenAP = D '231'
[decimal]$OpenAccrued = D '1760'
[decimal]$OpenDeferredRevenue = D '7733'
[decimal]$OpenPPE = D '2145'
[decimal]$OpenROU = D '779'
[decimal]$OpenIntangibles = D '3594'
[decimal]$OpenGoodwill = D '10012'
[decimal]$OpenDTA = D '804'
[decimal]$OpenOtherAssets = D '457'
[decimal]$OpenLeaseLiabilities = D '891'
[decimal]$OpenOtherLiabilities = D '595'
[decimal]$OpenNWC = $OpenAR + $OpenDeferredCommissions + $OpenPrepaids - $OpenAP - $OpenAccrued - $OpenDeferredRevenue

# FY2026 exit anchor: nine-month actual plus Q4 subscription guidance midpoint;
# services Q4 is a judgment based on the Q3 run rate.
[decimal]$FY26Subscription = (D '11536') + (D '4250')
[decimal]$FY26Services = (D '327') + (D '120')
[decimal]$FY26ExitSubscriptionRunRate = (D '4250') * (D '4')
[decimal]$FY26ExitServicesRunRate = (D '120') * (D '4')
[decimal]$StubFY26 = (D '37') / (D '365')
[decimal]$StubFY27 = (D '328') / (D '365')

[decimal[]]$DepreciationShare = DecArray @('0.45','0.48','0.52','0.56','0.60','0.65','0.70','0.75','0.80','0.80')

$Outcomes = @(
    [pscustomobject]@{
        ID='W1'; Name='Control-layer winner'; Probability=(D '0.30'); FY27SubGrowth=(D '0.20'); FY27SvcGrowth=(D '0.12')
        SubGrowth=DecArray @('0','0.19','0.18','0.16','0.14','0.12','0.10','0.08','0.06','0.05')
        SvcGrowth=DecArray @('0','0.12','0.10','0.08','0.06','0.05','0.04','0.04','0.04','0.04')
        SubGM=DecArray @('0.765','0.780','0.795','0.805','0.815','0.822','0.828','0.832','0.835','0.835')
        SvcGM=DecArray @('-0.30','-0.20','-0.10','-0.02','0.03','0.06','0.08','0.10','0.10','0.10')
        SalesMarketing=DecArray @('0.280','0.270','0.260','0.250','0.240','0.235','0.230','0.225','0.222','0.220')
        ResearchDevelopment=DecArray @('0.220','0.220','0.218','0.215','0.212','0.210','0.208','0.205','0.203','0.200')
        GeneralAdministrative=DecArray @('0.068','0.066','0.064','0.062','0.060','0.058','0.057','0.056','0.055','0.055')
        SBC=DecArray @('0.145','0.135','0.125','0.115','0.105','0.095','0.088','0.080','0.075','0.070')
        Capex=DecArray @('0.045','0.045','0.043','0.041','0.039','0.037','0.036','0.035','0.035','0.035')
        DA=DecArray @('0.085','0.080','0.075','0.070','0.065','0.060','0.055','0.050','0.045','0.042')
        OtherReinvestment=DecArray @('0.030','0.030','0.025','0.020','0.018','0.015','0.012','0.010','0.010','0.010')
        SpecialCharge=DecArray @('0','0','0','0','0','0','0','0','0','0')
        AR=LinearArray (D '0.144') (D '0.135'); DefComm=LinearArray (D '0.114') (D '0.100'); Prepaid=LinearArray (D '0.0675') (D '0.055')
        AP=LinearArray (D '0.015') (D '0.014'); Accrued=LinearArray (D '0.114') (D '0.095'); DefRev=LinearArray (D '0.501') (D '0.470')
        ROU=LinearArray (D '0.050') (D '0.040'); LeaseLiab=LinearArray (D '0.058') (D '0.045'); DTA=LinearArray (D '0.052') (D '0.025')
        OtherAsset=LinearArray (D '0.030') (D '0.025'); OtherLiab=LinearArray (D '0.039') (D '0.030')
        ReturnOnNewCapital=(D '0.18'); PreFadeIndex=4
    },
    [pscustomobject]@{
        ID='W2'; Name='Embedded incumbent'; Probability=(D '0.45'); FY27SubGrowth=(D '0.17'); FY27SvcGrowth=(D '0.08')
        SubGrowth=DecArray @('0','0.15','0.13','0.11','0.09','0.08','0.065','0.055','0.045','0.038')
        SvcGrowth=DecArray @('0','0.08','0.07','0.06','0.05','0.04','0.035','0.035','0.035','0.035')
        SubGM=DecArray @('0.760','0.770','0.780','0.790','0.798','0.805','0.810','0.812','0.815','0.815')
        SvcGM=DecArray @('-0.35','-0.25','-0.15','-0.05','0.00','0.03','0.05','0.05','0.05','0.05')
        SalesMarketing=DecArray @('0.290','0.285','0.280','0.275','0.270','0.265','0.260','0.255','0.250','0.250')
        ResearchDevelopment=DecArray @('0.225','0.225','0.223','0.220','0.218','0.215','0.215','0.212','0.210','0.210')
        GeneralAdministrative=DecArray @('0.070','0.068','0.066','0.065','0.064','0.063','0.062','0.061','0.060','0.060')
        SBC=DecArray @('0.150','0.140','0.130','0.120','0.110','0.100','0.095','0.090','0.085','0.080')
        Capex=DecArray @('0.040','0.040','0.039','0.038','0.037','0.036','0.035','0.035','0.035','0.035')
        DA=DecArray @('0.085','0.080','0.074','0.068','0.062','0.057','0.052','0.048','0.044','0.042')
        OtherReinvestment=DecArray @('0.015','0.015','0.014','0.013','0.012','0.011','0.010','0.010','0.010','0.010')
        SpecialCharge=DecArray @('0','0','0','0','0','0','0','0','0','0')
        AR=LinearArray (D '0.144') (D '0.140'); DefComm=LinearArray (D '0.114') (D '0.100'); Prepaid=LinearArray (D '0.0675') (D '0.055')
        AP=LinearArray (D '0.015') (D '0.014'); Accrued=LinearArray (D '0.114') (D '0.095'); DefRev=LinearArray (D '0.501') (D '0.450')
        ROU=LinearArray (D '0.050') (D '0.040'); LeaseLiab=LinearArray (D '0.058') (D '0.045'); DTA=LinearArray (D '0.052') (D '0.025')
        OtherAsset=LinearArray (D '0.030') (D '0.025'); OtherLiab=LinearArray (D '0.039') (D '0.030')
        ReturnOnNewCapital=(D '0.14'); PreFadeIndex=4
    },
    [pscustomobject]@{
        ID='W3'; Name='Bundled bypass'; Probability=(D '0.15'); FY27SubGrowth=(D '0.10'); FY27SvcGrowth=(D '0.00')
        SubGrowth=DecArray @('0','0.05','0.01','-0.03','-0.02','0.00','0.01','0.02','0.025','0.030')
        SvcGrowth=DecArray @('0','0.00','-0.02','-0.05','-0.03','0.00','0.01','0.02','0.025','0.030')
        SubGM=DecArray @('0.740','0.740','0.730','0.710','0.700','0.700','0.710','0.720','0.730','0.735')
        SvcGM=DecArray @('-0.50','-0.50','-0.55','-0.60','-0.60','-0.50','-0.40','-0.30','-0.20','-0.20')
        SalesMarketing=DecArray @('0.310','0.315','0.320','0.330','0.340','0.340','0.330','0.320','0.300','0.290')
        ResearchDevelopment=DecArray @('0.240','0.245','0.250','0.260','0.260','0.250','0.240','0.235','0.230','0.225')
        GeneralAdministrative=DecArray @('0.075','0.075','0.078','0.080','0.080','0.080','0.078','0.075','0.072','0.070')
        SBC=DecArray @('0.155','0.150','0.140','0.130','0.120','0.110','0.100','0.095','0.090','0.085')
        Capex=DecArray @('0.035','0.035','0.033','0.030','0.028','0.027','0.027','0.028','0.029','0.030')
        DA=DecArray @('0.085','0.085','0.080','0.075','0.070','0.060','0.050','0.045','0.040','0.038')
        OtherReinvestment=DecArray @('0.005','0.005','0.000','0.000','0.000','0.000','0.000','0.000','0.000','0.000')
        SpecialCharge=DecArray @('0','0','0','0','0','0','0','0','0','0')
        AR=LinearArray (D '0.145') (D '0.170'); DefComm=LinearArray (D '0.110') (D '0.080'); Prepaid=LinearArray (D '0.067') (D '0.050')
        AP=LinearArray (D '0.015') (D '0.013'); Accrued=LinearArray (D '0.110') (D '0.090'); DefRev=LinearArray (D '0.485') (D '0.350')
        ROU=LinearArray (D '0.050') (D '0.035'); LeaseLiab=LinearArray (D '0.058') (D '0.040'); DTA=LinearArray (D '0.052') (D '0.025')
        OtherAsset=LinearArray (D '0.030') (D '0.025'); OtherLiab=LinearArray (D '0.039') (D '0.030')
        ReturnOnNewCapital=$DiscountRate; PreFadeIndex=4
    },
    [pscustomobject]@{
        ID='W4'; Name='Public-trust break'; Probability=(D '0.07'); FY27SubGrowth=(D '0.04'); FY27SvcGrowth=(D '-0.10')
        SubGrowth=DecArray @('0','-0.03','0.02','0.06','0.08','0.08','0.07','0.06','0.05','0.04')
        SvcGrowth=DecArray @('0','-0.05','0.00','0.03','0.05','0.05','0.05','0.04','0.04','0.035')
        SubGM=DecArray @('0.720','0.700','0.710','0.730','0.750','0.760','0.770','0.780','0.785','0.790')
        SvcGM=DecArray @('-0.60','-0.70','-0.60','-0.50','-0.30','-0.15','-0.05','0.00','0.00','0.00')
        SalesMarketing=DecArray @('0.350','0.370','0.350','0.330','0.310','0.290','0.280','0.270','0.260','0.255')
        ResearchDevelopment=DecArray @('0.250','0.260','0.260','0.250','0.240','0.235','0.230','0.225','0.220','0.220')
        GeneralAdministrative=DecArray @('0.090','0.100','0.090','0.080','0.075','0.070','0.068','0.065','0.064','0.063')
        SBC=DecArray @('0.160','0.150','0.140','0.130','0.120','0.110','0.100','0.090','0.085','0.080')
        Capex=DecArray @('0.040','0.040','0.038','0.037','0.036','0.035','0.035','0.035','0.035','0.035')
        DA=DecArray @('0.085','0.085','0.080','0.074','0.068','0.062','0.057','0.052','0.047','0.044')
        OtherReinvestment=DecArray @('0.010','0.010','0.008','0.007','0.006','0.005','0.005','0.005','0.005','0.005')
        SpecialCharge=DecArray @('1000','500','0','0','0','0','0','0','0','0')
        AR=LinearArray (D '0.150') (D '0.160'); DefComm=LinearArray (D '0.105') (D '0.090'); Prepaid=LinearArray (D '0.067') (D '0.052')
        AP=LinearArray (D '0.015') (D '0.014'); Accrued=LinearArray (D '0.115') (D '0.100'); DefRev=LinearArray (D '0.470') (D '0.420')
        ROU=LinearArray (D '0.050') (D '0.040'); LeaseLiab=LinearArray (D '0.058') (D '0.045'); DTA=LinearArray (D '0.052') (D '0.025')
        OtherAsset=LinearArray (D '0.030') (D '0.025'); OtherLiab=LinearArray (D '0.039') (D '0.030')
        ReturnOnNewCapital=(D '0.14'); PreFadeIndex=4
    }
)

function Invoke-OutcomeModel {
    param(
        [Parameter(Mandatory)]$Outcome,
        [decimal]$Rate = $DiscountRate,
        [bool]$AllowNewBorrowing = $true,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal[]]$Subscription = @(); [decimal[]]$Services = @(); [decimal[]]$Revenue = @()
    [decimal[]]$GrossProfit = @(); [decimal[]]$OperatingIncome = @(); [decimal[]]$SBC = @()
    [decimal[]]$Interest = @(); [decimal[]]$Taxes = @(); [decimal[]]$NetIncome = @()
    [decimal[]]$DA = @(); [decimal[]]$Capex = @(); [decimal[]]$WCInvestment = @(); [decimal[]]$OtherReinvestment = @()
    [decimal[]]$NetInvestment = @(); [decimal[]]$NetBorrowing = @(); [decimal[]]$OwnerCashFlow = @(); [decimal[]]$PV = @()
    [decimal[]]$NWC = @(); [decimal[]]$PPE = @(); [decimal[]]$Intangibles = @(); [decimal[]]$Goodwill = @()
    [decimal[]]$OperatingAssets = @(); [decimal[]]$OperatingLiabilities = @(); [decimal[]]$InvestedCapital = @(); [decimal[]]$DebtBalance = @(); [decimal[]]$OwnerCapital = @(); [decimal[]]$BalanceCheck = @()
    [decimal[]]$OperatingMargin = @(); [decimal[]]$RevenueGrowth = @()

    [decimal]$FY27Subscription = $FY26Subscription * ((D '1') + $Outcome.FY27SubGrowth)
    [decimal]$FY27Services = $FY26Services * ((D '1') + $Outcome.FY27SvcGrowth)
    $Subscription += ($FY26ExitSubscriptionRunRate * $StubFY26 + $FY27Subscription * $StubFY27)
    $Services += ($FY26ExitServicesRunRate * $StubFY26 + $FY27Services * $StubFY27)

    for ($i = 1; $i -lt 10; $i++) {
        $Subscription += ($Subscription[$i - 1] * ((D '1') + $Outcome.SubGrowth[$i]))
        $Services += ($Services[$i - 1] * ((D '1') + $Outcome.SvcGrowth[$i]))
    }
    for ($i = 0; $i -lt 10; $i++) {
        $Revenue += ($Subscription[$i] + $Services[$i])
        if ($i -eq 0) { $RevenueGrowth += (($Revenue[$i] / ($FY26Subscription + $FY26Services)) - (D '1')) }
        else { $RevenueGrowth += (($Revenue[$i] / $Revenue[$i - 1]) - (D '1')) }
    }

    [decimal]$OpeningDebt = $Debt
    [decimal]$PriorNWC = $OpenNWC
    [decimal]$PriorPPE = $OpenPPE
    [decimal]$PriorIntangibles = $OpenIntangibles
    [decimal]$PriorGoodwill = $OpenGoodwill
    [decimal]$DiscountFactor = D '1'
    [decimal]$OnePeriodDiscount = (D '1') / ((D '1') + $Rate)
    [decimal]$PVExplicit = D '0'

    for ($i = 0; $i -lt 10; $i++) {
        [int]$RatioIndex = $i
        if ($HoldPreFadeRatios -and $i -gt $Outcome.PreFadeIndex) { $RatioIndex = $Outcome.PreFadeIndex }

        [decimal]$ThisGrossProfit = $Subscription[$i] * $Outcome.SubGM[$RatioIndex] + $Services[$i] * $Outcome.SvcGM[$RatioIndex]
        [decimal]$ThisOperatingIncome = $ThisGrossProfit - $Revenue[$i] * (
            $Outcome.SalesMarketing[$RatioIndex] + $Outcome.ResearchDevelopment[$RatioIndex] + $Outcome.GeneralAdministrative[$RatioIndex]
        )
        $GrossProfit += $ThisGrossProfit
        $OperatingIncome += $ThisOperatingIncome
        $OperatingMargin += ($ThisOperatingIncome / $Revenue[$i])
        $SBC += ($Revenue[$i] * $Outcome.SBC[$RatioIndex])

        [decimal]$ThisDA = $Revenue[$i] * $Outcome.DA[$RatioIndex]
        [decimal]$ThisCapex = $Revenue[$i] * $Outcome.Capex[$RatioIndex]
        [decimal]$ThisOtherReinvestment = $Revenue[$i] * $Outcome.OtherReinvestment[$i]
        [decimal]$Depreciation = $ThisDA * $DepreciationShare[$RatioIndex]
        [decimal]$Amortization = $ThisDA - $Depreciation

        [decimal]$AR = $Revenue[$i] * $Outcome.AR[$RatioIndex]
        [decimal]$DefComm = $Revenue[$i] * $Outcome.DefComm[$RatioIndex]
        [decimal]$Prepaid = $Revenue[$i] * $Outcome.Prepaid[$RatioIndex]
        [decimal]$AP = $Revenue[$i] * $Outcome.AP[$RatioIndex]
        [decimal]$Accrued = $Revenue[$i] * $Outcome.Accrued[$RatioIndex]
        [decimal]$DefRev = $Revenue[$i] * $Outcome.DefRev[$RatioIndex]
        [decimal]$ThisNWC = $AR + $DefComm + $Prepaid - $AP - $Accrued - $DefRev
        [decimal]$ThisWCInvestment = $ThisNWC - $PriorNWC

        [decimal]$ThisPPE = $PriorPPE + $ThisCapex - $Depreciation
        [decimal]$ThisIntangibles = $PriorIntangibles + ((D '0.25') * $ThisOtherReinvestment) - $Amortization
        if ($ThisIntangibles -lt (D '0')) { $ThisIntangibles = D '0' }
        [decimal]$ThisGoodwill = $PriorGoodwill + ((D '0.75') * $ThisOtherReinvestment)

        [decimal]$ROU = $Revenue[$i] * $Outcome.ROU[$RatioIndex]
        [decimal]$DTA = $Revenue[$i] * $Outcome.DTA[$RatioIndex]
        [decimal]$OtherAssets = $Revenue[$i] * $Outcome.OtherAsset[$RatioIndex]
        [decimal]$LeaseLiab = $Revenue[$i] * $Outcome.LeaseLiab[$RatioIndex]
        [decimal]$OtherLiab = $Revenue[$i] * $Outcome.OtherLiab[$RatioIndex]
        [decimal]$CurrentOperatingAssets = $AR + $DefComm + $Prepaid
        [decimal]$CurrentOperatingLiabilities = $AP + $Accrued + $DefRev
        [decimal]$ThisOperatingAssets = $CurrentOperatingAssets + $ThisPPE + $ROU + $ThisIntangibles + $ThisGoodwill + $DTA + $OtherAssets
        [decimal]$ThisOperatingLiabilities = $CurrentOperatingLiabilities + $LeaseLiab + $OtherLiab
        [decimal]$ThisInvestedCapital = $ThisOperatingAssets - $ThisOperatingLiabilities

        [decimal]$ThisInterest = $OpeningDebt * $DebtRate
        [decimal]$TaxableBeforeSpecialCharge = $ThisOperatingIncome - $ThisInterest
        [decimal]$ThisTax = D '0'
        if ($TaxableBeforeSpecialCharge -gt (D '0')) { $ThisTax = $TaxableBeforeSpecialCharge * $TaxRate }
        [decimal]$ThisNetIncome = $ThisOperatingIncome - $ThisInterest - $Outcome.SpecialCharge[$i] - $ThisTax

        [decimal]$ThisNetInvestment = $ThisCapex - $ThisDA + $ThisWCInvestment + $ThisOtherReinvestment
        [decimal]$ThisBorrowing = D '0'
        if ($AllowNewBorrowing) { $ThisBorrowing = $DebtShare * $ThisNetInvestment }
        if (($OpeningDebt + $ThisBorrowing) -lt (D '0')) { $ThisBorrowing = -$OpeningDebt }
        [decimal]$EndingDebt = $OpeningDebt + $ThisBorrowing
        [decimal]$ThisOwnerCashFlow = $ThisNetIncome - $ThisNetInvestment + $ThisBorrowing
        [decimal]$ThisOwnerCapital = $ThisInvestedCapital - $EndingDebt
        [decimal]$ThisBalanceCheck = $ThisOperatingAssets - $ThisOperatingLiabilities - $EndingDebt - $ThisOwnerCapital

        $DA += $ThisDA; $Capex += $ThisCapex; $WCInvestment += $ThisWCInvestment; $OtherReinvestment += $ThisOtherReinvestment
        $NetInvestment += $ThisNetInvestment; $NetBorrowing += $ThisBorrowing; $OwnerCashFlow += $ThisOwnerCashFlow
        $Interest += $ThisInterest; $Taxes += $ThisTax; $NetIncome += $ThisNetIncome
        $NWC += $ThisNWC; $PPE += $ThisPPE; $Intangibles += $ThisIntangibles; $Goodwill += $ThisGoodwill
        $OperatingAssets += $ThisOperatingAssets; $OperatingLiabilities += $ThisOperatingLiabilities; $InvestedCapital += $ThisInvestedCapital
        $DebtBalance += $EndingDebt; $OwnerCapital += $ThisOwnerCapital; $BalanceCheck += $ThisBalanceCheck

        $DiscountFactor *= $OnePeriodDiscount
        [decimal]$ThisPV = $ThisOwnerCashFlow * $DiscountFactor
        $PV += $ThisPV
        $PVExplicit += $ThisPV

        $OpeningDebt = $EndingDebt; $PriorNWC = $ThisNWC; $PriorPPE = $ThisPPE
        $PriorIntangibles = $ThisIntangibles; $PriorGoodwill = $ThisGoodwill
    }

    [decimal]$R = $Outcome.ReturnOnNewCapital
    if ($Outcome.ID -eq 'W3') { $R = $Rate }
    elseif ($Rate -ne $DiscountRate) { $R = $Outcome.ReturnOnNewCapital + ($Rate - $DiscountRate) }
    [decimal]$Revenue11 = $Revenue[9] * ((D '1') + $TerminalGrowth)
    [decimal]$OperatingIncome11 = $Revenue11 * $OperatingMargin[9]
    [decimal]$NOPAT11 = $OperatingIncome11 * ((D '1') - $TaxRate)
    [decimal]$Interest11 = $DebtBalance[9] * $DebtRate
    [decimal]$Tax11 = D '0'
    if (($OperatingIncome11 - $Interest11) -gt (D '0')) { $Tax11 = ($OperatingIncome11 - $Interest11) * $TaxRate }
    [decimal]$NetIncome11 = $OperatingIncome11 - $Interest11 - $Tax11
    [decimal]$NetInvestment11 = ($TerminalGrowth / $R) * $NOPAT11
    [decimal]$Borrowing11 = D '0'
    if ($AllowNewBorrowing) { $Borrowing11 = $DebtShare * $NetInvestment11 }
    [decimal]$OwnerCashFlow11 = $NetIncome11 - $NetInvestment11 + $Borrowing11
    [decimal]$TerminalValue = $OwnerCashFlow11 / ($Rate - $TerminalGrowth)
    [decimal]$PVTerminal = $TerminalValue * $DiscountFactor
    [decimal]$UnflooredEquityValue = $PVExplicit + $PVTerminal + $ExcessAssets
    [decimal]$EquityValue = $UnflooredEquityValue
    if ($EquityValue -lt (D '0')) { $EquityValue = D '0' }
    [decimal]$ValuePerShare = $EquityValue / $DilutedShares
    [decimal]$UnflooredPerShare = $UnflooredEquityValue / $DilutedShares

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Probability=$Outcome.Probability
        Subscription=$Subscription; Services=$Services; Revenue=$Revenue; RevenueGrowth=$RevenueGrowth
        GrossProfit=$GrossProfit; OperatingIncome=$OperatingIncome; OperatingMargin=$OperatingMargin; SBC=$SBC
        Interest=$Interest; Taxes=$Taxes; NetIncome=$NetIncome; DA=$DA; Capex=$Capex; WCInvestment=$WCInvestment
        OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing; OwnerCashFlow=$OwnerCashFlow; PV=$PV
        NWC=$NWC; PPE=$PPE; Intangibles=$Intangibles; Goodwill=$Goodwill; OperatingAssets=$OperatingAssets
        OperatingLiabilities=$OperatingLiabilities; InvestedCapital=$InvestedCapital; DebtBalance=$DebtBalance
        OwnerCapital=$OwnerCapital; BalanceCheck=$BalanceCheck; ReturnOnNewCapital=$R
        NOPAT11=$NOPAT11; ReinvestmentShare=($TerminalGrowth / $R); OwnerCashFlow11=$OwnerCashFlow11
        TerminalValue=$TerminalValue; PVExplicit=$PVExplicit; PVTerminal=$PVTerminal
        UnflooredEquityValue=$UnflooredEquityValue; UnflooredPerShare=$UnflooredPerShare
        EquityValue=$EquityValue; ValuePerShare=$ValuePerShare
    }
}

# Known small calculation: two repeated one-year discounts at 10%.
[decimal]$KnownFactor = D '1'
[decimal]$KnownOneYear = (D '1') / (D '1.10')
$KnownFactor *= $KnownOneYear
$KnownFactor *= $KnownOneYear
Write-Output ('KNOWN_CHECK repeated discount 1/(1.10)^2 = {0:N8}; expected 0.82644628' -f [decimal]::Round($KnownFactor, 8))
Write-Output ('CONSTANTS r={0}; Treasury={1}; ERP={2}; g={3}; shares={4}; excess_assets={5}; L={6}; debt_rate={7}; invested_capital={8}; TTM_ROIC_end={9}; TTM_ROIC_avg={10}' -f (Pct $DiscountRate),(Pct $Treasury10Y),(Pct $EquityRiskPremium),(Pct $TerminalGrowth),(Num $DilutedShares),(Num $ExcessAssets),(Pct $DebtShare),(Pct $DebtRate),(Num $OpeningInvestedCapital),(Pct $TtmROICOnEndingCapital),(Pct $TtmROICOnAverageCapital))

$Results = @{}
$Sensitivities = @{}
foreach ($Outcome in $Outcomes) {
    $Base = Invoke-OutcomeModel -Outcome $Outcome
    $Minus = Invoke-OutcomeModel -Outcome $Outcome -Rate ($DiscountRate - (D '0.01'))
    $Plus = Invoke-OutcomeModel -Outcome $Outcome -Rate ($DiscountRate + (D '0.01'))
    $NoBorrowing = Invoke-OutcomeModel -Outcome $Outcome -AllowNewBorrowing $false
    $PreFade = Invoke-OutcomeModel -Outcome $Outcome -HoldPreFadeRatios $true
    $Results[$Outcome.ID] = $Base
    $Sensitivities[$Outcome.ID] = [pscustomobject]@{ Minus=$Minus; Plus=$Plus; NoBorrowing=$NoBorrowing; PreFade=$PreFade }

    Write-Output ''
    Write-Output ('OUTCOME {0} {1}' -f $Outcome.ID,$Outcome.Name)
    Write-Output 'P|Revenue|Growth|OpMargin|NetIncome|DA|Capex|WCInv|OtherReinv|NetBorrowing|OwnerCF|Debt|InvestedCapital|BalanceCheck'
    for ($i = 0; $i -lt 10; $i++) {
        Write-Output ('{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}' -f ($i+1),(Num $Base.Revenue[$i]),(Pct $Base.RevenueGrowth[$i]),(Pct $Base.OperatingMargin[$i]),(Num $Base.NetIncome[$i]),(Num $Base.DA[$i]),(Num $Base.Capex[$i]),(Num $Base.WCInvestment[$i]),(Num $Base.OtherReinvestment[$i]),(Num $Base.NetBorrowing[$i]),(Num $Base.OwnerCashFlow[$i]),(Num $Base.DebtBalance[$i]),(Num $Base.InvestedCapital[$i]),(Num $Base.BalanceCheck[$i]))
    }
    Write-Output ('VALUE PV_explicit={0}; PV_terminal={1}; excess={2}; unfloored_equity={3}; unfloored_per_share={4}; value_per_share={5}; R={6}; P11_reinvest_share={7}' -f (Num $Base.PVExplicit),(Num $Base.PVTerminal),(Num $ExcessAssets),(Num $Base.UnflooredEquityValue),(PerShare $Base.UnflooredPerShare),(PerShare $Base.ValuePerShare),(Pct $Base.ReturnOnNewCapital),(Pct $Base.ReinvestmentShare))
    Write-Output ('SENSITIVITY r-100bp={0}; r+100bp={1}; no_new_borrowing={2}; pre_fade_ratios={3}' -f (PerShare $Minus.ValuePerShare),(PerShare $Plus.ValuePerShare),(PerShare $NoBorrowing.ValuePerShare),(PerShare $PreFade.ValuePerShare))
}

# W5 liquidation/restructuring recovery. Haircuts are explicit model judgments.
[decimal]$W5GrossRecovery =
    ($Cash + $CurrentMarketable + $LongTermMarketable) +
    ((D '0.50') * $StrategicInvestments) +
    ((D '0.75') * $OpenAR) +
    ((D '0.10') * $OpenPrepaids) +
    ((D '0.40') * $OpenPPE) +
    ((D '0.15') * $OpenIntangibles) +
    ((D '0.20') * $OpenOtherAssets)
[decimal]$W5Liabilities = $Debt + $OpenAP + $OpenAccrued + $OpenDeferredRevenue + $OpenLeaseLiabilities + $OpenOtherLiabilities
[decimal]$W5Costs = (D '0.05') * $W5GrossRecovery
[decimal]$W5UnflooredEquity = $W5GrossRecovery - $W5Liabilities - $W5Costs
[decimal]$W5UnflooredPerShare = $W5UnflooredEquity / $DilutedShares
Write-Output ''
Write-Output ('W5_RECOVERY gross_recovery={0}; liabilities={1}; costs={2}; unfloored_equity={3}; unfloored_per_share={4}; floored_per_share=$0.00' -f (Num $W5GrossRecovery),(Num $W5Liabilities),(Num $W5Costs),(Num $W5UnflooredEquity),(PerShare $W5UnflooredPerShare))

[decimal]$ProbabilitySum = D '0.03'
[decimal]$WeightedValue = D '0'
foreach ($Outcome in $Outcomes) {
    $ProbabilitySum += $Outcome.Probability
    $WeightedValue += $Outcome.Probability * $Results[$Outcome.ID].ValuePerShare
}
Write-Output ('CHECK probability_sum={0}; probability_weighted_value={1}' -f (Pct $ProbabilitySum),(PerShare $WeightedValue))
