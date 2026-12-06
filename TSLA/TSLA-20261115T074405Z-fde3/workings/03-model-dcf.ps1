# Tesla model-stage scenario DCF. Monetary inputs and outputs are USD millions
# except per-share amounts, unit prices, percentages and deployment/volume data.
# Periods are twelve months ending each November 15 from the valuation date.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$smoke = [decimal]1 / [decimal]4
if ($smoke -ne [decimal]0.25) { throw "Decimal arithmetic smoke test failed: $smoke" }
Write-Output "Decimal smoke test: 1 / 4 = $smoke"

function D([string]$value) { return [decimal]$value }
function DA([string]$csv) {
    return [decimal[]]($csv.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}
function Discount-Factor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    return $factor
}
function Pct([decimal]$amount, [decimal]$revenue) {
    if ($revenue -eq [decimal]0) { return [decimal]0 }
    return [decimal]100 * $amount / $revenue
}

# Common constants. Rate is Treasury 10-year par yield plus Damodaran's monthly
# trailing-12-month adjusted-payout implied U.S. equity risk premium.
$valuationDate = [datetime]'2026-11-15'
$treasury10Y = D '0.0515'       # 2026-11-13
$impliedErp = D '0.0441'        # 2026-11-01
$r = $treasury10Y + $impliedErp
$shares = D '3546.014042'

# Gross excess assets at 2026-09-30: excess cash 30,447 + SpaceX 2,865 +
# digital assets 962. Because this is an FCFE model (interest and net borrowing
# are in owner cash), debt is not deducted a second time from excess assets.
$excessAssetsSep30 = (D '30447') + (D '2865') + (D '962')
# Estimated owner cash from 2026-10-01 through 2026-11-15. Q3 non-capex owner
# cash components were 787 + 1,852 - (-2,590) + 123 = 5,352 per quarter;
# remaining 2026 capex guidance implies Q4 capex of at least 6,986.
$q4NonCapexOwnerCash = (D '787') + (D '1852') - (D '-2590') + (D '123')
$q4CapexGuide = (D '20000') - (D '13014')
$preValuationOwnerCash = ($q4NonCapexOwnerCash - $q4CapexGuide) * ((D '46') / (D '92'))
$excessAssets = $excessAssetsSep30 + $preValuationOwnerCash

# Operating invested capital at 2026-09-30. The 15,000 minimum operating cash
# balance is an operating asset. Restricted cash, SpaceX and digital assets are
# excluded. Asset-backed notes are operating funding tied to lease/financing
# assets, not debt under the policy.
$operatingAssets = (D '15000') + (D '4636') + (D '14092') + ((D '6227') - (D '489')) +
                   ((D '4047') + (D '4453') + (D '50591') + (D '6555')) +
                   ((D '12599') - (D '664') - (D '2865'))
$assetBackedFunding = (D '2665') + (D '651')
$operatingLiabilities = (D '17239') + (D '17205') + (D '4661') + (D '4126') + (D '14874') + $assetBackedFunding
$openingInvestedCapital = $operatingAssets - $operatingLiabilities
$openingProductiveAssets = (D '4047') + (D '4453') + (D '50591') + (D '6555')
$openingOtherOperatingCapital = $openingInvestedCapital - $openingProductiveAssets
$financingDebt = (D '5966') + (D '2') + (D '256')  # China facility + other + finance leases
$L = $financingDebt / $openingInvestedCapital
$fundedOperatingAssetBase = (D '4047') + (D '4453') + (D '238') + (D '438') + (D '42') + (D '675')
$assetBackedFundedShare = $assetBackedFunding / $fundedOperatingAssetBase

# Q3 annualized segment drivers. Automotive revenue per delivery includes
# regulatory credits and leasing; energy price is revenue per deployed kWh.
$baseAutoVolume = D '1.946128'  # million deliveries (486,532 x 4)
$baseAutoAsp = D '42258.15455'  # dollars per delivery (20,560 / 486,532)
$baseEnergyVolume = D '54.8'    # GWh (13.7 x 4)
$baseEnergyPrice = D '235.0364964' # dollars per kWh ((2,881 + 339 one-off refund effect) / 13.7)
$baseServicesRevenue = D '18420' # 4,605 x 4

# Full-Q4 component estimates used only to construct the still-to-come portion
# of period 1. One half of Q4 remains after the valuation date.
$q4AutoVolume = D '0.500'
$q4AutoAsp = D '42000'
$q4AutoRevenue = $q4AutoVolume * $q4AutoAsp
$q4EnergyVolume = D '15.0'
$q4EnergyPrice = D '220'
$q4EnergyRevenue = $q4EnergyVolume * $q4EnergyPrice
$q4ServicesRevenue = D '4800'
$q4Remaining = (D '46') / (D '92')
$fy2027Remaining = (D '319') / (D '365')
$q4DA = D '1900'

$interestRates = DA '0.030,0.045,0.055,0.060,0.060,0.060,0.060,0.060,0.060,0.060'

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Autonomous Network'; Probability=D '0.30'; TerminalGrowth=D '0.03'; TaxRate=D '0.22'
        DeliveryGrowth=DA '0.08,0.12,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.02'
        AutoPriceGrowth=DA '0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.01'
        EnergyVolumeGrowth=DA '0.20,0.20,0.18,0.16,0.14,0.12,0.10,0.08,0.06,0.03'
        EnergyPriceGrowth=DA '0.00,-0.01,-0.01,-0.01,0.00,0.00,0.00,0.00,0.00,0.00'
        ServicesGrowth=DA '0.35,0.45,0.40,0.35,0.30,0.25,0.20,0.15,0.10,0.04'
        OperatingMargin=DA '0.05,0.08,0.12,0.16,0.20,0.23,0.25,0.27,0.29,0.29'
        DA=DA '0.070,0.075,0.080,0.085,0.090,0.090,0.090,0.090,0.090,0.090'
        Capex=DA '0.175,0.180,0.180,0.170,0.160,0.150,0.140,0.130,0.120,0.115'
        WC=DA '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
        Other=DA '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
    }
    [pscustomobject]@{
        ID='O2'; Name='Robotics Scale'; Probability=D '0.08'; TerminalGrowth=D '0.03'; TaxRate=D '0.22'
        DeliveryGrowth=DA '0.05,0.06,0.05,0.04,0.04,0.035,0.03,0.03,0.03,0.02'
        AutoPriceGrowth=DA '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01'
        EnergyVolumeGrowth=DA '0.15,0.15,0.14,0.12,0.10,0.09,0.08,0.07,0.05,0.03'
        EnergyPriceGrowth=DA '0.00,-0.01,-0.01,-0.01,0.00,0.00,0.00,0.00,0.00,0.00'
        ServicesGrowth=DA '0.20,0.25,0.35,0.40,0.35,0.30,0.22,0.15,0.10,0.04'
        OperatingMargin=DA '0.04,0.05,0.07,0.09,0.12,0.15,0.18,0.20,0.23,0.23'
        DA=DA '0.070,0.072,0.075,0.077,0.080,0.080,0.080,0.080,0.080,0.080'
        Capex=DA '0.170,0.170,0.160,0.150,0.140,0.135,0.130,0.125,0.125,0.125'
        WC=DA '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
        Other=DA '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
    }
    [pscustomobject]@{
        ID='O3'; Name='Industrial Expansion'; Probability=D '0.37'; TerminalGrowth=D '0.03'; TaxRate=D '0.22'
        DeliveryGrowth=DA '0.04,0.04,0.04,0.035,0.035,0.03,0.03,0.03,0.03,0.025'
        AutoPriceGrowth=DA '0.00,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.005'
        EnergyVolumeGrowth=DA '0.15,0.14,0.12,0.10,0.09,0.08,0.07,0.06,0.05,0.03'
        EnergyPriceGrowth=DA '-0.01,-0.01,-0.01,-0.01,0.00,0.00,0.00,0.00,0.00,0.00'
        ServicesGrowth=DA '0.10,0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.035,0.03'
        OperatingMargin=DA '0.035,0.05,0.06,0.07,0.08,0.09,0.10,0.105,0.115,0.115'
        DA=DA '0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070'
        Capex=DA '0.160,0.150,0.140,0.130,0.120,0.110,0.105,0.100,0.095,0.092'
        WC=DA '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
        Other=DA '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
    }
    [pscustomobject]@{
        ID='O4'; Name='Energy Pivot'; Probability=D '0.13'; TerminalGrowth=D '0.03'; TaxRate=D '0.23'
        DeliveryGrowth=DA '-0.06,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0.00,0.01,0.01'
        AutoPriceGrowth=DA '0.00,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01'
        EnergyVolumeGrowth=DA '0.25,0.25,0.22,0.20,0.18,0.15,0.12,0.09,0.06,0.03'
        EnergyPriceGrowth=DA '-0.01,-0.01,-0.01,-0.01,0.00,0.00,0.00,0.00,0.00,0.00'
        ServicesGrowth=DA '0.05,0.04,0.04,0.03,0.03,0.03,0.03,0.03,0.03,0.03'
        OperatingMargin=DA '0.02,0.03,0.04,0.05,0.06,0.07,0.08,0.09,0.10,0.10'
        DA=DA '0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070,0.070'
        Capex=DA '0.160,0.150,0.140,0.130,0.120,0.110,0.100,0.095,0.090,0.085'
        WC=DA '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010'
        Other=DA '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
    }
    [pscustomobject]@{
        ID='O5'; Name='Capital Impairment'; Probability=D '0.10'; TerminalGrowth=D '0.01'; TaxRate=D '0.20'
        DeliveryGrowth=DA '-0.10,-0.08,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0.00,0.01'
        AutoPriceGrowth=DA '-0.02,-0.02,-0.01,0.00,0.00,0.00,0.00,0.00,0.00,0.00'
        EnergyVolumeGrowth=DA '0.05,0.05,0.04,0.03,0.03,0.02,0.02,0.02,0.02,0.02'
        EnergyPriceGrowth=DA '-0.02,-0.01,-0.01,0.00,0.00,0.00,0.00,0.00,0.00,0.00'
        ServicesGrowth=DA '0.00,0.00,0.01,0.01,0.02,0.02,0.02,0.02,0.02,0.02'
        OperatingMargin=DA '-0.01,-0.01,-0.005,0.00,0.005,0.01,0.015,0.02,0.025,0.025'
        DA=DA '0.070,0.075,0.080,0.080,0.080,0.080,0.080,0.075,0.070,0.070'
        Capex=DA '0.150,0.140,0.130,0.120,0.110,0.100,0.095,0.090,0.085,0.080'
        WC=DA '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005'
        Other=DA '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.0025,0.0025'
    }
)

$allSchedules = @{}
$valuations = @()

foreach ($o in $outcomes) {
    $fy27AutoVolume = $baseAutoVolume * ([decimal]1 + $o.DeliveryGrowth[0])
    $fy27AutoAsp = $baseAutoAsp * ([decimal]1 + $o.AutoPriceGrowth[0])
    $fy27AutoRevenue = $fy27AutoVolume * $fy27AutoAsp
    $fy27EnergyVolume = $baseEnergyVolume * ([decimal]1 + $o.EnergyVolumeGrowth[0])
    $fy27EnergyPrice = $baseEnergyPrice * ([decimal]1 + $o.EnergyPriceGrowth[0])
    $fy27EnergyRevenue = $fy27EnergyVolume * $fy27EnergyPrice
    $fy27ServicesRevenue = $baseServicesRevenue * ([decimal]1 + $o.ServicesGrowth[0])
    $fy27Revenue = $fy27AutoRevenue + $fy27EnergyRevenue + $fy27ServicesRevenue

    $autoVolume = $q4Remaining * $q4AutoVolume + $fy2027Remaining * $fy27AutoVolume
    $autoRevenue = $q4Remaining * $q4AutoRevenue + $fy2027Remaining * $fy27AutoRevenue
    $autoAsp = $autoRevenue / $autoVolume
    $energyVolume = $q4Remaining * $q4EnergyVolume + $fy2027Remaining * $fy27EnergyVolume
    $energyRevenue = $q4Remaining * $q4EnergyRevenue + $fy2027Remaining * $fy27EnergyRevenue
    $energyPrice = $energyRevenue / $energyVolume
    $servicesRevenue = $q4Remaining * $q4ServicesRevenue + $fy2027Remaining * $fy27ServicesRevenue

    $openingDebt = $financingDebt
    $openingPpe = $openingProductiveAssets
    $openingOther = $openingOtherOperatingCapital
    $schedule = @()
    $pvExplicit = [decimal]0
    $pvExplicitNoBorrow = [decimal]0

    for ($year = 1; $year -le 10; $year++) {
        $i = $year - 1
        if ($year -gt 1) {
            $autoVolume = $autoVolume * ([decimal]1 + $o.DeliveryGrowth[$i])
            $autoAsp = $autoAsp * ([decimal]1 + $o.AutoPriceGrowth[$i])
            $autoRevenue = $autoVolume * $autoAsp
            $energyVolume = $energyVolume * ([decimal]1 + $o.EnergyVolumeGrowth[$i])
            $energyPrice = $energyPrice * ([decimal]1 + $o.EnergyPriceGrowth[$i])
            $energyRevenue = $energyVolume * $energyPrice
            $servicesRevenue = $servicesRevenue * ([decimal]1 + $o.ServicesGrowth[$i])
        }
        $revenue = $autoRevenue + $energyRevenue + $servicesRevenue
        $operatingIncome = $revenue * $o.OperatingMargin[$i]
        $interest = $openingDebt * $interestRates[$i]
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt [decimal]0) { $pretax * $o.TaxRate } else { [decimal]0 }
        $netIncome = $pretax - $tax
        if ($year -eq 1) {
            $da = $q4Remaining * $q4DA + $fy2027Remaining * ($fy27Revenue * $o.DA[$i])
            $capex = $q4Remaining * $q4CapexGuide + $fy2027Remaining * ($fy27Revenue * $o.Capex[$i])
        } else {
            $da = $revenue * $o.DA[$i]
            $capex = $revenue * $o.Capex[$i]
        }
        $wc = $revenue * $o.WC[$i]
        $other = $revenue * $o.Other[$i]
        $netInvestment = $capex - $da + $wc + $other
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wc - $other + $netBorrowing

        $endPpe = $openingPpe + $capex - $da
        $endOther = $openingOther + $wc + $other
        $endInvestedCapital = $endPpe + $endOther
        $endDebt = $openingDebt + $netBorrowing
        $endOperatingEquity = $endInvestedCapital - $endDebt

        # No-net-borrowing sensitivity holds opening financing debt constant and
        # recalculates interest and tax rather than simply deleting one line.
        $interestNoBorrow = $financingDebt * $interestRates[$i]
        $pretaxNoBorrow = $operatingIncome - $interestNoBorrow
        $taxNoBorrow = if ($pretaxNoBorrow -gt [decimal]0) { $pretaxNoBorrow * $o.TaxRate } else { [decimal]0 }
        $niNoBorrow = $pretaxNoBorrow - $taxNoBorrow
        $ownerCashNoBorrow = $niNoBorrow + $da - $capex - $wc - $other

        $discountFactor = Discount-Factor $r $year
        $pvExplicit += $ownerCash / $discountFactor
        $pvExplicitNoBorrow += $ownerCashNoBorrow / $discountFactor
        $periodEnd = $valuationDate.AddYears($year).ToString('yyyy-MM-dd')
        $schedule += [pscustomobject]@{
            Period=$year; EndDate=$periodEnd; AutoVolumeM=$autoVolume; AutoASP=$autoAsp; AutoRevenue=$autoRevenue
            EnergyGWh=$energyVolume; EnergyPricePerKWh=$energyPrice; EnergyRevenue=$energyRevenue
            ServicesRevenue=$servicesRevenue; Revenue=$revenue; OperatingMargin=$o.OperatingMargin[$i]
            OperatingIncome=$operatingIncome; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WCInvestment=$wc; OtherReinvestment=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            ProductiveAssets=$endPpe; OtherOperatingCapital=$endOther; InvestedCapital=$endInvestedCapital
            Debt=$endDebt; OperatingEquity=$endOperatingEquity; OwnerCashNoBorrow=$ownerCashNoBorrow
        }
        $openingDebt = $endDebt
        $openingPpe = $endPpe
        $openingOther = $endOther
    }

    $y10 = $schedule[9]
    $terminalOwnerCash = $y10.OwnerCash * ([decimal]1 + $o.TerminalGrowth)
    $terminalValue = $terminalOwnerCash / ($r - $o.TerminalGrowth)
    $terminalValuePv = $terminalValue / (Discount-Factor $r 10)
    $equityValue = $pvExplicit + $terminalValuePv + $excessAssets
    $perShare = $equityValue / $shares

    $terminalNoBorrow = $y10.OwnerCashNoBorrow * ([decimal]1 + $o.TerminalGrowth) / ($r - $o.TerminalGrowth)
    $equityNoBorrow = $pvExplicitNoBorrow + $terminalNoBorrow / (Discount-Factor $r 10) + $excessAssets
    $perShareNoBorrow = $equityNoBorrow / $shares

    # Rate sensitivities recompute all discount factors and the perpetuity.
    $rateLow = $r - (D '0.01')
    $rateHigh = $r + (D '0.01')
    $pvLow = [decimal]0; $pvHigh = [decimal]0
    foreach ($row in $schedule) {
        $pvLow += $row.OwnerCash / (Discount-Factor $rateLow $row.Period)
        $pvHigh += $row.OwnerCash / (Discount-Factor $rateHigh $row.Period)
    }
    $valueRateLow = ($pvLow + ($terminalOwnerCash / ($rateLow - $o.TerminalGrowth)) / (Discount-Factor $rateLow 10) + $excessAssets) / $shares
    $valueRateHigh = ($pvHigh + ($terminalOwnerCash / ($rateHigh - $o.TerminalGrowth)) / (Discount-Factor $rateHigh 10) + $excessAssets) / $shares

    # Pre-fade sensitivity applies period-7 margins and reinvestment ratios to
    # period-10 revenue, keeping the explicit 10-year cash flows unchanged.
    $pf = 6
    $pfOperatingIncome = $y10.Revenue * $o.OperatingMargin[$pf]
    $pfPretax = $pfOperatingIncome - $y10.Interest
    $pfTax = if ($pfPretax -gt [decimal]0) { $pfPretax * $o.TaxRate } else { [decimal]0 }
    $pfNi = $pfPretax - $pfTax
    $pfDA = $y10.Revenue * $o.DA[$pf]
    $pfCapex = $y10.Revenue * $o.Capex[$pf]
    $pfWC = $y10.Revenue * $o.WC[$pf]
    $pfOther = $y10.Revenue * $o.Other[$pf]
    $pfNetInvestment = $pfCapex - $pfDA + $pfWC + $pfOther
    $pfBorrowing = $L * $pfNetInvestment
    $pfOwnerCash = $pfNi + $pfDA - $pfCapex - $pfWC - $pfOther + $pfBorrowing
    $preFadeTerminal = $pfOwnerCash * ([decimal]1 + $o.TerminalGrowth) / ($r - $o.TerminalGrowth)
    $preFadePerShare = ($pvExplicit + $preFadeTerminal / (Discount-Factor $r 10) + $excessAssets) / $shares

    $nopat10 = $y10.OperatingIncome * ([decimal]1 - $o.TaxRate)
    $nopat9 = $schedule[8].OperatingIncome * ([decimal]1 - $o.TaxRate)
    $reinvestmentRate = if ($nopat10 -ne [decimal]0) { $y10.NetInvestment / $nopat10 } else { [decimal]0 }
    $ronicCash = if ($reinvestmentRate -ne [decimal]0) { $o.TerminalGrowth / $reinvestmentRate } else { [decimal]0 }
    $deltaIc = $y10.InvestedCapital - $schedule[8].InvestedCapital
    $ronicBalanceSheet = if ($deltaIc -ne [decimal]0) { ($nopat10 - $nopat9) / $deltaIc } else { [decimal]0 }

    $valuations += [pscustomobject]@{
        ID=$o.ID; Name=$o.Name; Probability=$o.Probability; PerShare=$perShare; PerShareNoBorrow=$perShareNoBorrow
        RateMinus100=$valueRateLow; RatePlus100=$valueRateHigh; PreFadePerShare=$preFadePerShare
        ExplicitPv=$pvExplicit; TerminalPv=$terminalValuePv; ExcessAssets=$excessAssets
        TerminalGrowth=$o.TerminalGrowth; TerminalRevenue=$y10.Revenue; TerminalOwnerMargin=($y10.OwnerCash/$y10.Revenue)
        TerminalReinvestmentRate=$reinvestmentRate; RonicCash=$ronicCash; RonicBalanceSheet=$ronicBalanceSheet
    }
    $allSchedules[$o.ID] = $schedule
}

# O6 is a financing-failure mechanism rather than a going-concern DCF. Lenders
# provide no incremental financing; common recovery is zero after a default at
# the end of period 3. Pre-event owners fund the shortfalls at r.
$o6Probability = D '0.02'
$o6Rows = @(
    [pscustomobject]@{ Period=1; EndDate=$valuationDate.AddYears(1).ToString('yyyy-MM-dd'); Revenue=D '100000'; OperatingMargin=D '-0.03'; DA=D '7000'; Capex=D '20000'; WCInvestment=D '1000'; OtherReinvestment=D '2500' }
    [pscustomobject]@{ Period=2; EndDate=$valuationDate.AddYears(2).ToString('yyyy-MM-dd'); Revenue=D '85000'; OperatingMargin=D '-0.07'; DA=D '6500'; Capex=D '15000'; WCInvestment=D '500'; OtherReinvestment=D '2000' }
    [pscustomobject]@{ Period=3; EndDate=$valuationDate.AddYears(3).ToString('yyyy-MM-dd'); Revenue=D '65000'; OperatingMargin=D '-0.12'; DA=D '5500'; Capex=D '9000'; WCInvestment=D '-1000'; OtherReinvestment=D '1000' }
)
$o6Pv = [decimal]0
$o6Debt = $financingDebt
$o6Schedule = @()
foreach ($row in $o6Rows) {
    $opIncome = $row.Revenue * $row.OperatingMargin
    $interest = $o6Debt * $interestRates[$row.Period-1]
    $netIncome = $opIncome - $interest # no loss tax benefit and no excess-asset income
    $ownerCash = $netIncome + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment
    $o6Pv += $ownerCash / (Discount-Factor $r $row.Period)
    $o6Schedule += [pscustomobject]@{
        Period=$row.Period; EndDate=$row.EndDate; Revenue=$row.Revenue; OperatingMargin=$row.OperatingMargin
        OperatingIncome=$opIncome; Interest=$interest; Tax=[decimal]0; NetIncome=$netIncome; DA=$row.DA
        Capex=$row.Capex; WCInvestment=$row.WCInvestment; OtherReinvestment=$row.OtherReinvestment
        NetBorrowing=[decimal]0; OwnerCash=$ownerCash
    }
}
$o6Recovery = [decimal]0
$o6UnflooredEquity = $o6Pv + $o6Recovery / (Discount-Factor $r 3) + $excessAssets
$o6PerShareUnfloored = $o6UnflooredEquity / $shares
$o6PerShare = if ($o6PerShareUnfloored -lt [decimal]0) { [decimal]0 } else { $o6PerShareUnfloored }
$o6RateLow = $r - (D '0.01'); $o6RateHigh = $r + (D '0.01')
$o6PvLow = [decimal]0; $o6PvHigh = [decimal]0
foreach ($row in $o6Schedule) {
    $o6PvLow += $row.OwnerCash / (Discount-Factor $o6RateLow $row.Period)
    $o6PvHigh += $row.OwnerCash / (Discount-Factor $o6RateHigh $row.Period)
}
$o6UnflooredRateLow = ($o6PvLow + $excessAssets) / $shares
$o6UnflooredRateHigh = ($o6PvHigh + $excessAssets) / $shares
$o6ReportedRateLow = if ($o6UnflooredRateLow -lt [decimal]0) { [decimal]0 } else { $o6UnflooredRateLow }
$o6ReportedRateHigh = if ($o6UnflooredRateHigh -lt [decimal]0) { [decimal]0 } else { $o6UnflooredRateHigh }
$valuations += [pscustomobject]@{
    ID='O6'; Name='Funding Failure'; Probability=$o6Probability; PerShare=$o6PerShare; PerShareNoBorrow=$o6PerShare
    RateMinus100=$o6ReportedRateLow; RatePlus100=$o6ReportedRateHigh; PreFadePerShare=$null; ExplicitPv=$o6Pv; TerminalPv=[decimal]0
    ExcessAssets=$excessAssets; TerminalGrowth=$null; TerminalRevenue=[decimal]0; TerminalOwnerMargin=$null
    TerminalReinvestmentRate=$null; RonicCash=$null; RonicBalanceSheet=$null
}
$allSchedules['O6'] = $o6Schedule

$probabilityTotal = ($valuations | Measure-Object -Property Probability -Sum).Sum
if ([math]::Abs([double]($probabilityTotal - [decimal]1)) -gt 1e-9) { throw "Probabilities do not sum to 1: $probabilityTotal" }
$weightedPerShare = [decimal]0
foreach ($v in $valuations) { $weightedPerShare += $v.Probability * $v.PerShare }

Write-Output "`nCOMMON CONSTANTS"
[pscustomobject]@{
    Treasury10Y=$treasury10Y; ImpliedERP=$impliedErp; EquityHurdle=$r; SharesM=$shares
    ExcessAssetsSep30=$excessAssetsSep30; PreValuationOwnerCash=$preValuationOwnerCash; ExcessAssetsAtValuation=$excessAssets
    OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities; OpeningInvestedCapital=$openingInvestedCapital
    FinancingDebt=$financingDebt; LeverageL=$L; AssetBackedFunding=$assetBackedFunding; AssetBackedFundedShare=$assetBackedFundedShare
} | Format-List

foreach ($v in $valuations) {
    Write-Output "`n$($v.ID) $($v.Name)"
    if ($v.ID -ne 'O6') {
        $allSchedules[$v.ID] | ForEach-Object {
            [pscustomobject]@{
                P=$_.Period; End=$_.EndDate; AutoVolM=[math]::Round($_.AutoVolumeM,3); AutoASP=[math]::Round($_.AutoASP,0)
                AutoRev=[math]::Round($_.AutoRevenue,0); EnergyGWh=[math]::Round($_.EnergyGWh,1); EnergyPrice=[math]::Round($_.EnergyPricePerKWh,2)
                EnergyRev=[math]::Round($_.EnergyRevenue,0); ServicesRev=[math]::Round($_.ServicesRevenue,0); Revenue=[math]::Round($_.Revenue,0)
            }
        } | Format-Table -AutoSize
        $allSchedules[$v.ID] | ForEach-Object {
            [pscustomobject]@{
                P=$_.Period; OpMarginPct=[math]::Round([decimal]100*$_.OperatingMargin,2); OpIncome=[math]::Round($_.OperatingIncome,0)
                Interest=[math]::Round($_.Interest,0); Tax=[math]::Round($_.Tax,0); NetIncome=[math]::Round($_.NetIncome,0)
                DA=[math]::Round($_.DA,0); Capex=[math]::Round($_.Capex,0); WC=[math]::Round($_.WCInvestment,0)
                Other=[math]::Round($_.OtherReinvestment,0); NetBorrow=[math]::Round($_.NetBorrowing,0); OwnerCash=[math]::Round($_.OwnerCash,0)
            }
        } | Format-Table -AutoSize
        $allSchedules[$v.ID] | ForEach-Object {
            [pscustomobject]@{
                P=$_.Period; ProductiveAssets=[math]::Round($_.ProductiveAssets,0); OtherOperatingCapital=[math]::Round($_.OtherOperatingCapital,0)
                InvestedCapital=[math]::Round($_.InvestedCapital,0); Debt=[math]::Round($_.Debt,0); OperatingEquity=[math]::Round($_.OperatingEquity,0)
            }
        } | Format-Table -AutoSize
        [pscustomobject]@{
            PerShare=[math]::Round($v.PerShare,2); NoNetBorrowing=[math]::Round($v.PerShareNoBorrow,2)
            RateMinus100bp=[math]::Round($v.RateMinus100,2); RatePlus100bp=[math]::Round($v.RatePlus100,2)
            PreFadeRatios=[math]::Round($v.PreFadePerShare,2); ExplicitPv=[math]::Round($v.ExplicitPv,0)
            TerminalPv=[math]::Round($v.TerminalPv,0); TerminalRevenue=[math]::Round($v.TerminalRevenue,0)
            TerminalOwnerMarginPct=[math]::Round([decimal]100*$v.TerminalOwnerMargin,2)
            TerminalReinvestmentRatePct=[math]::Round([decimal]100*$v.TerminalReinvestmentRate,2)
            RonicCashPct=[math]::Round([decimal]100*$v.RonicCash,2); RonicBalanceSheetPct=[math]::Round([decimal]100*$v.RonicBalanceSheet,2)
        } | Format-List
    } else {
        $allSchedules['O6'] | Format-Table -AutoSize
        [pscustomobject]@{
            ExplicitPv=[math]::Round($o6Pv,0); ExcessAssets=[math]::Round($excessAssets,0); CommonRecovery=$o6Recovery
            UnflooredEquity=[math]::Round($o6UnflooredEquity,0); UnflooredPerShare=[math]::Round($o6PerShareUnfloored,2)
            ReportedPerShare=[math]::Round($o6PerShare,2); UnflooredRateMinus100bp=[math]::Round($o6UnflooredRateLow,2)
            UnflooredRatePlus100bp=[math]::Round($o6UnflooredRateHigh,2)
        } | Format-List
    }
}

Write-Output "`nPERIOD 1 COMPARISON"
$q3RunRevenue = ((D '28046') + (D '339')) * (D '4')
$q3NormalizedOpMargin = ((D '718') - (D '447')) / ((D '28046') + (D '339'))
$q3RunCapex = (D '4732') * (D '4')
$q3RunDA = (D '1852') * (D '4')
$q3TaxRate = D '0.16'
$(foreach ($v in $valuations | Where-Object ID -ne 'O6') {
    $p1 = $allSchedules[$v.ID][0]
    [pscustomobject]@{ ID=$v.ID; Line='Revenue'; Outcome=[math]::Round($p1.Revenue,0); Guidance='none'; Q3Annualized=[math]::Round($q3RunRevenue,0); Target='FSD $1.0bn deferred + energy $4.8bn RPO in next 12m (included, not additive)' }
    [pscustomobject]@{ ID=$v.ID; Line='Operating margin'; Outcome="$( [math]::Round([decimal]100*$p1.OperatingMargin,2) )%"; Guidance='none'; Q3Annualized="$( [math]::Round([decimal]100*$q3NormalizedOpMargin,2) )% normalized"; Target='no numeric target' }
    [pscustomobject]@{ ID=$v.ID; Line='Capex'; Outcome=[math]::Round($p1.Capex,0); Guidance='2026 >20,000; 3,493 remains after valuation date at floor'; Q3Annualized=[math]::Round($q3RunCapex,0); Target='SI, factories, fleet assets' }
    [pscustomobject]@{ ID=$v.ID; Line='D&A'; Outcome=[math]::Round($p1.DA,0); Guidance='none'; Q3Annualized=[math]::Round($q3RunDA,0); Target='none' }
    [pscustomobject]@{ ID=$v.ID; Line='Tax rate'; Outcome="$( [math]::Round([decimal]100*(($outcomes | Where-Object ID -eq $v.ID).TaxRate),2) )%"; Guidance='none'; Q3Annualized="$( [math]::Round([decimal]100*$q3TaxRate,2) )%"; Target='none' }
}) | Format-Table -AutoSize

Write-Output "`nVALUATION SUMMARY"
$valuations | ForEach-Object {
    [pscustomobject]@{
        ID=$_.ID; Name=$_.Name; Probability=$_.Probability; PerShare=[math]::Round($_.PerShare,2)
        Weighted=[math]::Round($_.Probability*$_.PerShare,2); NoNetBorrow=[math]::Round($_.PerShareNoBorrow,2)
    }
} | Format-Table -AutoSize
Write-Output "Probability total = $probabilityTotal"
Write-Output "Probability-weighted scenario value per share = $([math]::Round($weightedPerShare,2))"
