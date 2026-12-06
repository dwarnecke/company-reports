param([string]$Only = "All")

$ErrorActionPreference = "Stop"

function DecArray([string]$Values) {
    $result = @()
    foreach ($value in ($Values -split ',')) {
        $result += [decimal]$value.Trim()
    }
    return ,$result
}

function Num([decimal]$Value) { return ('{0:N0}' -f $Value) }
function Num1([decimal]$Value) { return ('{0:N1}' -f $Value) }
function Pct([decimal]$Value) { return ('{0:N1}%' -f ($Value * [decimal]100)) }
function Px([decimal]$Value) { return ('$' + ('{0:N2}' -f $Value)) }

$r = [decimal]0.0918
$shares = [decimal]608.536602
$excessAssets = [decimal]3854
$operatingCash = [decimal]2000
$debt = [decimal]42151
$openingActive = [decimal]1.75
$openingRPO = [decimal]125000
$openingNOWC = [decimal]-20000
$openingPPE = [decimal]46736 + [decimal]12500 + ([decimal]8300 * [decimal]29 / [decimal]92) - ([decimal]1393 * [decimal]4 / [decimal]3)
$openingOtherAssets = [decimal]3397
$netLeaseAsset = [decimal]276
$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

$outcomes = @{}

$outcomes['O1'] = @{
    ID='O1'; Name='Platform scale'; Probability=[decimal]0.30; G=[decimal]0.03
    Active=(DecArray '3.0,4.5,6.2,8.0,9.0,9.8,10.5,11.1,11.6,12.0')
    Yield=(DecArray '9000,8800,8600,8400,8200,8000,7900,7800,7750,7700')
    EBITMargin=(DecArray '0.12,0.18,0.22,0.25,0.27,0.28,0.28,0.27,0.252,0.25')
    DAMargin=(DecArray '0.42,0.35,0.30,0.25,0.22,0.20,0.18,0.17,0.16,0.15')
    SBCMargin=(DecArray '0.06,0.055,0.05,0.045,0.04,0.035,0.03,0.028,0.026,0.025')
    Capex=(DecArray '30000,32000,30000,28000,25000,23000,21000,20000,19000,19001')
    NOWC=(DecArray '-21000,-22000,-21000,-19000,-16000,-12000,-8000,-6000,-5000,-4543')
    OtherRate=(DecArray '0.02,0.015,0.01,0.008,0.007,0.006,0.005,0.005,0.005,0.005')
    DebtRate=(DecArray '0.078,0.072,0.066,0.062,0.058,0.055,0.055,0.055,0.055,0.055')
    TaxRate=(DecArray '0,0.10,0.15,0.18,0.21,0.21,0.21,0.21,0.21,0.21')
    LossTaxRevRate=(DecArray '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01')
    Bookings=(DecArray '30000,40000,50000,60000,65000,70000,75000,78000,80000,82000')
    Removal=(DecArray '0,0,0,0,0,0,0,0,0,0')
    Impairment=(DecArray '0,0,0,0,0,0,0,0,0,0')
    Renewal=(DecArray '0,0.20,0.35,0.50,0.55,0.60,0.65,0.70,0.75,0.80')
    HigherLayer=(DecArray '0.03,0.05,0.07,0.10,0.12,0.14,0.15,0.16,0.17,0.18')
    TopCustomer=(DecArray '0.35,0.32,0.29,0.26,0.24,0.22,0.20,0.19,0.18,0.17')
}

$outcomes['O2'] = @{
    ID='O2'; Name='Contract runoff'; Probability=[decimal]0.27; G=[decimal]-0.02
    Active=(DecArray '2.8,4.0,5.0,5.8,6.0,5.9,5.75,5.6,5.45,5.3')
    Yield=(DecArray '8800,8300,7800,7200,6700,6400,6200,6050,5950,5900')
    EBITMargin=(DecArray '0.09,0.14,0.16,0.17,0.17,0.16,0.15,0.14,0.13,0.12')
    DAMargin=(DecArray '0.42,0.36,0.32,0.29,0.27,0.26,0.25,0.24,0.23,0.22')
    SBCMargin=(DecArray '0.06,0.055,0.05,0.045,0.04,0.035,0.03,0.028,0.025,0.025')
    Capex=(DecArray '22000,20000,17000,14000,10000,8000,7500,7000,6800,6650')
    NOWC=(DecArray '-20000,-20000,-18000,-15000,-11000,-8000,-5000,-2000,-1000,-634.25')
    OtherRate=(DecArray '0.01,0.008,0.005,0.004,0.003,0.003,0.003,0.003,0.003,0.003')
    DebtRate=(DecArray '0.08,0.078,0.075,0.072,0.07,0.068,0.065,0.063,0.062,0.06')
    TaxRate=(DecArray '0,0.10,0.15,0.18,0.21,0.21,0.21,0.21,0.21,0.21')
    LossTaxRevRate=(DecArray '0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01')
    Bookings=(DecArray '18000,20000,20000,22000,25000,28000,30000,30000,30000,30000')
    Removal=(DecArray '0,0,0,0,0,0,0,0,0,0')
    Impairment=(DecArray '0,0,0,0,0,0,0,0,0,0')
    Renewal=(DecArray '0,0.10,0.20,0.30,0.35,0.35,0.30,0.25,0.20,0.15')
    HigherLayer=(DecArray '0.03,0.04,0.05,0.06,0.07,0.07,0.06,0.06,0.05,0.05')
    TopCustomer=(DecArray '0.38,0.37,0.36,0.35,0.35,0.34,0.34,0.33,0.33,0.32')
}

$outcomes['O3'] = @{
    ID='O3'; Name='Capital treadmill'; Probability=[decimal]0.24; G=[decimal]0.02
    Active=(DecArray '3.1,5.0,7.2,9.5,11.5,13.0,14.0,14.7,15.2,15.6')
    Yield=(DecArray '8500,8100,7700,7300,7000,6800,6650,6550,6500,6450')
    EBITMargin=(DecArray '0.05,0.09,0.12,0.14,0.15,0.15,0.14,0.13,0.12,0.11')
    DAMargin=(DecArray '0.43,0.38,0.34,0.31,0.29,0.27,0.25,0.23,0.21,0.20')
    SBCMargin=(DecArray '0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.038,0.036,0.035')
    Capex=(DecArray '33000,35000,38000,40000,40000,38000,35000,33000,31500,31000')
    NOWC=(DecArray '-23000,-27000,-30000,-32000,-33000,-32000,-30000,-27000,-24000,-20000')
    OtherRate=(DecArray '0.02,0.015,0.01,0.008,0.007,0.006,0.005,0.005,0.005,0.005')
    DebtRate=(DecArray '0.085,0.087,0.088,0.088,0.085,0.082,0.08,0.078,0.075,0.072')
    TaxRate=(DecArray '0,0,0.10,0.15,0.18,0.21,0.21,0.21,0.21,0.21')
    LossTaxRevRate=(DecArray '0.015,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01')
    Bookings=(DecArray '35000,45000,55000,65000,75000,85000,95000,100000,105000,108000')
    Removal=(DecArray '0,0,0,0,0,0,0,0,0,0')
    Impairment=(DecArray '0,0,0,0,0,0,0,0,0,0')
    Renewal=(DecArray '0,0.15,0.25,0.35,0.45,0.50,0.50,0.50,0.45,0.40')
    HigherLayer=(DecArray '0.03,0.05,0.07,0.08,0.09,0.09,0.09,0.08,0.08,0.08')
    TopCustomer=(DecArray '0.36,0.34,0.32,0.30,0.28,0.27,0.26,0.26,0.25,0.25')
}

$outcomes['O4'] = @{
    ID='O4'; Name='Delivery reset'; Probability=[decimal]0.12; G=[decimal]0.0125
    Active=(DecArray '2.2,2.4,2.2,2.0,2.0,2.1,2.15,2.2,2.25,2.3')
    Yield=(DecArray '7800,7000,6200,5800,5700,5800,5850,5900,5950,6000')
    EBITMargin=(DecArray '-0.08,-0.12,-0.18,-0.15,-0.08,-0.02,0.02,0.05,0.09,0.12')
    DAMargin=(DecArray '0.44,0.42,0.40,0.37,0.34,0.30,0.27,0.24,0.22,0.20')
    SBCMargin=(DecArray '0.07,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.038,0.035')
    Capex=(DecArray '18000,12000,8000,5000,3500,3000,2700,2500,2200,2000')
    NOWC=(DecArray '-18000,-14000,-8000,-4000,-2000,-1000,-500,-200,0,0')
    OtherRate=(DecArray '0.03,0.02,0.01,0.005,0.003,0.003,0.003,0.003,0.003,0.003')
    DebtRate=(DecArray '0.09,0.095,0.10,0.10,0.095,0.09,0.085,0.08,0.075,0.07')
    TaxRate=(DecArray '0,0,0,0,0,0,0,0,0,0')
    LossTaxRevRate=(DecArray '0.015,0.015,0.015,0.015,0.015,0.01,0.01,0.01,0.01,0.01')
    Bookings=(DecArray '10000,5000,5000,8000,10000,12000,13000,14000,15000,16000')
    Removal=(DecArray '0,0.20,0,0,0,0,0,0,0,0')
    Impairment=(DecArray '0,0,0,0,0,0,0,0,0,0')
    Renewal=(DecArray '0,0.05,0.08,0.10,0.12,0.15,0.20,0.25,0.30,0.35')
    HigherLayer=(DecArray '0.02,0.02,0.02,0.02,0.03,0.03,0.04,0.04,0.05,0.05')
    TopCustomer=(DecArray '0.40,0.45,0.50,0.50,0.48,0.46,0.44,0.42,0.40,0.38')
}

$outcomes['O5'] = @{
    ID='O5'; Name='Restructuring'; Probability=[decimal]0.07; G=[decimal]0
    Active=(DecArray '2.4,1.5,0,0,0,0,0,0,0,0')
    Yield=(DecArray '8300,4100,0,0,0,0,0,0,0,0')
    EBITMargin=(DecArray '-0.03,-0.30,0,0,0,0,0,0,0,0')
    DAMargin=(DecArray '0.43,0.35,0,0,0,0,0,0,0,0')
    SBCMargin=(DecArray '0.07,0.05,0,0,0,0,0,0,0,0')
    Capex=(DecArray '25000,5000,0,0,0,0,0,0,0,0')
    NOWC=(DecArray '-16000,0,0,0,0,0,0,0,0,0')
    OtherRate=(DecArray '0.02,0.01,0,0,0,0,0,0,0,0')
    DebtRate=(DecArray '0.095,0.12,0,0,0,0,0,0,0,0')
    TaxRate=(DecArray '0,0,0,0,0,0,0,0,0,0')
    LossTaxRevRate=(DecArray '0.015,0.015,0,0,0,0,0,0,0,0')
    Bookings=(DecArray '12000,0,0,0,0,0,0,0,0,0')
    Removal=(DecArray '0,0.40,0,0,0,0,0,0,0,0')
    Impairment=(DecArray '0,0.30,0,0,0,0,0,0,0,0')
    Renewal=(DecArray '0,0,0,0,0,0,0,0,0,0')
    HigherLayer=(DecArray '0.02,0,0,0,0,0,0,0,0,0')
    TopCustomer=(DecArray '0.45,0,0,0,0,0,0,0,0,0')
}

function PresentValue($Rows, [decimal]$TerminalOCF, [decimal]$G, [decimal]$Rate, [decimal]$Excess) {
    $factor = [decimal]1
    $pvFlows = [decimal]0
    foreach ($row in $Rows) {
        $factor = $factor * ([decimal]1 + $Rate)
        $pvFlows = $pvFlows + ($row.OwnerCash / $factor)
    }
    $tv = $TerminalOCF / ($Rate - $G)
    $pvTV = $tv / $factor
    return [pscustomobject]@{PVFlows=$pvFlows; TV=$tv; PVTV=$pvTV; Equity=($pvFlows + $pvTV + $Excess)}
}

function Calculate($o) {
    $rows = @()
    $priorActive = $openingActive
    $priorRevenue = [decimal]0
    $priorNOWC = $openingNOWC
    $netPPE = $openingPPE
    $otherAssets = $openingOtherAssets
    $rpo = $openingRPO
    $cumulativeFunding = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $active = $o.Active[$i]
        $revenue = (($priorActive + $active) / [decimal]2) * $o.Yield[$i]
        if ($i -eq 0 -or $priorRevenue -eq [decimal]0) { $growth = [decimal]0 } else { $growth = $revenue / $priorRevenue - [decimal]1 }
        $ebit = $revenue * $o.EBITMargin[$i]
        $da = $revenue * $o.DAMargin[$i]
        $sbc = $revenue * $o.SBCMargin[$i]
        $cashOpexExDASBC = $revenue - $ebit - $da - $sbc
        $interest = $debt * $o.DebtRate[$i]
        $pretax = $ebit - $interest
        if ($pretax -gt [decimal]0) { $tax = $pretax * $o.TaxRate[$i] } else { $tax = $revenue * $o.LossTaxRevRate[$i] }
        $netIncome = $pretax - $tax
        $wcInvestment = $o.NOWC[$i] - $priorNOWC
        $otherReinvestment = $revenue * $o.OtherRate[$i]
        $ownerCash = $netIncome + $da - $o.Capex[$i] - $wcInvestment - $otherReinvestment
        if ($ownerCash -lt [decimal]0) { $externalFunding = [decimal]1; $cumulativeFunding = $cumulativeFunding - $ownerCash } else { $externalFunding = [decimal]0 }
        $removed = $rpo * $o.Removal[$i]
        $rpo = $rpo - $removed + $o.Bookings[$i] - $revenue
        if ($rpo -lt [decimal]0) { $rpo = [decimal]0 }
        $impairmentAmount = $netPPE * $o.Impairment[$i]
        $netPPE = $netPPE + $o.Capex[$i] - $da - $impairmentAmount
        $otherAssets = $otherAssets + $otherReinvestment
        $investedCapital = $operatingCash + $o.NOWC[$i] + $netPPE + $otherAssets + $netLeaseAsset
        if ($revenue -ne [decimal]0) { $ownerMargin = $ownerCash / $revenue } else { $ownerMargin = [decimal]0 }
        $rows += [pscustomobject]@{
            Period=$i+1; End=$dates[$i]; Active=$active; Yield=$o.Yield[$i]; Revenue=$revenue; Growth=$growth;
            CashOpex=$cashOpexExDASBC; SBC=$sbc; DA=$da; EBIT=$ebit; EBITMargin=$o.EBITMargin[$i];
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; Capex=$o.Capex[$i];
            NOWC=$o.NOWC[$i]; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment;
            OwnerCash=$ownerCash; OwnerMargin=$ownerMargin; ExternalFunding=$externalFunding;
            CumulativeFunding=$cumulativeFunding; RPO=$rpo; NetPPE=$netPPE; OtherAssets=$otherAssets;
            InvestedCapital=$investedCapital; Removal=$o.Removal[$i]; Impairment=$o.Impairment[$i];
            Renewal=$o.Renewal[$i]; HigherLayer=$o.HigherLayer[$i]; TopCustomer=$o.TopCustomer[$i]
        }
        $priorActive = $active
        $priorRevenue = $revenue
        $priorNOWC = $o.NOWC[$i]
    }

    if ($o.ID -eq 'O5') {
        $o.Rows = $rows
        $o.Unfloored = [decimal]0
        $o.Floored = [decimal]0
        $o.PerShare = [decimal]0
        return
    }

    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ([decimal]1 + $o.G)
    $terminalEBIT = $terminalRevenue * $o.EBITMargin[9]
    $terminalDA = $terminalRevenue * $o.DAMargin[9]
    $terminalInterest = $debt * $o.DebtRate[9]
    $terminalPretax = $terminalEBIT - $terminalInterest
    if ($terminalPretax -gt [decimal]0) { $terminalTax = $terminalPretax * $o.TaxRate[9] } else { $terminalTax = $terminalRevenue * $o.LossTaxRevRate[9] }
    $terminalNI = $terminalPretax - $terminalTax
    $terminalNOWC = ($last.NOWC / $last.Revenue) * $terminalRevenue
    $terminalWCInvestment = $terminalNOWC - $last.NOWC
    $terminalOther = $terminalRevenue * $o.OtherRate[9]
    $terminalCapex = ($last.Capex / $last.Revenue) * $terminalRevenue
    $terminalOCF = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOther
    $terminalNetReinvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOther
    if ($terminalNI -ne [decimal]0) { $terminalReinvestmentRate = $terminalNetReinvestment / $terminalNI } else { $terminalReinvestmentRate = [decimal]0 }
    if ($terminalReinvestmentRate -ne [decimal]0) { $impliedRONIC = $o.G / $terminalReinvestmentRate } else { $impliedRONIC = [decimal]0 }
    if ($terminalNetReinvestment -ne [decimal]0) { $balanceRONIC = ($terminalNI - $last.NetIncome) / $terminalNetReinvestment } else { $balanceRONIC = [decimal]0 }

    $basePV = PresentValue $rows $terminalOCF $o.G $r $excessAssets
    $lowPV = PresentValue $rows $terminalOCF $o.G ([decimal]0.0818) $excessAssets
    $highPV = PresentValue $rows $terminalOCF $o.G ([decimal]0.1018) $excessAssets

    # Pre-fade sensitivity: hold P5 revenue growth, margins, capex/revenue, NOWC/revenue,
    # other reinvestment and debt/tax rates through P10, then apply the same terminal g.
    $altRows = @()
    for ($j=0; $j -lt 5; $j++) { $altRows += $rows[$j] }
    $preGrowth = $rows[4].Growth
    $preEBITMargin = $o.EBITMargin[4]
    $preDAMargin = $o.DAMargin[4]
    $preSBCMargin = $o.SBCMargin[4]
    $preCapexRate = $rows[4].Capex / $rows[4].Revenue
    $preNOWCRate = $rows[4].NOWC / $rows[4].Revenue
    $preOtherRate = $o.OtherRate[4]
    $preDebtRate = $o.DebtRate[4]
    $preTaxRate = $o.TaxRate[4]
    $altRevenue = $rows[4].Revenue
    $altNOWC = $rows[4].NOWC
    for ($j=5; $j -lt 10; $j++) {
        $altRevenue = $altRevenue * ([decimal]1 + $preGrowth)
        $altEBIT = $altRevenue * $preEBITMargin
        $altDA = $altRevenue * $preDAMargin
        $altSBC = $altRevenue * $preSBCMargin
        $altInterest = $debt * $preDebtRate
        $altPretax = $altEBIT - $altInterest
        if ($altPretax -gt [decimal]0) { $altTax = $altPretax * $preTaxRate } else { $altTax = $altRevenue * $o.LossTaxRevRate[4] }
        $altNI = $altPretax - $altTax
        $nextNOWC = $altRevenue * $preNOWCRate
        $altWC = $nextNOWC - $altNOWC
        $altCapex = $altRevenue * $preCapexRate
        $altOther = $altRevenue * $preOtherRate
        $altOCF = $altNI + $altDA - $altCapex - $altWC - $altOther
        $altRows += [pscustomobject]@{ OwnerCash=$altOCF; Revenue=$altRevenue; NetIncome=$altNI; DA=$altDA; Capex=$altCapex; NOWC=$nextNOWC; WCInvestment=$altWC; OtherReinvestment=$altOther }
        $altNOWC = $nextNOWC
    }
    $altLast = $altRows[9]
    $altTerminalRevenue = $altLast.Revenue * ([decimal]1 + $o.G)
    $altTerminalEBIT = $altTerminalRevenue * $preEBITMargin
    $altTerminalDA = $altTerminalRevenue * $preDAMargin
    $altTerminalInterest = $debt * $preDebtRate
    $altTerminalPretax = $altTerminalEBIT - $altTerminalInterest
    if ($altTerminalPretax -gt [decimal]0) { $altTerminalTax = $altTerminalPretax * $preTaxRate } else { $altTerminalTax = $altTerminalRevenue * $o.LossTaxRevRate[4] }
    $altTerminalNI = $altTerminalPretax - $altTerminalTax
    $altTerminalNOWC = $altTerminalRevenue * $preNOWCRate
    $altTerminalWC = $altTerminalNOWC - $altLast.NOWC
    $altTerminalCapex = $altTerminalRevenue * $preCapexRate
    $altTerminalOther = $altTerminalRevenue * $preOtherRate
    $altTerminalOCF = $altTerminalNI + $altTerminalDA - $altTerminalCapex - $altTerminalWC - $altTerminalOther
    $altPV = PresentValue $altRows $altTerminalOCF $o.G $r $excessAssets

    $o.Rows = $rows
    $o.Terminal = [pscustomobject]@{Revenue=$terminalRevenue; EBITMargin=$o.EBITMargin[9]; NetIncome=$terminalNI; DA=$terminalDA; Capex=$terminalCapex; NOWC=$terminalNOWC; WCInvestment=$terminalWCInvestment; Other=$terminalOther; OwnerCash=$terminalOCF; NetReinvestment=$terminalNetReinvestment; ReinvestmentRate=$terminalReinvestmentRate; ImpliedRONIC=$impliedRONIC; BalanceRONIC=$balanceRONIC}
    $o.PVFlows = $basePV.PVFlows
    $o.TV = $basePV.TV
    $o.PVTV = $basePV.PVTV
    $o.Unfloored = $basePV.Equity
    if ($o.Unfloored -lt [decimal]0) { $o.Floored = [decimal]0 } else { $o.Floored = $o.Unfloored }
    $o.PerShare = $o.Floored / $shares
    $o.LowRatePerShare = $(if ($lowPV.Equity -lt [decimal]0) { [decimal]0 } else { $lowPV.Equity / $shares })
    $o.HighRatePerShare = $(if ($highPV.Equity -lt [decimal]0) { [decimal]0 } else { $highPV.Equity / $shares })
    $o.PreFadeUnfloored = $altPV.Equity
    $o.PreFadePerShare = $(if ($altPV.Equity -lt [decimal]0) { [decimal]0 } else { $altPV.Equity / $shares })
    $o.PreGrowth = $preGrowth
}

foreach ($key in @('O1','O2','O3','O4','O5')) { Calculate $outcomes[$key] }

Write-Output "Arithmetic test: 2 + 3 = $([decimal]2 + [decimal]3)"
Write-Output "Opening net PP&E: 46,736 + 12,500 + 8,300*29/92 - 1,393*4/3 = $(Num $openingPPE)"
Write-Output "Opening invested capital: 2,000 + (-20,000) + $(Num $openingPPE) + 3,397 + 276 = $(Num ($operatingCash + $openingNOWC + $openingPPE + $openingOtherAssets + $netLeaseAsset))"

$selectedKeys = if ($Only -eq 'All') { @('O1','O2','O3','O4','O5') } elseif ($Only -eq 'Tests' -or $Only -eq 'Summary') { @() } else { @($Only) }
foreach ($key in $selectedKeys) {
    $o = $outcomes[$key]
    Write-Output ""
    Write-Output "## $($o.ID) $($o.Name)"
    Write-Output "|P|End|Active GW|Revenue yield $m/GW|Revenue|Growth|Cash opex ex D&A/SBC|SBC|D&A|EBIT|EBIT %|Interest|Tax|NI common|Capex|WC inv.|Other reinv.|Owner cash|OCF %|"
    Write-Output "|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    foreach ($row in $o.Rows) {
        Write-Output "|$($row.Period)|$($row.End)|$(Num1 $row.Active)|$(Num $row.Yield)|$(Num $row.Revenue)|$(Pct $row.Growth)|$(Num $row.CashOpex)|$(Num $row.SBC)|$(Num $row.DA)|$(Num $row.EBIT)|$(Pct $row.EBITMargin)|$(Num $row.Interest)|$(Num $row.Tax)|$(Num $row.NetIncome)|$(Num $row.Capex)|$(Num $row.WCInvestment)|$(Num $row.OtherReinvestment)|$(Num $row.OwnerCash)|$(Pct $row.OwnerMargin)|"
    }
    Write-Output ""
    Write-Output "|P|End RPO|Operating cash|NOWC|Net PP&E|Other invested assets|Net lease asset|Invested capital|Debt|Cumulative owner funding|"
    Write-Output "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    foreach ($row in $o.Rows) {
        Write-Output "|$($row.Period)|$(Num $row.RPO)|2,000|$(Num $row.NOWC)|$(Num $row.NetPPE)|$(Num $row.OtherAssets)|276|$(Num $row.InvestedCapital)|42,151|$(Num $row.CumulativeFunding)|"
    }
    if ($o.ID -ne 'O5') {
        $t = $o.Terminal
        Write-Output ""
        Write-Output "Terminal: g=$(Pct $o.G); revenue=$(Num $t.Revenue); NI=$(Num $t.NetIncome); D&A=$(Num $t.DA); capex=$(Num $t.Capex); WC inv.=$(Num $t.WCInvestment); other=$(Num $t.Other); OCF=$(Num $t.OwnerCash); reinvestment=$(Num $t.NetReinvestment); reinvestment rate=$(Pct $t.ReinvestmentRate); g/reinvestment=$(Pct $t.ImpliedRONIC); incremental-NI/BS-investment=$(Pct $t.BalanceRONIC)."
        Write-Output "Valuation: PV P1-P10=$(Num $o.PVFlows); terminal value=$(Num $o.TV); PV terminal=$(Num $o.PVTV); excess assets=3,854; unfloored equity=$(Num $o.Unfloored); floored per share=$(Px $o.PerShare); r-100bp=$(Px $o.LowRatePerShare); r+100bp=$(Px $o.HighRatePerShare); P5 ratios held unfloored=$(Num $o.PreFadeUnfloored), per share=$(Px $o.PreFadePerShare), P5 growth=$(Pct $o.PreGrowth)."
    } else {
        Write-Output "Restructuring valuation: pre-event distributions=0; current-common recovery=0 judgment; unfloored equity=0; floored per share=$0.00. Operating cash-flow rows after P2 are not used in valuation."
    }
}

if ($Only -eq 'Tests' -or $Only -eq 'All') {
    foreach ($key in @('O1','O2','O3','O4','O5')) {
        $o=$outcomes[$key]
        $cumP6=[decimal]0
        $externalCount=0
        $resetAbsorbed=0
        $creditAbsorbed=0
        Write-Output ""
        Write-Output "## $key partition tests"
        Write-Output "|P|Credit event|RPO removed % / pass|Impairment % / pass|Dated power miss %|Reset pass|Owner cash|Cum. P6-P cash|External funding / count|Active GW / growth vs P5|Renewal %|Higher layer %|Top customer %|Internal capex|"
        Write-Output "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
        for ($i=0; $i -lt 10; $i++) {
            $row=$o.Rows[$i]
            if ($key -eq 'O5' -and $i -ge 1) { $creditAbsorbed=1 }
            $removalPass=$(if ($row.Removal -ge [decimal]0.15) {1} else {0})
            $impairPass=$(if ($row.Impairment -ge [decimal]0.15) {1} else {0})
            if ($removalPass -eq 1 -or $impairPass -eq 1) { $resetAbsorbed=1 }
            if ($i -eq 0) { $target=[decimal]3; $miss=($target-$row.Active)/$target; if ($miss -lt 0) {$miss=[decimal]0}; $missText=Pct $miss }
            elseif ($i -eq 3) { $target=[decimal]8; $miss=($target-$row.Active)/$target; if ($miss -lt 0) {$miss=[decimal]0}; $missText=Pct $miss }
            else { $missText='--' }
            if ($i -ge 5) {
                $cumP6 += $row.OwnerCash
                if ($row.ExternalFunding -eq 1) {$externalCount++}
                if ($o.Rows[4].Active -ne [decimal]0) { $activeGrowth=$row.Active/$o.Rows[4].Active-[decimal]1; $activeText="$(Num1 $row.Active) / $(Pct $activeGrowth)" } else { $activeText="N/M" }
            } else { $activeText="$(Num1 $row.Active) / --" }
            $internal=$(if ($row.OwnerCash -ge 0) {1} else {0})
            Write-Output "|$($i+1)|$creditAbsorbed|$(Pct $row.Removal) / $removalPass|$(Pct $row.Impairment) / $impairPass|$missText|$resetAbsorbed|$(Num $row.OwnerCash)|$(Num $cumP6)|$($row.ExternalFunding) / $externalCount|$activeText|$(Pct $row.Renewal)|$(Pct $row.HigherLayer)|$(Pct $row.TopCustomer)|$internal|"
        }
        if ($key -eq 'O5') {
            Write-Output "Final: credit-event pass=1 at P2; assigned O5 first and absorbed. Later operating tests are not reached."
        } elseif ($key -eq 'O4') {
            Write-Output "Final: reset pass=1 at P2 because 20.0% of then-current RPO, equal to 19.14% of opening RPO, is removed (threshold 15%); assigned O4 and absorbed absent O5."
        } else {
            $activeGrowth10=$o.Rows[9].Active/$o.Rows[4].Active-[decimal]1
            $o3Pass=$(if ($cumP6 -le 0 -and $externalCount -ge 3 -and $activeGrowth10 -ge [decimal]0.25) {1} else {0})
            $avgMargin=($o.Rows[8].OwnerMargin+$o.Rows[9].OwnerMargin)/[decimal]2
            $renewPass=$(if ($o.Rows[9].Renewal -ge [decimal]0.50) {1} else {0})
            $higherPass=$(if ($o.Rows[9].HigherLayer -ge [decimal]0.10) {1} else {0})
            $topPass=$(if ($o.Rows[9].TopCustomer -le [decimal]0.25) {1} else {0})
            $fundPass=$(if ($o.Rows[8].OwnerCash -ge 0 -and $o.Rows[9].OwnerCash -ge 0) {1} else {0})
            $repeatCount=$renewPass+$higherPass+$topPass+$fundPass
            $o1Pass=$(if ($cumP6 -gt 0 -and $avgMargin -ge [decimal]0.10 -and $repeatCount -ge 2) {1} else {0})
            $assigned=$(if ($o3Pass -eq 1) {'O3'} elseif ($o1Pass -eq 1) {'O1'} else {'O2'})
            Write-Output "Final O3 test: cumulative P6-P10=$(Num $cumP6) / pass $(if($cumP6 -le 0){1}else{0}); external-funding periods=$externalCount / pass $(if($externalCount -ge 3){1}else{0}); active growth P5-P10=$(Pct $activeGrowth10) / pass $(if($activeGrowth10 -ge [decimal]0.25){1}else{0}); O3 pass=$o3Pass."
            Write-Output "Final O1 test: cumulative cash pass=$(if($cumP6 -gt 0){1}else{0}); average P9-P10 margin=$(Pct $avgMargin) / pass $(if($avgMargin -ge [decimal]0.10){1}else{0}); renewal=$renewPass, higher-layer=$higherPass, top-customer=$topPass, internal-funding=$fundPass; repeat count=$repeatCount / pass $(if($repeatCount -ge 2){1}else{0}); O1 pass=$o1Pass. Assigned $assigned."
        }
    }
}

if ($Only -eq 'Summary' -or $Only -eq 'All') {
    $weighted = [decimal]0
    Write-Output ""
    Write-Output "## Outcome values"
    Write-Output "|ID|Name|Probability|Unfloored equity $m|Floored per share|Weighted contribution|"
    Write-Output "|---|---|---:|---:|---:|---:|"
    foreach ($key in @('O1','O2','O3','O4','O5')) {
        $o=$outcomes[$key]
        $contribution=$o.Probability*$o.PerShare
        $weighted += $contribution
        Write-Output "|$($o.ID)|$($o.Name)|$(Pct $o.Probability)|$(Num $o.Unfloored)|$(Px $o.PerShare)|$(Px $contribution)|"
    }
    Write-Output "Weighted scenario value=$(Px $weighted); probability sum=$([decimal]0.30+[decimal]0.27+[decimal]0.24+[decimal]0.12+[decimal]0.07)."
}
