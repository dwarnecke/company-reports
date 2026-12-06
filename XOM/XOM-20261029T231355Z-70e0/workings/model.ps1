param(
    [string]$Show = 'Summary',
    [string]$TerminalBasis = 'NOPAT',
    [string]$MoatPolicy = 'Enforce',
    [decimal]$RateOverride = [decimal]0.0925
)

$ErrorActionPreference = 'Stop'
$r = $RateOverride
$shares = [decimal]4.111911960
$excessAssets = [decimal]0.588
$baseUpRevenue = [decimal]41.644
$baseEnergyRevenue = [decimal]277.302
$baseChemRevenue = [decimal]23.493
$baseSpecRevenue = [decimal]18.525
$baseOtherRevenue = [decimal]7.793
$baseUpProduction = [decimal]4.7169
$baseEnergySales = [decimal]5.707
$baseChemSales = [decimal]21.092
$baseSpecSales = [decimal]7.611
$openingPPE = [decimal]296.226
$openingNWC = [decimal]13.746
$openingInvestedCapital = [decimal]303.908
$openingReserves = [decimal]19.311
$debt = [decimal]42.368
$minimumCash = [decimal]10.000
$nciRate = [decimal]0.025
$baseInterestExpense = [decimal]0.475
$one = [decimal]1

function F2([decimal]$x) { return ('{0:N2}' -f $x) }
function F3([decimal]$x) { return ('{0:N3}' -f $x) }
function P1([decimal]$x) { return ('{0:N1}%' -f ($x * [decimal]100)) }

$scenarios = @()

# SCENARIOS

$scenarios += @{
    ID='O1'; Name='Platform Shift'; Probability=[decimal]0.18; TerminalGrowth=[decimal]0.010; HasTerminal=$true
    UpProd=@([decimal]4.90,5.10,5.30,5.40,5.45,5.45,5.43,5.40,5.37,5.34)
    UpPrice=@([decimal]1.00,1.00,1.01,1.02,1.03,1.04,1.05,1.06,1.07,1.08)
    EnergySales=@([decimal]5.75,5.80,5.85,5.90,5.95,6.00,6.05,6.10,6.15,6.20)
    EnergyPrice=@([decimal]1.00,1.01,1.02,1.03,1.04,1.05,1.06,1.07,1.08,1.09)
    ChemSales=@([decimal]21.50,22.10,22.80,23.50,24.30,25.00,25.60,26.20,26.70,27.20)
    ChemPrice=@([decimal]1.00,1.01,1.02,1.03,1.04,1.05,1.06,1.07,1.08,1.09)
    SpecSales=@([decimal]7.80,7.95,8.15,8.40,8.70,9.00,9.30,9.60,9.90,10.20)
    SpecPrice=@([decimal]1.01,1.02,1.03,1.04,1.05,1.06,1.07,1.08,1.10,1.12)
    PlatformRevenue=@([decimal]0.50,1.50,4.00,8.00,15.00,24.00,34.00,43.00,50.00,56.00)
    OtherIndex=@([decimal]1.01,1.03,1.05,1.07,1.09,1.11,1.13,1.15,1.17,1.19)
    UpMargin=@([decimal]0.72,0.71,0.70,0.69,0.68,0.67,0.66,0.65,0.64,0.63)
    EnergyMargin=@([decimal]0.050,0.050,0.049,0.049,0.048,0.048,0.047,0.047,0.046,0.046)
    ChemMargin=@([decimal]0.090,0.092,0.095,0.098,0.100,0.102,0.104,0.105,0.106,0.107)
    SpecMargin=@([decimal]0.225,0.228,0.230,0.232,0.235,0.238,0.240,0.242,0.244,0.246)
    PlatformMargin=@([decimal]-0.80,-0.40,-0.10,0.03,0.10,0.15,0.18,0.20,0.21,0.22)
    CorpCost=@([decimal]5.50,5.60,5.70,5.80,5.90,6.00,6.10,6.20,6.30,6.40)
    TaxRate=@([decimal]0.27,0.27,0.27,0.27,0.275,0.275,0.28,0.28,0.28,0.28)
    Capex=@([decimal]31.00,33.00,34.00,35.00,35.00,36.00,38.00,40.00,41.00,41.50)
    RegularDA=@([decimal]30.50,31.50,32.50,33.50,34.00,34.50,35.00,35.50,36.00,36.50)
    Impairment=@([decimal]0,0,0,0,0,0,0,0,0,0)
    NWCRatio=@([decimal]0.035,0.0345,0.034,0.0335,0.033,0.0328,0.0326,0.0324,0.0322,0.0320)
    OtherReinvestment=@([decimal]0,0,0,0,0,0,0,0,0,0)
    RRR=@([decimal]0.95,1.05,1.10,1.10,1.05,1.05,1.05,1.05,1.05,1.05)
    PermanentLoss=@([decimal]0,0,0,0,0,0,0,0,0,0)
    PlatformCount=@([decimal]0,1,1,2,2,2,2,2,2,2)
    Solvency=@([decimal]0,0,0,0,0,0,0,0,0,0)
}

$scenarios += @{
    ID='O2'; Name='Core Renewal'; Probability=[decimal]0.49; TerminalGrowth=[decimal]0.010; HasTerminal=$true
    UpProd=@([decimal]4.95,5.15,5.35,5.50,5.55,5.58,5.60,5.62,5.64,5.66)
    UpPrice=@([decimal]0.99,0.99,1.00,1.01,1.02,1.03,1.04,1.05,1.06,1.07)
    EnergySales=@([decimal]5.75,5.78,5.82,5.86,5.90,5.93,5.95,5.97,5.99,6.00)
    EnergyPrice=@([decimal]1.00,1.01,1.02,1.03,1.04,1.05,1.06,1.07,1.08,1.09)
    ChemSales=@([decimal]21.40,22.00,22.80,23.50,24.20,24.80,25.30,25.70,26.10,26.50)
    ChemPrice=@([decimal]1.00,1.01,1.02,1.03,1.04,1.05,1.06,1.07,1.08,1.09)
    SpecSales=@([decimal]7.75,7.85,8.00,8.15,8.30,8.45,8.60,8.75,8.88,9.00)
    SpecPrice=@([decimal]1.01,1.02,1.03,1.04,1.05,1.06,1.07,1.08,1.09,1.10)
    PlatformRevenue=@([decimal]0,0,0,0,0,0,0,0,0,0)
    OtherIndex=@([decimal]1.01,1.03,1.05,1.07,1.09,1.11,1.13,1.15,1.17,1.19)
    UpMargin=@([decimal]0.70,0.69,0.68,0.67,0.66,0.66,0.65,0.65,0.64,0.64)
    EnergyMargin=@([decimal]0.048,0.048,0.047,0.047,0.046,0.046,0.045,0.045,0.044,0.043)
    ChemMargin=@([decimal]0.085,0.087,0.089,0.091,0.092,0.093,0.094,0.095,0.095,0.095)
    SpecMargin=@([decimal]0.220,0.222,0.224,0.226,0.228,0.230,0.231,0.232,0.232,0.232)
    PlatformMargin=@([decimal]0,0,0,0,0,0,0,0,0,0)
    CorpCost=@([decimal]5.30,5.40,5.50,5.60,5.70,5.80,5.90,6.00,6.10,6.20)
    TaxRate=@([decimal]0.27,0.27,0.27,0.27,0.275,0.275,0.28,0.28,0.28,0.28)
    Capex=@([decimal]29.50,31.00,32.00,33.00,33.00,33.00,34.50,36.00,37.50,38.50)
    RegularDA=@([decimal]30.50,31.00,31.50,32.00,32.50,33.00,33.50,34.00,34.25,34.50)
    Impairment=@([decimal]0,0,0,0,0,0,0,0,0,0)
    NWCRatio=@([decimal]0.034,0.0338,0.0336,0.0334,0.0332,0.0330,0.0328,0.0326,0.0324,0.0322)
    OtherReinvestment=@([decimal]0,0,0,0,0,0,0,0,0,0)
    RRR=@([decimal]0.90,1.00,1.10,1.10,1.05,1.02,1.03,1.04,1.05,1.05)
    PermanentLoss=@([decimal]0,0,0,0,0,0,0,0,0,0)
    PlatformCount=@([decimal]0,0,0,0,0,0,0,0,0,0)
    Solvency=@([decimal]0,0,0,0,0,0,0,0,0,0)
}

$scenarios += @{
    ID='O3'; Name='Core Erosion'; Probability=[decimal]0.24; TerminalGrowth=[decimal]0.000; HasTerminal=$true
    UpProd=@([decimal]4.85,4.95,5.00,4.95,4.85,4.70,4.55,4.40,4.25,4.10)
    UpPrice=@([decimal]0.98,0.97,0.97,0.98,0.99,1.00,1.01,1.02,1.03,1.04)
    EnergySales=@([decimal]5.70,5.68,5.65,5.60,5.50,5.40,5.30,5.20,5.10,5.00)
    EnergyPrice=@([decimal]0.99,1.00,1.01,1.02,1.03,1.04,1.05,1.06,1.07,1.08)
    ChemSales=@([decimal]21.20,21.40,21.50,21.40,21.20,20.90,20.60,20.30,20.00,19.70)
    ChemPrice=@([decimal]0.99,1.00,1.01,1.02,1.03,1.04,1.05,1.06,1.07,1.08)
    SpecSales=@([decimal]7.65,7.70,7.72,7.70,7.65,7.58,7.50,7.42,7.34,7.25)
    SpecPrice=@([decimal]1.00,1.01,1.02,1.03,1.04,1.05,1.06,1.07,1.08,1.09)
    PlatformRevenue=@([decimal]0,0,0,0,0,0,0,0,0,0)
    OtherIndex=@([decimal]1.00,1.01,1.02,1.03,1.04,1.05,1.06,1.07,1.08,1.09)
    UpMargin=@([decimal]0.68,0.67,0.66,0.65,0.64,0.63,0.62,0.61,0.60,0.58)
    EnergyMargin=@([decimal]0.045,0.044,0.043,0.042,0.040,0.038,0.037,0.035,0.033,0.032)
    ChemMargin=@([decimal]0.080,0.079,0.078,0.075,0.072,0.068,0.064,0.060,0.055,0.050)
    SpecMargin=@([decimal]0.215,0.212,0.210,0.207,0.204,0.200,0.196,0.192,0.188,0.185)
    PlatformMargin=@([decimal]0,0,0,0,0,0,0,0,0,0)
    CorpCost=@([decimal]5.20,5.20,5.25,5.30,5.35,5.40,5.45,5.50,5.50,5.50)
    TaxRate=@([decimal]0.27,0.27,0.27,0.27,0.275,0.275,0.28,0.28,0.28,0.28)
    Capex=@([decimal]28.00,28.00,27.50,27.00,26.00,25.00,24.00,24.00,24.50,25.00)
    RegularDA=@([decimal]29.80,30.00,30.00,29.80,29.50,29.00,28.00,27.00,26.00,25.00)
    Impairment=@([decimal]0,0,0,0,0,0,0,0,0,0)
    NWCRatio=@([decimal]0.034,0.034,0.034,0.034,0.0338,0.0336,0.0334,0.0332,0.0330,0.0328)
    OtherReinvestment=@([decimal]0,0,0,0,0,0,0,0,0,0)
    RRR=@([decimal]0.80,0.85,0.90,0.85,0.80,0.75,0.70,0.65,0.60,0.55)
    PermanentLoss=@([decimal]0,0,0,0,0,0,0,0,0,0)
    PlatformCount=@([decimal]0,0,0,0,0,0,0,0,0,0)
    Solvency=@([decimal]0,0,0,0,0,0,0,0,0,0)
}

$scenarios += @{
    ID='O4'; Name='Franchise Impairment'; Probability=[decimal]0.08; TerminalGrowth=[decimal]0.000; HasTerminal=$true
    UpProd=@([decimal]4.80,4.90,3.75,3.70,3.65,3.60,3.55,3.50,3.45,3.40)
    UpPrice=@([decimal]0.98,0.98,0.95,0.96,0.97,0.98,0.99,1.00,1.01,1.02)
    EnergySales=@([decimal]5.65,5.70,4.45,4.40,4.35,4.30,4.25,4.20,4.15,4.10)
    EnergyPrice=@([decimal]0.99,1.00,0.97,0.98,0.99,1.00,1.01,1.02,1.03,1.04)
    ChemSales=@([decimal]21.00,21.20,16.80,16.70,16.60,16.50,16.40,16.30,16.20,16.10)
    ChemPrice=@([decimal]0.99,1.00,0.97,0.98,0.99,1.00,1.01,1.02,1.03,1.04)
    SpecSales=@([decimal]7.60,7.65,6.10,6.05,6.00,5.95,5.90,5.85,5.80,5.75)
    SpecPrice=@([decimal]1.00,1.01,0.98,0.99,1.00,1.01,1.02,1.03,1.04,1.05)
    PlatformRevenue=@([decimal]0,0,0,0,0,0,0,0,0,0)
    OtherIndex=@([decimal]1.00,1.01,0.80,0.80,0.81,0.82,0.83,0.84,0.85,0.86)
    UpMargin=@([decimal]0.65,0.64,0.45,0.45,0.45,0.45,0.46,0.46,0.46,0.46)
    EnergyMargin=@([decimal]0.040,0.040,0.010,0.012,0.014,0.016,0.018,0.020,0.020,0.020)
    ChemMargin=@([decimal]0.070,0.070,-0.030,-0.010,0.000,0.010,0.020,0.025,0.030,0.030)
    SpecMargin=@([decimal]0.200,0.200,0.120,0.125,0.130,0.135,0.140,0.145,0.150,0.160)
    PlatformMargin=@([decimal]0,0,0,0,0,0,0,0,0,0)
    CorpCost=@([decimal]5.50,5.60,6.50,6.40,6.30,6.20,6.10,6.00,6.00,6.00)
    TaxRate=@([decimal]0.27,0.27,0.27,0.27,0.275,0.275,0.28,0.28,0.28,0.28)
    Capex=@([decimal]26.00,26.00,22.00,21.00,20.00,19.00,19.00,18.50,18.50,19.00)
    RegularDA=@([decimal]29.50,29.50,28.00,25.00,24.00,23.00,22.00,21.00,20.00,19.00)
    Impairment=@([decimal]0,0,20.00,2.00,1.00,0,0,0,0,0)
    NWCRatio=@([decimal]0.035,0.035,0.045,0.042,0.040,0.039,0.038,0.037,0.036,0.035)
    OtherReinvestment=@([decimal]0,0,5.00,4.00,3.00,2.00,1.00,1.00,0,0)
    RRR=@([decimal]0.80,0.80,0.40,0.50,0.60,0.60,0.60,0.55,0.55,0.50)
    PermanentLoss=@([decimal]0,0,0.21,0.22,0.23,0.24,0.25,0.26,0.27,0.28)
    PlatformCount=@([decimal]0,0,0,0,0,0,0,0,0,0)
    Solvency=@([decimal]0,0,0,0,0,0,0,0,0,0)
}

$scenarios += @{
    ID='O5'; Name='Solvency Break'; Probability=[decimal]0.01; TerminalGrowth=[decimal]0.000; HasTerminal=$false
    UpProd=@([decimal]4.70,3.00,1.50,0,0,0,0,0,0,0)
    UpPrice=@([decimal]0.95,0.70,0.50,0,0,0,0,0,0,0)
    EnergySales=@([decimal]5.50,3.50,1.50,0,0,0,0,0,0,0)
    EnergyPrice=@([decimal]0.95,0.75,0.60,0,0,0,0,0,0,0)
    ChemSales=@([decimal]20.00,12.00,5.00,0,0,0,0,0,0,0)
    ChemPrice=@([decimal]0.95,0.75,0.60,0,0,0,0,0,0,0)
    SpecSales=@([decimal]7.30,4.00,1.50,0,0,0,0,0,0,0)
    SpecPrice=@([decimal]0.97,0.80,0.60,0,0,0,0,0,0,0)
    PlatformRevenue=@([decimal]0,0,0,0,0,0,0,0,0,0)
    OtherIndex=@([decimal]0.90,0.50,0.20,0,0,0,0,0,0,0)
    UpMargin=@([decimal]0.55,-0.10,-0.50,0,0,0,0,0,0,0)
    EnergyMargin=@([decimal]0.030,-0.050,-0.200,0,0,0,0,0,0,0)
    ChemMargin=@([decimal]0.050,-0.100,-0.300,0,0,0,0,0,0,0)
    SpecMargin=@([decimal]0.180,0.000,-0.200,0,0,0,0,0,0,0)
    PlatformMargin=@([decimal]0,0,0,0,0,0,0,0,0,0)
    CorpCost=@([decimal]5.50,8.00,10.00,0,0,0,0,0,0,0)
    TaxRate=@([decimal]0.27,0.27,0.27,0,0,0,0,0,0,0)
    Capex=@([decimal]24.00,15.00,5.00,0,0,0,0,0,0,0)
    RegularDA=@([decimal]29.00,20.00,8.00,0,0,0,0,0,0,0)
    Impairment=@([decimal]0,30.00,80.00,0,0,0,0,0,0,0)
    NWCRatio=@([decimal]0.040,0.060,0.020,0,0,0,0,0,0,0)
    OtherReinvestment=@([decimal]0,50.00,100.00,0,0,0,0,0,0,0)
    RRR=@([decimal]0.70,0.30,0.00,0,0,0,0,0,0,0)
    PermanentLoss=@([decimal]0,0.40,0.70,1,1,1,1,1,1,1)
    PlatformCount=@([decimal]0,0,0,0,0,0,0,0,0,0)
    Solvency=@([decimal]0,0,1,1,1,1,1,1,1,1)
}

# ENGINE

function Get-ScenarioModel([hashtable]$s) {
    $rows = @()
    $ppe = $openingPPE
    $nwc = $openingNWC
    $ic = $openingInvestedCapital
    $reserves = $openingReserves
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0
    $cumProduction = [decimal]0
    $cumAdditions = [decimal]0
    $sbc = [decimal]1.05

    for ($i=0; $i -lt 10; $i++) {
        $defaultedBefore = $false
        if (($i -gt 0) -and ($s.Solvency[$i-1] -eq [decimal]1)) { $defaultedBefore = $true }

        if ($defaultedBefore) {
            $upRev=[decimal]0; $energyRev=[decimal]0; $chemRev=[decimal]0; $specRev=[decimal]0
            $platformRev=[decimal]0; $otherRev=[decimal]0; $revenue=[decimal]0; $pretax=[decimal]0
            $tax=[decimal]0; $nci=[decimal]0; $ni=[decimal]0; $da=[decimal]0; $capex=[decimal]0
            $endNWC=[decimal]0; $wcInvestment=[decimal]0; $otherReinv=[decimal]0; $ownerCash=[decimal]0
            $ownerCashMargin=[decimal]0; $ownerFunding=[decimal]0; $ppe=[decimal]0; $ic=[decimal]0
            $reserves=[decimal]0; $sbcExpense=[decimal]0; $platformShare=[decimal]0
            $productionBboe=[decimal]0; $reserveAdditions=[decimal]0
        } else {
            $energySalesDriver=$s.EnergySales[$i]
            $chemSalesDriver=$s.ChemSales[$i]
            $specSalesDriver=$s.SpecSales[$i]
            $chemMarginDriver=$s.ChemMargin[$i]
            $specMarginDriver=$s.SpecMargin[$i]
            if (($MoatPolicy -eq 'Enforce') -and (($s.ID -eq 'O1') -or ($s.ID -eq 'O2'))) {
                $energySalesDriver=$s.EnergySales[0]
                $chemSalesDriver=$s.ChemSales[0]
                $specSalesDriver=$s.SpecSales[0]
                $chemMarginDriver=$s.ChemMargin[0]
                $specMarginDriver=$s.SpecMargin[0]
            }
            $upRev = $baseUpRevenue * $s.UpProd[$i] / $baseUpProduction * $s.UpPrice[$i]
            $energyRev = $baseEnergyRevenue * $energySalesDriver / $baseEnergySales * $s.EnergyPrice[$i]
            $chemRev = $baseChemRevenue * $chemSalesDriver / $baseChemSales * $s.ChemPrice[$i]
            $specRev = $baseSpecRevenue * $specSalesDriver / $baseSpecSales * $s.SpecPrice[$i]
            $platformRev = $s.PlatformRevenue[$i]
            $otherRev = $baseOtherRevenue * $s.OtherIndex[$i]
            $revenue = $upRev + $energyRev + $chemRev + $specRev + $platformRev + $otherRev
            $pretax = $upRev*$s.UpMargin[$i] + $energyRev*$s.EnergyMargin[$i] +
                $chemRev*$chemMarginDriver + $specRev*$specMarginDriver +
                $platformRev*$s.PlatformMargin[$i] - $s.CorpCost[$i] - $s.Impairment[$i]
            if ($pretax -gt [decimal]0) { $tax = $pretax * $s.TaxRate[$i] } else { $tax = [decimal]0 }
            $afterTax = $pretax - $tax
            if ($afterTax -gt [decimal]0) { $nci = $afterTax * $nciRate } else { $nci = [decimal]0 }
            $ni = $afterTax - $nci
            $da = $s.RegularDA[$i] + $s.Impairment[$i]
            $capex = $s.Capex[$i]
            $endNWC = $revenue * $s.NWCRatio[$i]
            $wcInvestment = $endNWC - $nwc
            $otherReinv = $s.OtherReinvestment[$i]
            $ownerCash = $ni + $da - $capex - $wcInvestment - $otherReinv
            if ($revenue -ne [decimal]0) { $ownerCashMargin = $ownerCash / $revenue } else { $ownerCashMargin=[decimal]0 }
            if ($ownerCash -lt [decimal]0) { $ownerFunding = -$ownerCash } else { $ownerFunding = [decimal]0 }
            $ppe = $ppe + $capex - $da
            $ic = $ic + $capex - $da + $wcInvestment + $otherReinv
            $nwc = $endNWC
            $productionBboe = $s.UpProd[$i] * [decimal]365 / [decimal]1000
            $reserveAdditions = $productionBboe * $s.RRR[$i]
            $reserves = $reserves + $reserveAdditions - $productionBboe
            $cumProduction += $productionBboe
            $cumAdditions += $reserveAdditions
            $sbcExpense = $sbc
            $sbc = $sbc * [decimal]1.03
            if ($revenue -gt [decimal]0) { $platformShare = $platformRev/$revenue } else { $platformShare=[decimal]0 }
        }

        $discountFactor = $discountFactor * ($one + $r)
        $pvOwnerCash = $ownerCash / $discountFactor
        $pvExplicit += $pvOwnerCash
        if ($cumProduction -gt [decimal]0) { $cumRRR = $cumAdditions/$cumProduction } else { $cumRRR=[decimal]0 }
        $date = ('{0}-10-29' -f (2027+$i))
        $row = [pscustomobject]@{
            Period=$i+1; Date=$date; UpProd=$s.UpProd[$i]; UpRev=$upRev; EnergySales=$energySalesDriver
            EnergyRev=$energyRev; ChemSales=$chemSalesDriver; ChemRev=$chemRev; SpecSales=$specSalesDriver
            SpecRev=$specRev; PlatformRev=$platformRev; OtherRev=$otherRev; Revenue=$revenue
            Pretax=$pretax; Tax=$tax; NCI=$nci; NetIncome=$ni; DandA=$da; Capex=$capex
            NWC=$endNWC; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinv
            OwnerCash=$ownerCash; OwnerCashMargin=$ownerCashMargin; PV=$pvOwnerCash
            PPE=$ppe; InvestedCapital=$ic; OtherInvested=($ic-$ppe-$endNWC); Debt=$debt; MinimumCash=$minimumCash
            OwnerFunding=$ownerFunding; SBC=$sbcExpense; RRR=$s.RRR[$i]; CumRRR=$cumRRR
            Reserves=$reserves; PermanentLoss=$s.PermanentLoss[$i]; PlatformCount=$s.PlatformCount[$i]
            PlatformShare=$platformShare; Solvency=$s.Solvency[$i]
        }
        $rows += $row
    }

    $rollingProduction=[decimal]0
    $rollingAdditions=[decimal]0
    $rollingMargin=[decimal]0
    $rollingProdAvg=[decimal]0
    for ($i=5; $i -lt 10; $i++) {
        $rollingProduction += $s.UpProd[$i] * [decimal]365 / [decimal]1000
        $rollingAdditions += $s.UpProd[$i] * [decimal]365 / [decimal]1000 * $s.RRR[$i]
        $rollingMargin += $rows[$i].OwnerCashMargin
        $rollingProdAvg += $s.UpProd[$i]
    }
    if ($rollingProduction -gt [decimal]0) { $rollingRRR=$rollingAdditions/$rollingProduction } else { $rollingRRR=[decimal]0 }
    $rollingMargin=$rollingMargin/[decimal]5
    $rollingProdAvg=$rollingProdAvg/[decimal]5

    for ($i=0; $i -lt 10; $i++) {
        $o5Pass = [decimal]0
        if ($rows[$i].Solvency -eq [decimal]1) { $o5Pass=[decimal]1 }
        $threeLow=$false
        if ($i -ge 2) {
            if (($rows[$i].OwnerCashMargin -lt [decimal]0.04) -and
                ($rows[$i-1].OwnerCashMargin -lt [decimal]0.04) -and
                ($rows[$i-2].OwnerCashMargin -lt [decimal]0.04)) { $threeLow=$true }
        }
        $o4Pass=[decimal]0
        if (($rows[$i].PermanentLoss -ge [decimal]0.20) -or
            (($rows[$i].PermanentLoss -ge [decimal]0.10) -and $threeLow)) { $o4Pass=[decimal]1 }
        $o1Pass=[decimal]0
        if ($i -ge 1) {
            if (($rows[$i].PlatformCount -ge [decimal]2) -and ($rows[$i-1].PlatformCount -ge [decimal]2) -and
                ($rows[$i].PlatformShare -ge [decimal]0.10) -and ($rows[$i-1].PlatformShare -ge [decimal]0.10)) { $o1Pass=[decimal]1 }
        }
        $o2Pass=[decimal]0
        if ($i -eq 9) {
            if (($rows[9].CumRRR -ge [decimal]1.00) -and ($rollingRRR -ge [decimal]1.00) -and
                ($rollingProdAvg -ge [decimal]4.736) -and ($rollingMargin -ge [decimal]0.06)) { $o2Pass=[decimal]1 }
        }
        $assigned='Pending'
        if ($o5Pass -eq [decimal]1) { $assigned='O5' }
        elseif ($o4Pass -eq [decimal]1) { $assigned='O4' }
        elseif ($i -eq 9 -and $o1Pass -eq [decimal]1) { $assigned='O1' }
        elseif ($i -eq 9 -and $o2Pass -eq [decimal]1) { $assigned='O2' }
        elseif ($i -eq 9) { $assigned='O3' }
        $rows[$i] | Add-Member -NotePropertyName O5Pass -NotePropertyValue $o5Pass
        $rows[$i] | Add-Member -NotePropertyName O4Pass -NotePropertyValue $o4Pass
        $rows[$i] | Add-Member -NotePropertyName O1Pass -NotePropertyValue $o1Pass
        $rows[$i] | Add-Member -NotePropertyName O2Pass -NotePropertyValue $o2Pass
        $rows[$i] | Add-Member -NotePropertyName Assigned -NotePropertyValue $assigned
    }

    $terminal = $null
    $pvTerminal=[decimal]0
    $terminalOCF=[decimal]0
    $terminalValue=[decimal]0
    if ($s.HasTerminal) {
        $last=$rows[9]
        $g=$s.TerminalGrowth
        $termRevenue=$last.Revenue*($one+$g)
        $termAfterTaxInterest = $baseInterestExpense * ($one-$s.TaxRate[9])
        $lastNOPAT = $last.NetIncome + $termAfterTaxInterest
        if ($TerminalBasis -eq 'NI') {
            $termNI = $last.NetIncome * ($one+$g)
            $termNOPAT = $termNI + $termAfterTaxInterest
        } else {
            $termNOPAT = $lastNOPAT * ($one+$g)
            $termNI = $termNOPAT - $termAfterTaxInterest
        }
        $termNIMargin=$termNI/$termRevenue
        $termDA=$last.DandA*($one+$g)
        $termNWC=$last.NWC*($one+$g)
        $termWCInvestment=$termNWC-$last.NWC
        if ($g -gt [decimal]0) {
            if ($TerminalBasis -eq 'NI') { $termReinvestment=$termNI*$g/$r }
            else { $termReinvestment=$termNOPAT*$g/$r }
        } else { $termReinvestment=[decimal]0 }
        $termCapex=$termDA+$termReinvestment-$termWCInvestment
        $terminalOCF=$termNI+$termDA-$termCapex-$termWCInvestment
        $terminalValue=$terminalOCF/($r-$g)
        $pvTerminal=$terminalValue/$discountFactor
        if ($termNOPAT -ne [decimal]0) { $reinvRate=$termReinvestment/$termNOPAT } else { $reinvRate=[decimal]0 }
        if ($reinvRate -ne [decimal]0) { $ronicFormula=$g/$reinvRate } else { $ronicFormula=[decimal]0 }
        $termIC=$last.InvestedCapital+$termReinvestment
        if ($termReinvestment -ne [decimal]0) { $ronicBS=($termNOPAT-$lastNOPAT)/$termReinvestment } else { $ronicBS=[decimal]0 }
        $terminal=[pscustomobject]@{
            Growth=$g; Revenue=$termRevenue; NIMargin=$termNIMargin; NetIncome=$termNI; NOPAT=$termNOPAT; DandA=$termDA
            Capex=$termCapex; NWC=$termNWC; WCInvestment=$termWCInvestment
            NetReinvestment=$termReinvestment; ReinvestmentRate=$reinvRate; RONICFormula=$ronicFormula
            InvestedCapital=$termIC; RONICBalanceSheet=$ronicBS; OwnerCash=$terminalOCF
            TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        }
    }

    $unfloored=$pvExplicit+$pvTerminal+$excessAssets
    if ($unfloored -lt [decimal]0) { $equity=[decimal]0 } else { $equity=$unfloored }
    $perShare=$equity/$shares

    function Rate-Value([decimal]$rate) {
        $factor=[decimal]1
        $pv=[decimal]0
        foreach($row in $rows) {
            $factor=$factor*($one+$rate)
            $pv += $row.OwnerCash/$factor
        }
        if ($s.HasTerminal) {
            $tv=$terminalOCF/($rate-$s.TerminalGrowth)
            $pv += $tv/$factor
        }
        $pv += $excessAssets
        if ($pv -lt [decimal]0) { return [decimal]0 }
        return $pv/$shares
    }

    $rateDown=Rate-Value ($r-[decimal]0.01)
    $rateUp=Rate-Value ($r+[decimal]0.01)

    $prefadePerShare=[decimal]0
    if ($s.HasTerminal) {
        $factor=[decimal]1
        $pv=[decimal]0
        for($i=0;$i -lt 5;$i++) {
            $factor=$factor*($one+$r)
            $pv += $rows[$i].OwnerCash/$factor
        }
        $growth5=$rows[4].Revenue/$rows[3].Revenue-$one
        $niMargin5=$rows[4].NetIncome/$rows[4].Revenue
        $daRatio5=$rows[4].DandA/$rows[4].Revenue
        $capexRatio5=$rows[4].Capex/$rows[4].Revenue
        $nwcRatio5=$rows[4].NWC/$rows[4].Revenue
        $otherRatio5=$rows[4].OtherReinvestment/$rows[4].Revenue
        $altRevenue=$rows[4].Revenue
        $altNWC=$rows[4].NWC
        for($i=5;$i -lt 10;$i++) {
            $altRevenue=$altRevenue*($one+$growth5)
            $altNI=$altRevenue*$niMargin5
            $altDA=$altRevenue*$daRatio5
            $altCapex=$altRevenue*$capexRatio5
            $newNWC=$altRevenue*$nwcRatio5
            $altWC=$newNWC-$altNWC
            $altOther=$altRevenue*$otherRatio5
            $altOCF=$altNI+$altDA-$altCapex-$altWC-$altOther
            $factor=$factor*($one+$r)
            $pv += $altOCF/$factor
            $altNWC=$newNWC
        }
        $termAltRevenue=$altRevenue*($one+$s.TerminalGrowth)
        $termAltNI=$termAltRevenue*$niMargin5
        $termAltDA=$termAltRevenue*$daRatio5
        $termAltCapex=$termAltRevenue*$capexRatio5
        $termAltNWC=$termAltRevenue*$nwcRatio5
        $termAltWC=$termAltNWC-$altNWC
        $termAltOther=$termAltRevenue*$otherRatio5
        $termAltOCF=$termAltNI+$termAltDA-$termAltCapex-$termAltWC-$termAltOther
        $tvAlt=$termAltOCF/($r-$s.TerminalGrowth)
        $pv += $tvAlt/$factor+$excessAssets
        if ($pv -gt [decimal]0) { $prefadePerShare=$pv/$shares }
    }

    return @{
        Scenario=$s; Rows=$rows; Terminal=$terminal; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
        Unfloored=$unfloored; Equity=$equity; PerShare=$perShare; RateDown=$rateDown; RateUp=$rateUp
        PrefadePerShare=$prefadePerShare; RollingRRR=$rollingRRR; RollingProduction=$rollingProdAvg
        RollingMargin=$rollingMargin
    }
}

$models=@()
foreach($s in $scenarios) { $models += Get-ScenarioModel $s }

if ($Show -eq 'Summary') {
    'CONTROL|1+1=' + ([decimal]1+[decimal]1)
    'ID|Name|Probability|PV explicit|PV terminal|Excess|Unfloored equity|Equity|Per share|r-100bp|r+100bp|Pre-fade ratios'
    foreach($m in $models) {
        $s=$m.Scenario
        $line=@(
            $s.ID,$s.Name,(P1 $s.Probability),(F2 $m.PVExplicit),(F2 $m.PVTerminal),(F3 $excessAssets),
            (F2 $m.Unfloored),(F2 $m.Equity),(F2 $m.PerShare),(F2 $m.RateDown),(F2 $m.RateUp),(F2 $m.PrefadePerShare)
        ) -join '|'
        $line
    }
    $weighted=[decimal]0
    foreach($m in $models) { $weighted += $m.Scenario.Probability*$m.PerShare }
    'WEIGHTED|' + (F2 $weighted)
    exit
}

if ($Show -eq 'P1Components') {
    'P1_COMPONENTS|USD billions|day-weighted timing decomposition of each modeled P1'
    'ID|Slice|Days|Revenue|NI common|D&A|Capex|WC invest|Owner cash'
    $slices = @(
        @{Name='2026-10-30 to 2026-12-31'; Days=[decimal]63},
        @{Name='2027 Q1'; Days=[decimal]90},
        @{Name='2027 Q2'; Days=[decimal]91},
        @{Name='2027 Q3'; Days=[decimal]92},
        @{Name='2027-10-01 to 2027-10-29'; Days=[decimal]29}
    )
    foreach ($s in $scenarios) {
        $m=Get-ScenarioModel $s
        $x=$m.Rows[0]
        foreach ($slice in $slices) {
            $w=$slice.Days/[decimal]365
            @($s.ID,$slice.Name,$slice.Days,(F2 ($x.Revenue*$w)),(F2 ($x.NetIncome*$w)),
              (F2 ($x.DandA*$w)),(F2 ($x.Capex*$w)),(F2 ($x.WCInvestment*$w)),
              (F2 ($x.OwnerCash*$w))) -join '|'
        }
    }
    exit
}

$model=$null
foreach($m in $models) { if ($m.Scenario.ID -eq $Show) { $model=$m } }
if ($null -eq $model) { throw 'Unknown scenario' }
$s=$model.Scenario

'SCENARIO|' + $s.ID + '|' + $s.Name
'VALUE|PVExplicit='+(F2 $model.PVExplicit)+'|PVTerminal='+(F2 $model.PVTerminal)+'|Unfloored='+(F2 $model.Unfloored)+'|Equity='+(F2 $model.Equity)+'|PerShare='+(F2 $model.PerShare)+'|RateDown='+(F2 $model.RateDown)+'|RateUp='+(F2 $model.RateUp)+'|Prefade='+(F2 $model.PrefadePerShare)
'SEGMENTS'
'P|Date|Up prod mboed|Up rev|Energy sales mbd|Energy rev|Chem mt|Chem rev|Spec mt|Spec rev|Platform rev|Other rev|Total rev'
foreach($x in $model.Rows) {
    @($x.Period,$x.Date,(F3 $x.UpProd),(F2 $x.UpRev),(F3 $x.EnergySales),(F2 $x.EnergyRev),(F3 $x.ChemSales),(F2 $x.ChemRev),(F3 $x.SpecSales),(F2 $x.SpecRev),(F2 $x.PlatformRev),(F2 $x.OtherRev),(F2 $x.Revenue)) -join '|'
}
'INCOME_OWNER_CASH'
'P|Pretax|Tax|NCI|NI common|SBC expense|D&A|Capex|WC invest|Other reinvest|Owner cash|OC margin|PV'
foreach($x in $model.Rows) {
    @($x.Period,(F2 $x.Pretax),(F2 $x.Tax),(F2 $x.NCI),(F2 $x.NetIncome),(F2 $x.SBC),(F2 $x.DandA),(F2 $x.Capex),(F2 $x.WCInvestment),(F2 $x.OtherReinvestment),(F2 $x.OwnerCash),(P1 $x.OwnerCashMargin),(F2 $x.PV)) -join '|'
}
'BALANCE_SHEET'
'P|PPE net|Operating NWC|Other invested|Invested capital|Debt|Minimum cash|Owner funding|End reserves BBOE'
foreach($x in $model.Rows) {
    @($x.Period,(F2 $x.PPE),(F2 $x.NWC),(F2 $x.OtherInvested),(F2 $x.InvestedCapital),(F3 $x.Debt),(F3 $x.MinimumCash),(F2 $x.OwnerFunding),(F3 $x.Reserves)) -join '|'
}
'PARTITION'
'P|Date|Solvency|O5 pass|Permanent loss|OC margin|O4 pass|Platforms|Platform share|O1 pass|Annual RRR|Cum RRR|Production|O2 pass|Assigned'
foreach($x in $model.Rows) {
    @($x.Period,$x.Date,$x.Solvency,$x.O5Pass,(P1 $x.PermanentLoss),(P1 $x.OwnerCashMargin),$x.O4Pass,$x.PlatformCount,(P1 $x.PlatformShare),$x.O1Pass,(P1 $x.RRR),(P1 $x.CumRRR),(F3 $x.UpProd),$x.O2Pass,$x.Assigned) -join '|'
}
'ROLLING|P6-P10 RRR='+(P1 $model.RollingRRR)+'|Production='+(F3 $model.RollingProduction)+'|OC margin='+(P1 $model.RollingMargin)
if ($s.HasTerminal) {
    $t=$model.Terminal
    'TERMINAL'
    'g|Revenue|NI margin|NI|NOPAT|D&A|Capex|End NWC|WC invest|Net reinvest|Reinvest rate|g/reinvest|IC|Delta NOPAT/delta IC|Owner cash|TV|PV TV'
    @((P1 $t.Growth),(F2 $t.Revenue),(P1 $t.NIMargin),(F2 $t.NetIncome),(F2 $t.NOPAT),(F2 $t.DandA),(F2 $t.Capex),(F2 $t.NWC),(F2 $t.WCInvestment),(F2 $t.NetReinvestment),(P1 $t.ReinvestmentRate),(P1 $t.RONICFormula),(F2 $t.InvestedCapital),(P1 $t.RONICBalanceSheet),(F2 $t.OwnerCash),(F2 $t.TerminalValue),(F2 $t.PVTerminal)) -join '|'
} else {
    'TERMINAL|None|Common recovery=0.00'
}
