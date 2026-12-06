$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# META model-stage DCF. USD amounts are millions except per-share values and
# DAP, which is billions of people. All material arithmetic uses [decimal].

function D([string]$Value) { return [decimal]$Value }
function DA([string[]]$Values) { return @($Values | ForEach-Object { D $_ }) }
function Repeat-D([string]$Value) { return @(1..10 | ForEach-Object { D $Value }) }
function Pow-D([decimal]$Base, [int]$Exponent) {
    $result = D '1'
    if ($Exponent -gt 0) {
        1..$Exponent | ForEach-Object { $result *= $Base }
    }
    return $result
}
function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return D '0' }
    return $Numerator / $Denominator
}

# Arithmetic smoke test.
if (((D '2') + (D '3')) -ne (D '5') -or ((D '1') / (D '4')) -ne (D '0.25')) {
    throw 'Decimal arithmetic smoke test failed.'
}

# Common constants fixed before the schedules.
$valuationDate = [datetime]'2026-11-09'
$treasury10Y = D '0.0486'       # 2026-11-06 Daily Treasury nominal par yield.
$impliedErp = D '0.0441'        # 2026-11-01 Damodaran TTM adjusted-payout ERP.
$r = $treasury10Y + $impliedErp
$rateLow = $r - (D '0.01')
$rateHigh = $r + (D '0.01')

# Dilution incorporates the valuation-date mandatory-convertible maximum
# common equivalent and the 46m-share forward, but no uncontracted ATM shares.
$dilutedSharesMM = (D '2643241253') / (D '1000000')

# Research-stage excess assets at 2026-09-30 plus known post-balance financing.
$researchExcessAssets = D '90073'
$preferredCashClosed = D '12500'
$forwardContractProceeds = D '28654.2625'
$forwardContractPv = $forwardContractProceeds / ((D '1') + $r) # P1-end receipt proxy.
$excessAssets = $researchExcessAssets + $preferredCashClosed + $forwardContractPv

# Latest balance sheet and operating-invested-capital reconstruction.
$openingDebt = D '83669'
$openingNetPPE = D '253222'
$openingOperatingNWC = (D '22716') + (D '14735') - (D '19097') - (D '41392')
$openingOtherOperatingCapital = D '35798'
$openingInvestedCapital = $openingNetPPE + $openingOperatingNWC + $openingOtherOperatingCapital
$L = $openingDebt / $openingInvestedCapital

# TTM segment starting points through 2026-09-30.
$startingAdRevenue = (D '196175') + (D '177449') - (D '138037')
$startingFoaOtherRevenue = (D '2584') + (D '2987') - (D '1784')
$startingRlRevenue = (D '2207') + (D '1276') - (D '1252')
$startingDAP = D '3.64'

# Mandatory-convertible preferred dividends before scheduled conversion.
$preferredDividends = DA @('812.5','812.5','609.375','0','0','0','0','0','0','0')

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Agent ecosystem'; Probability=D '0.20'; Q42026=D '74.5'; DefaultPeriod=0; SeparationPeriod=0
        DAPGrowth=DA @('0.020','0.020','0.018','0.015','0.012','0.010','0.008','0.006','0.005','0.004')
        ImpressionGrowth=DA @('0.080','0.060','0.050','0.040','0.035','0.030','0.025','0.020','0.015','0.010')
        PriceGrowth=DA @('0.100','0.080','0.070','0.060','0.055','0.050','0.045','0.040','0.030','0.030')
        OtherGrowth=DA @('0.180','0.160','0.140','0.120','0.100','0.080','0.070','0.060','0.050','0.040')
        RlGrowth=DA @('0.100','0.100','0.080','0.080','0.060','0.050','0.040','0.030','0.025','0.020')
        AgentRevenue=DA @('5000','15000','35000','70000','110000','155000','200000','240000','270000','290000')
        CoreMargin=DA @('0.420','0.430','0.440','0.450','0.460','0.470','0.480','0.480','0.480','0.480')
        AgentMargin=DA @('-0.800','-0.300','0.050','0.150','0.250','0.320','0.380','0.420','0.450','0.470')
        RlOperatingIncome=DA @('-15000','-14000','-12000','-10000','-8000','-6000','-4000','-2000','0','1000')
        Capex=DA @('150000','170000','185000','195000','195000','190000','180000','170000','160000','150000')
        DA=DA @('32000','42000','53000','65000','77000','88000','96000','101000','104000','106000')
        WCRatio=DA @('0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010','0.010')
        OtherInvRatio=DA @('0.020','0.020','0.020','0.020','0.020','0.018','0.016','0.014','0.012','0.010')
        SbcRatio=DA @('0.100','0.100','0.095','0.090','0.085','0.080','0.075','0.070','0.070','0.070')
        TaxRate=DA @('0.160','0.165','0.170','0.175','0.180','0.180','0.180','0.180','0.180','0.180')
        DebtRate=Repeat-D '0.0525'
        Terminal=[pscustomobject]@{ Growth=D '0.040'; OpMargin=D '0.440'; DARatio=D '0.110'; CapexRatio=D '0.150'; WCRatio=D '0.010'; OtherRatio=D '0.010'; TaxRate=D '0.180'; DebtRate=D '0.0525' }
    },
    [pscustomobject]@{
        ID='O2'; Name='Core compounding'; Probability=D '0.41'; Q42026=D '74.5'; DefaultPeriod=0; SeparationPeriod=0
        DAPGrowth=DA @('0.015','0.012','0.010','0.008','0.006','0.005','0.004','0.003','0.002','0.002')
        ImpressionGrowth=DA @('0.070','0.050','0.040','0.035','0.030','0.025','0.020','0.015','0.010','0.005')
        PriceGrowth=DA @('0.090','0.070','0.060','0.050','0.040','0.035','0.030','0.025','0.025','0.025')
        OtherGrowth=DA @('0.120','0.100','0.080','0.070','0.060','0.050','0.045','0.040','0.035','0.035')
        RlGrowth=DA @('0.050','0.050','0.040','0.030','0.030','0.020','0.020','0.010','0.010','0.010')
        AgentRevenue=Repeat-D '0'
        CoreMargin=DA @('0.430','0.440','0.450','0.460','0.470','0.480','0.480','0.475','0.470','0.465')
        AgentMargin=Repeat-D '0'
        RlOperatingIncome=DA @('-15000','-13000','-11000','-9000','-7000','-5000','-3000','-2000','-1000','0')
        Capex=DA @('145000','155000','150000','140000','130000','120000','125000','130000','137000','145000')
        DA=DA @('32000','42000','52000','61000','68000','72000','73000','72000','70000','68000')
        WCRatio=Repeat-D '0.005'
        OtherInvRatio=Repeat-D '0.010'
        SbcRatio=DA @('0.100','0.098','0.095','0.090','0.085','0.080','0.075','0.075','0.075','0.075')
        TaxRate=DA @('0.160','0.165','0.170','0.175','0.180','0.180','0.180','0.180','0.180','0.180')
        DebtRate=Repeat-D '0.0525'
        Terminal=[pscustomobject]@{ Growth=D '0.035'; OpMargin=D '0.420'; DARatio=D '0.100'; CapexRatio=D '0.180'; WCRatio=D '0.010'; OtherRatio=D '0.010'; TaxRate=D '0.180'; DebtRate=D '0.0525' }
    },
    [pscustomobject]@{
        ID='O3'; Name='Capital sink'; Probability=D '0.24'; Q42026=D '74.5'; DefaultPeriod=0; SeparationPeriod=0
        DAPGrowth=DA @('0.012','0.010','0.008','0.005','0.004','0.003','0.002','0.001','0','0')
        ImpressionGrowth=DA @('0.060','0.040','0.030','0.020','0.020','0.015','0.010','0.005','0.005','0.005')
        PriceGrowth=DA @('0.070','0.050','0.040','0.040','0.030','0.025','0.025','0.025','0.020','0.015')
        OtherGrowth=DA @('0.100','0.080','0.060','0.050','0.040','0.030','0.030','0.025','0.020','0.020')
        RlGrowth=DA @('0.030','0.030','0.020','0.020','0.010','0.010','0','0','0','0')
        AgentRevenue=Repeat-D '0'
        CoreMargin=DA @('0.410','0.410','0.400','0.390','0.380','0.370','0.360','0.360','0.360','0.360')
        AgentMargin=Repeat-D '0'
        RlOperatingIncome=DA @('-17000','-18000','-18000','-17000','-16000','-15000','-14000','-13000','-12000','-11000')
        Capex=DA @('175000','200000','220000','235000','245000','250000','250000','245000','235000','225000')
        DA=DA @('35000','48000','65000','85000','105000','125000','145000','160000','170000','175000')
        WCRatio=Repeat-D '0.005'
        OtherInvRatio=DA @('0.030','0.030','0.030','0.030','0.030','0.030','0.028','0.026','0.024','0.022')
        SbcRatio=DA @('0.110','0.110','0.110','0.105','0.105','0.100','0.100','0.100','0.100','0.100')
        TaxRate=DA @('0.160','0.165','0.170','0.175','0.180','0.180','0.180','0.180','0.180','0.180')
        DebtRate=DA @('0.0525','0.0550','0.0575','0.0600','0.0625','0.0645','0.0645','0.0645','0.0645','0.0645')
        Terminal=[pscustomobject]@{ Growth=D '0.020'; OpMargin=D '0.280'; DARatio=D '0.350'; CapexRatio=D '0.480'; WCRatio=D '0.010'; OtherRatio=D '0.020'; TaxRate=D '0.180'; DebtRate=D '0.0645' }
    },
    [pscustomobject]@{
        ID='O4'; Name='Franchise erosion'; Probability=D '0.10'; Q42026=D '73'; DefaultPeriod=0; SeparationPeriod=0
        DAPGrowth=DA @('0.005','0','-0.010','-0.020','-0.020','-0.015','-0.010','-0.005','0','0')
        ImpressionGrowth=DA @('0.020','0','-0.020','-0.040','-0.040','-0.030','-0.020','-0.010','0','0')
        PriceGrowth=DA @('0.020','0.010','-0.020','-0.030','-0.020','-0.010','0','0.010','0.010','0.010')
        OtherGrowth=DA @('0.050','0','-0.030','-0.050','-0.050','-0.030','-0.020','-0.010','0','0')
        RlGrowth=DA @('0','-0.050','-0.100','-0.100','-0.100','-0.100','-0.050','0','0','0')
        AgentRevenue=Repeat-D '0'
        CoreMargin=DA @('0.350','0.320','0.280','0.240','0.190','0.180','0.170','0.160','0.150','0.140')
        AgentMargin=Repeat-D '0'
        RlOperatingIncome=DA @('-15000','-13000','-10000','-7000','-5000','-3000','-2000','-1000','0','0')
        Capex=DA @('115000','90000','70000','55000','45000','40000','38000','38000','40000','42000')
        DA=DA @('32000','38000','42000','44000','43000','40000','38000','36000','34000','32000')
        WCRatio=DA @('0','-0.002','-0.005','-0.005','-0.005','-0.004','-0.003','-0.002','0','0')
        OtherInvRatio=DA @('0.005','0.005','0.004','0.003','0.002','0.001','0','0','0','0')
        SbcRatio=DA @('0.100','0.095','0.090','0.085','0.080','0.075','0.070','0.070','0.070','0.070')
        TaxRate=DA @('0.175','0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180','0.180')
        DebtRate=DA @('0.0525','0.0575','0.0600','0.0625','0.0645','0.0645','0.0645','0.0645','0.0645','0.0645')
        Terminal=[pscustomobject]@{ Growth=D '0'; OpMargin=D '0.140'; DARatio=D '0.120'; CapexRatio=D '0.120'; WCRatio=D '0'; OtherRatio=D '0'; TaxRate=D '0.180'; DebtRate=D '0.0645' }
    },
    [pscustomobject]@{
        ID='O5'; Name='Forced separation'; Probability=D '0.04'; Q42026=D '74'; DefaultPeriod=0; SeparationPeriod=3
        DAPGrowth=DA @('0.010','0.005','-0.040','-0.020','0','0.005','0.005','0.003','0.002','0.002')
        ImpressionGrowth=DA @('0.040','0.020','-0.050','0.010','0.020','0.020','0.015','0.010','0.010','0.010')
        PriceGrowth=DA @('0.040','0.030','-0.050','0.020','0.020','0.020','0.020','0.015','0.015','0.015')
        OtherGrowth=DA @('0.080','0.050','-0.100','0.020','0.030','0.030','0.030','0.025','0.025','0.025')
        RlGrowth=DA @('0.020','0.020','-0.050','-0.050','0','0','0','0','0','0')
        AgentRevenue=Repeat-D '0'
        CoreMargin=DA @('0.390','0.380','0.200','0.300','0.340','0.360','0.370','0.380','0.380','0.380')
        AgentMargin=Repeat-D '0'
        RlOperatingIncome=DA @('-15000','-13000','-10000','-5000','-3000','-2000','-1000','0','0','0')
        Capex=DA @('135000','115000','85000','70000','65000','65000','65000','67000','70000','73000')
        DA=DA @('32000','40000','45000','45000','42000','40000','38000','36000','35000','35000')
        WCRatio=DA @('0.005','0.005','-0.005','0','0.005','0.005','0.005','0.005','0.005','0.005')
        OtherInvRatio=DA @('0.015','0.015','0.030','0.020','0.015','0.015','0.015','0.015','0.015','0.015')
        SbcRatio=DA @('0.100','0.095','0.090','0.085','0.080','0.080','0.080','0.080','0.080','0.080')
        TaxRate=DA @('0.200','0.200','0.220','0.220','0.200','0.190','0.180','0.180','0.180','0.180')
        DebtRate=DA @('0.0525','0.0575','0.0645','0.0645','0.0645','0.0645','0.0645','0.0645','0.0645','0.0645')
        Terminal=[pscustomobject]@{ Growth=D '0.025'; OpMargin=D '0.300'; DARatio=D '0.100'; CapexRatio=D '0.180'; WCRatio=D '0.010'; OtherRatio=D '0.010'; TaxRate=D '0.180'; DebtRate=D '0.0645' }
    },
    [pscustomobject]@{
        ID='O6'; Name='Funding failure'; Probability=D '0.01'; Q42026=D '65'; DefaultPeriod=2; SeparationPeriod=0
        DAPGrowth=DA @('-0.030','-0.050','0','0','0','0','0','0','0','0')
        ImpressionGrowth=DA @('-0.050','-0.100','0','0','0','0','0','0','0','0')
        PriceGrowth=DA @('-0.100','-0.150','0','0','0','0','0','0','0','0')
        OtherGrowth=DA @('-0.200','-0.300','0','0','0','0','0','0','0','0')
        RlGrowth=DA @('-0.300','-0.500','0','0','0','0','0','0','0','0')
        AgentRevenue=Repeat-D '0'
        CoreMargin=DA @('0.150','-0.100','0','0','0','0','0','0','0','0')
        AgentMargin=Repeat-D '0'
        RlOperatingIncome=DA @('-20000','-10000','0','0','0','0','0','0','0','0')
        Capex=DA @('160000','0','0','0','0','0','0','0','0','0')
        DA=DA @('35000','0','0','0','0','0','0','0','0','0')
        WCRatio=Repeat-D '0'
        OtherInvRatio=DA @('0.050','0','0','0','0','0','0','0','0','0')
        SbcRatio=DA @('0.120','0','0','0','0','0','0','0','0','0')
        TaxRate=Repeat-D '0'
        DebtRate=Repeat-D '0.0645'
        Terminal=[pscustomobject]@{ Growth=D '0'; OpMargin=D '0'; DARatio=D '0'; CapexRatio=D '0'; WCRatio=D '0'; OtherRatio=D '0'; TaxRate=D '0'; DebtRate=D '0' }
    }
)

function New-Schedule {
    param(
        [Parameter(Mandatory=$true)]$Outcome,
        [Parameter(Mandatory=$true)][decimal]$FinancingShare,
        [bool]$NoFade = $false,
        $ReferenceSchedule = $null
    )

    $rows = @()
    $ad = $startingAdRevenue
    $foaOther = $startingFoaOtherRevenue
    $rlRevenue = $startingRlRevenue
    $dap = $startingDAP
    $debt = $openingDebt
    $netPPE = $openingNetPPE
    $nwc = $openingOperatingNWC
    $otherCapital = $openingOtherOperatingCapital

    for ($i = 0; $i -lt 10; $i++) {
        $t = $i + 1
        $endDate = $valuationDate.AddYears($t).ToString('yyyy-MM-dd')
        $defaultFlag = if ($Outcome.DefaultPeriod -gt 0 -and $t -ge $Outcome.DefaultPeriod) { 1 } else { 0 }
        $separationFlag = if ($Outcome.SeparationPeriod -gt 0 -and $t -ge $Outcome.SeparationPeriod) { 1 } else { 0 }

        if ($defaultFlag -eq 1) {
            $rows += [pscustomobject]@{
                Period=$t; EndDate=$endDate; DAP=D '0'; DAPGrowth=$Outcome.DAPGrowth[$i]; AdRevenue=D '0'; AdGrowth=D '0';
                FoAOtherRevenue=D '0'; AgentRevenue=D '0'; RLRevenue=D '0'; Revenue=D '0'; CoreOI=D '0'; AgentOI=D '0'; RLOI=D '0';
                OperatingIncome=D '0'; OperatingMargin=D '0'; SBC=D '0'; OpeningDebt=$debt; Interest=D '0'; PretaxIncome=D '0'; Tax=D '0';
                TaxRate=D '0'; PreferredDividend=D '0'; NetIncomeCommon=D '0'; DA=D '0'; Capex=D '0'; WCInvestment=D '0';
                OtherReinvestment=D '0'; NetInvestment=D '0'; NetBorrowing=D '0'; OwnerCashBeforeBorrowing=D '0'; OwnerCash=D '0';
                OwnerCashMargin=D '0'; OpeningInvestedCapital=($netPPE+$nwc+$otherCapital); EndNetPPE=D '0'; EndNWC=D '0'; EndOtherCapital=D '0';
                EndInvestedCapital=D '0'; EndDebt=D '0'; EndOperatingEquity=D '0'; DefaultFlag=1; SeparationFlag=$separationFlag
            }
            $debt = D '0'; $netPPE = D '0'; $nwc = D '0'; $otherCapital = D '0'
            continue
        }

        $priorAd = $ad
        $ad = $ad * ((D '1') + $Outcome.ImpressionGrowth[$i]) * ((D '1') + $Outcome.PriceGrowth[$i])
        $adGrowth = ($ad / $priorAd) - (D '1')
        $foaOther = $foaOther * ((D '1') + $Outcome.OtherGrowth[$i])
        $rlRevenue = $rlRevenue * ((D '1') + $Outcome.RlGrowth[$i])
        $dap = $dap * ((D '1') + $Outcome.DAPGrowth[$i])
        $agentRevenue = $Outcome.AgentRevenue[$i]
        $revenue = $ad + $foaOther + $rlRevenue + $agentRevenue

        $coreMargin = $Outcome.CoreMargin[$i]
        $agentMargin = $Outcome.AgentMargin[$i]
        $rlOI = $Outcome.RlOperatingIncome[$i]
        $capex = $Outcome.Capex[$i]
        $da = $Outcome.DA[$i]
        $wcRatio = $Outcome.WCRatio[$i]
        $otherRatio = $Outcome.OtherInvRatio[$i]
        $sbcRatio = $Outcome.SbcRatio[$i]
        $taxRate = $Outcome.TaxRate[$i]
        $debtRate = $Outcome.DebtRate[$i]

        if ($NoFade -and $t -ge 6) {
            if ($null -eq $ReferenceSchedule) { throw 'No-fade schedule requires a reference schedule.' }
            $ref = $ReferenceSchedule[4]
            $coreMargin = $Outcome.CoreMargin[4]
            $agentMargin = $Outcome.AgentMargin[4]
            $rlMargin = Pct $ref.RLOI $ref.RLRevenue
            $rlOI = $rlRevenue * $rlMargin
            $capex = $revenue * (Pct $ref.Capex $ref.Revenue)
            $da = $revenue * (Pct $ref.DA $ref.Revenue)
            $wcRatio = Pct $ref.WCInvestment $ref.Revenue
            $otherRatio = Pct $ref.OtherReinvestment $ref.Revenue
            $sbcRatio = Pct $ref.SBC $ref.Revenue
            $taxRate = $ref.TaxRate
            $debtRate = $Outcome.DebtRate[4]
        }

        $coreOI = ($ad + $foaOther) * $coreMargin
        $agentOI = $agentRevenue * $agentMargin
        $operatingIncome = $coreOI + $agentOI + $rlOI
        $operatingMargin = Pct $operatingIncome $revenue
        $sbc = $revenue * $sbcRatio
        $interest = $debt * $debtRate
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D '0' }
        $preferredDividend = $preferredDividends[$i]
        $netIncomeCommon = $pretax - $tax - $preferredDividend
        $wcInvestment = $revenue * $wcRatio
        $otherReinvestment = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($Outcome.ID -eq 'O6') { D '0' } else { $FinancingShare * $netInvestment }
        $ownerCashBeforeBorrowing = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment
        $ownerCash = $ownerCashBeforeBorrowing + $netBorrowing
        $ownerCashMargin = Pct $ownerCash $revenue

        $openingIC = $netPPE + $nwc + $otherCapital
        $netPPE += $capex - $da
        $nwc += $wcInvestment
        $otherCapital += $otherReinvestment
        $endIC = $netPPE + $nwc + $otherCapital
        $debt += $netBorrowing
        $endOperatingEquity = $endIC - $debt

        $rows += [pscustomobject]@{
            Period=$t; EndDate=$endDate; DAP=$dap; DAPGrowth=$Outcome.DAPGrowth[$i]; AdRevenue=$ad; AdGrowth=$adGrowth;
            FoAOtherRevenue=$foaOther; AgentRevenue=$agentRevenue; RLRevenue=$rlRevenue; Revenue=$revenue; CoreOI=$coreOI; AgentOI=$agentOI;
            RLOI=$rlOI; OperatingIncome=$operatingIncome; OperatingMargin=$operatingMargin; SBC=$sbc; OpeningDebt=($debt-$netBorrowing);
            Interest=$interest; PretaxIncome=$pretax; Tax=$tax; TaxRate=$taxRate; PreferredDividend=$preferredDividend; NetIncomeCommon=$netIncomeCommon;
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment;
            NetBorrowing=$netBorrowing; OwnerCashBeforeBorrowing=$ownerCashBeforeBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCashMargin;
            OpeningInvestedCapital=$openingIC; EndNetPPE=$netPPE; EndNWC=$nwc; EndOtherCapital=$otherCapital; EndInvestedCapital=$endIC;
            EndDebt=$debt; EndOperatingEquity=$endOperatingEquity; DefaultFlag=0; SeparationFlag=$separationFlag
        }
    }
    return @($rows)
}

function Get-Valuation {
    param(
        [Parameter(Mandatory=$true)]$Outcome,
        [Parameter(Mandatory=$true)]$Schedule,
        [Parameter(Mandatory=$true)][decimal]$DiscountRate,
        [Parameter(Mandatory=$true)][decimal]$FinancingShare,
        [bool]$PreFadeRatios = $false
    )

    $pvFlows = D '0'
    foreach ($row in $Schedule) {
        $factor = Pow-D ((D '1') + $DiscountRate) $row.Period
        $pvFlows += $row.OwnerCash / $factor
    }

    if ($Outcome.ID -eq 'O6') {
        $unfloored = $pvFlows
        $equityValue = if ($unfloored -lt 0) { D '0' } else { $unfloored }
        return [pscustomobject]@{
            PVFlows=$pvFlows; TerminalRevenue=D '0'; TerminalOperatingMargin=D '0'; TerminalDA=D '0'; TerminalCapex=D '0';
            TerminalWC=D '0'; TerminalOther=D '0'; TerminalNetInvestment=D '0'; TerminalNetBorrowing=D '0'; TerminalOwnerCash=D '0';
            TerminalValue=D '0'; PVTerminal=D '0'; ExcessAssets=D '0'; UnflooredEquity=$unfloored; EquityValue=$equityValue;
            PerShare=$equityValue/$dilutedSharesMM; ReinvestmentRate=D '0'; FlowRONIC=D '0'; BalanceSheetROIC=D '0'
        }
    }

    $p10 = $Schedule[9]
    $terminalGrowth = $Outcome.Terminal.Growth
    $terminalRevenue = $p10.Revenue * ((D '1') + $terminalGrowth)
    if ($PreFadeRatios) {
        $p5 = $Schedule[4]
        $opMargin = Pct $p5.OperatingIncome $p5.Revenue
        $daRatio = Pct $p5.DA $p5.Revenue
        $capexRatio = Pct $p5.Capex $p5.Revenue
        $wcRatio = Pct $p5.WCInvestment $p5.Revenue
        $otherRatio = Pct $p5.OtherReinvestment $p5.Revenue
        $taxRate = $p5.TaxRate
        $debtRate = $Outcome.DebtRate[4]
    } else {
        $opMargin = $Outcome.Terminal.OpMargin
        $daRatio = $Outcome.Terminal.DARatio
        $capexRatio = $Outcome.Terminal.CapexRatio
        $wcRatio = $Outcome.Terminal.WCRatio
        $otherRatio = $Outcome.Terminal.OtherRatio
        $taxRate = $Outcome.Terminal.TaxRate
        $debtRate = $Outcome.Terminal.DebtRate
    }

    $terminalOperatingIncome = $terminalRevenue * $opMargin
    $terminalInterest = $p10.EndDebt * $debtRate
    $terminalPretax = $terminalOperatingIncome - $terminalInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { D '0' }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDA = $terminalRevenue * $daRatio
    $terminalCapex = $terminalRevenue * $capexRatio
    $terminalWC = $terminalRevenue * $wcRatio
    $terminalOther = $terminalRevenue * $otherRatio
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    $terminalNetBorrowing = $FinancingShare * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($DiscountRate - $terminalGrowth)
    $factor10 = Pow-D ((D '1') + $DiscountRate) 10
    $pvTerminal = $terminalValue / $factor10
    $unfloored = $pvFlows + $pvTerminal + $excessAssets
    $equityValue = if ($unfloored -lt 0) { D '0' } else { $unfloored }
    $terminalNOPAT = $terminalOperatingIncome * ((D '1') - $taxRate)
    $reinvestmentRate = Pct $terminalNetInvestment $terminalNOPAT
    $flowRonic = if ($reinvestmentRate -eq 0) { D '0' } else { $terminalGrowth / $reinvestmentRate }
    $balanceSheetRoic = Pct $terminalNOPAT $p10.EndInvestedCapital

    return [pscustomobject]@{
        PVFlows=$pvFlows; TerminalRevenue=$terminalRevenue; TerminalOperatingMargin=$opMargin; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex;
        TerminalWC=$terminalWC; TerminalOther=$terminalOther; TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing;
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; ExcessAssets=$excessAssets;
        UnflooredEquity=$unfloored; EquityValue=$equityValue; PerShare=$equityValue/$dilutedSharesMM;
        ReinvestmentRate=$reinvestmentRate; FlowRONIC=$flowRonic; BalanceSheetROIC=$balanceSheetRoic
    }
}

function Get-PartitionTests {
    param([Parameter(Mandatory=$true)]$Outcome, [Parameter(Mandatory=$true)]$Schedule)
    $tests = @()
    $negativePreBorrowCount = 0
    $lateOwnerMarginCount = 0
    $erosionTriggered = 0
    $agentScaleEver = 0
    $sinkTriggered = 0
    for ($i=0; $i -lt 10; $i++) {
        $row = $Schedule[$i]
        $t = $i + 1
        $previous = if ($i -gt 0) { $Schedule[$i-1] } else { $null }
        $erosionPass = 0
        if ($i -gt 0 -and $row.DAPGrowth -lt 0 -and $previous.DAPGrowth -lt 0 -and $row.AdGrowth -lt 0 -and $previous.AdGrowth -lt 0) { $erosionPass = 1 }
        if ($erosionPass -eq 1) { $erosionTriggered = 1 }
        $agentShare = Pct $row.AgentRevenue $row.Revenue
        $agentTwoPositive = 0
        if ($i -gt 0 -and $row.AgentOI -gt 0 -and $previous.AgentOI -gt 0) { $agentTwoPositive = 1 }
        if ($t -ge 8 -and $row.OwnerCashMargin -ge (D '0.15')) { $lateOwnerMarginCount++ }
        $agentScalePass = if ($t -le 7 -and $agentShare -ge (D '0.10') -and $agentTwoPositive -eq 1) { 1 } else { 0 }
        if ($agentScalePass -eq 1) { $agentScaleEver = 1 }
        $agentFinalPass = if ($Outcome.ID -eq 'O1' -and $t -eq 10 -and $agentScaleEver -eq 1 -and $lateOwnerMarginCount -ge 2) { 1 } else { 0 }
        $preBorrowMargin = Pct $row.OwnerCashBeforeBorrowing $row.Revenue
        if ($t -ge 4 -and $row.Revenue -gt 0 -and $preBorrowMargin -lt 0) { $negativePreBorrowCount++ }
        $sinkPass = if ($negativePreBorrowCount -ge 3 -and $row.OwnerCashMargin -lt (D '0.10')) { 1 } else { 0 }
        if ($sinkPass -eq 1) { $sinkTriggered = 1 }
        $assignedPass = 0
        if ($Outcome.ID -eq 'O6' -and $row.DefaultFlag -eq 1) { $assignedPass = 1 }
        elseif ($Outcome.ID -eq 'O5' -and $row.SeparationFlag -eq 1) { $assignedPass = 1 }
        elseif ($Outcome.ID -eq 'O4' -and $erosionTriggered -eq 1) { $assignedPass = 1 }
        elseif ($Outcome.ID -eq 'O1' -and $agentFinalPass -eq 1) { $assignedPass = 1 }
        elseif ($Outcome.ID -eq 'O3' -and $sinkTriggered -eq 1) { $assignedPass = 1 }
        elseif ($Outcome.ID -eq 'O2' -and $t -eq 10) { $assignedPass = 1 }
        $tests += [pscustomobject]@{
            Period=$t; EndDate=$row.EndDate; Default=$row.DefaultFlag; Separation=$row.SeparationFlag; DAPGrowth=$row.DAPGrowth;
            AdGrowth=$row.AdGrowth; ErosionPass=$erosionPass; ErosionTriggered=$erosionTriggered; AgentRevenueShare=$agentShare; AgentTwoPositive=$agentTwoPositive;
            OwnerCashMargin=$row.OwnerCashMargin; LateOwnerMarginCount=$lateOwnerMarginCount; AgentScalePass=$agentScalePass; AgentFinalPass=$agentFinalPass;
            PreBorrowMargin=$preBorrowMargin; NegativePreBorrowCount=$negativePreBorrowCount; SinkPass=$sinkPass; SinkTriggered=$sinkTriggered; AssignedOutcomePass=$assignedPass
        }
    }
    return @($tests)
}

function Get-P1Components {
    param([Parameter(Mandatory=$true)]$Outcome, [Parameter(Mandatory=$true)][decimal]$P1Revenue)
    $q4Stub = $Outcome.Q42026 * (D '52') / (D '92')
    $q4NextWeight = (D '40') / (D '92')
    $denominator = (D '0.95') + (D '1') + (D '1.02') + ((D '1.08') * $q4NextWeight)
    $baseQuarter = ($P1Revenue - $q4Stub) / $denominator
    $q1 = $baseQuarter * (D '0.95')
    $q2 = $baseQuarter
    $q3 = $baseQuarter * (D '1.02')
    $q4Full = $baseQuarter * (D '1.08')
    $q4Part = $q4Full * $q4NextWeight
    return [pscustomobject]@{ Q4_2026_Remaining=$q4Stub; Q1_2027=$q1; Q2_2027=$q2; Q3_2027=$q3; Q4_2027_Part=$q4Part; Check=$q4Stub+$q1+$q2+$q3+$q4Part }
}

$results = @()
foreach ($outcome in $outcomes) {
    $baseSchedule = New-Schedule -Outcome $outcome -FinancingShare $L
    $zeroBorrowSchedule = New-Schedule -Outcome $outcome -FinancingShare (D '0')
    $noFadeSchedule = New-Schedule -Outcome $outcome -FinancingShare $L -NoFade $true -ReferenceSchedule $baseSchedule
    $valuation = Get-Valuation -Outcome $outcome -Schedule $baseSchedule -DiscountRate $r -FinancingShare $L
    $zeroBorrowValuation = Get-Valuation -Outcome $outcome -Schedule $zeroBorrowSchedule -DiscountRate $r -FinancingShare (D '0')
    $lowRateValuation = Get-Valuation -Outcome $outcome -Schedule $baseSchedule -DiscountRate $rateLow -FinancingShare $L
    $highRateValuation = Get-Valuation -Outcome $outcome -Schedule $baseSchedule -DiscountRate $rateHigh -FinancingShare $L
    $noFadeValuation = Get-Valuation -Outcome $outcome -Schedule $noFadeSchedule -DiscountRate $r -FinancingShare $L -PreFadeRatios $true
    $tests = Get-PartitionTests -Outcome $outcome -Schedule $baseSchedule
    $p1Components = Get-P1Components -Outcome $outcome -P1Revenue $baseSchedule[0].Revenue
    $results += [pscustomobject]@{
        Outcome=$outcome; Schedule=$baseSchedule; ZeroBorrowSchedule=$zeroBorrowSchedule; Valuation=$valuation;
        ZeroBorrowValuation=$zeroBorrowValuation; LowRateValuation=$lowRateValuation; HighRateValuation=$highRateValuation;
        NoFadeValuation=$noFadeValuation; Tests=$tests; P1Components=$p1Components
    }
}

# Integrity checks.
$probabilitySum = D '0'
foreach ($result in $results) { $probabilitySum += $result.Outcome.Probability }
if ($probabilitySum -ne (D '1')) { throw "Probabilities do not sum to one: $probabilitySum" }
foreach ($result in $results) {
    $assigned = @($result.Tests | Where-Object { $_.AssignedOutcomePass -eq 1 })
    if ($assigned.Count -eq 0) { throw "Partition test not met for $($result.Outcome.ID)" }
}

$weightedValue = D '0'
$weightedZeroBorrow = D '0'
$weightedLowRate = D '0'
$weightedHighRate = D '0'
foreach ($result in $results) {
    $weightedValue += $result.Outcome.Probability * $result.Valuation.PerShare
    $weightedZeroBorrow += $result.Outcome.Probability * $result.ZeroBorrowValuation.PerShare
    $weightedLowRate += $result.Outcome.Probability * $result.LowRateValuation.PerShare
    $weightedHighRate += $result.Outcome.Probability * $result.HighRateValuation.PerShare
}

$q3RevenueRunRate = (D '64601') * (D '4')
$q3ExLegalOperatingMargin = ((D '12988') + (D '9890')) / (D '64601')
$q3CapexRunRate = (D '34910') * (D '4')
$q3DepreciationRunRate = (D '6810') * (D '4')
$q3ReportedTaxRate = (D '3141') / (D '13001')

Write-Output 'CONSTANTS'
Write-Output ("Treasury={0:P4}; ERP={1:P4}; r={2:P4}; low={3:P4}; high={4:P4}" -f $treasury10Y,$impliedErp,$r,$rateLow,$rateHigh)
Write-Output ("Shares={0:N6}m; research excess={1:N3}; preferred cash={2:N3}; forward PV={3:N3}; total excess={4:N3}" -f $dilutedSharesMM,$researchExcessAssets,$preferredCashClosed,$forwardContractPv,$excessAssets)
Write-Output ("Opening debt={0:N3}; opening invested capital={1:N3}; L={2:P6}; opening PP&E={3:N3}; NWC={4:N3}; other capital={5:N3}" -f $openingDebt,$openingInvestedCapital,$L,$openingNetPPE,$openingOperatingNWC,$openingOtherOperatingCapital)
Write-Output ("Starting segments: ad={0:N3}; FoA other={1:N3}; RL={2:N3}; DAP={3:N3}bn" -f $startingAdRevenue,$startingFoaOtherRevenue,$startingRlRevenue,$startingDAP)
Write-Output ''
Write-Output 'PERIOD 1 COMPARATORS'
Write-Output ("Q3 annualized: revenue={0:N3}; ex-legal operating margin={1:P3}; capex={2:N3}; depreciation={3:N3}; reported tax={4:P3}" -f $q3RevenueRunRate,$q3ExLegalOperatingMargin,$q3CapexRunRate,$q3DepreciationRunRate,$q3ReportedTaxRate)
foreach ($result in $results) {
    $p1 = $result.Schedule[0]
    $c = $result.P1Components
    Write-Output ("{0} P1: Revenue={1:N3}; OpMargin={2:P3}; Capex={3:N3}; DA={4:N3}; TaxRate={5:P3}; components={6:N3}+{7:N3}+{8:N3}+{9:N3}+{10:N3} check={11:N3}" -f $result.Outcome.ID,$p1.Revenue,$p1.OperatingMargin,$p1.Capex,$p1.DA,$p1.TaxRate,$c.Q4_2026_Remaining,$c.Q1_2027,$c.Q2_2027,$c.Q3_2027,$c.Q4_2027_Part,$c.Check)
}

foreach ($result in $results) {
    Write-Output ''
    Write-Output ("===== {0} {1} =====" -f $result.Outcome.ID,$result.Outcome.Name)
    Write-Output 'INCOME AND OWNER CASH SCHEDULE'
    $result.Schedule | Select-Object Period,EndDate,@{N='DAPbn';E={"{0:N3}" -f $_.DAP}},@{N='AdRev';E={"{0:N0}" -f $_.AdRevenue}},@{N='Other';E={"{0:N0}" -f $_.FoAOtherRevenue}},@{N='Agent';E={"{0:N0}" -f $_.AgentRevenue}},@{N='RLRev';E={"{0:N0}" -f $_.RLRevenue}},@{N='Revenue';E={"{0:N0}" -f $_.Revenue}},@{N='OpInc';E={"{0:N0}" -f $_.OperatingIncome}},@{N='OpMargin';E={"{0:P2}" -f $_.OperatingMargin}},@{N='Interest';E={"{0:N0}" -f $_.Interest}},@{N='Tax';E={"{0:N0}" -f $_.Tax}},@{N='PrefDiv';E={"{0:N0}" -f $_.PreferredDividend}},@{N='NICommon';E={"{0:N0}" -f $_.NetIncomeCommon}},@{N='SBCmemo';E={"{0:N0}" -f $_.SBC}} | Format-Table -AutoSize | Out-String | Write-Output
    Write-Output 'OWNER CASH BRIDGE AND OPERATING BALANCE SHEET'
    $result.Schedule | Select-Object Period,@{N='NICommon';E={"{0:N0}" -f $_.NetIncomeCommon}},@{N='DA';E={"{0:N0}" -f $_.DA}},@{N='Capex';E={"{0:N0}" -f $_.Capex}},@{N='WCInv';E={"{0:N0}" -f $_.WCInvestment}},@{N='OtherInv';E={"{0:N0}" -f $_.OtherReinvestment}},@{N='NetBorrow';E={"{0:N0}" -f $_.NetBorrowing}},@{N='OwnerCash';E={"{0:N0}" -f $_.OwnerCash}},@{N='OCMargin';E={"{0:P2}" -f $_.OwnerCashMargin}},@{N='NetPPE';E={"{0:N0}" -f $_.EndNetPPE}},@{N='NWC';E={"{0:N0}" -f $_.EndNWC}},@{N='OtherCap';E={"{0:N0}" -f $_.EndOtherCapital}},@{N='InvestCap';E={"{0:N0}" -f $_.EndInvestedCapital}},@{N='Debt';E={"{0:N0}" -f $_.EndDebt}},@{N='OpEquity';E={"{0:N0}" -f $_.EndOperatingEquity}} | Format-Table -AutoSize | Out-String | Write-Output
    Write-Output 'PARTITION TESTS'
    $result.Tests | Select-Object Period,EndDate,Default,Separation,@{N='DAPg';E={"{0:P1}" -f $_.DAPGrowth}},@{N='Adg';E={"{0:P1}" -f $_.AdGrowth}},ErosionPass,@{N='AgentShare';E={"{0:P1}" -f $_.AgentRevenueShare}},AgentTwoPositive,@{N='OCMargin';E={"{0:P1}" -f $_.OwnerCashMargin}},LateOwnerMarginCount,AgentScalePass,AgentFinalPass,@{N='PreBorrowMargin';E={"{0:P1}" -f $_.PreBorrowMargin}},NegativePreBorrowCount,SinkPass,AssignedOutcomePass | Format-Table -AutoSize | Out-String | Write-Output
    $v = $result.Valuation
    Write-Output ("TERMINAL: Revenue={0:N3}; OpMargin={1:P3}; DA={2:N3}; Capex={3:N3}; WC={4:N3}; Other={5:N3}; NetInvestment={6:N3}; NetBorrowing={7:N3}; OwnerCash={8:N3}; ReinvestmentRate={9:P3}; FlowRONIC={10:P3}; BSROIC={11:P3}" -f $v.TerminalRevenue,$v.TerminalOperatingMargin,$v.TerminalDA,$v.TerminalCapex,$v.TerminalWC,$v.TerminalOther,$v.TerminalNetInvestment,$v.TerminalNetBorrowing,$v.TerminalOwnerCash,$v.ReinvestmentRate,$v.FlowRONIC,$v.BalanceSheetROIC)
    Write-Output ("VALUATION: PVflows={0:N3}; PVterminal={1:N3}; Excess={2:N3}; Unfloored={3:N3}; Equity={4:N3}; PerShare={5:N2}; ZeroBorrowPerShare={6:N2}; LowRate={7:N2}; HighRate={8:N2}; PreFadeRatios={9:N2}" -f $v.PVFlows,$v.PVTerminal,$v.ExcessAssets,$v.UnflooredEquity,$v.EquityValue,$v.PerShare,$result.ZeroBorrowValuation.PerShare,$result.LowRateValuation.PerShare,$result.HighRateValuation.PerShare,$result.NoFadeValuation.PerShare)
}

Write-Output ''
Write-Output 'OUTCOME SUMMARY'
$results | ForEach-Object {
    [pscustomobject]@{
        ID=$_.Outcome.ID; Name=$_.Outcome.Name; Probability=$_.Outcome.Probability;
        PerShare=$_.Valuation.PerShare; ZeroBorrowPerShare=$_.ZeroBorrowValuation.PerShare;
        RateMinus100bp=$_.LowRateValuation.PerShare; RatePlus100bp=$_.HighRateValuation.PerShare;
        PreFadeRatios=$_.NoFadeValuation.PerShare; UnflooredEquity=$_.Valuation.UnflooredEquity
    }
} | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("Weighted per share={0:N2}; zero borrowing={1:N2}; r-100bp={2:N2}; r+100bp={3:N2}; probability sum={4:N12}" -f $weightedValue,$weightedZeroBorrow,$weightedLowRate,$weightedHighRate,$probabilitySum)
Write-Output 'PASS'
