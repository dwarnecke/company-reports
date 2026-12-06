# ExxonMobil Holdings Corporation (XOM) model-stage DCF
# Valuation date: 2026-11-09
# Units: USD millions except per-share values, physical drivers, rates and ratios.
# All material inputs are declared below. Discount factors use repeated [decimal]
# multiplication, not [math]::Pow.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Decimals([string]$Values) {
    return @($Values.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function Zeros([int]$Count) {
    $a = @()
    for ($i = 0; $i -lt $Count; $i++) { $a += [decimal]0 }
    return $a
}

function Percent([decimal]$Value, [int]$Digits = 2) {
    return ('{0:N' + $Digits + '}%') -f ($Value * [decimal]100)
}

function Number([decimal]$Value, [int]$Digits = 0) {
    return ('{0:N' + $Digits + '}') -f $Value
}

function Get-PVFactor([decimal]$Rate, [int]$Period) {
    $factor = [decimal]1
    for ($i = 1; $i -le $Period; $i++) { $factor *= ([decimal]1 + $Rate) }
    return [decimal]1 / $factor
}

# Decimal arithmetic test required by policy.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic test failed.' }

# Hurdle rate: newest values published by the valuation date.
$treasury10Y = [decimal]0.0488 # U.S. Treasury, 2026-11-09 nominal 10-year par yield.
$impliedERP = [decimal]0.0420  # Damodaran, 2026-10-01 TTM adjusted-payout ERP.
$r = $treasury10Y + $impliedERP

# Research-stage common-equity inputs at 2026-09-30.
$shares = [decimal]4079.222444
$cash = [decimal]12153
$minimumOperatingCash = [decimal]5000
$excessAssets = $cash - $minimumOperatingCash
$debtSeptember = [decimal]34250
$commonEquitySeptember = [decimal]265789
$investedCapitalSeptember = $debtSeptember + $commonEquitySeptember - $excessAssets
$L = $debtSeptember / $investedCapitalSeptember

# Operating balance-sheet components at 2026-09-30. NWC excludes cash and debt.
$nwcSeptember = [decimal]66533 + [decimal]21532 + [decimal]3270 + [decimal]4137 - [decimal]78642 - [decimal]7044
$netPPESeptember = [decimal]296955
$otherNetOperatingAssetsSeptember = $investedCapitalSeptember - $minimumOperatingCash - $nwcSeptember - $netPPESeptember

# Roll the operating balance sheet from 2026-09-30 to the valuation date using
# 40/365 of the research TTM net-investment bridge. The pre-valuation cash flow
# is not discounted or added to excess assets.
$stubDays = [decimal]40
$daysPerYear = [decimal]365
$stubCapex = [decimal]27625 * $stubDays / $daysPerYear
$stubDA = [decimal]29978 * $stubDays / $daysPerYear
$stubWC = [decimal]4369 * $stubDays / $daysPerYear
$stubOther = [decimal]214 * $stubDays / $daysPerYear
$stubNetInvestment = $stubCapex - $stubDA + $stubWC + $stubOther
$startPPE = $netPPESeptember + $stubCapex - $stubDA
$startNWC = $nwcSeptember + $stubWC
$startOtherNOA = $otherNetOperatingAssetsSeptember + $stubOther
$startInvestedCapital = $minimumOperatingCash + $startPPE + $startNWC + $startOtherNOA
$startDebt = $debtSeptember + ($L * $stubNetInvestment)

# Latest-quarter annualized operating anchors.
$baseUpstreamRevenue = [decimal](7694 + 3498) * [decimal]4
$baseEnergyRevenue = [decimal](37086 + 50069) * [decimal]4
$baseChemicalRevenue = [decimal](2361 + 4084) * [decimal]4
$baseSpecialtyRevenue = [decimal](1594 + 4110) * [decimal]4
$q3AnnualRevenue = [decimal]110503 * [decimal]4
$q3AdjustedEarnings = [decimal]17505 * [decimal]4
$q3AdjustedNetMargin = $q3AdjustedEarnings / $q3AnnualRevenue
$q3CashCapex = [decimal]7002 * [decimal]4
$q3DA = [decimal]6803 * [decimal]4
$q3TaxRate = [decimal]0.26 # Company-reported effective rate; differs from simple statement division because of equity income.
$baseProduction = [decimal]4.496       # million boe/day
$baseEnergySales = [decimal]5.753      # million barrels/day
$baseChemicalSales = [decimal]19.552   # million metric tonnes/year
$baseSpecialtySales = [decimal]6.948   # million metric tonnes/year

# Existing debt is progressively refinanced. 2025 short-term borrowings cost
# 3.8%; the consolidated income-statement rate is lower because legacy debt is
# low coupon and some interest is capitalized.
$interestRates = Decimals '0.0275,0.0290,0.0305,0.0320,0.0335,0.0350,0.0365,0.0380,0.0390,0.0400'

# Scenario driver inputs. Segment revenue equals the Q3 annualized segment
# anchor times its physical-volume driver divided by the Q3 volume, times the
# stated price/mix index. NI margins are common-attributable and already expense
# SBC. Capex ratios contain nine explicit years; period 10 is solved so closing
# invested capital grows at the terminal rate.
$scenarios = @(
    [pscustomobject]@{
        ID='O1'; Name='Integrated conversion'; Probability=[decimal]0.24; TerminalGrowth=[decimal]0.025; ActivePeriods=10; LenderShare=$L
        Production=Decimals '4.75,4.95,5.15,5.50,5.60,5.70,5.79,5.87,5.94,6.01'
        UpPrice=Decimals '0.94,0.955,0.97,0.985,1.000,1.015,1.030,1.045,1.060,1.0812'
        EnergySales=Decimals '5.78,5.82,5.87,5.92,5.97,6.02,6.07,6.12,6.17,6.23'
        EnergyPrice=Decimals '0.90,0.915,0.930,0.945,0.960,0.975,0.990,1.005,1.020,1.0404'
        ChemicalSales=Decimals '19.70,20.00,20.40,20.80,21.20,21.60,22.00,22.40,22.80,23.03'
        ChemicalPrice=Decimals '0.96,0.975,0.990,1.005,1.020,1.035,1.050,1.065,1.080,1.1016'
        SpecialtySales=Decimals '7.10,7.25,7.45,7.70,7.95,8.15,8.35,8.55,8.72,8.89'
        SpecialtyPrice=Decimals '0.96,0.98,1.00,1.02,1.04,1.06,1.08,1.10,1.12,1.1424'
        NIMargin=Decimals '0.100,0.101,0.103,0.108,0.113,0.115,0.117,0.118,0.119,0.120'
        DARatio=Decimals '0.072,0.072,0.071,0.070,0.070,0.069,0.068,0.067,0.066,0.065'
        CapexRatio=Decimals '0.074,0.074,0.073,0.072,0.071,0.070,0.070,0.072,0.074'
        NWCRatio=Decimals '0.026,0.027,0.0275,0.028,0.0285,0.029,0.029,0.0295,0.0295,0.030'
        OtherRatio=Decimals '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'
        TaxRate=Decimals '0.270,0.270,0.270,0.270,0.270,0.270,0.270,0.270,0.270,0.270'; NCIShare=[decimal]0.03
    },
    [pscustomobject]@{
        ID='O2'; Name='Core asset growth'; Probability=[decimal]0.43; TerminalGrowth=[decimal]0.020; ActivePeriods=10; LenderShare=$L
        Production=Decimals '4.72,4.90,5.08,5.30,5.38,5.43,5.47,5.51,5.55,5.59'
        UpPrice=Decimals '0.93,0.945,0.960,0.975,0.990,1.005,1.020,1.035,1.050,1.071'
        EnergySales=Decimals '5.76,5.78,5.81,5.84,5.87,5.90,5.93,5.96,5.99,6.02'
        EnergyPrice=Decimals '0.89,0.905,0.920,0.935,0.950,0.965,0.980,0.995,1.010,1.0302'
        ChemicalSales=Decimals '19.60,19.75,19.90,20.05,20.20,20.35,20.50,20.65,20.80,20.95'
        ChemicalPrice=Decimals '0.94,0.955,0.970,0.985,1.000,1.015,1.030,1.045,1.060,1.0812'
        SpecialtySales=Decimals '7.00,7.08,7.16,7.24,7.32,7.40,7.48,7.56,7.64,7.72'
        SpecialtyPrice=Decimals '0.95,0.965,0.980,0.995,1.010,1.025,1.040,1.055,1.070,1.0914'
        NIMargin=Decimals '0.095,0.096,0.097,0.099,0.100,0.100,0.098,0.097,0.096,0.095'
        DARatio=Decimals '0.072,0.072,0.071,0.070,0.070,0.069,0.068,0.067,0.066,0.065'
        CapexRatio=Decimals '0.076,0.075,0.074,0.072,0.071,0.070,0.070,0.0715,0.073'
        NWCRatio=Decimals '0.027,0.0275,0.028,0.028,0.0285,0.0285,0.029,0.029,0.029,0.029'
        OtherRatio=Decimals '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002'
        TaxRate=Decimals '0.270,0.270,0.270,0.270,0.270,0.270,0.270,0.270,0.270,0.270'; NCIShare=[decimal]0.03
    },
    [pscustomobject]@{
        ID='O3'; Name='Execution dilution'; Probability=[decimal]0.23; TerminalGrowth=[decimal]0.010; ActivePeriods=10; LenderShare=$L
        Production=Decimals '4.55,4.60,4.62,4.60,4.56,4.52,4.49,4.46,4.43,4.40'
        UpPrice=Decimals '0.90,0.915,0.930,0.945,0.960,0.975,0.990,1.005,1.020,1.0302'
        EnergySales=Decimals '5.70,5.68,5.66,5.64,5.62,5.60,5.58,5.56,5.54,5.52'
        EnergyPrice=Decimals '0.86,0.875,0.890,0.905,0.920,0.935,0.950,0.965,0.980,0.9898'
        ChemicalSales=Decimals '19.20,19.10,19.00,18.95,18.90,18.85,18.80,18.75,18.70,18.65'
        ChemicalPrice=Decimals '0.90,0.915,0.930,0.945,0.960,0.975,0.990,1.005,1.020,1.0302'
        SpecialtySales=Decimals '6.90,6.92,6.94,6.96,6.98,7.00,7.02,7.04,7.06,7.08'
        SpecialtyPrice=Decimals '0.93,0.945,0.960,0.975,0.990,1.005,1.020,1.035,1.050,1.0605'
        NIMargin=Decimals '0.080,0.079,0.078,0.076,0.075,0.074,0.073,0.072,0.071,0.070'
        DARatio=Decimals '0.075,0.075,0.075,0.075,0.075,0.075,0.073,0.072,0.071,0.070'
        CapexRatio=Decimals '0.085,0.084,0.083,0.082,0.080,0.078,0.076,0.075,0.074'
        NWCRatio=Decimals '0.030,0.031,0.032,0.0325,0.033,0.033,0.033,0.033,0.033,0.033'
        OtherRatio=Decimals '0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003'
        TaxRate=Decimals '0.260,0.260,0.260,0.260,0.260,0.260,0.260,0.260,0.260,0.260'; NCIShare=[decimal]0.03
    },
    [pscustomobject]@{
        ID='O4'; Name='Transition displacement'; Probability=[decimal]0.065; TerminalGrowth=[decimal]0.000; ActivePeriods=10; LenderShare=$L
        Production=Decimals '4.60,4.68,4.72,4.55,4.30,4.05,3.85,3.70,3.58,3.50'
        UpPrice=Decimals '0.88,0.895,0.910,0.925,0.940,0.955,0.970,0.985,1.000,1.000'
        EnergySales=Decimals '5.68,5.62,5.50,5.25,4.95,4.70,4.50,4.35,4.25,4.20'
        EnergyPrice=Decimals '0.84,0.855,0.870,0.885,0.900,0.915,0.930,0.945,0.960,0.960'
        ChemicalSales=Decimals '19.00,18.80,18.50,18.00,17.40,16.80,16.30,15.90,15.60,15.40'
        ChemicalPrice=Decimals '0.88,0.895,0.910,0.925,0.940,0.955,0.970,0.985,1.000,1.000'
        SpecialtySales=Decimals '6.90,6.95,7.00,7.00,6.95,6.90,6.85,6.82,6.80,6.80'
        SpecialtyPrice=Decimals '0.92,0.935,0.950,0.965,0.980,0.995,1.010,1.025,1.040,1.040'
        NIMargin=Decimals '0.065,0.065,0.060,0.050,0.045,0.040,0.037,0.035,0.032,0.030'
        DARatio=Decimals '0.078,0.080,0.082,0.085,0.085,0.085,0.083,0.082,0.081,0.080'
        CapexRatio=Decimals '0.085,0.088,0.090,0.095,0.095,0.092,0.085,0.078,0.071'
        NWCRatio=Decimals '0.026,0.025,0.024,0.023,0.022,0.021,0.020,0.019,0.018,0.017'
        OtherRatio=Decimals '0.004,0.004,0.004,0.006,0.008,0.010,0.012,0.013,0.014,0.015'
        TaxRate=Decimals '0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250,0.250'; NCIShare=[decimal]0.03
    },
    [pscustomobject]@{
        ID='O5'; Name='Sovereign rupture'; Probability=[decimal]0.030; TerminalGrowth=[decimal]0.015; ActivePeriods=10; LenderShare=$L
        Production=Decimals '4.70,4.10,4.05,4.20,4.38,4.52,4.65,4.77,4.88,4.98'
        UpPrice=Decimals '0.92,0.935,0.950,0.965,0.980,0.995,1.010,1.025,1.040,1.0556'
        EnergySales=Decimals '5.72,5.55,5.52,5.58,5.64,5.70,5.76,5.82,5.88,5.94'
        EnergyPrice=Decimals '0.87,0.885,0.900,0.915,0.930,0.945,0.960,0.975,0.990,1.00485'
        ChemicalSales=Decimals '19.30,19.00,18.90,19.00,19.20,19.40,19.60,19.80,20.00,20.20'
        ChemicalPrice=Decimals '0.92,0.935,0.950,0.965,0.980,0.995,1.010,1.025,1.040,1.0556'
        SpecialtySales=Decimals '6.95,6.85,6.85,6.90,7.00,7.10,7.20,7.30,7.40,7.50'
        SpecialtyPrice=Decimals '0.94,0.955,0.970,0.985,1.000,1.015,1.030,1.045,1.060,1.0759'
        NIMargin=Decimals '0.060,0.055,0.065,0.070,0.070,0.070,0.072,0.075,0.078,0.080'
        DARatio=Decimals '0.080,0.080,0.080,0.078,0.076,0.075,0.074,0.073,0.071,0.070'
        CapexRatio=Decimals '0.085,0.088,0.085,0.082,0.080,0.080,0.079,0.078,0.077'
        NWCRatio=Decimals '0.026,0.021,0.020,0.021,0.022,0.023,0.0235,0.024,0.0245,0.025'
        OtherRatio=Decimals '0.005,0.005,0.005,0.004,0.004,0.004,0.0035,0.0035,0.003,0.003'
        TaxRate=Decimals '0.290,0.290,0.290,0.290,0.290,0.290,0.290,0.290,0.290,0.290'; NCIShare=[decimal]0.03
    },
    [pscustomobject]@{
        ID='O6'; Name='Solvency break'; Probability=[decimal]0.005; TerminalGrowth=[decimal]0; ActivePeriods=1; LenderShare=$L
        Production=Decimals '4.00,0,0,0,0,0,0,0,0,0'
        UpPrice=Decimals '0.80,0,0,0,0,0,0,0,0,0'
        EnergySales=Decimals '5.10,0,0,0,0,0,0,0,0,0'
        EnergyPrice=Decimals '0.72,0,0,0,0,0,0,0,0,0'
        ChemicalSales=Decimals '17.00,0,0,0,0,0,0,0,0,0'
        ChemicalPrice=Decimals '0.75,0,0,0,0,0,0,0,0,0'
        SpecialtySales=Decimals '6.00,0,0,0,0,0,0,0,0,0'
        SpecialtyPrice=Decimals '0.80,0,0,0,0,0,0,0,0,0'
        NIMargin=Decimals '-0.080,0,0,0,0,0,0,0,0,0'
        DARatio=Decimals '0.100,0,0,0,0,0,0,0,0,0'
        CapexRatio=Decimals '0.070'
        NWCRatio=Decimals '0.015,0,0,0,0,0,0,0,0,0'
        OtherRatio=Decimals '0.010,0,0,0,0,0,0,0,0,0'
        TaxRate=Decimals '0,0,0,0,0,0,0,0,0,0'; NCIShare=[decimal]0
    }
)

function Get-SegmentRevenue($Scenario, [int]$Index) {
    $upstream = $baseUpstreamRevenue * ($Scenario.Production[$Index] / $baseProduction) * $Scenario.UpPrice[$Index]
    $energy = $baseEnergyRevenue * ($Scenario.EnergySales[$Index] / $baseEnergySales) * $Scenario.EnergyPrice[$Index]
    $chemical = $baseChemicalRevenue * ($Scenario.ChemicalSales[$Index] / $baseChemicalSales) * $Scenario.ChemicalPrice[$Index]
    $specialty = $baseSpecialtyRevenue * ($Scenario.SpecialtySales[$Index] / $baseSpecialtySales) * $Scenario.SpecialtyPrice[$Index]
    return [pscustomobject]@{Upstream=$upstream;Energy=$energy;Chemical=$chemical;Specialty=$specialty;Total=($upstream+$energy+$chemical+$specialty)}
}

function Get-ScenarioModel($Scenario, [decimal]$DiscountRate = $r, [bool]$ZeroNetBorrowing = $false) {
    $rows = @()
    $openingDebt = $startDebt
    $openingPPE = $startPPE
    $openingNWC = $startNWC
    $openingOther = $startOtherNOA
    $openingIC = $startInvestedCapital
    $pvCash = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $date = ([datetime]'2026-11-09').AddYears($period).ToString('yyyy-MM-dd')
        if ($period -gt $Scenario.ActivePeriods) {
            $rows += [pscustomobject]@{Period=$period;Date=$date;Upstream=[decimal]0;Energy=[decimal]0;Chemical=[decimal]0;Specialty=[decimal]0;Revenue=[decimal]0;EBIT=[decimal]0;Interest=[decimal]0;PBT=[decimal]0;Tax=[decimal]0;NCI=[decimal]0;NI=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;Other=[decimal]0;NetInvestment=[decimal]0;NetBorrowing=[decimal]0;OwnerCash=[decimal]0;Debt=[decimal]0;InvestedCapital=[decimal]0;PV=[decimal]0;NIMargin=[decimal]0;DARatio=[decimal]0;CapexRatio=[decimal]0;TaxRate=[decimal]0}
            continue
        }

        $seg = Get-SegmentRevenue $Scenario $i
        $revenue = $seg.Total
        $interest = $openingDebt * $interestRates[$i]
        $ni = $revenue * $Scenario.NIMargin[$i]
        $netIncludingNCI = if (([decimal]1 - $Scenario.NCIShare) -eq 0) { $ni } else { $ni / ([decimal]1 - $Scenario.NCIShare) }
        $pbt = if (([decimal]1 - $Scenario.TaxRate[$i]) -eq 0) { $netIncludingNCI } else { $netIncludingNCI / ([decimal]1 - $Scenario.TaxRate[$i]) }
        $tax = $pbt * $Scenario.TaxRate[$i]
        $nci = $netIncludingNCI * $Scenario.NCIShare
        $ebit = $pbt + $interest
        $da = $revenue * $Scenario.DARatio[$i]
        $endingNWC = $revenue * $Scenario.NWCRatio[$i]
        $wc = $endingNWC - $openingNWC
        $other = $revenue * $Scenario.OtherRatio[$i]

        if ($period -lt 10) {
            $capex = $revenue * $Scenario.CapexRatio[$i]
        } else {
            # Solve P10 capex so invested capital grows at the terminal rate.
            $requiredNetInvestment = $Scenario.TerminalGrowth * $openingIC
            $capex = $da + $requiredNetInvestment - $wc - $other
        }
        $netInvestment = $capex - $da + $wc + $other
        $netBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $Scenario.LenderShare * $netInvestment }
        $ownerCash = $ni + $da - $capex - $wc - $other + $netBorrowing
        $endingDebt = $openingDebt + $netBorrowing
        $endingPPE = $openingPPE + $capex - $da
        $endingOther = $openingOther + $other
        $endingIC = $minimumOperatingCash + $endingPPE + $endingNWC + $endingOther
        $pv = $ownerCash * (Get-PVFactor $DiscountRate $period)
        $pvCash += $pv

        $rows += [pscustomobject]@{Period=$period;Date=$date;Upstream=$seg.Upstream;Energy=$seg.Energy;Chemical=$seg.Chemical;Specialty=$seg.Specialty;Revenue=$revenue;EBIT=$ebit;Interest=$interest;PBT=$pbt;Tax=$tax;NCI=$nci;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;Debt=$endingDebt;InvestedCapital=$endingIC;PV=$pv;NIMargin=($ni/$revenue);DARatio=($da/$revenue);CapexRatio=($capex/$revenue);TaxRate=$Scenario.TaxRate[$i]}

        $openingDebt = $endingDebt
        $openingPPE = $endingPPE
        $openingNWC = $endingNWC
        $openingOther = $endingOther
        $openingIC = $endingIC
    }

    $terminalValue = [decimal]0
    $terminalPV = [decimal]0
    $terminal = $null
    if ($Scenario.ActivePeriods -eq 10) {
        $row10 = $rows[9]
        $terminalRevenue = $row10.Revenue * ([decimal]1 + $Scenario.TerminalGrowth)
        $terminalNI = $terminalRevenue * $Scenario.NIMargin[9]
        $terminalInterest = $row10.Debt * $interestRates[9]
        $terminalDA = $terminalRevenue * $Scenario.DARatio[9]
        $terminalNWC = $terminalRevenue * $Scenario.NWCRatio[9]
        $terminalWC = $terminalNWC - ($row10.Revenue * $Scenario.NWCRatio[9])
        $terminalOther = $terminalRevenue * $Scenario.OtherRatio[9]
        $terminalNetInvestment = $Scenario.TerminalGrowth * $row10.InvestedCapital
        $terminalCapex = $terminalDA + $terminalNetInvestment - $terminalWC - $terminalOther
        $terminalNetBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $Scenario.LenderShare * $terminalNetInvestment }
        $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNetBorrowing
        $terminalValue = $terminalOwnerCash / ($DiscountRate - $Scenario.TerminalGrowth)
        $terminalPV = $terminalValue * (Get-PVFactor $DiscountRate 10)
        $afterTaxOperatingIncome = $terminalNI + ($terminalInterest * ([decimal]1 - $Scenario.TaxRate[9]))
        $reinvestmentRate = if ($afterTaxOperatingIncome -eq 0) { [decimal]0 } else { $terminalNetInvestment / $afterTaxOperatingIncome }
        $impliedRONIC = if ($reinvestmentRate -eq 0) { [decimal]0 } else { $Scenario.TerminalGrowth / $reinvestmentRate }
        $balanceSheetReturn = if ($row10.InvestedCapital -eq 0) { [decimal]0 } else { $afterTaxOperatingIncome / $row10.InvestedCapital }
        $terminal = [pscustomobject]@{Revenue=$terminalRevenue;NI=$terminalNI;DA=$terminalDA;Capex=$terminalCapex;WC=$terminalWC;Other=$terminalOther;NetInvestment=$terminalNetInvestment;NetBorrowing=$terminalNetBorrowing;OwnerCash=$terminalOwnerCash;Interest=$terminalInterest;AfterTaxOperatingIncome=$afterTaxOperatingIncome;ReinvestmentRate=$reinvestmentRate;ImpliedRONIC=$impliedRONIC;BalanceSheetReturn=$balanceSheetReturn;TerminalValue=$terminalValue;TerminalPV=$terminalPV}
    }

    $equityValueUnfloored = $pvCash + $terminalPV + $excessAssets
    $perShareUnfloored = $equityValueUnfloored / $shares
    $perShare = if ($perShareUnfloored -lt 0) { [decimal]0 } else { $perShareUnfloored }
    return [pscustomobject]@{Scenario=$Scenario;Rows=$rows;Terminal=$terminal;PVCash=$pvCash;TerminalPV=$terminalPV;EquityValue=$equityValueUnfloored;PerShareUnfloored=$perShareUnfloored;PerShare=$perShare}
}

function Get-PreFadeSensitivity($Scenario) {
    if ($Scenario.ActivePeriods -lt 10) { return [decimal]0 }
    # Mechanical sensitivity: retain P6 aggregate growth, NI, D&A, capex, NWC and
    # other-reinvestment ratios through P7-P10 and the terminal year. Terminal g
    # remains the scenario's g; this intentionally removes the modeled fade.
    $base = Get-ScenarioModel $Scenario
    $rows = @($base.Rows[0..5])
    $pv = [decimal]0
    foreach ($row in $rows) { $pv += $row.PV }
    $growthP6 = ($rows[5].Revenue / $rows[4].Revenue) - [decimal]1
    $niRatio = $rows[5].NIMargin
    $daRatio = $rows[5].DARatio
    $capexRatio = $rows[5].CapexRatio
    $nwcRatio = $Scenario.NWCRatio[5]
    $otherRatio = $Scenario.OtherRatio[5]
    $taxRate = $Scenario.TaxRate[5]
    $openingDebt = $rows[5].Debt
    $openingIC = $rows[5].InvestedCapital
    $openingNWC = $rows[5].Revenue * $nwcRatio
    $revenue = $rows[5].Revenue
    for ($period = 7; $period -le 10; $period++) {
        $revenue *= ([decimal]1 + $growthP6)
        $ni = $revenue * $niRatio
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $endingNWC = $revenue * $nwcRatio
        $wc = $endingNWC - $openingNWC
        $other = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wc + $other
        $borrow = $Scenario.LenderShare * $netInvestment
        $ownerCash = $ni - $netInvestment + $borrow
        $pv += $ownerCash * (Get-PVFactor $r $period)
        $openingDebt += $borrow
        $openingIC += $netInvestment
        $openingNWC = $endingNWC
    }
    $termRevenue = $revenue * ([decimal]1 + $Scenario.TerminalGrowth)
    $termNI = $termRevenue * $niRatio
    $termDA = $termRevenue * $daRatio
    $termCapex = $termRevenue * $capexRatio
    $termNWC = $termRevenue * $nwcRatio
    $termWC = $termNWC - $openingNWC
    $termOther = $termRevenue * $otherRatio
    $termNetInvestment = $termCapex - $termDA + $termWC + $termOther
    $termBorrow = $Scenario.LenderShare * $termNetInvestment
    $termOwnerCash = $termNI - $termNetInvestment + $termBorrow
    $tv = $termOwnerCash / ($r - $Scenario.TerminalGrowth)
    $equity = $pv + ($tv * (Get-PVFactor $r 10)) + $excessAssets
    return $equity / $shares
}

$models = @{}
foreach ($scenario in $scenarios) { $models[$scenario.ID] = Get-ScenarioModel $scenario }

$probabilitySum = [decimal]0
$weightedValue = [decimal]0
$weightedZeroBorrow = [decimal]0
$weightedLowRate = [decimal]0
$weightedHighRate = [decimal]0
foreach ($scenario in $scenarios) {
    $probabilitySum += $scenario.Probability
    $weightedValue += $scenario.Probability * $models[$scenario.ID].PerShare
    $weightedZeroBorrow += $scenario.Probability * (Get-ScenarioModel $scenario $r $true).PerShare
    $weightedLowRate += $scenario.Probability * (Get-ScenarioModel $scenario ($r - [decimal]0.01) $false).PerShare
    $weightedHighRate += $scenario.Probability * (Get-ScenarioModel $scenario ($r + [decimal]0.01) $false).PerShare
}
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) { throw 'Probabilities do not sum to one.' }

Write-Output "Decimal test: 10 / 4 = $known"
Write-Output "r = $treasury10Y + $impliedERP = $r"
Write-Output "Invested capital = $debtSeptember + $commonEquitySeptember - $excessAssets = $investedCapitalSeptember"
Write-Output ("L = debt / invested capital = {0:N6}%" -f ($L * 100))
Write-Output "Valuation-date rolled invested capital = $startInvestedCapital; debt = $startDebt"
Write-Output ("Q3 annualized: revenue={0}; adjusted NI margin={1}; cash capex={2}; D&A={3}; tax={4}" -f $q3AnnualRevenue,(Percent $q3AdjustedNetMargin 4),$q3CashCapex,$q3DA,(Percent $q3TaxRate 4))

foreach ($scenario in $scenarios) {
    $model = $models[$scenario.ID]
    Write-Output "`n$($scenario.ID) $($scenario.Name)"
    Write-Output 'P | Date | Upstream | Energy | Chemical | Specialty | Revenue | EBIT | Interest | PBT | Tax | NCI | NI common | D&A | Capex | WC | Other | Net borrow | Owner cash | Debt | Invested capital | PV'
    foreach ($row in $model.Rows) {
        Write-Output ("{0} | {1} | {2:N0} | {3:N0} | {4:N0} | {5:N0} | {6:N0} | {7:N0} | {8:N0} | {9:N0} | {10:N0} | {11:N0} | {12:N0} | {13:N0} | {14:N0} | {15:N0} | {16:N0} | {17:N0} | {18:N0} | {19:N0} | {20:N0} | {21:N0}" -f $row.Period,$row.Date,$row.Upstream,$row.Energy,$row.Chemical,$row.Specialty,$row.Revenue,$row.EBIT,$row.Interest,$row.PBT,$row.Tax,$row.NCI,$row.NI,$row.DA,$row.Capex,$row.WC,$row.Other,$row.NetBorrowing,$row.OwnerCash,$row.Debt,$row.InvestedCapital,$row.PV)
    }
    if ($null -ne $model.Terminal) {
        $t = $model.Terminal
        Write-Output ("Terminal: revenue={0:N0}; NI={1:N0}; D&A={2:N0}; capex={3:N0}; WC={4:N0}; other={5:N0}; net investment={6:N0}; net borrowing={7:N0}; owner cash={8:N0}; reinvestment={9}; RONIC={10}; BS return={11}; TV={12:N0}; PV(TV)={13:N0}" -f $t.Revenue,$t.NI,$t.DA,$t.Capex,$t.WC,$t.Other,$t.NetInvestment,$t.NetBorrowing,$t.OwnerCash,(Percent $t.ReinvestmentRate 2),(Percent $t.ImpliedRONIC 2),(Percent $t.BalanceSheetReturn 2),$t.TerminalValue,$t.TerminalPV)
    }
    $zeroBorrow = Get-ScenarioModel $scenario $r $true
    $lowRate = Get-ScenarioModel $scenario ($r - [decimal]0.01) $false
    $highRate = Get-ScenarioModel $scenario ($r + [decimal]0.01) $false
    $preFade = Get-PreFadeSensitivity $scenario
    Write-Output ("Explicit PV={0:N0}; terminal PV={1:N0}; excess assets={2:N0}; equity value={3:N0}" -f $model.PVCash,$model.TerminalPV,$excessAssets,$model.EquityValue)
    Write-Output ("Value/share={0:N2}; unfloored={1:N2}; zero-net-borrowing={2:N2}; r-100bp={3:N2}; r+100bp={4:N2}; pre-fade-held={5:N2}" -f $model.PerShare,$model.PerShareUnfloored,$zeroBorrow.PerShare,$lowRate.PerShare,$highRate.PerShare,$preFade)
    if ($scenario.ActivePeriods -eq 10) {
        $growth10 = ($model.Rows[9].Revenue / $model.Rows[8].Revenue) - [decimal]1
        Write-Output ("P10 revenue growth={0}; terminal g={1}; gap={2}" -f (Percent $growth10 3),(Percent $scenario.TerminalGrowth 3),(Percent ($growth10-$scenario.TerminalGrowth) 3))
    }
}

Write-Output "`nProbability sum = $probabilitySum"
Write-Output ("Probability-weighted scenario value per share = {0:N2}" -f $weightedValue)
Write-Output ("Weighted zero-net-borrowing value per share = {0:N2}" -f $weightedZeroBorrow)
Write-Output ("Weighted r-100bp value per share = {0:N2}" -f $weightedLowRate)
Write-Output ("Weighted r+100bp value per share = {0:N2}" -f $weightedHighRate)
Write-Output 'All model calculations completed.'
