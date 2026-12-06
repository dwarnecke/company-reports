# PulteGroup (PHM) outcome DCF model at November 10, 2026.
# All money is USD millions except ASP (USD thousands) and per-share values.
# Inputs are stated here so a later stage can change one and rerun the model.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function DecArray([string]$Values) {
    return @($Values.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function F2([decimal]$Value) { return $Value.ToString('0.00') }
function F3([decimal]$Value) { return $Value.ToString('0.000') }
function Pct([decimal]$Value) { return ($Value * [decimal]100).ToString('0.00') + '%' }

$Known = [decimal]2 + [decimal]2
if ($Known -ne [decimal]4) { throw 'Decimal arithmetic test failed.' }

# Common constants.
$ValuationDate = [datetime]'2026-11-10'
$Treasury10Y = [decimal]'0.0488' # Treasury, Daily Par Yield Curve, 2026-11-09.
$ImpliedERP = [decimal]'0.0441'  # Damodaran, TTM adjusted-payout ERP, 2026-11-01.
$R = $Treasury10Y + $ImpliedERP
$G = [decimal]'0.0250'
$Shares = [decimal]'185.291754'
$ExcessAssets = [decimal]'369.902'
$OpeningEquity = [decimal]'13095.961'
$OpeningDebt = [decimal]'1808.896' # Homebuilding only; mortgage warehouse is operating.
$OpeningInvestedCapital = $OpeningEquity + $OpeningDebt - $ExcessAssets
$L = $OpeningDebt / $OpeningInvestedCapital

# Operating balance-sheet inputs at 2026-09-30.
$Inventory = [decimal]'14090.509'
$MortgageLoans = [decimal]'433.947'
$MortgageWarehouse = [decimal]'383.245'
$WarehouseFundedShare = $MortgageWarehouse / $MortgageLoans
$NetMortgageAsset = $MortgageLoans - $MortgageWarehouse
$UnconsolidatedInvestments = [decimal]'141.741'
$AccountsPayable = [decimal]'747.157'
$CustomerDeposits = [decimal]'515.886'
$OpeningNWC = $Inventory + $NetMortgageAsset + $UnconsolidatedInvestments - $AccountsPayable - $CustomerDeposits
$OpeningFixedOther = $OpeningInvestedCapital - $OpeningNWC

# Latest-quarter annualized regional operating bases. Revenue is Q3 2026 * 4,
# and closings are Q3 2026 * 4. ASP is derived rather than rounded.
$Regions = @('Northeast','Southeast','Florida','Midwest','Texas','West')
$BaseUnits = [ordered]@{
    Northeast = [decimal]'1452'; Southeast = [decimal]'5220'; Florida = [decimal]'7616'
    Midwest = [decimal]'4788'; Texas = [decimal]'3956'; West = [decimal]'4472'
}
$BaseRevenue = [ordered]@{
    Northeast = [decimal]'1018.292'; Southeast = [decimal]'2726.136'; Florida = [decimal]'4411.112'
    Midwest = [decimal]'2657.412'; Texas = [decimal]'1446.316'; West = [decimal]'3176.852'
}
$BaseTotalUnits = [decimal]'27504'
$BaseHomeRevenue = [decimal]'15436.120'
$BaseASP = $BaseHomeRevenue / $BaseTotalUnits * [decimal]1000
$Q3AnnualTotalRevenue = [decimal]'15895.384'
$Q3AnnualNetIncome = [decimal]'1902.908'
$Q3AnnualDA = [decimal]'106.764'
$Q3AnnualCapex = [decimal]'91.696'
$Q3TaxRate = [decimal]'0.239'

# Q4 2026 guidance midpoint and period-one splice weights.
$Q4GuideClosings = [decimal]'7250'
$Q4GuideASP = [decimal]'555' # USD thousands.
$FY2026GuideClosings = [decimal]'27250'
$FY2026GuideASP = [decimal]'555'
$FY2026GuideHomeRevenue = $FY2026GuideClosings * $FY2026GuideASP / [decimal]1000
$Q4GuideHomeRevenue = $Q4GuideClosings * $Q4GuideASP / [decimal]1000
$Q4GuideHomeGM = [decimal]'0.2425'
$FY26GuideClosings = [decimal]'27250'
$FY26GuideASP = [decimal]'555'
$FY26GuideHomeRevenue = $FY26GuideClosings * $FY26GuideASP / [decimal]1000
$FY26GuideHomeGM = [decimal]'0.2475'
$FY26GuideSGA = [decimal]'0.104'
$FY26GuideLandSpend = [decimal]'5300'
$FY26GuideOperatingCash = [decimal]'1000'
$Q4GuideTax = [decimal]'0.245'
$Q4DaysRemaining = [decimal]'51'
$Q4Days = [decimal]'92'
$NextCalendarDays = [decimal]'314'
$CalendarDays = [decimal]'365'

$InterestRatePath = DecArray '0.0580,0.0580,0.0580,0.0580,0.0600,0.0600,0.0600,0.0600,0.0600,0.0600'
$TaxRatePath = DecArray '0.245,0.245,0.245,0.245,0.245,0.245,0.245,0.245,0.245,0.245'
$DiscountFactors = @()
$Factor = [decimal]1
for ($i = 1; $i -le 10; $i++) {
    $Factor = $Factor * ([decimal]1 + $R)
    $DiscountFactors += $Factor
}

function New-OutcomeConfig {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$UnitGrowth, [decimal[]]$AspGrowth, [hashtable]$RegionAdjust,
        [decimal[]]$CoreGM, [decimal[]]$SGA, [decimal[]]$FSMargin,
        [decimal[]]$DARatio, [decimal[]]$CapexRatio, [decimal[]]$NWCRatio,
        [decimal[]]$OtherRatio, [decimal[]]$LandCharges, [decimal[]]$Claims,
        [decimal[]]$LandSpend, [decimal[]]$ActiveAdultShare, [decimal[]]$RelativeGrowth,
        [decimal[]]$RestructuringFlag, [decimal[]]$LenderShare
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; UnitGrowth=$UnitGrowth; AspGrowth=$AspGrowth
        RegionAdjust=$RegionAdjust; CoreGM=$CoreGM; SGA=$SGA; FSMargin=$FSMargin
        DARatio=$DARatio; CapexRatio=$CapexRatio; NWCRatio=$NWCRatio; OtherRatio=$OtherRatio
        LandCharges=$LandCharges; Claims=$Claims; LandSpend=$LandSpend
        ActiveAdultShare=$ActiveAdultShare; RelativeGrowth=$RelativeGrowth
        RestructuringFlag=$RestructuringFlag; LenderShare=$LenderShare
    }
}

$CommonLenderShare = @(1..10 | ForEach-Object { $L })
$Zeroes = DecArray '0,0,0,0,0,0,0,0,0,0'

$Configs = @(
    (New-OutcomeConfig -Id 'O1' -Name 'Adaptive through-cycle operation' -Probability ([decimal]'0.49') `
        -UnitGrowth (DecArray '0.01,-0.02,0.02,0.03,0.03,0.025,0.015,0.010,0.0075,0.005') `
        -AspGrowth (DecArray '0,-0.01,0.01,0.02,0.025,0.025,0.025,0.025,0.025,0.025') `
        -RegionAdjust @{Northeast=-.03;Southeast=-.01;Florida=.03;Midwest=.01;Texas=-.04;West=-.05} `
        -CoreGM (DecArray '0.260,0.258,0.259,0.261,0.262,0.256,0.250,0.244,0.238,0.232') `
        -SGA (DecArray '0.106,0.108,0.106,0.105,0.105,0.107,0.109,0.111,0.113,0.115') `
        -FSMargin (DecArray '0.38,0.37,0.38,0.39,0.39,0.37,0.35,0.33,0.31,0.30') `
        -DARatio (DecArray '0.0065,0.0065,0.0064,0.0063,0.0062,0.0061,0.0060,0.0060,0.0060,0.0060') `
        -CapexRatio (DecArray '0.0070,0.0068,0.0068,0.0067,0.0066,0.0065,0.0065,0.0065,0.0065,0.0065') `
        -NWCRatio (DecArray '0.815,0.800,0.800,0.805,0.810,0.825,0.845,0.870,0.900,0.930') `
        -OtherRatio (DecArray '0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010') `
        -LandCharges (DecArray '100,100,90,90,90,85,85,80,80,80') `
        -Claims $Zeroes -LandSpend (DecArray '4400,4200,4400,4600,4800,4900,5000,5100,5200,5300') `
        -ActiveAdultShare (DecArray '0.25,0.26,0.27,0.27,0.27,0.27,0.27,0.27,0.27,0.27') `
        -RelativeGrowth $Zeroes -RestructuringFlag $Zeroes -LenderShare $CommonLenderShare),

    (New-OutcomeConfig -Id 'O2' -Name 'Active-adult share capture' -Probability ([decimal]'0.20') `
        -UnitGrowth (DecArray '0.03,0.06,0.07,0.06,0.04,0.02,0,0,0,0') `
        -AspGrowth (DecArray '0.01,0.015,0.02,0.02,0.02,0.02,0.025,0.028,0.03,0.03') `
        -RegionAdjust @{Northeast=.005;Southeast=.005;Florida=.020;Midwest=.005;Texas=-.005;West=.010} `
        -CoreGM (DecArray '0.262,0.267,0.276,0.284,0.290,0.290,0.282,0.270,0.251,0.232') `
        -SGA (DecArray '0.105,0.103,0.100,0.098,0.097,0.097,0.101,0.106,0.111,0.115') `
        -FSMargin (DecArray '0.39,0.40,0.41,0.42,0.42,0.42,0.39,0.36,0.33,0.30') `
        -DARatio (DecArray '0.0070,0.0070,0.0069,0.0068,0.0067,0.0066,0.0064,0.0062,0.0061,0.0060') `
        -CapexRatio (DecArray '0.0085,0.0085,0.0082,0.0080,0.0078,0.0075,0.0072,0.0069,0.0067,0.0065') `
        -NWCRatio (DecArray '0.830,0.850,0.860,0.850,0.830,0.820,0.840,0.860,0.895,0.930') `
        -OtherRatio (DecArray '0.0020,0.0020,0.0020,0.0018,0.0015,0.0013,0.0012,0.0011,0.0010,0.0010') `
        -LandCharges (DecArray '90,85,85,80,80,80,80,80,80,80') `
        -Claims $Zeroes -LandSpend (DecArray '5600,6000,6200,6000,5800,5600,5400,5300,5300,5300') `
        -ActiveAdultShare (DecArray '0.26,0.29,0.31,0.33,0.35,0.36,0.36,0.36,0.36,0.36') `
        -RelativeGrowth (DecArray '0,1,1,1,1,1,1,1,1,1') -RestructuringFlag $Zeroes -LenderShare $CommonLenderShare),

    (New-OutcomeConfig -Id 'O3' -Name 'High-cost land reset' -Probability ([decimal]'0.24') `
        -UnitGrowth (DecArray '-0.08,-0.10,-0.05,0,0.02,0.04,0.04,0.035,0.01,0.005') `
        -AspGrowth (DecArray '-0.05,-0.04,-0.02,0,0.01,0.02,0.02,0.02,0.02,0.025') `
        -RegionAdjust @{Northeast=.01;Southeast=0;Florida=0;Midwest=.01;Texas=-.04;West=-.03} `
        -CoreGM (DecArray '0.225,0.215,0.210,0.220,0.232,0.240,0.246,0.246,0.239,0.232') `
        -SGA (DecArray '0.120,0.130,0.135,0.125,0.118,0.112,0.110,0.111,0.113,0.115') `
        -FSMargin (DecArray '0.30,0.27,0.25,0.28,0.31,0.34,0.35,0.34,0.32,0.30') `
        -DARatio (DecArray '0.0065,0.0065,0.0064,0.0063,0.0062,0.0061,0.0060,0.0060,0.0060,0.0060') `
        -CapexRatio (DecArray '0.0045,0.0040,0.0040,0.0045,0.0050,0.0055,0.0060,0.0062,0.0064,0.0065') `
        -NWCRatio (DecArray '0.780,0.700,0.680,0.690,0.720,0.760,0.800,0.845,0.885,0.930') `
        -OtherRatio (DecArray '0.0005,0.0003,0.0003,0.0005,0.0007,0.0008,0.0009,0.0010,0.0010,0.0010') `
        -LandCharges (DecArray '300,350,300,220,150,110,90,80,80,80') `
        -Claims $Zeroes -LandSpend (DecArray '4000,3600,3200,3300,3600,4000,4400,4700,5000,5300') `
        -ActiveAdultShare (DecArray '0.24,0.24,0.25,0.25,0.26,0.26,0.27,0.27,0.27,0.27') `
        -RelativeGrowth $Zeroes -RestructuringFlag $Zeroes -LenderShare $CommonLenderShare),

    (New-OutcomeConfig -Id 'O4' -Name 'Construction-claims disruption' -Probability ([decimal]'0.05') `
        -UnitGrowth (DecArray '0,-0.03,-0.04,0,0.02,0.03,0.03,0.02,0.01,0.005') `
        -AspGrowth (DecArray '0,0,-0.01,0,0.01,0.02,0.02,0.02,0.02,0.025') `
        -RegionAdjust @{Northeast=0;Southeast=0;Florida=0;Midwest=0;Texas=0;West=0} `
        -CoreGM (DecArray '0.260,0.258,0.257,0.258,0.259,0.254,0.249,0.243,0.237,0.232') `
        -SGA (DecArray '0.106,0.108,0.110,0.110,0.109,0.109,0.110,0.111,0.113,0.115') `
        -FSMargin (DecArray '0.38,0.37,0.36,0.36,0.37,0.36,0.35,0.33,0.31,0.30') `
        -DARatio (DecArray '0.0065,0.0065,0.0065,0.0064,0.0063,0.0062,0.0061,0.0060,0.0060,0.0060') `
        -CapexRatio (DecArray '0.0070,0.0070,0.0068,0.0068,0.0067,0.0066,0.0065,0.0065,0.0065,0.0065') `
        -NWCRatio (DecArray '0.810,0.800,0.790,0.790,0.800,0.815,0.840,0.860,0.895,0.930') `
        -OtherRatio (DecArray '0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010') `
        -LandCharges (DecArray '100,100,100,90,90,85,85,80,80,80') `
        -Claims (DecArray '150,250,300,150,50,0,0,0,0,0') -LandSpend (DecArray '4400,4200,4000,4100,4400,4600,4800,5000,5150,5300') `
        -ActiveAdultShare (DecArray '0.25,0.25,0.25,0.26,0.26,0.26,0.27,0.27,0.27,0.27') `
        -RelativeGrowth $Zeroes -RestructuringFlag $Zeroes -LenderShare $CommonLenderShare),

    (New-OutcomeConfig -Id 'O5' -Name 'Capital restructuring' -Probability ([decimal]'0.02') `
        -UnitGrowth (DecArray '-0.15,-0.25,-0.25,0,0,0,0,0,0,0') `
        -AspGrowth (DecArray '-0.08,-0.10,-0.10,0,0,0,0,0,0,0') `
        -RegionAdjust @{Northeast=0;Southeast=0;Florida=-.01;Midwest=0;Texas=-.04;West=-.04} `
        -CoreGM (DecArray '0.190,0.160,0.120,0,0,0,0,0,0,0') `
        -SGA (DecArray '0.150,0.180,0.220,0,0,0,0,0,0,0') `
        -FSMargin (DecArray '0.20,0.10,0,0,0,0,0,0,0,0') `
        -DARatio (DecArray '0.0065,0.0065,0.0065,0,0,0,0,0,0,0') `
        -CapexRatio (DecArray '0.0030,0.0020,0.0010,0,0,0,0,0,0,0') `
        -NWCRatio (DecArray '1.05,1.45,2.00,0,0,0,0,0,0,0') `
        -OtherRatio (DecArray '0,0,0,0,0,0,0,0,0,0') `
        -LandCharges (DecArray '500,700,900,0,0,0,0,0,0,0') `
        -Claims (DecArray '0,0,0,0,0,0,0,0,0,0') -LandSpend (DecArray '3000,1500,500,0,0,0,0,0,0,0') `
        -ActiveAdultShare (DecArray '0.23,0.22,0.20,0,0,0,0,0,0,0') `
        -RelativeGrowth $Zeroes -RestructuringFlag (DecArray '0,1,1,1,1,1,1,1,1,1') `
        -LenderShare $Zeroes)
)

function Get-OutcomeModel {
    param([pscustomobject]$Config, [switch]$HoldPreFade)

    $Rows = @()
    $StateUnits = @{}
    $StateASP = @{}
    foreach ($Region in $Regions) {
        $StateUnits[$Region] = $BaseUnits[$Region]
        $StateASP[$Region] = $BaseRevenue[$Region] / $BaseUnits[$Region] * [decimal]1000
    }

    $PrevNWC = $OpeningNWC
    $PrevFixedOther = $OpeningFixedOther
    $PrevDebt = $OpeningDebt
    $PrevIC = $OpeningInvestedCapital

    for ($t = 1; $t -le 10; $t++) {
        $i = $t - 1
        $PostEvent = ($Config.Id -eq 'O5' -and $t -ge 3)
        if ($PostEvent) {
            $Rows += [pscustomobject]@{
                Period=$t; EndDate=$ValuationDate.AddYears($t).ToString('yyyy-MM-dd'); Status='Post-restructuring'
                Closings=[decimal]0; ASP=[decimal]0; Northeast=[decimal]0; Southeast=[decimal]0; Florida=[decimal]0
                Midwest=[decimal]0; Texas=[decimal]0; West=[decimal]0; HomeRevenue=[decimal]0; LandRevenue=[decimal]0
                FSRevenue=[decimal]0; Revenue=[decimal]0; CoreGM=[decimal]0; HomeGM=[decimal]0; SGA=[decimal]0
                LandCharges=[decimal]0; Claims=[decimal]0; Interest=[decimal]0; Pretax=[decimal]0; Tax=[decimal]0
                NetIncome=[decimal]0; DA=[decimal]0; Capex=[decimal]0; NWC=[decimal]0; WCInvestment=[decimal]0
                OtherReinvestment=[decimal]0; NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCash=[decimal]0
                OwnerCashZeroBorrow=[decimal]0; OwnerCashMargin=[decimal]0; MortgageAsset=[decimal]0; WarehouseLiability=[decimal]0
                Debt=$PrevDebt; InvestedCapital=$PrevIC; DebtCapital=($PrevDebt/$PrevIC); LandSpend=[decimal]0
                ActiveAdultShare=[decimal]0; RelativeGrowth=[decimal]0; Restructuring=[decimal]1; NOPAT=[decimal]0
            }
            continue
        }

        $Fade = if ($t -le 5) { [decimal]1 } else { [decimal](10-$t) / [decimal]5 }
        if ($Fade -lt [decimal]0) { $Fade = [decimal]0 }
        $RegionPeriodRevenue = @{}
        $RegionPeriodUnits = @{}
        foreach ($Region in $Regions) {
            $OldUnits = [decimal]$StateUnits[$Region]
            $OldASP = [decimal]$StateASP[$Region]
            $Adj = [decimal]$Config.RegionAdjust[$Region] * $Fade
            $NewUnits = $OldUnits * ([decimal]1 + [decimal]$Config.UnitGrowth[$i] + $Adj)
            $NewASP = $OldASP * ([decimal]1 + [decimal]$Config.AspGrowth[$i])

            if ($t -eq 1) {
                $Share = [decimal]$BaseUnits[$Region] / $BaseTotalUnits
                $Q4Units = $Q4GuideClosings * $Share * $Q4DaysRemaining / $Q4Days
                $Q4RegionASP = $OldASP * ($Q4GuideASP / $BaseASP)
                $NextUnits = $NewUnits * $NextCalendarDays / $CalendarDays
                $RegionPeriodUnits[$Region] = $Q4Units + $NextUnits
                $RegionPeriodRevenue[$Region] = ($Q4Units * $Q4RegionASP + $NextUnits * $NewASP) / [decimal]1000
            } else {
                $OldPartUnits = $OldUnits * ($CalendarDays - $NextCalendarDays) / $CalendarDays
                $NewPartUnits = $NewUnits * $NextCalendarDays / $CalendarDays
                $RegionPeriodUnits[$Region] = $OldPartUnits + $NewPartUnits
                $RegionPeriodRevenue[$Region] = ($OldPartUnits * $OldASP + $NewPartUnits * $NewASP) / [decimal]1000
            }
            $StateUnits[$Region] = $NewUnits
            $StateASP[$Region] = $NewASP
        }

        $Closings = [decimal]0
        $HomeRevenue = [decimal]0
        foreach ($Region in $Regions) {
            $Closings += [decimal]$RegionPeriodUnits[$Region]
            $HomeRevenue += [decimal]$RegionPeriodRevenue[$Region]
        }
        $ASP = $HomeRevenue / $Closings * [decimal]1000
        $LandRevenue = $HomeRevenue * [decimal]'0.005'
        $FSRevenuePerClosing = [decimal]'0.015565' * ([decimal]1 + [decimal]'0.02' * [decimal]($t-1))
        if ($Config.Id -eq 'O2') { $FSRevenuePerClosing = $FSRevenuePerClosing * [decimal]'0.95' }
        $FSRevenue = $Closings * $FSRevenuePerClosing
        $Revenue = $HomeRevenue + $LandRevenue + $FSRevenue

        $CoreGM = [decimal]$Config.CoreGM[$i]
        $SGARatio = [decimal]$Config.SGA[$i]
        $FSMargin = [decimal]$Config.FSMargin[$i]
        $DARatio = [decimal]$Config.DARatio[$i]
        $CapexRatio = [decimal]$Config.CapexRatio[$i]
        $NWCRatio = [decimal]$Config.NWCRatio[$i]
        $OtherRatio = [decimal]$Config.OtherRatio[$i]
        if ($HoldPreFade -and $t -ge 6) {
            $CoreGM = [decimal]$Config.CoreGM[4]
            $SGARatio = [decimal]$Config.SGA[4]
            $FSMargin = [decimal]$Config.FSMargin[4]
            $DARatio = [decimal]$Config.DARatio[4]
            $CapexRatio = [decimal]$Config.CapexRatio[4]
            $NWCRatio = [decimal]$Config.NWCRatio[4]
            $OtherRatio = [decimal]$Config.OtherRatio[4]
        }

        $Interest = $PrevDebt * [decimal]$InterestRatePath[$i]
        $LandCharges = [decimal]$Config.LandCharges[$i]
        $Claims = [decimal]$Config.Claims[$i]
        $CoreHomeGrossProfit = $HomeRevenue * $CoreGM
        $LandGrossProfit = $LandRevenue * [decimal]'0.25'
        $SGA = $HomeRevenue * $SGARatio
        $FSPretax = $FSRevenue * $FSMargin
        $OperatingCashIncome = [decimal]'25' * ([decimal]1 + [decimal]'0.02' * [decimal]($t-1))
        $Pretax = $CoreHomeGrossProfit + $LandGrossProfit - $SGA + $FSPretax + $OperatingCashIncome - $LandCharges - $Claims - $Interest
        $TaxRate = [decimal]$TaxRatePath[$i]
        $Tax = if ($Pretax -gt [decimal]0) { $Pretax * $TaxRate } else { [decimal]0 }
        $NetIncome = $Pretax - $Tax
        $DA = $Revenue * $DARatio
        $Capex = $Revenue * $CapexRatio
        $NWC = $Revenue * $NWCRatio
        $WCInvestment = $NWC - $PrevNWC
        $OtherReinvestment = $Revenue * $OtherRatio
        $NetInvestment = $Capex - $DA + $WCInvestment + $OtherReinvestment
        $NetBorrowing = [decimal]$Config.LenderShare[$i] * $NetInvestment
        $OwnerCash = $NetIncome + $DA - $Capex - $WCInvestment - $OtherReinvestment + $NetBorrowing
        $OwnerCashZeroBorrow = $NetIncome + $DA - $Capex - $WCInvestment - $OtherReinvestment
        $FixedOther = $PrevFixedOther + $Capex - $DA + $OtherReinvestment
        $InvestedCapital = $NWC + $FixedOther
        $Debt = $PrevDebt + $NetBorrowing
        $DebtCapital = if ($InvestedCapital -ne [decimal]0) { $Debt / $InvestedCapital } else { [decimal]0 }
        $HomeGM = ($CoreHomeGrossProfit - $LandCharges - $Interest) / $HomeRevenue
        $OwnerCashMargin = $OwnerCash / $Revenue
        $MortgageAsset = $MortgageLoans * ($Closings / $BaseTotalUnits)
        $WarehouseLiability = $MortgageAsset * $WarehouseFundedShare
        $NOPAT = ($Pretax + $Interest) * ([decimal]1 - $TaxRate)

        $Rows += [pscustomobject]@{
            Period=$t; EndDate=$ValuationDate.AddYears($t).ToString('yyyy-MM-dd'); Status='Operating'
            Closings=$Closings; ASP=$ASP; Northeast=[decimal]$RegionPeriodRevenue.Northeast
            Southeast=[decimal]$RegionPeriodRevenue.Southeast; Florida=[decimal]$RegionPeriodRevenue.Florida
            Midwest=[decimal]$RegionPeriodRevenue.Midwest; Texas=[decimal]$RegionPeriodRevenue.Texas
            West=[decimal]$RegionPeriodRevenue.West; HomeRevenue=$HomeRevenue; LandRevenue=$LandRevenue
            FSRevenue=$FSRevenue; Revenue=$Revenue; CoreGM=$CoreGM; HomeGM=$HomeGM; SGA=$SGA
            LandCharges=$LandCharges; Claims=$Claims; Interest=$Interest; Pretax=$Pretax; Tax=$Tax
            NetIncome=$NetIncome; DA=$DA; Capex=$Capex; NWC=$NWC; WCInvestment=$WCInvestment
            OtherReinvestment=$OtherReinvestment; NetInvestment=$NetInvestment; NetBorrowing=$NetBorrowing
            OwnerCash=$OwnerCash; OwnerCashZeroBorrow=$OwnerCashZeroBorrow; OwnerCashMargin=$OwnerCashMargin
            MortgageAsset=$MortgageAsset; WarehouseLiability=$WarehouseLiability; Debt=$Debt
            InvestedCapital=$InvestedCapital; DebtCapital=$DebtCapital; LandSpend=[decimal]$Config.LandSpend[$i]
            ActiveAdultShare=[decimal]$Config.ActiveAdultShare[$i]; RelativeGrowth=[decimal]$Config.RelativeGrowth[$i]
            Restructuring=[decimal]$Config.RestructuringFlag[$i]; NOPAT=$NOPAT
        }
        $PrevNWC = $NWC
        $PrevFixedOther = $FixedOther
        $PrevDebt = $Debt
        $PrevIC = $InvestedCapital
    }

    if ($Config.Id -eq 'O5') {
        $Unfloored = [decimal]0
        for ($i=0; $i -lt 2; $i++) {
            $CapitalCall = if ($Rows[$i].OwnerCash -lt [decimal]0) { [decimal]$Rows[$i].OwnerCash } else { [decimal]0 }
            $Unfloored += $CapitalCall / [decimal]$DiscountFactors[$i]
        }
        $Unfloored += [decimal]0 / [decimal]$DiscountFactors[1]
        # Excess cash is consumed in the financing break and therefore has no
        # separate common recovery in O5.
        return [pscustomobject]@{
            Config=$Config; Rows=$Rows; Terminal=$null; PVFlows=$Unfloored; PVTerminal=[decimal]0
            EquityUnfloored=$Unfloored; EquityValue=[decimal]0; PerShare=[decimal]0; PerShareZeroBorrow=[decimal]0
            PerShareLowRate=[decimal]0; PerShareHighRate=[decimal]0; PerSharePreFade=[decimal]0
        }
    }

    $Last = $Rows[9]
    $TerminalRevenue = [decimal]$Last.Revenue * ([decimal]1 + $G)
    $TerminalHomeRevenue = [decimal]$Last.HomeRevenue * ([decimal]1 + $G)
    $TerminalClosings = [decimal]$Last.Closings * ([decimal]1 + [decimal]'0.005')
    $TerminalLandRevenue = $TerminalHomeRevenue * [decimal]'0.005'
    $TerminalFSRevenue = $TerminalRevenue - $TerminalHomeRevenue - $TerminalLandRevenue
    $TerminalInterest = [decimal]$Last.Debt * [decimal]'0.060'
    $TerminalLandCharges = [decimal]$Last.LandCharges * ([decimal]1 + $G)
    $TerminalCoreGP = $TerminalHomeRevenue * [decimal]$Last.CoreGM
    $TerminalSGA = $TerminalHomeRevenue * ([decimal]$Last.SGA/[decimal]$Last.HomeRevenue)
    $TerminalFSPretax = $TerminalFSRevenue * [decimal]'0.30'
    $TerminalOperatingCashIncome = [decimal]'25' * ([decimal]1 + [decimal]'0.02' * [decimal]10)
    $TerminalPretax = $TerminalCoreGP + $TerminalLandRevenue*[decimal]'0.25' - $TerminalSGA + $TerminalFSPretax + $TerminalOperatingCashIncome - $TerminalLandCharges - $TerminalInterest
    $TerminalTax = if ($TerminalPretax -gt [decimal]0) { $TerminalPretax * [decimal]'0.245' } else { [decimal]0 }
    $TerminalNI = $TerminalPretax - $TerminalTax
    $TerminalDA = $TerminalRevenue * ([decimal]$Last.DA/[decimal]$Last.Revenue)
    $TerminalCapex = $TerminalRevenue * ([decimal]$Last.Capex/[decimal]$Last.Revenue)
    $TerminalNWC = $TerminalRevenue * ([decimal]$Last.NWC/[decimal]$Last.Revenue)
    $TerminalWCI = $TerminalNWC - [decimal]$Last.NWC
    $TerminalNOPAT = ($TerminalPretax + $TerminalInterest) * ([decimal]1 - [decimal]'0.245')
    $RequiredNetInvestment = $TerminalNOPAT * $G / $R
    # With no structural moat, the terminal balance-sheet return also cannot
    # exceed r. This is the net investment needed to make NOPAT / average IC = r.
    $BalanceSheetNetInvestment = ([decimal]2 * $TerminalNOPAT / $R) - ([decimal]2 * [decimal]$Last.InvestedCapital)
    if (!$HoldPreFade -and $BalanceSheetNetInvestment -gt $RequiredNetInvestment) { $RequiredNetInvestment = $BalanceSheetNetInvestment }
    $TerminalOtherBase = $TerminalRevenue * ([decimal]$Last.OtherReinvestment/[decimal]$Last.Revenue)
    $TerminalOtherNeeded = $RequiredNetInvestment - ($TerminalCapex - $TerminalDA + $TerminalWCI)
    $TerminalOther = if ($TerminalOtherNeeded -gt $TerminalOtherBase) { $TerminalOtherNeeded } else { $TerminalOtherBase }
    $TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalWCI + $TerminalOther
    $TerminalNetBorrowing = $L * $TerminalNetInvestment
    $TerminalOwnerCash = $TerminalNI + $TerminalDA - $TerminalCapex - $TerminalWCI - $TerminalOther + $TerminalNetBorrowing
    $TerminalOwnerCashZeroBorrow = $TerminalNI + $TerminalDA - $TerminalCapex - $TerminalWCI - $TerminalOther
    $TerminalIC = [decimal]$Last.InvestedCapital + $TerminalNetInvestment
    $TerminalReinvestmentRate = $TerminalNetInvestment / $TerminalNOPAT
    $TerminalRONIC = $G / $TerminalReinvestmentRate
    $TerminalBSReturn = $TerminalNOPAT / (([decimal]$Last.InvestedCapital + $TerminalIC)/[decimal]2)

    function Get-Value([decimal]$Rate, [bool]$ZeroBorrow) {
        $df = [decimal]1
        $pv = [decimal]0
        for ($j=0; $j -lt 10; $j++) {
            $df = $df * ([decimal]1 + $Rate)
            $flow = if ($ZeroBorrow) { [decimal]$Rows[$j].OwnerCashZeroBorrow } else { [decimal]$Rows[$j].OwnerCash }
            $pv += $flow / $df
        }
        $termFlow = if ($ZeroBorrow) { $TerminalOwnerCashZeroBorrow } else { $TerminalOwnerCash }
        $tv = $termFlow / ($Rate - $G)
        $pvTv = $tv / $df
        $equity = $pv + $pvTv + $ExcessAssets
        return [pscustomobject]@{PVFlows=$pv; PVTerminal=$pvTv; Equity=$equity; PerShare=($equity/$Shares)}
    }

    $BaseValue = Get-Value -Rate $R -ZeroBorrow $false
    $ZeroBorrowValue = Get-Value -Rate $R -ZeroBorrow $true
    $LowRateValue = Get-Value -Rate ($R-[decimal]'0.01') -ZeroBorrow $false
    $HighRateValue = Get-Value -Rate ($R+[decimal]'0.01') -ZeroBorrow $false
    $Terminal = [pscustomobject]@{
        Revenue=$TerminalRevenue; HomeRevenue=$TerminalHomeRevenue; HomeGM=(($TerminalCoreGP-$TerminalLandCharges-$TerminalInterest)/$TerminalHomeRevenue)
        NetIncome=$TerminalNI; DA=$TerminalDA; Capex=$TerminalCapex; WCInvestment=$TerminalWCI
        OtherReinvestment=$TerminalOther; NetInvestment=$TerminalNetInvestment; NetBorrowing=$TerminalNetBorrowing
        OwnerCash=$TerminalOwnerCash; OwnerCashZeroBorrow=$TerminalOwnerCashZeroBorrow; NOPAT=$TerminalNOPAT
        ReinvestmentRate=$TerminalReinvestmentRate; RONIC=$TerminalRONIC; BSReturn=$TerminalBSReturn
        InvestedCapital=$TerminalIC
    }
    $FlooredEquity = if ($BaseValue.Equity -gt [decimal]0) { [decimal]$BaseValue.Equity } else { [decimal]0 }
    $FlooredPS = if ($BaseValue.PerShare -gt [decimal]0) { [decimal]$BaseValue.PerShare } else { [decimal]0 }
    $FlooredZeroBorrow = if ($ZeroBorrowValue.PerShare -gt [decimal]0) { [decimal]$ZeroBorrowValue.PerShare } else { [decimal]0 }
    $FlooredLow = if ($LowRateValue.PerShare -gt [decimal]0) { [decimal]$LowRateValue.PerShare } else { [decimal]0 }
    $FlooredHigh = if ($HighRateValue.PerShare -gt [decimal]0) { [decimal]$HighRateValue.PerShare } else { [decimal]0 }
    return [pscustomobject]@{
        Config=$Config; Rows=$Rows; Terminal=$Terminal; PVFlows=$BaseValue.PVFlows; PVTerminal=$BaseValue.PVTerminal
        EquityUnfloored=$BaseValue.Equity; EquityValue=$FlooredEquity
        PerShare=$FlooredPS; PerShareZeroBorrow=$FlooredZeroBorrow
        PerShareLowRate=$FlooredLow; PerShareHighRate=$FlooredHigh
        PerSharePreFade=[decimal]0
    }
}

$Models = @()
foreach ($Config in $Configs) {
    $Model = Get-OutcomeModel -Config $Config
    if ($Config.Id -ne 'O5') {
        $PreFade = Get-OutcomeModel -Config $Config -HoldPreFade
        $Model.PerSharePreFade = $PreFade.PerShare
    }
    $Models += $Model
}

# Partition-test calculations.
function Get-Rolling3([object[]]$Rows, [string]$Property, [int]$Index) {
    $Total = [decimal]0
    $Start = [math]::Max(0,$Index-2)
    for ($j=$Start; $j -le $Index; $j++) { $Total += [decimal]$Rows[$j].$Property }
    return $Total
}

function Get-PartitionRows([pscustomobject]$Model) {
    $Out = @()
    $Rows = $Model.Rows
    $PreviousLowGM = $false
    $PreviousLowOCF = $false
    $PreviousO2All = $false
    for ($i=0; $i -lt 10; $i++) {
        $Row = $Rows[$i]
        $Claims3 = Get-Rolling3 -Rows $Rows -Property 'Claims' -Index $i
        $Land3 = Get-Rolling3 -Rows $Rows -Property 'LandCharges' -Index $i
        $LowGMNow = ([decimal]$Row.HomeGM -le [decimal]'0.21' -and $Row.Status -eq 'Operating')
        $LowGM2 = ($LowGMNow -and $PreviousLowGM)
        $LowOCFNow = ([decimal]$Row.OwnerCashMargin -le [decimal]'0.03' -and $Row.Status -eq 'Operating')
        $LowOCF2 = ($LowOCFNow -and $PreviousLowOCF)
        $LandSpendCut = ([decimal]$Row.LandSpend -le [decimal]'3975' -and $Row.Status -eq 'Operating')
        $LandConditions = 0
        if ($Land3 -ge [decimal]'704.525') { $LandConditions++ }
        if ($LowGM2) { $LandConditions++ }
        if ($LandSpendCut) { $LandConditions++ }
        if ($LowOCF2) { $LandConditions++ }
        $O2All = ([decimal]$Row.ActiveAdultShare -ge [decimal]'0.30' -and [decimal]$Row.RelativeGrowth -eq [decimal]1 -and [decimal]$Row.OwnerCashMargin -ge [decimal]'0.08' -and [decimal]$Row.DebtCapital -le [decimal]'0.20')
        $O2Pass = ($O2All -and $PreviousO2All -and $Row.Period -ge 3)
        $O5Pass = ([decimal]$Row.Restructuring -eq [decimal]1)
        $O4Pass = (!$O5Pass -and $Claims3 -ge [decimal]'654.798')
        $O3Pass = (!$O5Pass -and !$O4Pass -and $LandConditions -ge 2)
        $O2PriorityPass = (!$O5Pass -and !$O4Pass -and !$O3Pass -and $O2Pass)
        $Assigned = if ($O5Pass) {'O5'} elseif ($O4Pass) {'O4'} elseif ($O3Pass) {'O3'} elseif ($O2PriorityPass) {'O2'} else {'Residual'}
        $Out += [pscustomobject]@{
            Period=$Row.Period; EndDate=$Row.EndDate; Restructuring=$Row.Restructuring; Claims3=$Claims3; O4Pass=[int]$O4Pass
            LandCharges3=$Land3; HomeGM=$Row.HomeGM; LandSpend=$Row.LandSpend; OwnerCashMargin=$Row.OwnerCashMargin
            LandConditions=$LandConditions; O3Pass=[int]$O3Pass; ActiveAdult=$Row.ActiveAdultShare
            RelativeGrowth=$Row.RelativeGrowth; DebtCapital=$Row.DebtCapital; O2All=[int]$O2All; O2Pass=[int]$O2PriorityPass
            Assigned=$Assigned
        }
        $PreviousLowGM = $LowGMNow
        $PreviousLowOCF = $LowOCFNow
        $PreviousO2All = $O2All
    }
    return $Out
}

$WeightedValue = [decimal]0
foreach ($Model in $Models) { $WeightedValue += [decimal]$Model.Config.Probability * [decimal]$Model.PerShare }

Write-Output "DECIMAL TEST: 2 + 2 = $Known"
Write-Output "CONSTANTS: Treasury=$(Pct $Treasury10Y); ERP=$(Pct $ImpliedERP); r=$(Pct $R); g=$(Pct $G); shares=$(F3 $Shares); excess=$(F3 $ExcessAssets); invested capital=$(F3 $OpeningInvestedCapital); debt=$(F3 $OpeningDebt); L=$(Pct $L); opening NWC=$(F3 $OpeningNWC); warehouse funded=$(Pct $WarehouseFundedShare)"
Write-Output ''

foreach ($Model in $Models) {
    Write-Output ("OUTCOME {0}: {1}; probability={2}; per-share={3}; zero-borrow per-share={4}; unfloored equity={5}" -f $Model.Config.Id,$Model.Config.Name,(Pct $Model.Config.Probability),(F2 $Model.PerShare),(F2 $Model.PerShareZeroBorrow),(F2 $Model.EquityUnfloored))
    Write-Output 'SEGMENTS: P|End|Closings|ASPk|NE|SE|FL|MW|TX|West|Home|Land|FS|Total'
    foreach ($x in $Model.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}" -f $x.Period,$x.EndDate,(F2 $x.Closings),(F2 $x.ASP),(F2 $x.Northeast),(F2 $x.Southeast),(F2 $x.Florida),(F2 $x.Midwest),(F2 $x.Texas),(F2 $x.West),(F2 $x.HomeRevenue),(F2 $x.LandRevenue),(F2 $x.FSRevenue),(F2 $x.Revenue))
    }
    Write-Output 'STATEMENTS/BRIDGE/BS: P|Revenue|HomeGM|SGA|LandChg|Claims|Interest|Pretax|Tax|NI|DA|Capex|WCI|OtherReinv|NetBorrow|OwnerCash|OCFmargin|NWC|Debt|IC|DebtCap'
    foreach ($x in $Model.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}" -f $x.Period,(F2 $x.Revenue),(Pct $x.HomeGM),(F2 $x.SGA),(F2 $x.LandCharges),(F2 $x.Claims),(F2 $x.Interest),(F2 $x.Pretax),(F2 $x.Tax),(F2 $x.NetIncome),(F2 $x.DA),(F2 $x.Capex),(F2 $x.WCInvestment),(F2 $x.OtherReinvestment),(F2 $x.NetBorrowing),(F2 $x.OwnerCash),(Pct $x.OwnerCashMargin),(F2 $x.NWC),(F2 $x.Debt),(F2 $x.InvestedCapital),(Pct $x.DebtCapital))
    }
    Write-Output 'MORTGAGE NETTING: P|Loan asset|Warehouse operating liability|Net operating asset'
    foreach ($x in $Model.Rows | Select-Object -First 3) {
        Write-Output ("{0}|{1}|{2}|{3}" -f $x.Period,(F2 $x.MortgageAsset),(F2 $x.WarehouseLiability),(F2 ($x.MortgageAsset-$x.WarehouseLiability)))
    }
    if ($null -ne $Model.Terminal) {
        $z=$Model.Terminal
        Write-Output ("TERMINAL: Revenue={0}; HomeGM={1}; NI={2}; DA={3}; Capex={4}; WCI={5}; OtherReinv={6}; NetInvestment={7}; NetBorrow={8}; OwnerCash={9}; NOPAT={10}; ReinvestRate={11}; RONIC={12}; BSReturn={13}; IC={14}" -f (F2 $z.Revenue),(Pct $z.HomeGM),(F2 $z.NetIncome),(F2 $z.DA),(F2 $z.Capex),(F2 $z.WCInvestment),(F2 $z.OtherReinvestment),(F2 $z.NetInvestment),(F2 $z.NetBorrowing),(F2 $z.OwnerCash),(F2 $z.NOPAT),(Pct $z.ReinvestmentRate),(Pct $z.RONIC),(Pct $z.BSReturn),(F2 $z.InvestedCapital))
        Write-Output ("VALUATION: PV explicit={0}; PV terminal={1}; excess={2}; equity={3}; per-share={4}; r-1%={5}; r+1%={6}; pre-fade-ratios={7}; zero-borrow={8}" -f (F2 $Model.PVFlows),(F2 $Model.PVTerminal),(F2 $ExcessAssets),(F2 $Model.EquityValue),(F2 $Model.PerShare),(F2 $Model.PerShareLowRate),(F2 $Model.PerShareHighRate),(F2 $Model.PerSharePreFade),(F2 $Model.PerShareZeroBorrow))
    } else {
        Write-Output ("RESTRUCTURING VALUATION: pre-event common receipts=0; common recovery=0 judgment; owner capital calls discounted into unfloored equity={0}; floor=0; per-share=0" -f (F2 $Model.EquityUnfloored))
    }
    Write-Output 'PARTITION: P|End|Restruct|Claims3|O4|LandChg3|HomeGM|LandSpend|OCFmargin|LandCount|O3|AAshare|RelGrowth|DebtCap|O2all|O2pass|Assigned'
    foreach ($p in (Get-PartitionRows -Model $Model)) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}" -f $p.Period,$p.EndDate,$p.Restructuring,(F2 $p.Claims3),$p.O4Pass,(F2 $p.LandCharges3),(Pct $p.HomeGM),(F2 $p.LandSpend),(Pct $p.OwnerCashMargin),$p.LandConditions,$p.O3Pass,(Pct $p.ActiveAdult),$p.RelativeGrowth,(Pct $p.DebtCapital),$p.O2All,$p.O2Pass,$p.Assigned)
    }
    Write-Output ''
}

Write-Output 'OUTCOME TABLE: ID|Name|Probability|Per-share value'
foreach ($Model in $Models) {
    Write-Output ("{0}|{1}|{2}|{3}" -f $Model.Config.Id,$Model.Config.Name,(Pct $Model.Config.Probability),(F2 $Model.PerShare))
}
Write-Output ("WEIGHTED SCENARIO VALUE PER SHARE={0}" -f (F2 $WeightedValue))
Write-Output 'PERIOD-1 DEVIATIONS: ID|HomeRev vs FY26 guide|TotalRev vs Q3 annualized|HomeGM vs 24.75% midpoint|Capex vs Q3 annualized|DA vs Q3 annualized'
foreach ($Model in $Models) {
    $x = $Model.Rows[0]
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $Model.Config.Id,(Pct ($x.HomeRevenue/$FY2026GuideHomeRevenue-[decimal]1)),(Pct ($x.Revenue/$Q3AnnualTotalRevenue-[decimal]1)),(Pct ($x.HomeGM/[decimal]'0.2475'-[decimal]1)),(Pct ($x.Capex/$Q3AnnualCapex-[decimal]1)),(Pct ($x.DA/$Q3AnnualDA-[decimal]1)))
}
