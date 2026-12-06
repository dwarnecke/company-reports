# TSLA model-stage DCF
# Units: USD millions except per-share amounts and operating drivers as labelled.
# The script uses decimal arithmetic for every model calculation and repeated
# decimal multiplication for discount factors.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-value test required by the analytical policy: 100 * 1.10 * 1.10 = 121.
[decimal]$testFactor = 1
1..2 | ForEach-Object { $testFactor = $testFactor * [decimal]1.10 }
if (([decimal]100 * $testFactor) -ne [decimal]121) { throw 'Decimal arithmetic test failed.' }

function A([string]$values) {
    return @($values.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

# Common constants.
[decimal]$treasury10Y = [decimal]0.0498       # 2026-11-10 Treasury par yield
[decimal]$impliedERP = [decimal]0.0441        # 2026-11-01 Damodaran TTM adjusted-payout ERP
[decimal]$r = $treasury10Y + $impliedERP
[decimal]$g = [decimal]0.0300
[decimal]$shares = [decimal]3541
[decimal]$excessAssets = [decimal]39043

# 2026-09-30 operating balance-sheet reconstruction.
[decimal]$totalAssets = [decimal]157517
[decimal]$totalLiabilities = [decimal]67628
[decimal]$financialDebt = [decimal]5968       # China WC facility 5,966 + recourse debt 2
[decimal]$assetBackedDebt = [decimal]3316     # Auto ABS 2,665 + energy ABS 651; operating funding
[decimal]$financeLeases = [decimal]256        # operating asset funding in this model
[decimal]$operatingAssets = $totalAssets - $excessAssets
[decimal]$operatingLiabilities = $totalLiabilities - $financialDebt
[decimal]$openingInvestedCapital = $operatingAssets - $operatingLiabilities
[decimal]$L = $financialDebt / $openingInvestedCapital

[decimal]$openingPPandE = [decimal](4047 + 4453 + 50591 + 6555)
[decimal]$openingNWC = [decimal](4636 + 14092 + 6227 - 17239 - 17205 - 4661)
[decimal]$openingOtherOperatingCapital = $openingInvestedCapital - $openingPPandE - $openingNWC
[decimal]$openingDebt = $financialDebt
[decimal]$wcInvestmentRate = [decimal]0.02    # investment per incremental revenue dollar
[decimal]$nciRevenueRate = [decimal]0.0005    # embedded noncontrolling claim

# Latest-quarter clean annualized run rates. Tesla recorded $786m of tariff
# refunds against cost and $339m owed to energy customers against revenue, so
# the net one-off operating-income benefit was $447m.
[decimal]$q3ReportedRevenue = [decimal]28046
[decimal]$q3CustomerRefundRevenueReduction = [decimal]339
[decimal]$q3ReportedOperatingIncome = [decimal]718
[decimal]$q3TariffRefundCostBenefit = [decimal](526+260)
[decimal]$q3CleanRevenueAnnualized = ($q3ReportedRevenue + $q3CustomerRefundRevenueReduction) * [decimal]4
[decimal]$q3CleanOperatingIncomeAnnualized = ($q3ReportedOperatingIncome - ($q3TariffRefundCostBenefit-$q3CustomerRefundRevenueReduction)) * [decimal]4
[decimal]$q3CleanOperatingMargin = $q3CleanOperatingIncomeAnnualized / $q3CleanRevenueAnnualized
[decimal]$q3CapexAnnualized = ([decimal]13014-[decimal]8280)*[decimal]4
[decimal]$q3DAAnnualized = ([decimal]5061-[decimal]3209)*[decimal]4

# Normalized TTM return on opening operating capital: reported TTM operating
# income, plus Q4-2025 restructuring, less the Q3-2026 net tariff benefit.
[decimal]$ttmReportedOperatingIncome = [decimal]4355+[decimal]2057-[decimal]2946
[decimal]$ttmNormalizedOperatingIncome = $ttmReportedOperatingIncome+[decimal]162-[decimal]447
[decimal]$ttmNormalizedNOPAT = $ttmNormalizedOperatingIncome*([decimal]1-[decimal]0.25)
[decimal]$ttmNormalizedROIC = $ttmNormalizedNOPAT/$openingInvestedCapital

$periodEnds = @(
    '2027-11-11','2028-11-11','2029-11-11','2030-11-11','2031-11-11',
    '2032-11-11','2033-11-11','2034-11-11','2035-11-11','2036-11-11'
)
[int[]]$period1ComponentDays = @(50,90,91,92,42) # 2026-11-12 through 2027-11-11
$period1ComponentLabels = @('Remainder Q4-26','Q1-27','Q2-27','Q3-27','First 42 days Q4-27')
[decimal]$q4CapexGuidanceFloor = [decimal]20000-[decimal]13014
[decimal]$postValuationQ4CapexFloor = $q4CapexGuidanceFloor*[decimal]50/[decimal]92

function New-Path {
    param(
        [string]$ID, [string]$Name, [decimal]$Probability,
        [string]$Deliveries, [string]$AutoRevenuePerVehicle,
        [string]$ServicesRevenue, [string]$EnergyGWh, [string]$EnergyRevenuePerGWh,
        [string]$AutonomyMilesBn, [string]$AutonomyRevenuePerMile,
        [string]$RobotUnitsK, [string]$RobotASPThousands,
        [string]$OperatingMargin, [string]$DARatio, [string]$CapexRatio,
        [string]$SBCRatio
    )
    [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability
        Deliveries=A $Deliveries; AutoRPV=A $AutoRevenuePerVehicle
        Services=A $ServicesRevenue; EnergyGWh=A $EnergyGWh; EnergyRevGWh=A $EnergyRevenuePerGWh
        AutonomyMiles=A $AutonomyMilesBn; AutonomyPrice=A $AutonomyRevenuePerMile
        RobotUnits=A $RobotUnitsK; RobotASP=A $RobotASPThousands
        OpMargin=A $OperatingMargin; DARatio=A $DARatio; CapexRatio=A $CapexRatio; SBCRatio=A $SBCRatio
    }
}

# O1 uses O5's Tesla operating path. It is intentionally transaction-neutral:
# no SpaceX financials, merger ratio or signed terms were available at valuation date.
$O1 = New-Path 'O1' 'SpaceX combination' ([decimal]0.15) `
 '1.80,1.85,1.90,1.95,2.00,2.10,2.20,2.30,2.40,2.50' `
 '42.8,42.5,42.2,42.0,41.8,41.5,41.2,40.8,40.4,40.0' `
 '17500,19000,20500,22200,24000,26000,28000,30000,32000,34000' `
 '62,80,100,120,145,170,195,220,245,270' `
 '235,230,225,220,212,205,198,191,185,180' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.025,0.040,0.055,0.070,0.085,0.095,0.100,0.100,0.095,0.090' `
 '0.070,0.075,0.075,0.070,0.065,0.060,0.055,0.052,0.050,0.050' `
 '0.180,0.150,0.125,0.100,0.085,0.075,0.070,0.068,0.070,0.071' `
 '0.040,0.040,0.035,0.030,0.028,0.025,0.023,0.021,0.020,0.020'

$O2 = New-Path 'O2' 'Autonomy network' ([decimal]0.23) `
 '1.85,2.00,2.20,2.40,2.55,2.65,2.75,2.85,2.95,3.00' `
 '43.0,42.8,42.5,42.2,41.8,41.4,41.0,40.5,40.0,39.5' `
 '18500,21000,24000,27000,30000,33000,36000,39000,42000,44000' `
 '60,72,85,100,118,136,155,175,195,210' `
 '235,230,225,220,213,207,201,195,190,185' `
 '0.4,2,6,15,30,50,75,100,125,136' `
 '0.85,0.82,0.80,0.78,0.76,0.74,0.73,0.72,0.71,0.70' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.025,0.050,0.090,0.130,0.170,0.200,0.210,0.200,0.185,0.170' `
 '0.070,0.080,0.085,0.080,0.070,0.060,0.052,0.048,0.047,0.047' `
 '0.180,0.160,0.140,0.120,0.105,0.090,0.080,0.075,0.080,0.087' `
 '0.040,0.040,0.035,0.030,0.027,0.024,0.022,0.020,0.020,0.020'

$O3 = New-Path 'O3' 'Robot labor' ([decimal]0.05) `
 '1.82,1.95,2.10,2.25,2.40,2.55,2.70,2.80,2.90,3.00' `
 '42.8,42.5,42.2,41.9,41.6,41.3,41.0,40.7,40.3,40.0' `
 '18000,20000,22000,24500,27000,30000,33000,36000,39000,42000' `
 '60,72,85,100,118,138,158,178,198,218' `
 '235,230,225,220,214,208,202,196,190,185' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '10,75,250,600,1200,2000,3000,4000,5000,5500' `
 '30,29,28,27,26,25,24,23,22,21' `
 '0.020,0.030,0.055,0.090,0.130,0.160,0.170,0.160,0.145,0.130' `
 '0.070,0.080,0.080,0.075,0.070,0.060,0.052,0.049,0.048,0.048' `
 '0.180,0.160,0.140,0.120,0.105,0.090,0.080,0.075,0.078,0.079' `
 '0.040,0.040,0.035,0.030,0.027,0.024,0.022,0.020,0.020,0.020'

$O4 = New-Path 'O4' 'Vehicle revival' ([decimal]0.17) `
 '2.00,2.30,2.70,3.10,3.50,3.90,4.30,4.60,4.90,5.10' `
 '43.0,42.5,42.0,41.5,41.0,40.6,40.2,39.8,39.4,39.0' `
 '17800,19500,21500,24000,27000,30000,33500,37000,40500,43500' `
 '58,68,80,92,105,120,135,150,165,178' `
 '235,230,225,220,214,208,202,196,190,185' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.035,0.050,0.065,0.080,0.095,0.105,0.105,0.100,0.092,0.085' `
 '0.070,0.075,0.075,0.070,0.065,0.060,0.055,0.050,0.048,0.048' `
 '0.150,0.130,0.110,0.095,0.080,0.070,0.065,0.064,0.066,0.068' `
 '0.040,0.040,0.035,0.030,0.027,0.024,0.022,0.020,0.020,0.020'

$O5 = New-Path 'O5' 'Energy engine' ([decimal]0.25) `
 '1.80,1.85,1.90,1.95,2.00,2.10,2.20,2.30,2.40,2.50' `
 '42.8,42.5,42.2,42.0,41.8,41.5,41.2,40.8,40.4,40.0' `
 '17500,19000,20500,22200,24000,26000,28000,30000,32000,34000' `
 '62,80,100,120,145,170,195,220,245,270' `
 '235,230,225,220,212,205,198,191,185,180' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.025,0.040,0.055,0.070,0.085,0.095,0.100,0.100,0.095,0.090' `
 '0.070,0.075,0.075,0.070,0.065,0.060,0.055,0.052,0.050,0.050' `
 '0.180,0.150,0.125,0.100,0.085,0.075,0.070,0.068,0.070,0.071' `
 '0.040,0.040,0.035,0.030,0.028,0.025,0.023,0.021,0.020,0.020'

$O6 = New-Path 'O6' 'Commodity squeeze' ([decimal]0.12) `
 '1.60,1.45,1.40,1.45,1.55,1.65,1.75,1.85,1.95,2.03' `
 '40.0,38.5,37.5,37.0,36.8,36.7,36.5,36.3,36.2,36.0' `
 '16000,15500,15500,16000,16800,17800,19000,20200,21500,22500' `
 '55,58,62,68,75,82,90,98,106,113' `
 '225,215,205,198,192,188,184,180,177,175' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '-0.030,-0.020,-0.010,0.000,0.010,0.020,0.0275,0.0325,0.0325,0.030' `
 '0.070,0.075,0.075,0.070,0.065,0.060,0.055,0.050,0.045,0.043' `
 '0.160,0.120,0.090,0.075,0.065,0.060,0.055,0.052,0.050,0.050' `
 '0.040,0.040,0.035,0.030,0.027,0.024,0.022,0.020,0.020,0.020'

$operatingOutcomes = @($O1,$O2,$O3,$O4,$O5,$O6)

function Get-DiscountFactor([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    return $factor
}

function Invoke-OperatingDCF {
    param([pscustomobject]$Path, [decimal]$Rate=$r, [decimal]$BorrowingShare=$L)

    [decimal]$priorRevenue = [decimal]103570
    [decimal]$ppe = $openingPPandE
    [decimal]$nwc = $openingNWC
    [decimal]$debt = $openingDebt
    [decimal]$pvOwnerCash = 0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [decimal]$autoRevenue = $Path.Deliveries[$i] * $Path.AutoRPV[$i] * [decimal]1000
        [decimal]$energyRevenue = $Path.EnergyGWh[$i] * $Path.EnergyRevGWh[$i]
        [decimal]$autonomyRevenue = $Path.AutonomyMiles[$i] * $Path.AutonomyPrice[$i] * [decimal]1000
        [decimal]$robotRevenue = $Path.RobotUnits[$i] * $Path.RobotASP[$i]
        [decimal]$revenue = $autoRevenue + $Path.Services[$i] + $energyRevenue + $autonomyRevenue + $robotRevenue
        [decimal]$operatingIncome = $revenue * $Path.OpMargin[$i]
        # Opening China working-capital debt bears 2.01%-2.11%; it matures in
        # 2027. Period 2 uses 4.5% on refinancing and later periods use 5.0%,
        # within Tesla's filed debt and facility ranges.
        [decimal]$interestRate = if ($i -eq 0) { [decimal]0.021 } elseif ($i -eq 1) { [decimal]0.045 } else { [decimal]0.050 }
        [decimal]$interest = $debt * $interestRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * [decimal]0.25 } else { [decimal]0 }
        [decimal]$nci = if ($pretax -gt 0) { $revenue * $nciRevenueRate } else { [decimal]0 }
        [decimal]$commonNI = $pretax - $tax - $nci
        [decimal]$da = $revenue * $Path.DARatio[$i]
        [decimal]$capex = $revenue * $Path.CapexRatio[$i]
        [decimal]$wcInvestment = ($revenue - $priorRevenue) * $wcInvestmentRate
        [decimal]$otherReinvestment = 0
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $BorrowingShare * $netInvestment
        [decimal]$ownerCash = $commonNI + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$discountFactor = Get-DiscountFactor $Rate ($i+1)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvOwnerCash += $pv

        $ppe = $ppe + $capex - $da
        $nwc = $nwc + $wcInvestment
        [decimal]$investedCapital = $ppe + $nwc + $openingOtherOperatingCapital
        $debt = $debt + $netBorrowing
        [decimal]$equityCapital = $investedCapital - $debt

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]
            DeliveriesM=$Path.Deliveries[$i]; EnergyGWh=$Path.EnergyGWh[$i]
            AutonomyMilesBn=$Path.AutonomyMiles[$i]; RobotUnitsK=$Path.RobotUnits[$i]
            AutoRevenue=$autoRevenue; ServicesRevenue=$Path.Services[$i]; EnergyRevenue=$energyRevenue
            AutonomyRevenue=$autonomyRevenue; RobotRevenue=$robotRevenue; Revenue=$revenue
            OperatingMargin=$Path.OpMargin[$i]; OperatingIncome=$operatingIncome
            Interest=$interest; Tax=$tax; NCI=$nci; CommonNI=$commonNI
            SBC=$revenue*$Path.SBCRatio[$i]; DA=$da; Capex=$capex; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            PPandE=$ppe; NWC=$nwc; OtherOperatingCapital=$openingOtherOperatingCapital
            InvestedCapital=$investedCapital; Debt=$debt; CommonInvestedEquity=$equityCapital; PV=$pv
        }
        $priorRevenue = $revenue
    }

    # Terminal cash flow is period 11, valued at the end of period 10. With no
    # structural moat surviving year 10, terminal RONIC is set equal to base r.
    $last = $rows[-1]
    [decimal]$terminalRevenue = $last.Revenue * ([decimal]1 + $g)
    [decimal]$terminalOperatingIncome = $terminalRevenue * $Path.OpMargin[9]
    [decimal]$terminalNOPAT = $terminalOperatingIncome * ([decimal]1 - [decimal]0.25)
    [decimal]$terminalReinvestmentRate = $g / $r
    [decimal]$terminalInvestment = $terminalNOPAT * $terminalReinvestmentRate
    [decimal]$terminalWCInvestment = ($terminalRevenue - $last.Revenue) * $wcInvestmentRate
    [decimal]$terminalDA = $terminalRevenue * $Path.DARatio[9]
    [decimal]$terminalCapex = $terminalDA + $terminalInvestment - $terminalWCInvestment
    [decimal]$terminalNetBorrowing = $BorrowingShare * $terminalInvestment
    [decimal]$terminalInterest = $last.Debt * [decimal]0.05
    [decimal]$terminalPretax = $terminalOperatingIncome - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * [decimal]0.25 } else { [decimal]0 }
    [decimal]$terminalNCI = if ($terminalPretax -gt 0) { $terminalRevenue * $nciRevenueRate } else { [decimal]0 }
    [decimal]$terminalNI = $terminalPretax - $terminalTax - $terminalNCI
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($Rate - $g)
    [decimal]$terminalPV = $terminalValue / (Get-DiscountFactor $Rate 10)
    [decimal]$equityValue = $pvOwnerCash + $terminalPV + $excessAssets
    [decimal]$perShareUnfloored = $equityValue / $shares
    [decimal]$perShare = if ($perShareUnfloored -lt 0) { [decimal]0 } else { $perShareUnfloored }
    # The terminal-year investment funds growth from period 11 to period 12;
    # compare that next NOPAT increment with the same investment.
    [decimal]$terminalNOPATPeriod12 = $terminalNOPAT * ([decimal]1 + $g)
    [decimal]$bsRONIC = (($terminalNOPATPeriod12 - $terminalNOPAT) / $terminalInvestment)

    [pscustomobject]@{
        ID=$Path.ID; Name=$Path.Name; Probability=$Path.Probability; Rows=$rows
        PVExplicit=$pvOwnerCash; TerminalRevenue=$terminalRevenue; TerminalOpMargin=$Path.OpMargin[9]
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWCInvestment=$terminalWCInvestment
        TerminalInvestment=$terminalInvestment; TerminalReinvestmentRate=$terminalReinvestmentRate
        TerminalRONIC=($g/$terminalReinvestmentRate); BalanceSheetRONIC=$bsRONIC
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$terminalPV
        EquityValue=$equityValue; PerShareUnfloored=$perShareUnfloored; PerShare=$perShare
    }
}

function Invoke-PreFadeSensitivity {
    param([pscustomobject]$BaseResult, [pscustomobject]$Path)
    # Periods 1-5 are the base path. Periods 6-10 hold period-5 revenue growth,
    # operating margin, D&A, capex and SBC ratios instead of fading them.
    [decimal]$rate = $r
    [decimal]$debt = $openingDebt
    [decimal]$priorRevenue = [decimal]103570
    [decimal]$pv = 0
    [decimal]$year4Revenue = $BaseResult.Rows[3].Revenue
    [decimal]$year5Revenue = $BaseResult.Rows[4].Revenue
    [decimal]$heldGrowth = ($year5Revenue / $year4Revenue) - [decimal]1
    [decimal]$revenue = 0
    [decimal]$ownerCash = 0

    for ($i=0; $i -lt 10; $i++) {
        if ($i -lt 5) { $revenue = $BaseResult.Rows[$i].Revenue }
        else { $revenue = $priorRevenue * ([decimal]1 + $heldGrowth) }
        [decimal]$opMargin = if ($i -lt 5) { $Path.OpMargin[$i] } else { $Path.OpMargin[4] }
        [decimal]$daRatio = if ($i -lt 5) { $Path.DARatio[$i] } else { $Path.DARatio[4] }
        [decimal]$capexRatio = if ($i -lt 5) { $Path.CapexRatio[$i] } else { $Path.CapexRatio[4] }
        [decimal]$opIncome = $revenue*$opMargin
        [decimal]$interestRate = if ($i -eq 0) { [decimal]0.021 } elseif ($i -eq 1) { [decimal]0.045 } else { [decimal]0.05 }
        [decimal]$interest = $debt*$interestRate
        [decimal]$pretax = $opIncome-$interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax*[decimal]0.25 } else { [decimal]0 }
        [decimal]$nci = if ($pretax -gt 0) { $revenue*$nciRevenueRate } else { [decimal]0 }
        [decimal]$ni = $pretax-$tax-$nci
        [decimal]$da = $revenue*$daRatio
        [decimal]$capex = $revenue*$capexRatio
        [decimal]$wcInv = ($revenue-$priorRevenue)*$wcInvestmentRate
        [decimal]$investment = $capex-$da+$wcInv
        [decimal]$borrow = $L*$investment
        $ownerCash = $ni+$da-$capex-$wcInv+$borrow
        $debt += $borrow
        $pv += $ownerCash/(Get-DiscountFactor $rate ($i+1))
        $priorRevenue=$revenue
    }
    [decimal]$terminalRevenue=$revenue*([decimal]1+$g)
    [decimal]$terminalOp=$terminalRevenue*$Path.OpMargin[4]
    [decimal]$terminalInterest=$debt*[decimal]0.05
    [decimal]$terminalPretax=$terminalOp-$terminalInterest
    [decimal]$terminalTax=if($terminalPretax -gt 0){$terminalPretax*[decimal]0.25}else{[decimal]0}
    [decimal]$terminalNCI=if($terminalPretax -gt 0){$terminalRevenue*$nciRevenueRate}else{[decimal]0}
    [decimal]$terminalNI=$terminalPretax-$terminalTax-$terminalNCI
    [decimal]$terminalDA=$terminalRevenue*$Path.DARatio[4]
    [decimal]$terminalCapex=$terminalRevenue*$Path.CapexRatio[4]
    [decimal]$terminalWC=($terminalRevenue-$revenue)*$wcInvestmentRate
    [decimal]$terminalInvestment=$terminalCapex-$terminalDA+$terminalWC
    [decimal]$terminalBorrow=$L*$terminalInvestment
    [decimal]$terminalOCF=$terminalNI+$terminalDA-$terminalCapex-$terminalWC+$terminalBorrow
    [decimal]$terminalValue=$terminalOCF/($rate-$g)
    [decimal]$value=$pv+($terminalValue/(Get-DiscountFactor $rate 10))+$excessAssets
    return $value/$shares
}

function Invoke-FundingRupture([switch]$ZeroBorrowing, [decimal]$Rate=$r) {
    [decimal[]]$revenues = A '85000,70000,50000'
    [decimal[]]$margins = A '-0.08,-0.15,-0.20'
    [decimal[]]$da = A '6000,5000,3500'
    [decimal[]]$capex = A '25000,15000,8000'
    [decimal[]]$wcInv = A '-371,-300,-400'
    [decimal[]]$scheduledRepayments = if ($ZeroBorrowing) { A '0,0,0' } else { A '-3000,-2000,-968' }
    [decimal]$debt=$openingDebt
    [decimal]$pv=0
    $rows=@()
    for($i=0;$i -lt 3;$i++){
        [decimal]$opIncome=$revenues[$i]*$margins[$i]
        [decimal]$interest=$debt*[decimal]0.05
        [decimal]$commonNI=$opIncome-$interest # no tax benefit and no NCI claim in loss years
        [decimal]$ownerCash=$commonNI+$da[$i]-$capex[$i]-$wcInv[$i]+$scheduledRepayments[$i]
        [decimal]$periodPV=$ownerCash/(Get-DiscountFactor $Rate ($i+1))
        $pv += $periodPV
        $debt += $scheduledRepayments[$i]
        $rows += [pscustomobject]@{Period=$i+1;EndDate=$periodEnds[$i];Revenue=$revenues[$i];OperatingMargin=$margins[$i];OperatingIncome=$opIncome;Interest=$interest;Tax=0;CommonNI=$commonNI;DA=$da[$i];Capex=$capex[$i];WCInvestment=$wcInv[$i];OtherReinvestment=0;NetBorrowing=$scheduledRepayments[$i];OwnerCash=$ownerCash;Debt=$debt;PV=$periodPV}
    }
    [decimal]$equityValue=$pv+$excessAssets # zero common recovery at end of period 3
    [decimal]$unfloored=$equityValue/$shares
    [decimal]$floor=if($unfloored -lt 0){[decimal]0}else{$unfloored}
    [pscustomobject]@{ID='O7';Name='Funding rupture';Probability=[decimal]0.03;Rows=$rows;PVExplicit=$pv;TerminalValue=0;PVTerminal=0;EquityValue=$equityValue;PerShareUnfloored=$unfloored;PerShare=$floor}
}

$results=@()
foreach($path in $operatingOutcomes){
    $base=Invoke-OperatingDCF $path
    $zero=Invoke-OperatingDCF $path $r ([decimal]0)
    $lowRate=Invoke-OperatingDCF $path ($r-[decimal]0.01) $L
    $highRate=Invoke-OperatingDCF $path ($r+[decimal]0.01) $L
    $prefade=Invoke-PreFadeSensitivity $base $path
    $results += [pscustomobject]@{Base=$base;ZeroBorrowing=$zero;LowRate=$lowRate;HighRate=$highRate;PreFadePerShare=$prefade}
}
$funding=Invoke-FundingRupture
$fundingZero=Invoke-FundingRupture -ZeroBorrowing
$fundingLowRate=Invoke-FundingRupture -Rate ($r-[decimal]0.01)
$fundingHighRate=Invoke-FundingRupture -Rate ($r+[decimal]0.01)

[decimal]$probabilitySum=($operatingOutcomes | ForEach-Object{$_.Probability}|Measure-Object -Sum).Sum+[decimal]0.03
if([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001){throw "Probability sum failed: $probabilitySum"}

[decimal]$weightedValue=0
foreach($result in $results){$weightedValue += $result.Base.Probability*$result.Base.PerShare}
$weightedValue += $funding.Probability*$funding.PerShare

Write-Output ('CONSTANTS r={0:P4} treasury={1:P4} ERP={2:P4} g={3:P2} shares={4:N0} excessAssets={5:N0} IC={6:N0} debt={7:N0} L={8:P4}' -f $r,$treasury10Y,$impliedERP,$g,$shares,$excessAssets,$openingInvestedCapital,$financialDebt,$L)
Write-Output ('OPENING_BS PP&E={0:N0} NWC={1:N0} otherOperatingCapital={2:N0} operatingAssets={3:N0} operatingLiabilities={4:N0} assetBackedOperatingFunding={5:N0} financeLeases={6:N0}' -f $openingPPandE,$openingNWC,$openingOtherOperatingCapital,$operatingAssets,$operatingLiabilities,$assetBackedDebt,$financeLeases)
Write-Output ('RUN_RATE cleanRevenue={0:N0} cleanOperatingIncome={1:N0} cleanMargin={2:P3} capex={3:N0} DA={4:N0} normalizedTTMROIC={5:P3}' -f $q3CleanRevenueAnnualized,$q3CleanOperatingIncomeAnnualized,$q3CleanOperatingMargin,$q3CapexAnnualized,$q3DAAnnualized,$ttmNormalizedROIC)
Write-Output ('P1_TIMING q4CapexGuidanceFloor={0:N1} postValuationQ4CapexFloor={1:N1}' -f $q4CapexGuidanceFloor,$postValuationQ4CapexFloor)

foreach($result in $results){
    $b=$result.Base
    Write-Output "`nOUTCOME $($b.ID) $($b.Name)"
    $b.Rows | Select-Object Period,EndDate,DeliveriesM,EnergyGWh,AutonomyMilesBn,RobotUnitsK,Revenue,OperatingMargin,OperatingIncome,Interest,Tax,CommonNI,SBC,DA,Capex,WCInvestment,NetBorrowing,OwnerCash,PPandE,NWC,InvestedCapital,Debt,CommonInvestedEquity,PV | Format-Table -AutoSize | Out-String -Width 320 | Write-Output
    Write-Output ('TERMINAL revenue={0:N1} opMargin={1:P2} DA={2:N1} capex={3:N1} WCinv={4:N1} reinvestment={5:N1} RR={6:P3} RONIC={7:P3} BS_RONIC={8:P3} ownerCash={9:N1} TV={10:N1} PVTV={11:N1}' -f $b.TerminalRevenue,$b.TerminalOpMargin,$b.TerminalDA,$b.TerminalCapex,$b.TerminalWCInvestment,$b.TerminalInvestment,$b.TerminalReinvestmentRate,$b.TerminalRONIC,$b.BalanceSheetRONIC,$b.TerminalOwnerCash,$b.TerminalValue,$b.PVTerminal)
    Write-Output ('VALUE explicitPV={0:N1} equity={1:N1} perShare={2:N2} zeroBorrow={3:N2} r-100bp={4:N2} r+100bp={5:N2} preFade={6:N2}' -f $b.PVExplicit,$b.EquityValue,$b.PerShare,$result.ZeroBorrowing.PerShare,$result.LowRate.PerShare,$result.HighRate.PerShare,$result.PreFadePerShare)
    [decimal]$remainingP1Capex=$b.Rows[0].Capex-$postValuationQ4CapexFloor
    for($j=0;$j -lt 5;$j++){
        [decimal]$componentRevenue=$b.Rows[0].Revenue*[decimal]$period1ComponentDays[$j]/[decimal]365
        [decimal]$componentCapex=if($j -eq 0){$postValuationQ4CapexFloor}else{$remainingP1Capex*[decimal]$period1ComponentDays[$j]/[decimal]315}
        Write-Output ('P1_COMPONENT {0} days={1} revenue={2:N1} capex={3:N1}' -f $period1ComponentLabels[$j],$period1ComponentDays[$j],$componentRevenue,$componentCapex)
    }
}

Write-Output "`nOUTCOME O7 Funding rupture"
$funding.Rows | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
Write-Output ('VALUE explicitPV={0:N1} equity={1:N1} unflooredPerShare={2:N2} reportedPerShare={3:N2} zeroBorrowUnfloored={4:N2} zeroBorrowReported={5:N2} lowRateUnfloored={6:N2} highRateUnfloored={7:N2}' -f $funding.PVExplicit,$funding.EquityValue,$funding.PerShareUnfloored,$funding.PerShare,$fundingZero.PerShareUnfloored,$fundingZero.PerShare,$fundingLowRate.PerShareUnfloored,$fundingHighRate.PerShareUnfloored)
[decimal]$fundingRemainingP1Capex=$funding.Rows[0].Capex-$postValuationQ4CapexFloor
for($j=0;$j -lt 5;$j++){
    [decimal]$componentRevenue=$funding.Rows[0].Revenue*[decimal]$period1ComponentDays[$j]/[decimal]365
    [decimal]$componentCapex=if($j -eq 0){$postValuationQ4CapexFloor}else{$fundingRemainingP1Capex*[decimal]$period1ComponentDays[$j]/[decimal]315}
    Write-Output ('P1_COMPONENT {0} days={1} revenue={2:N1} capex={3:N1}' -f $period1ComponentLabels[$j],$period1ComponentDays[$j],$componentRevenue,$componentCapex)
}
Write-Output ('WEIGHTED scenarioPerShare={0:N2}' -f $weightedValue)
