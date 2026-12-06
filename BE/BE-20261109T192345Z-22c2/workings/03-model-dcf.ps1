# Bloom Energy model-stage DCF calculations.
# All monetary values are USD millions, capacity is MW, and shares are millions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal-arithmetic self-test.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic self-test failed' }
Write-Output "Decimal arithmetic self-test: 2 + 3 = $known"

function D([string]$values) {
    return @($values.Split(',') | ForEach-Object { [decimal]($_.Trim()) })
}

function F([decimal]$number, [int]$digits = 1) {
    return $number.ToString("N$digits")
}

function Pct([decimal]$number, [int]$digits = 1) {
    return ([decimal]100 * $number).ToString("N$digits") + '%'
}

# Common constants. The hurdle is exactly the two required terms.
$treasury10Y = [decimal]0.0486
$impliedERP = [decimal]0.0420
$r = $treasury10Y + $impliedERP
$valuationDate = [datetime]'2026-11-09'
$shares = [decimal]325.188689
$excessAssets = [decimal]1486.702

# September 30, 2026 opening capital claims.
$formalDebt = [decimal]2476.449
$financingObligations = [decimal]184.995
$openingDebt = $formalDebt + $financingObligations
$commonBookEquity = [decimal]1932.877
$openingInvestedCapital = $openingDebt + $commonBookEquity - $excessAssets
$L = $openingDebt / $openingInvestedCapital

# Operating-balance-sheet components at September 30, 2026.
$openingPPandE = [decimal]539.726
$openingNWC = ([decimal]634.743 + [decimal]858.646 + [decimal]927.670 + [decimal]117.610 + [decimal]178.244) -
              ([decimal]493.033 + [decimal]70.267 + [decimal]479.782 + [decimal]278.985 + [decimal]475.395)
$openingOtherOperatingCapital = $openingInvestedCapital - $openingPPandE - $openingNWC

# Q3 2026 total interest expense annualized, divided by debt plus financing obligations.
$currentDebtRate = ([decimal]7.525 * [decimal]4) / $openingDebt
# November 6, 2026 30-day average SOFR plus the top of Bloom's disclosed revolver spread.
$refinanceDebtRate = [decimal]0.0391294 + [decimal]0.0225

# Period-end dates.
$periodEnds = @(1..10 | ForEach-Object { $valuationDate.AddYears($_) })

# Q4 2026 midpoint and fraction still to come after the valuation date.
$q4RevenueMidpoint = [decimal]1448
$q4DaysRemaining = [decimal]52
$q4Days = [decimal]92
$futureQ4Revenue = $q4RevenueMidpoint * $q4DaysRemaining / $q4Days
$daysFrom2027InP1 = [decimal]313

# Configurations are representative paths inside the outcomes fixed in the weigh stage.
$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Power Platform'; Probability=[decimal]0.40; TerminalG=[decimal]0.030; PreFade=5
        MW=(D '1450,2100,2700,3300,3800,4100,4300,4400,4500,4600')
        Price=(D '3.65,3.61,3.57,3.53,3.50,3.47,3.44,3.41,3.38,3.35')
        InstallPct=(D '0.060,0.060,0.055,0.050,0.050,0.050,0.050,0.050,0.050,0.050')
        ServiceFee=(D '0.140,0.140,0.140,0.138,0.136,0.134,0.132,0.130,0.130,0.130')
        Electricity=(D '40,40,40,40,40,40,40,40,40,40')
        ProductGM=(D '0.370,0.380,0.390,0.395,0.400,0.402,0.402,0.401,0.400,0.400')
        InstallGM=(D '-0.070,-0.040,-0.020,0.000,0.010,0.010,0.010,0.010,0.010,0.010')
        ServiceGM=(D '0.180,0.200,0.220,0.230,0.240,0.240,0.230,0.220,0.210,0.200')
        ElectricityGM=(D '0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250')
        OpexPct=(D '0.155,0.150,0.145,0.140,0.140,0.145,0.150,0.155,0.155,0.155')
        SbcPct=(D '0.055,0.052,0.049,0.046,0.043,0.040,0.038,0.036,0.035,0.035')
        CapexPct=(D '0.100,0.090,0.080,0.070,0.065,0.060,0.058,0.056,0.055,0.055')
        DAPct=(D '0.015,0.020,0.025,0.030,0.033,0.035,0.035,0.035,0.035,0.035')
        NWCPct=(D '0.180,0.170,0.160,0.150,0.140,0.130,0.120,0.115,0.110,0.105')
        OtherPct=(D '0.030,0.020,0.015,0.010,0.007,0.006,0.005,0.005,0.005,0.005')
        TaxRate=(D '0.010,0.010,0.100,0.180,0.250,0.260,0.260,0.260,0.260,0.260')
        NciPct=(D '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001')
        NamedMW=(D '700,1600,2500,3400,4200,5000,5800,6600,7400,8200')
        InternalDelay=(D '0,0,0,0,0,0,0,0,0,0'); Damage=(D '0,0,0,0,0,0,0,0,0,0'); ExternalDelay=(D '100,100,100,100,100,100,100,100,100,100')
        Groups=(D '2,3,3,4,4,4,5,5,5,5'); MfgGW=(D '2.0,3.0,4.0,4.8,5.2,5.5,5.5,5.5,5.5,5.5'); Repeat=(D '0,1,1,2,2,2,3,3,3,3')
        Concentration=(D '0.60,0.52,0.46,0.41,0.39,0.38,0.37,0.36,0.35,0.34'); Distress=(D '0,0,0,0,0,0,0,0,0,0')
    },
    [pscustomobject]@{
        Id='O2'; Name='Contract Harvest'; Probability=[decimal]0.35; TerminalG=[decimal]0.025; PreFade=5
        MW=(D '1250,1450,1500,1400,1300,1250,1200,1175,1150,1125')
        Price=(D '3.65,3.60,3.55,3.50,3.46,3.43,3.40,3.38,3.36,3.34')
        InstallPct=(D '0.060,0.060,0.060,0.060,0.060,0.060,0.060,0.060,0.060,0.060')
        ServiceFee=(D '0.140,0.138,0.136,0.134,0.132,0.130,0.128,0.126,0.125,0.125')
        Electricity=(D '40,40,40,40,40,40,40,40,40,40')
        ProductGM=(D '0.360,0.360,0.360,0.360,0.360,0.360,0.360,0.360,0.360,0.360')
        InstallGM=(D '-0.090,-0.080,-0.070,-0.060,-0.050,-0.040,-0.030,-0.030,-0.030,-0.030')
        ServiceGM=(D '0.170,0.180,0.180,0.180,0.175,0.170,0.165,0.160,0.155,0.150')
        ElectricityGM=(D '0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250')
        OpexPct=(D '0.170,0.170,0.170,0.170,0.170,0.170,0.170,0.170,0.170,0.170')
        SbcPct=(D '0.058,0.056,0.054,0.052,0.050,0.048,0.046,0.044,0.042,0.040')
        CapexPct=(D '0.080,0.070,0.060,0.055,0.050,0.048,0.048,0.048,0.048,0.048')
        DAPct=(D '0.015,0.020,0.025,0.028,0.028,0.028,0.028,0.028,0.028,0.028')
        NWCPct=(D '0.190,0.190,0.190,0.180,0.180,0.180,0.175,0.170,0.170,0.170')
        OtherPct=(D '0.020,0.015,0.010,0.007,0.005,0.004,0.003,0.003,0.003,0.003')
        TaxRate=(D '0.010,0.010,0.010,0.050,0.120,0.200,0.250,0.260,0.260,0.260')
        NciPct=(D '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001')
        NamedMW=(D '650,1150,1550,1900,2200,2400,2550,2700,2825,2950')
        InternalDelay=(D '0,0,0,0,0,0,0,0,0,0'); Damage=(D '0,0,0,0,0,0,0,0,0,0'); ExternalDelay=(D '150,250,350,450,500,500,500,500,500,500')
        Groups=(D '2,2,2,2,2,3,3,3,3,3'); MfgGW=(D '2.0,2.5,3.0,3.3,3.5,3.5,3.5,3.5,3.5,3.5'); Repeat=(D '0,0,1,1,1,1,1,1,1,1')
        Concentration=(D '0.62,0.58,0.55,0.52,0.50,0.48,0.47,0.46,0.45,0.45'); Distress=(D '0,0,0,0,0,0,0,0,0,0')
    },
    [pscustomobject]@{
        Id='O3'; Name='Permission Bottleneck'; Probability=[decimal]0.14; TerminalG=[decimal]0.025; PreFade=5
        MW=(D '900,750,650,600,650,750,850,900,920,940')
        Price=(D '3.55,3.50,3.45,3.40,3.38,3.36,3.34,3.32,3.31,3.30')
        InstallPct=(D '0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070')
        ServiceFee=(D '0.140,0.135,0.130,0.125,0.122,0.120,0.118,0.116,0.115,0.115')
        Electricity=(D '40,38,36,34,32,30,30,30,30,30')
        ProductGM=(D '0.310,0.290,0.275,0.270,0.275,0.285,0.295,0.300,0.300,0.300')
        InstallGM=(D '-0.120,-0.140,-0.150,-0.150,-0.130,-0.100,-0.080,-0.060,-0.050,-0.050')
        ServiceGM=(D '0.100,0.080,0.060,0.050,0.060,0.080,0.100,0.110,0.120,0.120')
        ElectricityGM=(D '0.200,0.180,0.150,0.150,0.150,0.180,0.200,0.200,0.200,0.200')
        OpexPct=(D '0.205,0.220,0.230,0.235,0.230,0.220,0.210,0.205,0.200,0.200')
        SbcPct=(D '0.060,0.062,0.064,0.064,0.062,0.060,0.057,0.054,0.052,0.050')
        CapexPct=(D '0.050,0.040,0.030,0.025,0.025,0.030,0.035,0.040,0.040,0.040')
        DAPct=(D '0.020,0.025,0.030,0.035,0.035,0.030,0.030,0.030,0.030,0.030')
        NWCPct=(D '0.220,0.230,0.230,0.220,0.210,0.200,0.190,0.180,0.180,0.180')
        OtherPct=(D '0.010,0.010,0.008,0.006,0.005,0.005,0.004,0.004,0.004,0.004')
        TaxRate=(D '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.030,0.050,0.080')
        NciPct=(D '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001')
        NamedMW=(D '450,750,950,1100,1200,1300,1400,1500,1600,1700')
        InternalDelay=(D '0,0,0,0,0,0,0,0,0,0'); Damage=(D '0,0,0,0,0,0,0,0,0,0'); ExternalDelay=(D '250,500,800,1050,1250,1300,1300,1300,1300,1300')
        Groups=(D '1,2,2,2,2,2,2,2,2,2'); MfgGW=(D '2.0,2.2,2.3,2.3,2.4,2.5,2.5,2.5,2.5,2.5'); Repeat=(D '0,0,0,0,0,0,0,0,0,0')
        Concentration=(D '0.65,0.64,0.62,0.60,0.58,0.56,0.54,0.52,0.50,0.48'); Distress=(D '0,0,0,0,0,0,0,0,0,0')
    },
    [pscustomobject]@{
        Id='O4'; Name='Execution Impairment'; Probability=[decimal]0.08; TerminalG=[decimal]0.020; PreFade=5
        MW=(D '900,650,450,400,450,550,650,780,840,840')
        Price=(D '3.40,3.25,3.10,3.00,3.05,3.10,3.15,3.18,3.20,3.22')
        InstallPct=(D '0.080,0.090,0.100,0.100,0.100,0.090,0.080,0.080,0.080,0.080')
        ServiceFee=(D '0.140,0.130,0.120,0.110,0.105,0.105,0.108,0.110,0.112,0.114')
        Electricity=(D '40,35,30,25,25,25,25,25,25,25')
        ProductGM=(D '0.250,0.180,0.100,0.080,0.120,0.170,0.210,0.240,0.250,0.260')
        InstallGM=(D '-0.200,-0.250,-0.300,-0.300,-0.250,-0.200,-0.150,-0.100,-0.080,-0.070')
        ServiceGM=(D '-0.100,-0.200,-0.300,-0.300,-0.200,-0.100,0.000,0.050,0.070,0.080')
        ElectricityGM=(D '0.100,0.000,-0.100,-0.100,0.000,0.050,0.100,0.150,0.150,0.150')
        OpexPct=(D '0.240,0.280,0.320,0.340,0.320,0.290,0.260,0.240,0.210,0.190')
        SbcPct=(D '0.065,0.070,0.075,0.075,0.070,0.065,0.060,0.055,0.052,0.050')
        CapexPct=(D '0.070,0.040,0.020,0.010,0.015,0.020,0.025,0.030,0.035,0.040')
        DAPct=(D '0.020,0.030,0.040,0.050,0.040,0.035,0.030,0.030,0.030,0.030')
        NWCPct=(D '0.250,0.280,0.300,0.280,0.250,0.230,0.220,0.210,0.200,0.200')
        OtherPct=(D '0.025,0.030,0.035,0.030,0.020,0.015,0.010,0.008,0.006,0.005')
        TaxRate=(D '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.020,0.030')
        NciPct=(D '0,0,0,0,0,0,0,0,0,0')
        NamedMW=(D '400,650,800,875,900,925,950,975,1000,1025')
        InternalDelay=(D '250,550,850,1050,1200,1250,1250,1250,1250,1250'); Damage=(D '100,300,550,800,950,1000,1025,1050,1075,1100'); ExternalDelay=(D '0,0,0,0,0,0,0,0,0,0')
        Groups=(D '2,2,2,2,2,2,2,2,2,2'); MfgGW=(D '2.0,1.8,1.5,1.3,1.4,1.6,1.8,2.0,2.2,2.3'); Repeat=(D '0,0,0,0,0,0,0,0,0,0')
        Concentration=(D '0.65,0.68,0.70,0.72,0.70,0.68,0.65,0.62,0.60,0.58'); Distress=(D '0,0,0,0,0,0,0,0,0,0')
    },
    [pscustomobject]@{
        Id='O5'; Name='Restructuring'; Probability=[decimal]0.03; TerminalG=[decimal]0; PreFade=0
        MW=(D '800,550,350,200,0,0,0,0,0,0')
        Price=(D '3.40,3.10,2.90,2.70,0,0,0,0,0,0')
        InstallPct=(D '0.080,0.100,0.120,0.150,0,0,0,0,0,0')
        ServiceFee=(D '0.140,0.125,0.110,0.095,0,0,0,0,0,0')
        Electricity=(D '40,30,20,10,0,0,0,0,0,0')
        ProductGM=(D '0.200,0.100,0.000,-0.100,0,0,0,0,0,0')
        InstallGM=(D '-0.250,-0.350,-0.450,-0.500,0,0,0,0,0,0')
        ServiceGM=(D '-0.200,-0.300,-0.400,-0.500,0,0,0,0,0,0')
        ElectricityGM=(D '0.000,-0.100,-0.200,-0.300,0,0,0,0,0,0')
        OpexPct=(D '0.300,0.360,0.450,0.600,0,0,0,0,0,0')
        SbcPct=(D '0.070,0.075,0.080,0.080,0,0,0,0,0,0')
        CapexPct=(D '0.060,0.030,0.010,0.005,0,0,0,0,0,0')
        DAPct=(D '0.020,0.030,0.040,0.050,0,0,0,0,0,0')
        NWCPct=(D '0.300,0.450,0.700,1.200,0,0,0,0,0,0')
        OtherPct=(D '0.030,0.025,0.020,0.010,0,0,0,0,0,0')
        TaxRate=(D '0,0,0,0,0,0,0,0,0,0'); NciPct=(D '0,0,0,0,0,0,0,0,0,0')
        NamedMW=(D '350,500,575,600,600,600,600,600,600,600')
        InternalDelay=(D '200,500,800,1100,1400,1400,1400,1400,1400,1400'); Damage=(D '100,400,750,1100,1400,1400,1400,1400,1400,1400'); ExternalDelay=(D '0,0,0,0,0,0,0,0,0,0')
        Groups=(D '1,1,1,1,1,1,1,1,1,1'); MfgGW=(D '2.0,1.5,1.0,0.5,0,0,0,0,0,0'); Repeat=(D '0,0,0,0,0,0,0,0,0,0')
        Concentration=(D '0.70,0.75,0.80,0.85,1,1,1,1,1,1'); Distress=(D '0,0,0,0,1,1,1,1,1,1')
    }
)

function Get-DiscountFactor([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    return $factor
}

function Build-Outcome($cfg, [Nullable[decimal]]$financingOverride) {
    $rows = @()
    [decimal]$installedMW = 1800

    # No Nov. 9 balance sheet exists. Estimate Oct. 1-Nov. 9 operating-asset changes
    # as 40/365 of P1's path, already funded from the operating-cash buffer.
    [decimal]$p1Product = $cfg.MW[0] * $cfg.Price[0]
    [decimal]$p1Install = $p1Product * $cfg.InstallPct[0]
    [decimal]$p1Service = ($installedMW + [decimal]0.5 * $cfg.MW[0]) * $cfg.ServiceFee[0]
    [decimal]$p1Revenue = $p1Product + $p1Install + $p1Service + $cfg.Electricity[0]
    [decimal]$p1Capex = $p1Revenue * $cfg.CapexPct[0]
    [decimal]$p1DA = $p1Revenue * $cfg.DAPct[0]
    [decimal]$p1Other = $p1Revenue * $cfg.OtherPct[0]
    [decimal]$p1EndNWC = $p1Revenue * $cfg.NWCPct[0]
    [decimal]$stubFraction = [decimal]40 / [decimal]365

    [decimal]$nwc = $openingNWC + $stubFraction * ($p1EndNWC - $openingNWC)
    [decimal]$ppe = $openingPPandE + $stubFraction * ($p1Capex - $p1DA)
    [decimal]$otherCapital = $openingOtherOperatingCapital + $stubFraction * $p1Other
    [decimal]$ic = $ppe + $nwc + $otherCapital
    [decimal]$debt = $openingDebt

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        if ($cfg.Id -eq 'O5' -and $period -ge 5) {
            $rows += [pscustomobject]@{
                Period=$period; End=$periodEnds[$i]; MW=[decimal]0; Product=[decimal]0; Installation=[decimal]0; Service=[decimal]0; Electricity=[decimal]0; Revenue=[decimal]0
                GrossProfit=[decimal]0; GrossMargin=[decimal]0; Opex=[decimal]0; SBC=[decimal]0; OperatingIncome=[decimal]0; Interest=[decimal]0; Tax=[decimal]0; NCI=[decimal]0; NetIncomeCommon=[decimal]0
                DA=[decimal]0; Capex=[decimal]0; EndNWC=[decimal]0; WCInvestment=[decimal]0; OtherReinvestment=[decimal]0; NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCash=[decimal]0; PreFinancingOwnerCash=[decimal]0
                EndPPandE=[decimal]0; InvestedCapital=[decimal]0; Debt=[decimal]0; OperatingEquity=[decimal]0; DiscountFactor=(Get-DiscountFactor $r $period)
            }
            continue
        }

        [decimal]$mw = $cfg.MW[$i]
        [decimal]$product = $mw * $cfg.Price[$i]
        [decimal]$installation = $product * $cfg.InstallPct[$i]
        [decimal]$service = ($installedMW + [decimal]0.5 * $mw) * $cfg.ServiceFee[$i]
        [decimal]$electricity = $cfg.Electricity[$i]
        [decimal]$revenue = $product + $installation + $service + $electricity
        [decimal]$grossProfit = $product * $cfg.ProductGM[$i] + $installation * $cfg.InstallGM[$i] + $service * $cfg.ServiceGM[$i] + $electricity * $cfg.ElectricityGM[$i]
        [decimal]$opex = $revenue * $cfg.OpexPct[$i]
        [decimal]$sbc = $revenue * $cfg.SbcPct[$i]
        [decimal]$operatingIncome = $grossProfit - $opex
        [decimal]$debtRate = if ($period -le 4) { $currentDebtRate } else { $refinanceDebtRate }
        [decimal]$interest = $debt * $debtRate
        [decimal]$preTax = $operatingIncome - $interest
        [decimal]$tax = if ($preTax -gt 0) { $preTax * $cfg.TaxRate[$i] } else { [decimal]0 }
        [decimal]$nci = $revenue * $cfg.NciPct[$i]
        [decimal]$netIncome = $preTax - $tax - $nci
        [decimal]$da = $revenue * $cfg.DAPct[$i]
        [decimal]$capex = $revenue * $cfg.CapexPct[$i]
        [decimal]$endNWC = $revenue * $cfg.NWCPct[$i]
        [decimal]$wcInvestment = $endNWC - $nwc
        [decimal]$otherReinvestment = $revenue * $cfg.OtherPct[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment

        [decimal]$financingShare = $L
        if ($null -ne $financingOverride) { $financingShare = [decimal]$financingOverride }
        elseif ($cfg.Id -eq 'O5' -and $period -ge 3) { $financingShare = 0 }
        [decimal]$netBorrowing = $financingShare * $netInvestment
        [decimal]$preFinancingOwnerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        [decimal]$ownerCash = $preFinancingOwnerCash + $netBorrowing

        $ppe = $ppe + $capex - $da
        $nwc = $endNWC
        $otherCapital = $otherCapital + $otherReinvestment
        $ic = $ppe + $nwc + $otherCapital
        $debt = $debt + $netBorrowing

        $rows += [pscustomobject]@{
            Period=$period; End=$periodEnds[$i]; MW=$mw; Product=$product; Installation=$installation; Service=$service; Electricity=$electricity; Revenue=$revenue
            GrossProfit=$grossProfit; GrossMargin=($grossProfit/$revenue); Opex=$opex; SBC=$sbc; OperatingIncome=$operatingIncome; Interest=$interest; Tax=$tax; NCI=$nci; NetIncomeCommon=$netIncome
            DA=$da; Capex=$capex; EndNWC=$endNWC; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; PreFinancingOwnerCash=$preFinancingOwnerCash
            EndPPandE=$ppe; InvestedCapital=$ic; Debt=$debt; OperatingEquity=($ic-$debt); DiscountFactor=(Get-DiscountFactor $r $period)
        }
        $installedMW += $mw
    }

    $terminal = $null
    if ($cfg.Id -ne 'O5') {
        $last = $rows[9]
        [decimal]$g = $cfg.TerminalG
        [decimal]$growth = [decimal]1 + $g
        [decimal]$tProduct = $last.Product * $growth
        [decimal]$tInstallation = $last.Installation * $growth
        [decimal]$tService = $last.Service * $growth
        [decimal]$tElectricity = $last.Electricity * $growth
        [decimal]$tRevenue = $last.Revenue * $growth
        [decimal]$tGrossProfit = $tProduct*$cfg.ProductGM[9] + $tInstallation*$cfg.InstallGM[9] + $tService*$cfg.ServiceGM[9] + $tElectricity*$cfg.ElectricityGM[9]
        [decimal]$tOpex = $tRevenue * $cfg.OpexPct[9]
        [decimal]$tOperatingIncome = $tGrossProfit - $tOpex
        [decimal]$tInterest = $last.Debt * $refinanceDebtRate
        [decimal]$tPreTax = $tOperatingIncome - $tInterest
        [decimal]$tTax = if ($tPreTax -gt 0) { $tPreTax * $cfg.TaxRate[9] } else { [decimal]0 }
        [decimal]$tNCI = $tRevenue * $cfg.NciPct[9]
        [decimal]$tNetIncome = $tPreTax - $tTax - $tNCI
        [decimal]$tDA = $tRevenue * $cfg.DAPct[9]
        [decimal]$tCapex = $tRevenue * $cfg.CapexPct[9]
        [decimal]$tEndNWC = $tRevenue * $cfg.NWCPct[9]
        [decimal]$tWCInvestment = $tEndNWC - $last.EndNWC
        [decimal]$tOther = $tRevenue * $cfg.OtherPct[9]
        [decimal]$tNetInvestment = $tCapex - $tDA + $tWCInvestment + $tOther
        [decimal]$tFinancingShare = if ($null -ne $financingOverride) { [decimal]$financingOverride } else { $L }
        [decimal]$tNetBorrowing = $tFinancingShare * $tNetInvestment
        [decimal]$tOwnerCash = $tNetIncome + $tDA - $tCapex - $tWCInvestment - $tOther + $tNetBorrowing
        [decimal]$tNOPAT = $tOperatingIncome * ([decimal]1 - $cfg.TaxRate[9])
        [decimal]$p10NOPAT = $last.OperatingIncome * ([decimal]1 - $cfg.TaxRate[9])
        [decimal]$reinvestmentRate = if ($tNOPAT -ne 0) { $tNetInvestment / $tNOPAT } else { [decimal]0 }
        [Nullable[decimal]]$flowRONIC = if ($reinvestmentRate -gt 0) { $g / $reinvestmentRate } else { $null }
        [Nullable[decimal]]$bsRONIC = if ($tNetInvestment -ne 0) { ($tNOPAT - $p10NOPAT) / $tNetInvestment } else { $null }
        $terminal = [pscustomobject]@{
            Revenue=$tRevenue; GrossMargin=($tGrossProfit/$tRevenue); OperatingIncome=$tOperatingIncome; Interest=$tInterest; Tax=$tTax; NetIncomeCommon=$tNetIncome
            DA=$tDA; Capex=$tCapex; EndNWC=$tEndNWC; WCInvestment=$tWCInvestment; OtherReinvestment=$tOther; NetInvestment=$tNetInvestment; NetBorrowing=$tNetBorrowing; OwnerCash=$tOwnerCash
            NOPAT=$tNOPAT; ReinvestmentRate=$reinvestmentRate; FlowRONIC=$flowRONIC; BalanceSheetRONIC=$bsRONIC
        }
    }
    return [pscustomobject]@{ Config=$cfg; Rows=$rows; Terminal=$terminal }
}

function Get-Value($model, [decimal]$discountRate, [bool]$usePreFadeTerminal = $false) {
    [decimal]$pvExplicit = 0
    foreach ($row in $model.Rows) {
        $pvExplicit += $row.OwnerCash / (Get-DiscountFactor $discountRate $row.Period)
    }
    [decimal]$pvTerminal = 0
    [decimal]$terminalOwnerCash = 0
    [decimal]$terminalValue = 0
    if ($model.Config.Id -ne 'O5') {
        $terminalOwnerCash = $model.Terminal.OwnerCash
        if ($usePreFadeTerminal) {
            $i = $model.Config.PreFade - 1
            $last = $model.Rows[9]
            [decimal]$g = $model.Config.TerminalG
            [decimal]$tRevenue = $last.Revenue * ([decimal]1 + $g)
            [decimal]$tProduct = $last.Product * ([decimal]1 + $g)
            [decimal]$tInstallation = $last.Installation * ([decimal]1 + $g)
            [decimal]$tService = $last.Service * ([decimal]1 + $g)
            [decimal]$tElectricity = $last.Electricity * ([decimal]1 + $g)
            [decimal]$gp = $tProduct*$model.Config.ProductGM[$i] + $tInstallation*$model.Config.InstallGM[$i] + $tService*$model.Config.ServiceGM[$i] + $tElectricity*$model.Config.ElectricityGM[$i]
            [decimal]$op = $gp - $tRevenue*$model.Config.OpexPct[$i]
            [decimal]$pretax = $op - $last.Debt*$refinanceDebtRate
            [decimal]$tax = if ($pretax -gt 0) { $pretax*$model.Config.TaxRate[$i] } else { [decimal]0 }
            [decimal]$ni = $pretax - $tax - $tRevenue*$model.Config.NciPct[$i]
            [decimal]$da = $tRevenue*$model.Config.DAPct[$i]
            [decimal]$capex = $tRevenue*$model.Config.CapexPct[$i]
            [decimal]$wc = $model.Config.NWCPct[$i] * ($tRevenue - $last.Revenue)
            [decimal]$other = $tRevenue*$model.Config.OtherPct[$i]
            [decimal]$netInvestment = $capex-$da+$wc+$other
            [decimal]$netBorrowing = $L*$netInvestment
            $terminalOwnerCash = $ni+$da-$capex-$wc-$other+$netBorrowing
        }
        $terminalValue = $terminalOwnerCash / ($discountRate - $model.Config.TerminalG)
        $pvTerminal = $terminalValue / (Get-DiscountFactor $discountRate 10)
    }
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$reportedEquity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    return [pscustomobject]@{
        PVExplicit=$pvExplicit; TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; Equity=$reportedEquity; UnflooredPerShare=($unflooredEquity/$shares); PerShare=($reportedEquity/$shares)
    }
}

function Sequence($values, [string]$format = 'N0') {
    return (($values | ForEach-Object { ([decimal]$_).ToString($format) }) -join ', ')
}

function Average-LastThree($values) {
    return ([decimal]$values[7] + [decimal]$values[8] + [decimal]$values[9]) / [decimal]3
}

# Build base and no-net-borrowing versions.
$models = @{}
$zeroBorrowModels = @{}
$values = @{}
$zeroBorrowValues = @{}
$preFadeValues = @{}
$lowRateValues = @{}
$highRateValues = @{}
foreach ($cfg in $outcomes) {
    $model = Build-Outcome $cfg $null
    $zeroModel = Build-Outcome $cfg ([Nullable[decimal]][decimal]0)
    $models[$cfg.Id] = $model
    $zeroBorrowModels[$cfg.Id] = $zeroModel
    $values[$cfg.Id] = Get-Value $model $r
    $zeroBorrowValues[$cfg.Id] = Get-Value $zeroModel $r
    $preFadeValues[$cfg.Id] = Get-Value $model $r ($cfg.Id -ne 'O5')
    $lowRateValues[$cfg.Id] = Get-Value $model ($r-[decimal]0.01)
    $highRateValues[$cfg.Id] = Get-Value $model ($r+[decimal]0.01)
}

[decimal]$probabilitySum = 0
[decimal]$weightedValue = 0
foreach ($cfg in $outcomes) {
    $probabilitySum += $cfg.Probability
    $weightedValue += $cfg.Probability * $values[$cfg.Id].PerShare
}
if ([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001) { throw 'Probabilities do not sum to one' }

# Historical return cross-check: unadjusted TTM operating income and average capital.
$ttmOperatingIncome = [decimal]72.802 + [decimal]479.876 - ([decimal]-14.727)
$dec25DebtLike = [decimal]2617.879 + [decimal]243.768
$dec25CommonEquity = [decimal]768.641
$dec25ExcessCash = [decimal]2454.108 - [decimal]1000
$dec25InvestedCapital = $dec25DebtLike + $dec25CommonEquity - $dec25ExcessCash
$averageTtmInvestedCapital = ($dec25InvestedCapital + $openingInvestedCapital) / [decimal]2
$ttmUnadjustedNOPAT = $ttmOperatingIncome * ([decimal]1 - [decimal]0.25)
$ttmUnadjustedReturn = $ttmUnadjustedNOPAT / $averageTtmInvestedCapital

Write-Output "`nCOMMON CONSTANTS"
Write-Output ("r: {0} + {1} = {2}" -f (Pct $treasury10Y 2), (Pct $impliedERP 2), (Pct $r 2))
Write-Output ("Debt-like claims: {0}; invested capital: {1}; L: {2}" -f (F $openingDebt 3), (F $openingInvestedCapital 3), (Pct $L 4))
Write-Output ("Opening NWC: {0}; PP&E: {1}; other operating capital: {2}" -f (F $openingNWC 3), (F $openingPPandE 3), (F $openingOtherOperatingCapital 3))
Write-Output ("Current debt rate: {0}; refinance rate: {1}" -f (Pct $currentDebtRate 4), (Pct $refinanceDebtRate 4))
Write-Output ("Future Q4 2026 midpoint component: {0} x 52/92 = {1}" -f (F $q4RevenueMidpoint 3), (F $futureQ4Revenue 3))
Write-Output ("TTM unadjusted NOPAT return: {0}" -f (Pct $ttmUnadjustedReturn 2))

foreach ($cfg in $outcomes) {
    $model = $models[$cfg.Id]
    Write-Output "`n$($cfg.Id) $($cfg.Name) -- INCOME SCHEDULE"
    Write-Output '|P/end|MW|Product|Install|Service|Electricity|Revenue|Gross margin|Opex|SBC incl.|Operating income|Interest|Tax|NCI|Common NI|'
    Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $model.Rows) {
        Write-Output ("|P{0} {1:yyyy-MM-dd}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|" -f $x.Period,$x.End,(F $x.MW 0),(F $x.Product),(F $x.Installation),(F $x.Service),(F $x.Electricity),(F $x.Revenue),(Pct $x.GrossMargin),(F $x.Opex),(F $x.SBC),(F $x.OperatingIncome),(F $x.Interest),(F $x.Tax),(F $x.NCI),(F $x.NetIncomeCommon))
    }
    Write-Output "`n$($cfg.Id) OWNER-CASH BRIDGE AND OPERATING BALANCE SHEET"
    Write-Output '|P|Common NI|D&A|Capex|WC invest.|Other reinvest.|Net investment|Net borrowing|Owner cash|End NWC|End PP&E|Invested capital|Debt|Operating equity|'
    Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($x in $model.Rows) {
        Write-Output ("|P{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|" -f $x.Period,(F $x.NetIncomeCommon),(F $x.DA),(F $x.Capex),(F $x.WCInvestment),(F $x.OtherReinvestment),(F $x.NetInvestment),(F $x.NetBorrowing),(F $x.OwnerCash),(F $x.EndNWC),(F $x.EndPPandE),(F $x.InvestedCapital),(F $x.Debt),(F $x.OperatingEquity))
    }
    if ($cfg.Id -ne 'O5') {
        $t = $model.Terminal
        Write-Output ("TERMINAL: revenue {0}; GM {1}; NI {2}; D&A {3}; capex {4}; WC invest {5}; other reinvest {6}; net investment {7}; net borrowing {8}; owner cash {9}; reinvestment rate {10}; flow RONIC {11}; balance-sheet RONIC {12}" -f (F $t.Revenue),(Pct $t.GrossMargin),(F $t.NetIncomeCommon),(F $t.DA),(F $t.Capex),(F $t.WCInvestment),(F $t.OtherReinvestment),(F $t.NetInvestment),(F $t.NetBorrowing),(F $t.OwnerCash),(Pct $t.ReinvestmentRate),($(if($null-ne$t.FlowRONIC){Pct $t.FlowRONIC}else{'n.m.'})),($(if($null-ne$t.BalanceSheetRONIC){Pct $t.BalanceSheetRONIC}else{'n.m.'})))
    }
    $v = $values[$cfg.Id]
    Write-Output ("VALUATION: PV explicit {0}; TV {1}; PV TV {2}; excess assets {3}; unfloored equity {4}; unfloored/share {5}; reported/share {6}; zero-borrow/share {7}; r-100bp {8}; r+100bp {9}; P5-ratios terminal/share {10}" -f (F $v.PVExplicit),(F $v.TerminalValue),(F $v.PVTerminal),(F $excessAssets),(F $v.UnflooredEquity),(F $v.UnflooredPerShare 2),(F $v.PerShare 2),(F $zeroBorrowValues[$cfg.Id].PerShare 2),(F $lowRateValues[$cfg.Id].PerShare 2),(F $highRateValues[$cfg.Id].PerShare 2),(F $preFadeValues[$cfg.Id].PerShare 2))
    if ($cfg.Id -ne 'O5') {
        [decimal]$next2027Annualized = ($model.Rows[0].Revenue-$futureQ4Revenue)*[decimal]365/$daysFrom2027InP1
        Write-Output ("P1 COMPONENT: {0} future Q4 midpoint + {1} Jan.1-Nov.9, 2027 = {2}; implied full-2027 run rate {3}" -f (F $futureQ4Revenue 3),(F ($model.Rows[0].Revenue-$futureQ4Revenue) 3),(F $model.Rows[0].Revenue 3),(F $next2027Annualized 3))
    }

    # Partition-rule observables. Each sequence is P1 through P10. The final flag
    # is the result at the period named by the partition rule, not a probability.
    [decimal]$matureMW = Average-LastThree $cfg.MW
    [decimal]$matureConcentration = Average-LastThree $cfg.Concentration
    [decimal]$maturePreFinMargin = if ($cfg.Id -eq 'O5') { [decimal]0 } else { (($model.Rows[7].PreFinancingOwnerCash/$model.Rows[7].Revenue) + ($model.Rows[8].PreFinancingOwnerCash/$model.Rows[8].Revenue) + ($model.Rows[9].PreFinancingOwnerCash/$model.Rows[9].Revenue)) / [decimal]3 }
    [bool]$o5Test = ($cfg.Distress[9] -eq 1)
    [bool]$o4Cause = ($cfg.InternalDelay[4] -ge 750 -or $cfg.Damage[4] -gt 750)
    [bool]$o4Persistence = ($matureMW -lt 1000 -or $maturePreFinMargin -lt [decimal]0.03)
    [bool]$o3P5 = ($cfg.NamedMW[4] -lt 1500 -and $cfg.ExternalDelay[4] -ge 750)
    [bool]$o3Mature = ($matureMW -lt 1250)
    [bool]$o1P5 = ($cfg.NamedMW[4] -ge 3000 -and $cfg.Groups[4] -ge 3 -and $cfg.MfgGW[4] -ge 5)
    [bool]$o1Repeat = ($cfg.Repeat[9] -ge 2)
    [bool]$o1Mature = ($matureMW -ge 2500 -and $matureConcentration -le [decimal]0.40)
    [string]$assigned = if ($o5Test) {'O5'} elseif ($o4Cause -and $o4Persistence) {'O4'} elseif ($o3P5 -and $o3Mature) {'O3'} elseif ($o1P5 -and $o1Repeat -and $o1Mature) {'O1'} else {'O2'}
    Write-Output "PARTITION TESTS (all observable sequences are P1 to P10)"
    Write-Output '|Test|Threshold/order|P1 to P10 values|Pass at resolving period|'
    Write-Output '|---|---|---|---:|'
    Write-Output ("|O5 filed distress trigger|1 assigns O5 first|{0}|{1}|" -f (Sequence $cfg.Distress),([int]$o5Test))
    Write-Output ("|O4 internal delayed/cancelled MW|>=750 by P5, or damages >`$750m|{0}; damages: {1}|{2}|" -f (Sequence $cfg.InternalDelay),(Sequence $cfg.Damage),([int]$o4Cause))
    Write-Output ("|O4 lasting impairment|P8-P10 MW <1,000 or pre-financing OCF margin <3%|MW avg {0}; margin avg {1}|{2}|" -f (F $matureMW 1),(Pct $maturePreFinMargin 1),([int]$o4Persistence))
    Write-Output ("|O3 external block|P5 named MW <1,500 and external delay >=750 MW|named: {0}; external delay: {1}|{2}|" -f (Sequence $cfg.NamedMW),(Sequence $cfg.ExternalDelay),([int]$o3P5))
    Write-Output ("|O3 lasting volume|P8-P10 MW <1,250|{0}|{1}|" -f (F $matureMW 1),([int]$o3Mature))
    Write-Output ("|O1 P5 platform|named MW >=3,000; >=3 groups; manufacturing >=5 GW|named {0}; groups {1}; mfg {2}|{3}|" -f (Sequence $cfg.NamedMW),(Sequence $cfg.Groups),(Sequence $cfg.MfgGW 'N1'),([int]$o1P5))
    Write-Output ("|O1 repeat orders|>=2 unrelated customers by P10|{0}|{1}|" -f (Sequence $cfg.Repeat),([int]$o1Repeat))
    Write-Output ("|O1 mature scale/concentration|P8-P10 MW >=2,500 and largest customer <=40%|MW avg {0}; concentration avg {1}|{2}|" -f (F $matureMW 1),(Pct $matureConcentration 1),([int]$o1Mature))
    Write-Output ("|Assigned outcome|Ordered tests, then O2 residual|{0}|{1}|" -f $assigned,([int]($assigned -eq $cfg.Id)))
}

Write-Output "`nOUTCOME VALUES"
Write-Output '|ID|Probability|Per-share value|Weighted contribution|'
Write-Output '|---|---:|---:|---:|'
foreach ($cfg in $outcomes) {
    [decimal]$contribution = $cfg.Probability*$values[$cfg.Id].PerShare
    Write-Output ("|{0}|{1}|{2}|{3}|" -f $cfg.Id,(Pct $cfg.Probability 0),(F $values[$cfg.Id].PerShare 2),(F $contribution 2))
}
Write-Output ("Probability sum: {0}; scenario value/share: {1}" -f $probabilitySum,(F $weightedValue 2))

# Period-1 comparison inputs required by the policy.
$q3RevenueRunRate = [decimal]1235.837 * [decimal]4
$q3GrossMargin = ([decimal]417.104 + [decimal]3.143) / [decimal]1235.837 # excludes identified Q3 asset impairments
$q3CapexRunRate = ([decimal]231.310 - [decimal]77.823) * [decimal]4
$q3DARunRate = ([decimal]40.830 - [decimal]27.025) * [decimal]4
$q3TaxRunRate = [decimal]0.817 * [decimal]4
Write-Output "`nPERIOD-1 BENCHMARKS"
Write-Output ("Latest-quarter annualized: revenue {0}; gross margin {1}; capex {2}; D&A {3}; tax {4}" -f (F $q3RevenueRunRate 3),(Pct $q3GrossMargin 2),(F $q3CapexRunRate 3),(F $q3DARunRate 3),(F $q3TaxRunRate 3))
Write-Output '|Outcome|P1 revenue|vs FY26 midpoint|vs Q3 run rate|P1 gross margin|P1 capex|P1 D&A|P1 tax|Future Q4 midpoint|Jan.1-Nov.9 2027|Implied full-2027 run rate|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($cfg in $outcomes) {
    $x = $models[$cfg.Id].Rows[0]
    [decimal]$janNov = $x.Revenue-$futureQ4Revenue
    [decimal]$implied2027 = $janNov*[decimal]365/$daysFrom2027InP1
    Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|" -f $cfg.Id,(F $x.Revenue 3),(Pct (($x.Revenue-[decimal]4500)/[decimal]4500) 1),(Pct (($x.Revenue-$q3RevenueRunRate)/$q3RevenueRunRate) 1),(Pct $x.GrossMargin 1),(F $x.Capex 3),(F $x.DA 3),(F $x.Tax 3),(F $futureQ4Revenue 3),(F $janNov 3),(F $implied2027 3))
}
