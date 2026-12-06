$ErrorActionPreference = 'Stop'

# Broadcom model-stage DCF. Currency is USD millions except per-share values.
# Shares are millions. Rates and ratios are decimals. All arithmetic is decimal
# except formatting and date operations. Sources and analytical judgments are
# documented in the model-stage report.

[decimal]$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic smoke test failed.' }

function DA([string]$Values) {
    return @($Values.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function F0([decimal]$Value) { return ('{0:N0}' -f $Value) }
function F1([decimal]$Value) { return ('{0:N1}' -f $Value) }
function F2([decimal]$Value) { return ('{0:N2}' -f $Value) }
function FP([decimal]$Value) { return ('{0:P1}' -f $Value) }

[datetime]$valuationDate = '2026-11-09'
[decimal]$treasury10Y = '0.0486'
[decimal]$impliedErp = '0.0441'
[decimal]$r = $treasury10Y + $impliedErp
[decimal]$g = '0.0300'
[decimal]$inflation = '0.0200'
[decimal]$shares = '4894.629865'
[decimal]$excessAssets = '13975'

# Latest reported operating balance sheet, August 2, 2026.
[decimal]$openingOperatingCash = '10000'
[decimal]$openingNwc = [decimal](13707 + 4523 + 9968 - 4000 - 1506 - 13080)
[decimal]$openingPpe = '3144'
[decimal]$latestReportedIntangibles = '26325'
# The Q3 filing scheduled $2,008 of amortization for the remainder of FY2026,
# which ended before the valuation date. Remove it from the modeled opening
# intangible balance so no pre-valuation amortization is counted as a receipt.
[decimal]$openingIntangibles = $latestReportedIntangibles - [decimal]2008
[decimal]$openingGoodwill = '97801'
[decimal]$openingOtherNetLongTerm = [decimal](8705 - 10453)
[decimal]$openingDebt = '59419'
[decimal]$openingEquity = '99690'
[decimal]$latestReportedInvestedCapital = $openingOperatingCash + $openingNwc + $openingPpe + $latestReportedIntangibles + $openingGoodwill + $openingOtherNetLongTerm
[decimal]$openingInvestedCapital = $openingOperatingCash + $openingNwc + $openingPpe + $openingIntangibles + $openingGoodwill + $openingOtherNetLongTerm
[decimal]$L = $openingDebt / $latestReportedInvestedCapital

if ($latestReportedInvestedCapital -ne [decimal]145134) { throw 'Latest reported invested capital does not reconcile.' }
if ([math]::Abs([double]($r - [decimal]'0.0927')) -gt 0.000000001) { throw 'Hurdle rate does not reconcile.' }

$periodEnds = @(1..10 | ForEach-Object { $valuationDate.AddYears($_).ToString('yyyy-MM-dd') })
$taxRates = DA '0.160,0.165,0.170,0.180,0.190,0.200,0.205,0.210,0.210,0.210'
$interestRates = DA '0.050,0.050,0.051,0.052,0.053,0.053,0.053,0.053,0.053,0.053'
$sbcRates = DA '0.080,0.075,0.070,0.065,0.060,0.058,0.056,0.054,0.052,0.050'
# Q3 filing schedule for FY2027-FY2030, followed by a judgmental allocation of
# its disclosed $3,339 million 'thereafter' amount. Sums to $24,317 after the
# pre-valuation $2,008 million remainder-of-FY2026 amount.
$amortizationSchedule = DA '6980,5833,4686,3479,1000,700,500,400,300,439'
if (($amortizationSchedule | Measure-Object -Sum).Sum -ne $openingIntangibles) { throw 'Amortization schedule does not reconcile.' }

$outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Integrated Platform'; Probability=[decimal]'0.30';
        Ai=DA '118000,210000,270000,320000,355000,380000,400000,416000,428000,440000';
        NonAi=DA '18000,18500,19000,19600,20200,20800,21400,22000,22700,23400';
        Software=DA '36000,39000,42000,45000,48000,51000,54000,57000,60000,63000';
        Gross=DA '0.690,0.670,0.660,0.660,0.670,0.680,0.690,0.690,0.700,0.700';
        Ebit=DA '0.500,0.520,0.540,0.550,0.550,0.550,0.540,0.530,0.520,0.510';
        OwnerMargin=DA '0.310,0.330,0.360,0.380,0.380,0.370,0.360,0.350,0.340,0.340';
        Capex=DA '0.015,0.018,0.022,0.025,0.027,0.029,0.031,0.033,0.035,0.037';
        Nwc=DA '0.130,0.140,0.135,0.130,0.120,0.110,0.100,0.090,0.085,0.080';
        P2Customers=4; P2NextGen=3; P9Ship=4; P10Ship=4; P10NextGen=2; SoftwareOwned5=1; SoftwareOwned10=1; DefaultYear=0; RestructureYear=0; SpecialLossYear=0; SpecialLoss=[decimal]0
    },
    [pscustomobject]@{
        Id='O2'; Name='Silicon Platform'; Probability=[decimal]'0.16';
        Ai=DA '118000,195000,250000,285000,310000,330000,345000,356000,364000,372000';
        NonAi=DA '18000,18500,19000,19600,20200,20800,21400,22000,22700,23400';
        Software=DA '35000,32000,29000,27000,26000,25500,25000,24500,24000,23500';
        Gross=DA '0.680,0.660,0.650,0.640,0.640,0.640,0.640,0.640,0.640,0.640';
        Ebit=DA '0.490,0.500,0.500,0.490,0.470,0.450,0.430,0.410,0.400,0.390';
        OwnerMargin=DA '0.280,0.300,0.320,0.320,0.310,0.310,0.300,0.290,0.290,0.290';
        Capex=DA '0.015,0.018,0.021,0.023,0.024,0.026,0.028,0.030,0.032,0.034';
        Nwc=DA '0.130,0.140,0.130,0.120,0.110,0.100,0.090,0.080,0.075,0.070';
        P2Customers=4; P2NextGen=3; P9Ship=4; P10Ship=4; P10NextGen=2; SoftwareOwned5=1; SoftwareOwned10=1; DefaultYear=0; RestructureYear=0; SpecialLossYear=0; SpecialLoss=[decimal]0
    },
    [pscustomobject]@{
        Id='O3'; Name='Delayed Integration'; Probability=[decimal]'0.04';
        Ai=DA '88000,135000,195000,250000,300000,335000,360000,377000,390000,402000';
        NonAi=DA '18000,18500,19000,19600,20200,20800,21400,22000,22700,23400';
        Software=DA '36000,39000,42000,45000,48000,51000,54000,57000,60000,63000';
        Gross=DA '0.700,0.680,0.660,0.660,0.670,0.680,0.690,0.690,0.700,0.700';
        Ebit=DA '0.430,0.460,0.500,0.530,0.540,0.540,0.530,0.520,0.510,0.500';
        OwnerMargin=DA '0.240,0.270,0.310,0.340,0.350,0.350,0.350,0.340,0.340,0.340';
        Capex=DA '0.016,0.018,0.022,0.026,0.029,0.031,0.033,0.035,0.037,0.039';
        Nwc=DA '0.120,0.140,0.145,0.140,0.130,0.120,0.110,0.100,0.090,0.080';
        P2Customers=3; P2NextGen=2; P9Ship=3; P10Ship=3; P10NextGen=2; SoftwareOwned5=1; SoftwareOwned10=1; DefaultYear=0; RestructureYear=0; SpecialLossYear=0; SpecialLoss=[decimal]0
    },
    [pscustomobject]@{
        Id='O4'; Name='Delayed Silicon'; Probability=[decimal]'0.02';
        Ai=DA '82000,130000,180000,225000,260000,285000,300000,310000,318000,326000';
        NonAi=DA '18000,18500,19000,19600,20200,20800,21400,22000,22700,23400';
        Software=DA '34000,31000,28000,26000,24000,23000,22000,21500,21000,20500';
        Gross=DA '0.680,0.660,0.640,0.630,0.630,0.630,0.630,0.630,0.630,0.630';
        Ebit=DA '0.400,0.430,0.470,0.470,0.450,0.430,0.410,0.400,0.390,0.380';
        OwnerMargin=DA '0.210,0.240,0.280,0.310,0.310,0.310,0.300,0.300,0.290,0.290';
        Capex=DA '0.015,0.017,0.021,0.024,0.026,0.028,0.030,0.032,0.034,0.036';
        Nwc=DA '0.120,0.135,0.140,0.130,0.120,0.110,0.100,0.090,0.080,0.070';
        P2Customers=3; P2NextGen=2; P9Ship=3; P10Ship=3; P10NextGen=2; SoftwareOwned5=1; SoftwareOwned10=1; DefaultYear=0; RestructureYear=0; SpecialLossYear=0; SpecialLoss=[decimal]0
    },
    [pscustomobject]@{
        Id='O5'; Name='Transient Platform'; Probability=[decimal]'0.09';
        Ai=DA '118000,200000,250000,270000,245000,215000,185000,170000,176000,181000';
        NonAi=DA '18000,18500,19000,19600,20200,20800,21400,22000,22700,23400';
        Software=DA '36000,39000,42000,45000,48000,51000,54000,57000,60000,63000';
        Gross=DA '0.690,0.670,0.660,0.660,0.670,0.680,0.690,0.700,0.700,0.700';
        Ebit=DA '0.490,0.510,0.530,0.540,0.530,0.510,0.490,0.480,0.470,0.460';
        OwnerMargin=DA '0.290,0.320,0.340,0.350,0.340,0.320,0.310,0.300,0.300,0.300';
        Capex=DA '0.015,0.018,0.022,0.025,0.025,0.024,0.023,0.023,0.024,0.025';
        Nwc=DA '0.130,0.140,0.135,0.130,0.120,0.110,0.100,0.090,0.080,0.075';
        P2Customers=4; P2NextGen=3; P9Ship=2; P10Ship=2; P10NextGen=1; SoftwareOwned5=1; SoftwareOwned10=1; DefaultYear=0; RestructureYear=0; SpecialLossYear=0; SpecialLoss=[decimal]0
    },
    [pscustomobject]@{
        Id='O6'; Name='Concentration Fade'; Probability=[decimal]'0.05';
        Ai=DA '115000,170000,210000,230000,205000,175000,145000,120000,118000,120000';
        NonAi=DA '18000,18500,19000,19600,20200,20800,21400,22000,22700,23400';
        Software=DA '34000,31000,28000,26000,24000,23000,22000,21000,20000,19000';
        Gross=DA '0.680,0.660,0.650,0.640,0.630,0.620,0.620,0.620,0.620,0.620';
        Ebit=DA '0.470,0.480,0.470,0.440,0.410,0.380,0.350,0.330,0.320,0.310';
        OwnerMargin=DA '0.270,0.300,0.270,0.250,0.240,0.230,0.220,0.220,0.220,0.220';
        Capex=DA '0.014,0.017,0.021,0.023,0.022,0.020,0.019,0.019,0.020,0.021';
        Nwc=DA '0.130,0.140,0.130,0.120,0.110,0.100,0.090,0.080,0.070,0.065';
        P2Customers=4; P2NextGen=3; P9Ship=2; P10Ship=2; P10NextGen=1; SoftwareOwned5=1; SoftwareOwned10=1; DefaultYear=0; RestructureYear=0; SpecialLossYear=0; SpecialLoss=[decimal]0
    },
    [pscustomobject]@{
        Id='O7'; Name='Software Ballast'; Probability=[decimal]'0.15';
        Ai=DA '80000,120000,110000,100000,90000,82000,76000,72000,73000,75000';
        NonAi=DA '18000,18500,19000,19600,20200,20800,21400,22000,22700,23400';
        Software=DA '36000,39000,42000,45000,48000,51000,54000,57000,60000,63000';
        Gross=DA '0.710,0.720,0.730,0.740,0.750,0.750,0.750,0.750,0.750,0.750';
        Ebit=DA '0.420,0.450,0.480,0.500,0.500,0.490,0.480,0.470,0.460,0.450';
        OwnerMargin=DA '0.240,0.280,0.310,0.330,0.330,0.310,0.300,0.300,0.290,0.290';
        Capex=DA '0.013,0.015,0.017,0.018,0.019,0.020,0.021,0.022,0.023,0.024';
        Nwc=DA '0.120,0.125,0.120,0.110,0.100,0.090,0.080,0.070,0.065,0.060';
        P2Customers=3; P2NextGen=2; P9Ship=2; P10Ship=2; P10NextGen=1; SoftwareOwned5=1; SoftwareOwned10=1; DefaultYear=0; RestructureYear=0; SpecialLossYear=0; SpecialLoss=[decimal]0
    },
    [pscustomobject]@{
        Id='O8'; Name='Dual Erosion'; Probability=[decimal]'0.11';
        Ai=DA '70000,100000,85000,70000,58000,50000,46000,44000,45000,47000';
        NonAi=DA '17000,17500,18000,18500,19000,19500,20000,20700,21400,22100';
        Software=DA '33000,30000,27000,25000,23000,22000,21000,20000,19000,18500';
        Gross=DA '0.680,0.670,0.660,0.650,0.640,0.630,0.630,0.630,0.630,0.630';
        Ebit=DA '0.350,0.360,0.340,0.320,0.310,0.300,0.290,0.280,0.280,0.280';
        OwnerMargin=DA '0.180,0.220,0.220,0.240,0.250,0.240,0.230,0.230,0.230,0.230';
        Capex=DA '0.012,0.014,0.016,0.017,0.018,0.019,0.020,0.021,0.022,0.023';
        Nwc=DA '0.120,0.125,0.115,0.100,0.090,0.080,0.070,0.060,0.055,0.050';
        P2Customers=2; P2NextGen=1; P9Ship=1; P10Ship=1; P10NextGen=0; SoftwareOwned5=1; SoftwareOwned10=1; DefaultYear=0; RestructureYear=0; SpecialLossYear=0; SpecialLoss=[decimal]0
    },
    [pscustomobject]@{
        Id='O9'; Name='Financing Loss'; Probability=[decimal]'0.07';
        Ai=DA '110000,165000,90000,80000,85000,95000,105000,115000,125000,132000';
        NonAi=DA '18000,18500,19000,19600,20200,20800,21400,22000,22700,23400';
        Software=DA '35000,37000,39000,41000,43000,45000,47000,49000,51000,53000';
        Gross=DA '0.680,0.650,0.500,0.600,0.630,0.650,0.660,0.670,0.680,0.680';
        Ebit=DA '0.470,0.490,0.350,0.380,0.410,0.430,0.440,0.440,0.440,0.440';
        OwnerMargin=DA '0.300,0.310,0.040,0.200,0.240,0.260,0.270,0.280,0.280,0.280';
        Capex=DA '0.015,0.018,0.020,0.016,0.017,0.018,0.019,0.020,0.021,0.022';
        Nwc=DA '0.130,0.140,0.100,0.090,0.085,0.080,0.075,0.070,0.065,0.060';
        P2Customers=4; P2NextGen=3; P9Ship=2; P10Ship=2; P10NextGen=1; SoftwareOwned5=1; SoftwareOwned10=1; DefaultYear=3; RestructureYear=0; SpecialLossYear=3; SpecialLoss=[decimal]53000
    },
    [pscustomobject]@{
        Id='O10'; Name='Corporate Restructuring'; Probability=[decimal]'0.01';
        Ai=DA '60000,50000,0,0,0,0,0,0,0,0';
        NonAi=DA '17000,16000,0,0,0,0,0,0,0,0';
        Software=DA '33000,28000,0,0,0,0,0,0,0,0';
        Gross=DA '0.600,0.450,0,0,0,0,0,0,0,0';
        Ebit=DA '0.200,-0.200,0,0,0,0,0,0,0,0';
        OwnerMargin=DA '0.120,-0.500,0,0,0,0,0,0,0,0';
        Capex=DA '0.010,0.005,0,0,0,0,0,0,0,0';
        Nwc=DA '0.120,0.050,0,0,0,0,0,0,0,0';
        P2Customers=2; P2NextGen=1; P9Ship=0; P10Ship=0; P10NextGen=0; SoftwareOwned5=0; SoftwareOwned10=0; DefaultYear=0; RestructureYear=2; SpecialLossYear=2; SpecialLoss=[decimal]50000
    }
)

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    1..$Period | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    return $factor
}

function Invoke-Model($Outcome, [decimal]$DiscountRate, [bool]$NoBorrowing, [bool]$HoldP5Ratios) {
    [decimal]$nwcOpen = $openingNwc
    [decimal]$ppeOpen = $openingPpe
    [decimal]$intangOpen = $openingIntangibles
    [decimal]$debtOpen = $openingDebt
    [decimal]$pv = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        [decimal]$ai = $Outcome.Ai[$i]
        [decimal]$nonAi = $Outcome.NonAi[$i]
        [decimal]$software = $Outcome.Software[$i]
        [decimal]$revenue = $ai + $nonAi + $software

        [int]$ratioIndex = if ($HoldP5Ratios -and $period -gt 5) { 4 } else { $i }
        [decimal]$grossRate = $Outcome.Gross[$ratioIndex]
        [decimal]$ebitRate = $Outcome.Ebit[$ratioIndex]
        [decimal]$capexRate = $Outcome.Capex[$ratioIndex]
        [decimal]$nwcRate = $Outcome.Nwc[$ratioIndex]
        [decimal]$ownerMargin = $Outcome.OwnerMargin[$ratioIndex]
        [decimal]$taxRate = if ($HoldP5Ratios -and $period -gt 5) { $taxRates[4] } else { $taxRates[$i] }
        [decimal]$sbcRate = if ($HoldP5Ratios -and $period -gt 5) { $sbcRates[4] } else { $sbcRates[$i] }

        if ($Outcome.RestructureYear -gt 0 -and $period -gt $Outcome.RestructureYear) {
            $rows += [pscustomobject]@{ Period=$period; End=$periodEnds[$i]; Ai=0; NonAi=0; Software=0; Revenue=0; GrossProfit=0; Ebit=0; Interest=0; SpecialLoss=0; Pretax=0; Tax=0; NetIncome=0; Sbc=0; DA=0; Capex=0; Nwc=0; WCInvestment=0; OtherReinvestment=0; NetInvestment=0; NetBorrowing=0; OwnerCash=0; Ppe=0; Intangibles=0; Debt=0; InvestedCapital=0; GrossRate=0; EbitRate=0; CapexRate=0; NwcRate=0; TaxRate=0 }
            continue
        }

        [decimal]$grossProfit = $revenue * $grossRate
        [decimal]$interest = $debtOpen * $interestRates[$i]
        [decimal]$specialLoss = if ($period -eq $Outcome.SpecialLossYear) { $Outcome.SpecialLoss } else { [decimal]0 }
        [decimal]$sbc = $revenue * $sbcRate
        [decimal]$capex = $revenue * $capexRate
        [decimal]$depreciation = ($ppeOpen * [decimal]'0.20') + ($capex * [decimal]'0.05')
        if ($depreciation -gt ($ppeOpen + $capex)) { $depreciation = $ppeOpen + $capex }
        [decimal]$amortization = $amortizationSchedule[$i]
        if ($amortization -gt $intangOpen) { $amortization = $intangOpen }
        [decimal]$da = $depreciation + $amortization
        [decimal]$nwcClose = $revenue * $nwcRate
        [decimal]$wcInvestment = $nwcClose - $nwcOpen
        [decimal]$otherReinvestment = 0
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$baseNetBorrowing = $L * $netInvestment
        [decimal]$netBorrowing = if ($NoBorrowing) { [decimal]0 } else { $baseNetBorrowing }

        # O1-O9 use the central owner-cash margin selected inside the ranges fixed
        # in the weigh stage. Solve the GAAP EBIT needed to produce that bridge.
        # O10 is instead valued on its restructuring mechanism and uses its direct
        # operating-loss schedule.
        [decimal]$ebit = 0
        if ($Outcome.Id -ne 'O10') {
            [decimal]$targetOwnerCash = $revenue * $ownerMargin
            [decimal]$bridgeBeforeNi = $da - $capex - $wcInvestment - $otherReinvestment + $baseNetBorrowing
            [decimal]$requiredNi = $targetOwnerCash - $bridgeBeforeNi
            [decimal]$requiredPretax = if ($requiredNi -gt 0) { $requiredNi / ([decimal]1 - $taxRate) } else { $requiredNi }
            $ebit = $requiredPretax + $interest + $specialLoss
            $ebitRate = if ($revenue -ne 0) { $ebit / $revenue } else { [decimal]0 }
        } else {
            $ebit = $revenue * $ebitRate
        }
        if ($ebit -gt $grossProfit) { throw "$($Outcome.Id) period $period EBIT exceeds gross profit." }
        [decimal]$pretax = $ebit - $interest - $specialLoss
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        [decimal]$ppeClose = $ppeOpen + $capex - $depreciation
        [decimal]$intangClose = $intangOpen - $amortization
        [decimal]$debtClose = $debtOpen + $netBorrowing
        [decimal]$investedCapital = $openingOperatingCash + $nwcClose + $ppeClose + $intangClose + $openingGoodwill + $openingOtherNetLongTerm

        # Once O10 triggers, common receives no period-trigger distribution; limited
        # liability means it does not fund the restructuring deficit after control is lost.
        [decimal]$receiptForValuation = if ($Outcome.RestructureYear -gt 0 -and $period -ge $Outcome.RestructureYear) { [decimal]0 } else { $ownerCash }
        [decimal]$df = Get-DiscountFactor $DiscountRate $period
        $pv += $receiptForValuation / $df

        $rows += [pscustomobject]@{ Period=$period; End=$periodEnds[$i]; Ai=$ai; NonAi=$nonAi; Software=$software; Revenue=$revenue; GrossProfit=$grossProfit; Ebit=$ebit; Interest=$interest; SpecialLoss=$specialLoss; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; Sbc=$sbc; DA=$da; Capex=$capex; Nwc=$nwcClose; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Ppe=$ppeClose; Intangibles=$intangClose; Debt=$debtClose; InvestedCapital=$investedCapital; GrossRate=$grossRate; EbitRate=$ebitRate; CapexRate=$capexRate; NwcRate=$nwcRate; TaxRate=$taxRate }

        $nwcOpen = $nwcClose
        $ppeOpen = $ppeClose
        $intangOpen = $intangClose
        $debtOpen = $debtClose
    }

    [decimal]$terminalValue = 0
    $terminal = $null
    if ($Outcome.RestructureYear -eq 0) {
        $p10 = $rows[9]
        [decimal]$revenue11 = $p10.Revenue * ([decimal]1 + $g)
        [decimal]$ebit11 = $revenue11 * $p10.EbitRate
        [decimal]$interest11 = $p10.Debt * $interestRates[9]
        [decimal]$pretax11 = $ebit11 - $interest11
        [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $p10.TaxRate } else { [decimal]0 }
        [decimal]$netIncome11 = $pretax11 - $tax11
        [decimal]$capex11 = $revenue11 * $p10.CapexRate
        [decimal]$depreciation11 = ($p10.Ppe * [decimal]'0.20') + ($capex11 * [decimal]'0.05')
        if ($depreciation11 -gt ($p10.Ppe + $capex11)) { $depreciation11 = $p10.Ppe + $capex11 }
        [decimal]$da11 = $depreciation11
        [decimal]$nwc11 = $revenue11 * $p10.NwcRate
        [decimal]$wcInvestment11 = $nwc11 - $p10.Nwc
        [decimal]$otherReinvestment11 = 0
        [decimal]$netInvestment11 = $capex11 - $da11 + $wcInvestment11 + $otherReinvestment11
        [decimal]$netBorrowing11 = if ($NoBorrowing) { [decimal]0 } else { $L * $netInvestment11 }
        [decimal]$ownerCash11 = $netIncome11 + $da11 - $capex11 - $wcInvestment11 - $otherReinvestment11 + $netBorrowing11
        $terminalValue = $ownerCash11 / ($DiscountRate - $g)
        [decimal]$df10 = Get-DiscountFactor $DiscountRate 10
        $pv += $terminalValue / $df10

        [decimal]$ppe11 = $p10.Ppe + $capex11 - $depreciation11
        [decimal]$ic11 = $openingOperatingCash + $nwc11 + $ppe11 + $p10.Intangibles + $openingGoodwill + $openingOtherNetLongTerm
        [decimal]$nopat10 = $p10.Ebit * ([decimal]1 - $p10.TaxRate)
        [decimal]$nopat11 = $ebit11 * ([decimal]1 - $p10.TaxRate)
        [decimal]$reinvestmentRate = if ($nopat11 -ne 0) { $netInvestment11 / $nopat11 } else { [decimal]0 }
        [decimal]$impliedRonic = if ($reinvestmentRate -ne 0) { $g / $reinvestmentRate } else { [decimal]0 }
        [decimal]$balanceRonic = if (($ic11 - $p10.InvestedCapital) -ne 0) { ($nopat11 - $nopat10) / ($ic11 - $p10.InvestedCapital) } else { [decimal]0 }

        [decimal]$overallRoic = if ($ic11 -ne 0) { $nopat11 / $ic11 } else { [decimal]0 }
        $terminal = [pscustomobject]@{ Revenue=$revenue11; Ebit=$ebit11; Margin=$p10.EbitRate; DA=$da11; Capex=$capex11; Nwc=$nwc11; WCInvestment=$wcInvestment11; OtherReinvestment=$otherReinvestment11; NetInvestment=$netInvestment11; NetBorrowing=$netBorrowing11; OwnerCash=$ownerCash11; TV=$terminalValue; InvestedCapital=$ic11; Nopat=$nopat11; ReinvestmentRate=$reinvestmentRate; ImpliedRonic=$impliedRonic; BalanceRonic=$balanceRonic; OverallRoic=$overallRoic }
    }

    [decimal]$equityValueUnfloored = $pv + $excessAssets
    [decimal]$equityValue = if ($equityValueUnfloored -gt 0) { $equityValueUnfloored } else { [decimal]0 }
    [decimal]$perShare = $equityValue / $shares
    return [pscustomobject]@{ Rows=$rows; Terminal=$terminal; PvFuture=$pv; EquityUnfloored=$equityValueUnfloored; Equity=$equityValue; PerShare=$perShare; TerminalValue=$terminalValue }
}

$results = @{}
foreach ($o in $outcomes) {
    $base = Invoke-Model $o $r $false $false
    $noBorrow = Invoke-Model $o $r $true $false
    $lowRate = Invoke-Model $o ($r - [decimal]'0.0100') $false $false
    $highRate = Invoke-Model $o ($r + [decimal]'0.0100') $false $false
    $holdP5 = Invoke-Model $o $r $false $true
    $results[$o.Id] = [pscustomobject]@{ Base=$base; NoBorrow=$noBorrow; LowRate=$lowRate; HighRate=$highRate; HoldP5=$holdP5 }
}

[decimal]$probabilitySum = 0
[decimal]$weightedValue = 0
foreach ($o in $outcomes) {
    $probabilitySum += $o.Probability
    $weightedValue += $o.Probability * $results[$o.Id].Base.PerShare
}
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) { throw 'Outcome probabilities do not sum to one.' }

# Validate each operating path against the partition tests.
foreach ($o in $outcomes | Where-Object { $_.Id -notin @('O9','O10') }) {
    [decimal]$peakP2P5 = @($o.Ai[1],$o.Ai[2],$o.Ai[3],$o.Ai[4]) | Measure-Object -Maximum | Select-Object -ExpandProperty Maximum
    [bool]$p2Pass = ($o.Ai[1] -ge 150000 -and $o.P2Customers -ge 4 -and $o.P2NextGen -ge 3)
    [bool]$p10Pass = ($o.P9Ship -ge 3 -and $o.P10Ship -ge 3 -and $o.P10NextGen -ge 2 -and $o.Ai[9] -ge ([decimal]'0.75' * $peakP2P5))
    [decimal]$deflator5 = Get-DiscountFactor $inflation 5
    [decimal]$deflator10 = Get-DiscountFactor $inflation 10
    [bool]$softwarePass = (($o.Software[4] / $deflator5) -ge 30000 -and ($o.Software[9] / $deflator10) -ge 30000 -and $o.SoftwareOwned5 -eq 1 -and $o.SoftwareOwned10 -eq 1)
    $expected = if ($p2Pass -and $p10Pass -and $softwarePass) { 'O1' } elseif ($p2Pass -and $p10Pass -and -not $softwarePass) { 'O2' } elseif (-not $p2Pass -and $p10Pass -and $softwarePass) { 'O3' } elseif (-not $p2Pass -and $p10Pass -and -not $softwarePass) { 'O4' } elseif ($p2Pass -and -not $p10Pass -and $softwarePass) { 'O5' } elseif ($p2Pass -and -not $p10Pass -and -not $softwarePass) { 'O6' } elseif (-not $p2Pass -and -not $p10Pass -and $softwarePass) { 'O7' } else { 'O8' }
    if ($expected -ne $o.Id) { throw "$($o.Id) forecast maps to $expected under the partition tests." }
}

Write-Output ('Known arithmetic check: 2 + 3 = {0}' -f $known)
Write-Output ('r = {0:P4} + {1:P4} = {2:P4}' -f $treasury10Y,$impliedErp,$r)
Write-Output ('Latest reported invested capital = {0:N0}; modeled opening IC after scheduled pre-valuation amortization = {1:N0}; L = {2:N12}' -f $latestReportedInvestedCapital,$openingInvestedCapital,$L)
Write-Output ('Probability sum = {0:N12}; weighted per-share value = ${1:N2}' -f $probabilitySum,$weightedValue)
Write-Output ''

foreach ($o in $outcomes) {
    $m = $results[$o.Id].Base
    Write-Output ('## {0} {1}' -f $o.Id,$o.Name)
    Write-Output ('Value/share=${0:N2}; no-borrowing=${1:N2}; r-100bp=${2:N2}; r+100bp=${3:N2}; hold-P5-ratios=${4:N2}; unfloored equity=${5:N0}' -f $m.PerShare,$results[$o.Id].NoBorrow.PerShare,$results[$o.Id].LowRate.PerShare,$results[$o.Id].HighRate.PerShare,$results[$o.Id].HoldP5.PerShare,$m.EquityUnfloored)
    Write-Output 'P | End | AI | Non-AI semi | Software | Revenue | Gross profit | EBIT | Interest | Special loss | Tax | Common NI | D&A | Capex | WC invest | Net borrow | Owner cash | Debt | IC'
    foreach ($row in $m.Rows) {
        Write-Output ('{0}|{1}|{2:N0}|{3:N0}|{4:N0}|{5:N0}|{6:N0}|{7:N0}|{8:N0}|{9:N0}|{10:N0}|{11:N0}|{12:N0}|{13:N0}|{14:N0}|{15:N0}|{16:N0}|{17:N0}|{18:N0}' -f $row.Period,$row.End,$row.Ai,$row.NonAi,$row.Software,$row.Revenue,$row.GrossProfit,$row.Ebit,$row.Interest,$row.SpecialLoss,$row.Tax,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.NetBorrowing,$row.OwnerCash,$row.Debt,$row.InvestedCapital)
    }
    if ($null -ne $m.Terminal) {
        $t = $m.Terminal
        Write-Output ('Terminal: revenue={0:N0}; EBIT={1:N0}; margin={2:P2}; D&A={3:N0}; capex={4:N0}; WC invest={5:N0}; net investment={6:N0}; net borrowing={7:N0}; owner cash={8:N0}; TV={9:N0}; reinvestment rate={10:P2}; g/reinvestment={11:P2}; balance RONIC={12:P2}; overall ROIC={13:P2}' -f $t.Revenue,$t.Ebit,$t.Margin,$t.DA,$t.Capex,$t.WCInvestment,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash,$t.TV,$t.ReinvestmentRate,$t.ImpliedRonic,$t.BalanceRonic,$t.OverallRoic)
    }
    Write-Output ''
}

Write-Output 'Outcome table'
Write-Output 'ID | Name | Probability | Per-share value'
foreach ($o in $outcomes) {
    Write-Output ('{0} | {1} | {2:P2} | ${3:N2}' -f $o.Id,$o.Name,$o.Probability,$results[$o.Id].Base.PerShare)
}
Write-Output ('Weighted | Scenario value | 100.00% | ${0:N2}' -f $weightedValue)

Write-Output ''
Write-Output 'Period-1 comparison inputs and forecasts'
[decimal]$q3RevenueAnnualized = [decimal]29591 * [decimal]4
[decimal]$q3AdjustedGaapOpMargin = ([decimal]15955 + [decimal]115) / [decimal]29591
[decimal]$q3CapexAnnualized = [decimal]532 * [decimal]4
[decimal]$q3DaAnnualized = ([decimal](6047 - 4005) + [decimal](484 - 313)) * [decimal]4
[decimal]$q3GaapTaxRate = [decimal]2187 / [decimal]15275
[decimal]$q4GuidanceAnnualized = [decimal]34800 * [decimal]4
[decimal]$fy27ComponentTarget = [decimal]115000 + ([decimal]8700 * [decimal]4) + (([decimal]20839 - [decimal]16700) * [decimal]4)
Write-Output ('Q3 annualized: revenue={0:N0}; adjusted GAAP op margin={1:P2}; capex={2:N0}; D&A={3:N0}; GAAP tax={4:P2}' -f $q3RevenueAnnualized,$q3AdjustedGaapOpMargin,$q3CapexAnnualized,$q3DaAnnualized,$q3GaapTaxRate)
Write-Output ('Q4 revenue guidance annualized={0:N0}; Q4 non-GAAP op margin=66.00%; management tax indication=16.00%; FY27 component target={1:N0}' -f $q4GuidanceAnnualized,$fy27ComponentTarget)
Write-Output 'ID | Revenue | EBIT margin | Owner-cash margin | Capex | D&A | Tax rate | vs guidance | vs Q3 run rate | vs FY27 component target'
foreach ($o in $outcomes) {
    $p1 = $results[$o.Id].Base.Rows[0]
    [decimal]$ownerMarginP1 = if ($p1.Revenue -ne 0) { $p1.OwnerCash / $p1.Revenue } else { [decimal]0 }
    Write-Output ('{0} | {1:N0} | {2:P2} | {3:P2} | {4:N0} | {5:N0} | {6:P2} | {7:P2} | {8:P2} | {9:P2}' -f $o.Id,$p1.Revenue,$p1.EbitRate,$ownerMarginP1,$p1.Capex,$p1.DA,$p1.TaxRate,(($p1.Revenue/$q4GuidanceAnnualized)-1),(($p1.Revenue/$q3RevenueAnnualized)-1),(($p1.Revenue/$fy27ComponentTarget)-1))
}

Write-Output ''
Write-Output 'Partition forecast checks'
Write-Output 'ID | Priority flags P1-P10 | P2 AI | P2 customers | P2 next-gen | P2 pass | P9/P10 ship | P10 next-gen | P10/peak | AI durable | P5 real software | P10 real software | Software pass | Assigned'
foreach ($o in $outcomes) {
    [string]$priority = if ($o.RestructureYear -gt 0) { "O10 at P$($o.RestructureYear)" } elseif ($o.DefaultYear -gt 0) { "O9 at P$($o.DefaultYear)" } else { 'none' }
    [decimal]$peakP2P5 = @($o.Ai[1],$o.Ai[2],$o.Ai[3],$o.Ai[4]) | Measure-Object -Maximum | Select-Object -ExpandProperty Maximum
    [decimal]$peakRatio = if ($peakP2P5 -ne 0) { $o.Ai[9] / $peakP2P5 } else { [decimal]0 }
    [bool]$p2Pass = ($o.Ai[1] -ge 150000 -and $o.P2Customers -ge 4 -and $o.P2NextGen -ge 3)
    [bool]$p10Pass = ($o.P9Ship -ge 3 -and $o.P10Ship -ge 3 -and $o.P10NextGen -ge 2 -and $peakRatio -ge [decimal]'0.75')
    [decimal]$realSoftware5 = $o.Software[4] / (Get-DiscountFactor $inflation 5)
    [decimal]$realSoftware10 = $o.Software[9] / (Get-DiscountFactor $inflation 10)
    [bool]$softwarePass = ($realSoftware5 -ge 30000 -and $realSoftware10 -ge 30000 -and $o.SoftwareOwned5 -eq 1 -and $o.SoftwareOwned10 -eq 1)
    [string]$assigned = if ($o.RestructureYear -gt 0) { 'O10' } elseif ($o.DefaultYear -gt 0) { 'O9' } elseif ($p2Pass -and $p10Pass -and $softwarePass) { 'O1' } elseif ($p2Pass -and $p10Pass -and -not $softwarePass) { 'O2' } elseif (-not $p2Pass -and $p10Pass -and $softwarePass) { 'O3' } elseif (-not $p2Pass -and $p10Pass -and -not $softwarePass) { 'O4' } elseif ($p2Pass -and -not $p10Pass -and $softwarePass) { 'O5' } elseif ($p2Pass -and -not $p10Pass -and -not $softwarePass) { 'O6' } elseif (-not $p2Pass -and -not $p10Pass -and $softwarePass) { 'O7' } else { 'O8' }
    Write-Output ('{0} | {1} | {2:N0} | {3} | {4} | {5} | {6}/{7} | {8} | {9:P2} | {10} | {11:N0} | {12:N0} | {13} | {14}' -f $o.Id,$priority,$o.Ai[1],$o.P2Customers,$o.P2NextGen,[int]$p2Pass,$o.P9Ship,$o.P10Ship,$o.P10NextGen,$peakRatio,[int]$p10Pass,$realSoftware5,$realSoftware10,[int]$softwarePass,$assigned)
}
