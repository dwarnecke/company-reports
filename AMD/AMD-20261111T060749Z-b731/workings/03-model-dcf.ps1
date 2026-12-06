$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# AMD model-stage DCF. All monetary amounts are USD millions except per-share values.
# Inputs from the Research and Weigh stages are stated here so a later stage can rerun or alter them.

function A([string]$Values) {
    return @($Values.Split(',') | ForEach-Object { [decimal]::Parse($_) })
}

function Pow-Decimal([decimal]$Base, [int]$Exponent) {
    $answer = [decimal]1
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $answer *= $Base } }
    return $answer
}

function F([decimal]$Value, [int]$Places = 1) { return $Value.ToString("N$Places") }
function Pct([decimal]$Value, [int]$Places = 1) { return ($Value * 100).ToString("N$Places") + '%' }

# Common inputs.
$ValuationDate = [datetime]'2026-11-11'
$Treasury10Y = [decimal]'0.0498'
$ImpliedERP = [decimal]'0.0441'
$Hurdle = $Treasury10Y + $ImpliedERP
$Shares = [decimal]'1665.087251'
$ExcessAssets = [decimal]'11024'
$DebtAtLatestBalanceSheet = [decimal]'7125'
$EquityAtLatestBalanceSheet = [decimal]'68389'
$OperatingInvestedCapitalAtLatestBalanceSheet = $EquityAtLatestBalanceSheet + $DebtAtLatestBalanceSheet - $ExcessAssets
$Leverage = $DebtAtLatestBalanceSheet / $OperatingInvestedCapitalAtLatestBalanceSheet
$OpeningWorkingCapitalLatest = [decimal]'9209'
$OpeningLongLivedLatest = $OperatingInvestedCapitalAtLatestBalanceSheet - $OpeningWorkingCapitalLatest
$BaseDCRevenue = [decimal]'26419'
$BaseCGRevenue = [decimal]'15108'
$BaseEmbeddedRevenue = [decimal]'3909'
$DamageThreshold = [decimal]'4543.6'

# September 27-November 10, 2026 valuation-date stub. It updates operating capital and debt but is not a future receipt.
$StubDays = [decimal]'45'
$QuarterDays = [decimal]'91'
$StubRevenue = [decimal]'17000' * $StubDays / $QuarterDays
$StubOpMargin = [decimal]'0.2117'
$StubDA = $StubRevenue * ([decimal]'773' / [decimal]'13377')
$StubCapex = $StubRevenue * ([decimal]'648' / [decimal]'13377')
$StubWCInvestment = $StubRevenue * ([decimal]'4164' / [decimal]'45436')
$StubOtherReinvestment = $StubRevenue * ([decimal]'1325' / [decimal]'45436')
$StubNetInvestment = $StubCapex - $StubDA + $StubWCInvestment + $StubOtherReinvestment
$StubNetBorrowing = $Leverage * $StubNetInvestment
$StubInterest = $DebtAtLatestBalanceSheet * [decimal]'0.048' * $StubDays / [decimal]'365'
$StubPretax = $StubRevenue * $StubOpMargin - $StubInterest
$StubTax = $StubPretax * [decimal]'0.118'
$StubNI = $StubPretax - $StubTax
$StubOwnerCash = $StubNI + $StubDA - $StubCapex - $StubWCInvestment - $StubOtherReinvestment + $StubNetBorrowing
$OpeningWorkingCapital = $OpeningWorkingCapitalLatest + $StubWCInvestment
$OpeningLongLived = $OpeningLongLivedLatest + $StubCapex - $StubDA + $StubOtherReinvestment
$OpeningInvestedCapital = $OpeningWorkingCapital + $OpeningLongLived
$OpeningDebt = $DebtAtLatestBalanceSheet + $StubNetBorrowing

$PeriodEnds = 1..10 | ForEach-Object { $ValuationDate.AddYears($_).AddDays(-1) }
$Q3AnnualRevenue = [decimal]'13377' * [decimal]4
$Q3OperatingMargin = [decimal]'2832' / [decimal]'13377'
$Q3AnnualCapex = [decimal]'648' * [decimal]4
$Q3AnnualDA = ([decimal]'239' + [decimal]'534') * [decimal]4
$UnderlyingTaxRate = [decimal]'0.118'
$GuidedFY2026Revenue = [decimal]'35166' + [decimal]'17000'
$Management2027RevenueLowerBound = $GuidedFY2026Revenue * [decimal]'1.80'

function New-Outcome {
    param(
        [string]$ID, [string]$Name, [decimal]$Probability,
        [decimal[]]$P1Revenue, [decimal[]]$P1PriceChange,
        [decimal[]]$DCVolumeGrowth, [decimal[]]$DCPriceGrowth,
        [decimal[]]$CGVolumeGrowth, [decimal[]]$CGPriceGrowth,
        [decimal[]]$EVolumeGrowth, [decimal[]]$EPriceGrowth,
        [decimal[]]$DCMargin, [decimal[]]$CGMargin, [decimal[]]$EMargin,
        [decimal[]]$CorporateCostRatio, [decimal[]]$DARatio, [decimal[]]$CapexRatio,
        [decimal[]]$WCRatio, [decimal[]]$OtherRatio, [decimal[]]$Damage,
        [decimal[]]$SBCRatio, [decimal[]]$TaxRate, [decimal[]]$DebtRate,
        [decimal]$TerminalGrowth, [int]$DefaultPeriod
    )
    return [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; P1Revenue=$P1Revenue; P1PriceChange=$P1PriceChange
        DCVolumeGrowth=$DCVolumeGrowth; DCPriceGrowth=$DCPriceGrowth
        CGVolumeGrowth=$CGVolumeGrowth; CGPriceGrowth=$CGPriceGrowth
        EVolumeGrowth=$EVolumeGrowth; EPriceGrowth=$EPriceGrowth
        DCMargin=$DCMargin; CGMargin=$CGMargin; EMargin=$EMargin
        CorporateCostRatio=$CorporateCostRatio; DARatio=$DARatio; CapexRatio=$CapexRatio
        WCRatio=$WCRatio; OtherRatio=$OtherRatio; Damage=$Damage
        SBCRatio=$SBCRatio; TaxRate=$TaxRate; DebtRate=$DebtRate
        TerminalGrowth=$TerminalGrowth; DefaultPeriod=$DefaultPeriod
    }
}

$Outcomes = @(
    New-Outcome -ID 'O1' -Name 'Broad platform' -Probability 0.30d `
      -P1Revenue (A '73500,14000,4500') -P1PriceChange (A '0.15,0.05,0.03') `
      -DCVolumeGrowth (A '0,0.28,0.20,0.15,0.11,0.085,0.065,0.05,0.035,0.02') -DCPriceGrowth (A '0,0.04,0.03,0.02,0.015,0.01,0.01,0.005,0.005,0.01') `
      -CGVolumeGrowth (A '0,0.02,0.02,0.015,0.015,0.01,0.01,0.01,0.01,0.01') -CGPriceGrowth (A '0,0.02,0.02,0.02,0.015,0.015,0.01,0.01,0.01,0.01') `
      -EVolumeGrowth (A '0,0.08,0.07,0.055,0.04,0.03,0.025,0.02,0.015,0.015') -EPriceGrowth (A '0,0.02,0.02,0.02,0.02,0.02,0.02,0.015,0.015,0.015') `
      -DCMargin (A '0.30,0.32,0.34,0.35,0.36,0.365,0.37,0.37,0.365,0.36') -CGMargin (A '0.16,0.17,0.18,0.18,0.17,0.16,0.15,0.14,0.13,0.12') -EMargin (A '0.38,0.39,0.40,0.40,0.39,0.37,0.35,0.33,0.31,0.29') `
      -CorporateCostRatio (A '0.080,0.075,0.070,0.065,0.060,0.057,0.055,0.053,0.051,0.050') -DARatio (A '0.050,0.045,0.040,0.036,0.033,0.031,0.030,0.029,0.029,0.030') -CapexRatio (A '0.055,0.052,0.048,0.043,0.040,0.037,0.035,0.034,0.033,0.034') `
      -WCRatio (A '0.165,0.16,0.14,0.12,0.11,0.105,0.10,0.095,0.09,0.09') -OtherRatio (A '0.040,0.045,0.040,0.035,0.030,0.025,0.020,0.015,0.012,0.010') -Damage (A '0,0,0,0,0,0,0,0,0,0') `
      -SBCRatio (A '0.040,0.038,0.035,0.032,0.030,0.028,0.026,0.024,0.022,0.020') -TaxRate (A '0.13,0.14,0.15,0.16,0.17,0.17,0.17,0.17,0.17,0.17') -DebtRate (A '0.048,0.049,0.050,0.050,0.050,0.050,0.050,0.050,0.050,0.050') `
      -TerminalGrowth 0.030d -DefaultPeriod 0

    New-Outcome -ID 'O2' -Name 'Concentrated scale' -Probability 0.37d `
      -P1Revenue (A '69000,14100,4400') -P1PriceChange (A '0.10,0.05,0.03') `
      -DCVolumeGrowth (A '0,0.20,0.14,0.09,0.06,0.045,0.035,0.025,0.02,0.015') -DCPriceGrowth (A '0,0.03,0.02,0.02,0.015,0.015,0.01,0.01,0.01,0.015') `
      -CGVolumeGrowth (A '0,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01') -CGPriceGrowth (A '0,0.02,0.02,0.015,0.015,0.01,0.01,0.01,0.01,0.01') `
      -EVolumeGrowth (A '0,0.06,0.05,0.04,0.035,0.03,0.025,0.02,0.015,0.015') -EPriceGrowth (A '0,0.02,0.02,0.02,0.02,0.02,0.015,0.015,0.015,0.015') `
      -DCMargin (A '0.28,0.29,0.30,0.31,0.315,0.315,0.315,0.31,0.305,0.30') -CGMargin (A '0.16,0.165,0.17,0.17,0.165,0.16,0.15,0.14,0.13,0.12') -EMargin (A '0.37,0.38,0.39,0.39,0.38,0.36,0.34,0.32,0.30,0.28') `
      -CorporateCostRatio (A '0.085,0.082,0.079,0.076,0.073,0.071,0.069,0.067,0.066,0.065') -DARatio (A '0.053,0.048,0.044,0.040,0.037,0.035,0.034,0.033,0.032,0.032') -CapexRatio (A '0.055,0.053,0.050,0.047,0.044,0.042,0.040,0.039,0.038,0.037') `
      -WCRatio (A '0.18,0.18,0.17,0.16,0.15,0.14,0.13,0.125,0.12,0.12') -OtherRatio (A '0.040,0.045,0.045,0.050,0.050,0.045,0.040,0.035,0.030,0.030') -Damage (A '0,0,0,0,0,0,0,0,0,0') `
      -SBCRatio (A '0.042,0.040,0.038,0.035,0.033,0.031,0.029,0.027,0.026,0.025') -TaxRate (A '0.13,0.14,0.15,0.16,0.17,0.18,0.18,0.18,0.18,0.18') -DebtRate (A '0.050,0.052,0.054,0.055,0.055,0.055,0.055,0.055,0.055,0.055') `
      -TerminalGrowth 0.030d -DefaultPeriod 0

    New-Outcome -ID 'O3' -Name 'Core fallback' -Probability 0.21d `
      -P1Revenue (A '50000,15000,4500') -P1PriceChange (A '0.00,0.02,0.02') `
      -DCVolumeGrowth (A '0,0.05,0.045,0.035,0.025,0.02,0.015,0.015,0.01,0.01') -DCPriceGrowth (A '0,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02') `
      -CGVolumeGrowth (A '0,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01') -CGPriceGrowth (A '0,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01') `
      -EVolumeGrowth (A '0,0.03,0.03,0.025,0.02,0.02,0.02,0.015,0.015,0.015') -EPriceGrowth (A '0,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015') `
      -DCMargin (A '0.28,0.285,0.29,0.29,0.29,0.285,0.28,0.275,0.27,0.27') -CGMargin (A '0.16,0.165,0.17,0.17,0.165,0.16,0.15,0.14,0.13,0.12') -EMargin (A '0.38,0.39,0.39,0.38,0.37,0.35,0.34,0.32,0.30,0.29') `
      -CorporateCostRatio (A '0.090,0.088,0.086,0.084,0.082,0.081,0.080,0.080,0.080,0.080') -DARatio (A '0.058,0.054,0.050,0.047,0.045,0.043,0.042,0.041,0.040,0.040') -CapexRatio (A '0.045,0.043,0.041,0.039,0.038,0.037,0.036,0.035,0.035,0.035') `
      -WCRatio (A '0.20,0.20,0.19,0.18,0.17,0.16,0.15,0.14,0.13,0.13') -OtherRatio (A '0.050,0.060,0.080,0.070,0.070,0.065,0.065,0.065,0.065,0.065') -Damage (A '0,0,0,0,0,0,0,0,0,0') `
      -SBCRatio (A '0.045,0.043,0.041,0.039,0.037,0.035,0.033,0.032,0.031,0.030') -TaxRate (A '0.13,0.14,0.15,0.16,0.17,0.18,0.18,0.18,0.18,0.18') -DebtRate (A '0.050,0.052,0.054,0.055,0.055,0.055,0.055,0.055,0.055,0.055') `
      -TerminalGrowth 0.025d -DefaultPeriod 0

    New-Outcome -ID 'O4' -Name 'Operating retrenchment' -Probability 0.10d `
      -P1Revenue (A '32000,13000,4000') -P1PriceChange (A '-0.08,-0.05,0.00') `
      -DCVolumeGrowth (A '0,-0.18,-0.08,0.00,0.035,0.04,0.035,0.03,0.025,0.015') -DCPriceGrowth (A '0,-0.03,-0.02,0.00,0.015,0.015,0.015,0.015,0.015,0.015') `
      -CGVolumeGrowth (A '0,-0.12,-0.05,0.00,0.02,0.025,0.02,0.02,0.015,0.01') -CGPriceGrowth (A '0,-0.05,-0.03,0.00,0.01,0.01,0.01,0.01,0.01,0.01') `
      -EVolumeGrowth (A '0,-0.10,-0.05,0.00,0.02,0.025,0.02,0.02,0.015,0.01') -EPriceGrowth (A '0,-0.03,-0.02,0.00,0.01,0.01,0.01,0.01,0.01,0.01') `
      -DCMargin (A '0.20,0.10,0.08,0.10,0.14,0.16,0.18,0.19,0.20,0.20') -CGMargin (A '0.10,0.02,0.00,0.03,0.06,0.08,0.09,0.10,0.10,0.10') -EMargin (A '0.30,0.20,0.15,0.18,0.22,0.24,0.25,0.25,0.25,0.25') `
      -CorporateCostRatio (A '0.12,0.14,0.14,0.13,0.12,0.115,0.11,0.105,0.10,0.10') -DARatio (A '0.070,0.080,0.075,0.070,0.065,0.060,0.057,0.054,0.052,0.050') -CapexRatio (A '0.030,0.020,0.020,0.025,0.030,0.035,0.038,0.040,0.040,0.040') `
      -WCRatio (A '0.25,0.28,0.24,0.20,0.18,0.16,0.15,0.14,0.13,0.13') -OtherRatio (A '0.040,0.050,0.030,0.020,0.015,0.010,0.008,0.006,0.005,0.005') -Damage (A '2500,3000,1000,0,0,0,0,0,0,0') `
      -SBCRatio (A '0.050,0.052,0.052,0.050,0.048,0.046,0.044,0.042,0.041,0.040') -TaxRate (A '0,0,0,0,0.12,0.14,0.15,0.16,0.17,0.18') -DebtRate (A '0.060,0.075,0.090,0.090,0.085,0.080,0.080,0.080,0.080,0.080') `
      -TerminalGrowth 0.020d -DefaultPeriod 0

    New-Outcome -ID 'O5' -Name 'Balance-sheet break' -Probability 0.02d `
      -P1Revenue (A '29000,12500,3500') -P1PriceChange (A '-0.10,-0.08,-0.02') `
      -DCVolumeGrowth (A '0,-0.45,0,0,0,0,0,0,0,0') -DCPriceGrowth (A '0,-0.10,0,0,0,0,0,0,0,0') `
      -CGVolumeGrowth (A '0,-0.40,0,0,0,0,0,0,0,0') -CGPriceGrowth (A '0,-0.10,0,0,0,0,0,0,0,0') `
      -EVolumeGrowth (A '0,-0.40,0,0,0,0,0,0,0,0') -EPriceGrowth (A '0,-0.10,0,0,0,0,0,0,0,0') `
      -DCMargin (A '0.10,-0.20,0,0,0,0,0,0,0,0') -CGMargin (A '0.00,-0.30,0,0,0,0,0,0,0,0') -EMargin (A '0.20,-0.10,0,0,0,0,0,0,0,0') `
      -CorporateCostRatio (A '0.15,0.20,0,0,0,0,0,0,0,0') -DARatio (A '0.075,0.100,0,0,0,0,0,0,0,0') -CapexRatio (A '0.020,0.010,0,0,0,0,0,0,0,0') `
      -WCRatio (A '0.25,0.30,0,0,0,0,0,0,0,0') -OtherRatio (A '0.080,0.100,0,0,0,0,0,0,0,0') -Damage (A '4000,9000,0,0,0,0,0,0,0,0') `
      -SBCRatio (A '0.060,0.060,0,0,0,0,0,0,0,0') -TaxRate (A '0,0,0,0,0,0,0,0,0,0') -DebtRate (A '0.080,0.120,0,0,0,0,0,0,0,0') `
      -TerminalGrowth 0.000d -DefaultPeriod 2
)

# P1 revenue timing splice: November 11, 2026-November 10, 2027.
# Columns are the 46 remaining days of guided Q4 2026, Q1-Q3 2027, and the first 45 days of Q4 2027.
$P1Components = @{
    O1 = A '8593.4,62906.6,20500.0'
    O2 = A '8593.4,60000.0,18906.6'
    O3 = A '8593.4,48000.0,12906.6'
    O4 = A '8200.0,33000.0,7800.0'
    O5 = A '7500.0,31000.0,6500.0'
}

function Get-Index([int]$PeriodIndex, [switch]$NoFade) {
    if ($NoFade -and $PeriodIndex -ge 5) { return 4 }
    return $PeriodIndex
}

function Invoke-Model {
    param([pscustomobject]$Outcome, [switch]$ZeroBorrowing, [switch]$NoFade)

    $rows = @()
    $dcPrice = [decimal]1 + $Outcome.P1PriceChange[0]
    $cgPrice = [decimal]1 + $Outcome.P1PriceChange[1]
    $ePrice = [decimal]1 + $Outcome.P1PriceChange[2]
    $dcVolume = $Outcome.P1Revenue[0] / ($BaseDCRevenue * $dcPrice)
    $cgVolume = $Outcome.P1Revenue[1] / ($BaseCGRevenue * $cgPrice)
    $eVolume = $Outcome.P1Revenue[2] / ($BaseEmbeddedRevenue * $ePrice)
    $beginWC = $OpeningWorkingCapital
    $beginLong = $OpeningLongLived
    $beginDebt = $OpeningDebt
    $cumDamage = [decimal]0
    $cumPreFin = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $j = Get-Index $i -NoFade:$NoFade
        if ($Outcome.DefaultPeriod -gt 0 -and ($i + 1) -gt $Outcome.DefaultPeriod) {
            $rows += [pscustomobject]@{
                Period=$i+1; EndDate=$PeriodEnds[$i].ToString('yyyy-MM-dd')
                DCVolume=$dcVolume; DCPrice=$dcPrice; DCRevenue=[decimal]0; DCMargin=[decimal]0
                CGVolume=$cgVolume; CGPrice=$cgPrice; CGRevenue=[decimal]0; CGMargin=[decimal]0
                EVolume=$eVolume; EPrice=$ePrice; ERevenue=[decimal]0; EMargin=[decimal]0
                Revenue=[decimal]0; CorporateCost=[decimal]0; OperatingIncome=[decimal]0; OperatingMargin=[decimal]0
                SBC=[decimal]0; Interest=[decimal]0; Pretax=[decimal]0; Tax=[decimal]0; TaxRate=[decimal]0; NetIncome=[decimal]0
                DA=[decimal]0; Capex=[decimal]0; WCInvestment=[decimal]0; EndWC=[decimal]0; OtherReinvestment=[decimal]0
                NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCashPreFin=[decimal]0; OwnerCash=[decimal]0
                LongLived=[decimal]0; InvestedCapital=[decimal]0; Debt=[decimal]0; EquityCapital=[decimal]0
                CumDamage=$cumDamage; CumPreFin=$cumPreFin
            }
            $beginWC=[decimal]0; $beginLong=[decimal]0; $beginDebt=[decimal]0
            continue
        }
        if ($i -gt 0) {
            $dcVolume *= ([decimal]1 + $Outcome.DCVolumeGrowth[$j])
            $dcPrice *= ([decimal]1 + $Outcome.DCPriceGrowth[$j])
            $cgVolume *= ([decimal]1 + $Outcome.CGVolumeGrowth[$j])
            $cgPrice *= ([decimal]1 + $Outcome.CGPriceGrowth[$j])
            $eVolume *= ([decimal]1 + $Outcome.EVolumeGrowth[$j])
            $ePrice *= ([decimal]1 + $Outcome.EPriceGrowth[$j])
        }
        $dcRevenue = $BaseDCRevenue * $dcVolume * $dcPrice
        $cgRevenue = $BaseCGRevenue * $cgVolume * $cgPrice
        $eRevenue = $BaseEmbeddedRevenue * $eVolume * $ePrice
        $revenue = $dcRevenue + $cgRevenue + $eRevenue
        $dcOI = $dcRevenue * $Outcome.DCMargin[$j]
        $cgOI = $cgRevenue * $Outcome.CGMargin[$j]
        $eOI = $eRevenue * $Outcome.EMargin[$j]
        $corporateCost = $revenue * $Outcome.CorporateCostRatio[$j]
        $operatingIncome = $dcOI + $cgOI + $eOI - $corporateCost
        $interest = $beginDebt * $Outcome.DebtRate[$j]
        if ($revenue -eq 0) { $interest = [decimal]0 }
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt 0) { $pretax * $Outcome.TaxRate[$j] } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $da = $revenue * $Outcome.DARatio[$j]
        $capex = $revenue * $Outcome.CapexRatio[$j]
        $endWC = if ($revenue -eq 0) { [decimal]0 } else { $revenue * $Outcome.WCRatio[$j] }
        $wcInvestment = $endWC - $beginWC
        $other = $revenue * $Outcome.OtherRatio[$j] + $Outcome.Damage[$j]
        $netInvestment = $capex - $da + $wcInvestment + $other
        $netBorrowing = if ($ZeroBorrowing) { [decimal]0 } else { $Leverage * $netInvestment }
        $ownerCashPreFin = $netIncome + $da - $capex - $wcInvestment - $other
        $ownerCash = $ownerCashPreFin + $netBorrowing
        $endLong = $beginLong + $capex - $da + $other
        $endIC = $endWC + $endLong
        $endDebt = $beginDebt + $netBorrowing
        $equityCapital = $endIC - $endDebt
        $sbc = $revenue * $Outcome.SBCRatio[$j]
        $cumDamage += $Outcome.Damage[$j]
        $cumPreFin += $ownerCashPreFin

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$PeriodEnds[$i].ToString('yyyy-MM-dd')
            DCVolume=$dcVolume; DCPrice=$dcPrice; DCRevenue=$dcRevenue; DCMargin=$Outcome.DCMargin[$j]
            CGVolume=$cgVolume; CGPrice=$cgPrice; CGRevenue=$cgRevenue; CGMargin=$Outcome.CGMargin[$j]
            EVolume=$eVolume; EPrice=$ePrice; ERevenue=$eRevenue; EMargin=$Outcome.EMargin[$j]
            Revenue=$revenue; CorporateCost=$corporateCost; OperatingIncome=$operatingIncome
            OperatingMargin= $(if ($revenue -ne 0) { $operatingIncome/$revenue } else { [decimal]0 })
            SBC=$sbc; Interest=$interest; Pretax=$pretax; Tax=$tax; TaxRate=$Outcome.TaxRate[$j]; NetIncome=$netIncome
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; EndWC=$endWC; OtherReinvestment=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashPreFin=$ownerCashPreFin; OwnerCash=$ownerCash
            LongLived=$endLong; InvestedCapital=$endIC; Debt=$endDebt; EquityCapital=$equityCapital
            CumDamage=$cumDamage; CumPreFin=$cumPreFin
        }
        $beginWC=$endWC; $beginLong=$endLong; $beginDebt=$endDebt
    }

    $terminal = $null
    if ($Outcome.DefaultPeriod -eq 0) {
        $p10 = $rows[9]
        $p9 = $rows[8]
        $jt = if($NoFade){4}else{9}
        $g = $Outcome.TerminalGrowth
        $rev11 = $p10.Revenue * ([decimal]1 + $g)
        $opMargin10 = $p10.OperatingMargin
        $op11 = $rev11 * $opMargin10
        $taxRate11 = $Outcome.TaxRate[$jt]
        $nopat10 = $p10.OperatingIncome * ([decimal]1 - $taxRate11)
        $nopat11 = $op11 * ([decimal]1 - $taxRate11)
        $da11 = $rev11 * $Outcome.DARatio[$jt]
        $capex11 = $rev11 * $Outcome.CapexRatio[$jt]
        $endWC11 = $rev11 * $Outcome.WCRatio[$jt]
        $wcInv11 = $endWC11 - $p10.EndWC
        $netInv11 = $g * $p10.InvestedCapital
        $other11 = $netInv11 - ($capex11 - $da11 + $wcInv11)
        $netBorrow11 = if ($ZeroBorrowing) { [decimal]0 } else { $Leverage * $netInv11 }
        $interest11 = $p10.Debt * $Outcome.DebtRate[$jt]
        $pretax11 = $op11 - $interest11
        $tax11 = if ($pretax11 -gt 0) { $pretax11 * $taxRate11 } else { [decimal]0 }
        $ni11 = $pretax11 - $tax11
        $ocf11 = $ni11 + $da11 - $capex11 - $wcInv11 - $other11 + $netBorrow11
        $reinvRate = if ($nopat11 -ne 0) { $netInv11 / $nopat11 } else { [decimal]0 }
        $ronicFormula = if ($reinvRate -ne 0) { $g / $reinvRate } else { [decimal]0 }
        $ronicBS = if ($netInv11 -ne 0) { ($nopat11 - $nopat10) / $netInv11 } else { [decimal]0 }
        $roic10 = if ($p9.InvestedCapital -ne 0) { $nopat10 / $p9.InvestedCapital } else { [decimal]0 }
        $terminal = [pscustomobject]@{
            Growth=$g; Revenue=$rev11; OperatingMargin=$opMargin10; NOPAT=$nopat11; DA=$da11; Capex=$capex11
            WCInvestment=$wcInv11; OtherReinvestment=$other11; NetInvestment=$netInv11; NetBorrowing=$netBorrow11
            OwnerCash=$ocf11; ReinvestmentRate=$reinvRate; RONICFormula=$ronicFormula; RONICBS=$ronicBS; ROIC10=$roic10
        }
    }
    return [pscustomobject]@{ Outcome=$Outcome; Rows=$rows; Terminal=$terminal }
}

function Get-Valuation {
    param([pscustomobject]$Model, [decimal]$DiscountRate=$Hurdle)
    $pvFlows=[decimal]0
    foreach ($row in $Model.Rows) {
        $df=Pow-Decimal ([decimal]1+$DiscountRate) $row.Period
        $pvFlows += $row.OwnerCash/$df
    }
    $pvTerminal=[decimal]0
    if ($null -ne $Model.Terminal) {
        $tv=$Model.Terminal.OwnerCash/($DiscountRate-$Model.Terminal.Growth)
        $pvTerminal=$tv/(Pow-Decimal ([decimal]1+$DiscountRate) 10)
    }
    $unfloored=$pvFlows+$pvTerminal+$ExcessAssets
    $equity=if ($unfloored -gt 0) {$unfloored} else {[decimal]0}
    return [pscustomobject]@{PVFlows=$pvFlows; PVTerminal=$pvTerminal; Excess=$ExcessAssets; Unfloored=$unfloored; Equity=$equity; PerShare=$equity/$Shares}
}

function Write-Schedule([pscustomobject]$Model) {
    $o=$Model.Outcome
    Write-Output "OUTCOME $($o.ID) $($o.Name)"
    Write-Output 'OPERATING SCHEDULE'
    Write-Output 'P|End|DC vol idx|DC price idx|DC rev|DC mgn|C&G vol idx|C&G price idx|C&G rev|C&G mgn|Emb vol idx|Emb price idx|Emb rev|Emb mgn|Revenue|Corp cost|Op income|Op mgn|SBC'
    foreach($x in $Model.Rows){
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}" -f $x.Period,$x.EndDate,(F $x.DCVolume 3),(F $x.DCPrice 3),(F $x.DCRevenue),(Pct $x.DCMargin),(F $x.CGVolume 3),(F $x.CGPrice 3),(F $x.CGRevenue),(Pct $x.CGMargin),(F $x.EVolume 3),(F $x.EPrice 3),(F $x.ERevenue),(Pct $x.EMargin),(F $x.Revenue),(F $x.CorporateCost),(F $x.OperatingIncome),(Pct $x.OperatingMargin),(F $x.SBC))
    }
    Write-Output 'OWNER CASH SCHEDULE'
    Write-Output 'P|Interest|Pretax|Tax|NI common|D&A|Capex|WC inv|Other reinv|Net inv|Net borrowing|Pre-fin OCF|Owner cash'
    foreach($x in $Model.Rows){
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}" -f $x.Period,(F $x.Interest),(F $x.Pretax),(F $x.Tax),(F $x.NetIncome),(F $x.DA),(F $x.Capex),(F $x.WCInvestment),(F $x.OtherReinvestment),(F $x.NetInvestment),(F $x.NetBorrowing),(F $x.OwnerCashPreFin),(F $x.OwnerCash))
    }
    Write-Output 'OPERATING BALANCE SHEET'
    Write-Output 'P|Operating WC|Long-lived/other operating assets|Invested capital|Debt|Equity capital'
    foreach($x in $Model.Rows){
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}" -f $x.Period,(F $x.EndWC),(F $x.LongLived),(F $x.InvestedCapital),(F $x.Debt),(F $x.EquityCapital))
    }
}

function Write-PartitionTests([pscustomobject]$Model) {
    $id=$Model.Outcome.ID
    switch($id){
        'O1' {
            $customers=A '1,2,3,4,4,4,4,4,4,4'; $independent=A '0,0,1,1,2,2,3,3,3,3'
            $current=A '0,1,1,2,2,2,2,3,3,3'; $channel=A '0,1,1,1,1,1,1,1,1,1'; $scale=A '0,0,0,0,1,1,1,1,1,1'
        }
        'O2' {
            $customers=A '1,2,2,2,2,2,2,2,2,2'; $independent=A '0,0,0,0,0,0,0,0,0,0'
            $current=A '0,1,1,1,1,1,1,1,1,1'; $channel=A '0,1,1,1,1,1,1,1,1,1'; $scale=A '0,0,1,1,1,1,1,1,1,1'
        }
        'O3' {
            $customers=A '1,1,1,1,1,1,1,1,1,1'; $independent=A '0,0,0,0,0,0,0,0,0,0'
            $current=A '0,0,0,0,0,0,0,0,0,0'; $channel=A '0,1,1,1,1,1,1,1,1,1'; $scale=A '0,0,0,0,0,0,0,0,0,0'
        }
        'O4' {
            $customers=A '1,1,1,0,0,0,0,0,0,0'; $independent=A '0,0,0,0,0,0,0,0,0,0'
            $current=A '0,0,0,0,0,0,0,0,0,0'; $channel=A '0,0,0,0,0,0,0,0,0,0'; $scale=A '0,0,0,0,0,0,0,0,0,0'
        }
        'O5' {
            $customers=A '1,0,0,0,0,0,0,0,0,0'; $independent=A '0,0,0,0,0,0,0,0,0,0'
            $current=A '0,0,0,0,0,0,0,0,0,0'; $channel=A '0,0,0,0,0,0,0,0,0,0'; $scale=A '0,0,0,0,0,0,0,0,0,0'
        }
    }
    Write-Output 'PARTITION TESTS'
    Write-Output 'P|O5 event >=1|Damage cum|PFOCF cum|O4-A ever|O4-B ever|Commercial customers|Independent unsupported repeats|Current-gen customers|Channel >=1|O2 scale composite|O1 raw pass|O2 raw pass|Assigned'
    $o4aEver=0; $o4bEver=0
    for($i=0;$i -lt 10;$i++){
        $x=$Model.Rows[$i]
        $default=if($id -eq 'O5' -and $i -ge 1){1}else{0}
        if($x.CumDamage -ge $DamageThreshold -and $x.CumPreFin -lt 0){$o4aEver=1}
        if($i -ge 2){
            $three=$Model.Rows[$i].OwnerCashPreFin+$Model.Rows[$i-1].OwnerCashPreFin+$Model.Rows[$i-2].OwnerCashPreFin
            $opFailure=if($id -in @('O4','O5') -and $i -ge 1){1}else{0}
            if($three -lt 0 -and $opFailure -eq 1){$o4bEver=1}
        }
        $o1pass=if($i -eq 9 -and $customers[4] -ge 3 -and $independent[4] -ge 2 -and $current[9] -ge 2 -and $channel[9] -ge 1){1}else{0}
        $o2pass=if($i -eq 9 -and $scale[4] -ge 1 -and $current[9] -ge 1){1}else{0}
        if($default -eq 1){$assigned='O5'}elseif($o4aEver -eq 1 -or $o4bEver -eq 1){$assigned='O4'}elseif($i -eq 9 -and $o1pass -eq 1){$assigned='O1'}elseif($i -eq 9 -and $o2pass -eq 1){$assigned='O2'}elseif($i -eq 9){$assigned='O3'}else{$assigned='pending'}
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}" -f ($i+1),$default,(F $x.CumDamage),(F $x.CumPreFin),$o4aEver,$o4bEver,(F $customers[$i] 0),(F $independent[$i] 0),(F $current[$i] 0),(F $channel[$i] 0),(F $scale[$i] 0),$o1pass,$o2pass,$assigned)
    }
}

Write-Output ("DECIMAL TEST: 100 + 40 - 30 = {0}" -f ([decimal]100+[decimal]40-[decimal]30))
Write-Output ("RATE: {0} + {1} = {2}" -f (Pct $Treasury10Y 2),(Pct $ImpliedERP 2),(Pct $Hurdle 2))
Write-Output ("IC/L: ({0}+{1}-{2})={3}; L={4}/{3}={5}" -f (F $EquityAtLatestBalanceSheet),(F $DebtAtLatestBalanceSheet),(F $ExcessAssets),(F $OperatingInvestedCapitalAtLatestBalanceSheet),(F $DebtAtLatestBalanceSheet),(Pct $Leverage 4))
Write-Output ("STUB: revenue {0}; NI {1}; D&A {2}; capex {3}; WC inv {4}; other reinv {5}; net investment {6}; net borrowing {7}; owner cash {8}" -f (F $StubRevenue),(F $StubNI),(F $StubDA),(F $StubCapex),(F $StubWCInvestment),(F $StubOtherReinvestment),(F $StubNetInvestment),(F $StubNetBorrowing),(F $StubOwnerCash))
Write-Output ("VALUATION-DATE OPENING: WC {0}; long-lived {1}; IC {2}; debt {3}" -f (F $OpeningWorkingCapital),(F $OpeningLongLived),(F $OpeningInvestedCapital),(F $OpeningDebt))
Write-Output ("P1 COMPARATORS: Q3 annual revenue {0}; op margin {1}; capex {2}; D&A {3}; underlying tax {4}; guided FY26 rev {5}; management >80% FY27 lower-bound {6}" -f (F $Q3AnnualRevenue),(Pct $Q3OperatingMargin),(F $Q3AnnualCapex),(F $Q3AnnualDA),(Pct $UnderlyingTaxRate),(F $GuidedFY2026Revenue),(F $Management2027RevenueLowerBound))
Write-Output 'P1 REVENUE SPLICE: ID|46d Q4-26|Q1-Q3 2027|45d Q4-27|P1 total'
foreach($o in $Outcomes){
    $c=$P1Components[$o.ID]; $sum=$c[0]+$c[1]+$c[2]
    Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $o.ID,(F $c[0]),(F $c[1]),(F $c[2]),(F $sum))
}

$Results=@()
foreach($o in $Outcomes){
    $model=Invoke-Model $o
    $zero=Invoke-Model $o -ZeroBorrowing
    $noFade=Invoke-Model $o -NoFade
    $value=Get-Valuation $model
    $zeroValue=Get-Valuation $zero
    $noFadeValue=Get-Valuation $noFade
    $lowRate=Get-Valuation $model ($Hurdle-[decimal]'0.01')
    $highRate=Get-Valuation $model ($Hurdle+[decimal]'0.01')
    $p1=$model.Rows[0]
    Write-Output ("P1 DEVIATIONS $($o.ID): revenue {0}; op margin {1}; capex {2}; D&A {3}; tax {4}" -f (Pct (($p1.Revenue/$Q3AnnualRevenue)-1)),(Pct (($p1.OperatingMargin/$Q3OperatingMargin)-1)),(Pct (($p1.Capex/$Q3AnnualCapex)-1)),(Pct (($p1.DA/$Q3AnnualDA)-1)),(Pct (($p1.TaxRate/$UnderlyingTaxRate)-1)))
    Write-Schedule $model
    Write-PartitionTests $model
    if($null -ne $model.Terminal){
        $t=$model.Terminal
        Write-Output ("TERMINAL: g {0}; rev {1}; op mgn {2}; NOPAT {3}; D&A {4}; capex {5}; WC inv {6}; other reinv {7}; net inv {8}; net borrow {9}; OCF {10}; reinv rate {11}; RONIC g/reinv {12}; RONIC BS {13}; P10 ROIC {14}" -f (Pct $t.Growth),(F $t.Revenue),(Pct $t.OperatingMargin),(F $t.NOPAT),(F $t.DA),(F $t.Capex),(F $t.WCInvestment),(F $t.OtherReinvestment),(F $t.NetInvestment),(F $t.NetBorrowing),(F $t.OwnerCash),(Pct $t.ReinvestmentRate),(Pct $t.RONICFormula),(Pct $t.RONICBS),(Pct $t.ROIC10))
    } else {
        Write-Output 'TERMINAL: none; current common recovery after P2 restructuring = 0 judgment.'
    }
    Write-Output ("VALUATION: PV flows {0}; PV terminal {1}; excess {2}; unfloored {3}; equity {4}; per share {5}; zero-borrow/share {6}; no-fade/share {7}; r-100bp/share {8}; r+100bp/share {9}" -f (F $value.PVFlows),(F $value.PVTerminal),(F $value.Excess),(F $value.Unfloored),(F $value.Equity),(F $value.PerShare 2),(F $zeroValue.PerShare 2),(F $noFadeValue.PerShare 2),(F $lowRate.PerShare 2),(F $highRate.PerShare 2))
    $Results += [pscustomobject]@{ID=$o.ID;Name=$o.Name;Probability=$o.Probability;Model=$model;Value=$value;ZeroValue=$zeroValue;NoFadeValue=$noFadeValue;LowRate=$lowRate;HighRate=$highRate}
}

$weighted=[decimal]0; $weightedZero=[decimal]0; $weightedNoFade=[decimal]0; $weightedLow=[decimal]0; $weightedHigh=[decimal]0
foreach($r in $Results){
    $weighted += $r.Probability*$r.Value.PerShare
    $weightedZero += $r.Probability*$r.ZeroValue.PerShare
    $weightedNoFade += $r.Probability*$r.NoFadeValue.PerShare
    $weightedLow += $r.Probability*$r.LowRate.PerShare
    $weightedHigh += $r.Probability*$r.HighRate.PerShare
}
$maxBridge=[decimal]0; $maxFinancing=[decimal]0; $maxBalanceRoll=[decimal]0; $maxSplice=[decimal]0
foreach($r in $Results){
    $c=$P1Components[$r.ID]
    $splice=[math]::Abs([double](($c[0]+$c[1]+$c[2])-$r.Model.Rows[0].Revenue))
    if([decimal]$splice -gt $maxSplice){$maxSplice=[decimal]$splice}
    $priorIC=$OpeningInvestedCapital
    foreach($x in $r.Model.Rows){
        $bridge=[math]::Abs([double]($x.OwnerCash-($x.NetIncome+$x.DA-$x.Capex-$x.WCInvestment-$x.OtherReinvestment+$x.NetBorrowing)))
        if([decimal]$bridge -gt $maxBridge){$maxBridge=[decimal]$bridge}
        if($x.Revenue -ne 0){
            $financing=[math]::Abs([double]($x.NetBorrowing-($Leverage*$x.NetInvestment)))
            $roll=[math]::Abs([double]($x.InvestedCapital-($priorIC+$x.NetInvestment)))
            if([decimal]$financing -gt $maxFinancing){$maxFinancing=[decimal]$financing}
            if([decimal]$roll -gt $maxBalanceRoll){$maxBalanceRoll=[decimal]$roll}
            $priorIC=$x.InvestedCapital
        }
    }
}
Write-Output 'SUMMARY'
Write-Output 'ID|Name|Probability|Per share|Zero borrow|No fade|r-100bp|r+100bp'
foreach($r in $Results){Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $r.ID,$r.Name,(Pct $r.Probability 0),(F $r.Value.PerShare 2),(F $r.ZeroValue.PerShare 2),(F $r.NoFadeValue.PerShare 2),(F $r.LowRate.PerShare 2),(F $r.HighRate.PerShare 2))}
Write-Output ("WEIGHTED PER SHARE: {0}" -f (F $weighted 2))
Write-Output ("WEIGHTED SENSITIVITIES: zero borrow {0}; no fade {1}; r-100bp {2}; r+100bp {3}" -f (F $weightedZero 2),(F $weightedNoFade 2),(F $weightedLow 2),(F $weightedHigh 2))
Write-Output ("PROBABILITY SUM: {0}" -f (($Outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum.ToString('0.0000000000')))
Write-Output ("VALIDATION MAX ABS: P1 splice {0}; owner-cash identity {1}; financing identity {2}; invested-capital roll {3}" -f $maxSplice.ToString('0.0000000000'),$maxBridge.ToString('0.0000000000'),$maxFinancing.ToString('0.0000000000'),$maxBalanceRoll.ToString('0.0000000000'))
