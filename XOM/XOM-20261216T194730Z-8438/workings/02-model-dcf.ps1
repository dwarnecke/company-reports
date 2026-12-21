param(
    [string]$Key = '',
    [decimal]$KeyValue = 0,
    [ValidateSet('Base','All','Detail')][string]$Mode = 'All'
)
$ErrorActionPreference = 'Stop'

# USD billions, billion shares, 2026 USD commodity/unit inputs, nominal totals.
$treasury = [decimal]0.0484
$erp = [decimal]0.0462
$septemberDilutedProxy = [decimal]4.125092554
$growth = [decimal]0.02
$franchiseReturn = [decimal]0.116
$minorityShare = [decimal]0.03
$debtRate = [decimal]0.037
$cashFloor = [decimal]6
$trappedBuffer = [decimal]1
$latestCash = [decimal]12.153
$latestDebt = [decimal]34.250
$latestCommonBook = [decimal]265.789
$latestPpe = [decimal]296.955
$latestWc = [decimal]9.786
$stubFraction = [decimal]77 / 92
$stubCfo = [decimal]19
$stubCapex = [decimal]7.8
$stubDD = [decimal]7.2
$stubAdvances = [decimal]1
$stubWc = [decimal]1
$stubBuyback = [decimal]4.9
$repurchasePriceProxy = [decimal]155.87
$stubDividend = [decimal]4.365
$stubDebtPaydown = [decimal]0.5
$fadeReference = 6
$distressCash = [decimal]8
$distressOperatingProceeds = [decimal]97
$distressDebt = [decimal]52
$distressRunoff = [decimal]10
$distressOtherClaims = [decimal]50

# Real Brent is a price mechanism for each state. The perturbation fades in after P1.
$base = @{
    BrentShift= [decimal]0; EndBoeShift= [decimal]0; RefinerCrack= [decimal]18
    UpLift= [decimal]11.0; UpDevelopment= [decimal]12.9; Gas= [decimal]4.40
    TaxShift= [decimal]0; ChemSpread= [decimal]0; WcShare= [decimal]0.027
    GuyanaLoss= [decimal]2.0; LongGrowth=$growth; FranchiseR=$franchiseReturn
    SpecialtyMix= [decimal]0.012; CashUsd= [decimal]6
}
if ($Key) {
    if (-not $base.ContainsKey($Key)) { throw "Unknown input $Key" }
    $base[$Key] = $KeyValue
}

$scenarios = [ordered]@{
 A=@{Name='Replacement Supply'; P=[decimal]0.50; Moat=$true
    Oil=@(85,58,36,63,72,77,73,69,72,72); Up=@(5,5.20,5.02,5.35,5.48,5.54,5.57,5.58,5.60,5.61)
    Fuel=@(5.68,5.43,5.05,5.65,5.77,5.79,5.80,5.81,5.82,5.83); GasBasis=0; Tax=0.29; Crack=0; Chem=0}
 B=@{Name='Demand Substitution'; P=[decimal]0.20; Moat=$true
    Oil=@(85,48,27.5,47,55,59,55,51,55,55); Up=@(5,5.12,4.82,5.08,5.10,5.06,5.01,4.97,4.95,4.94)
    Fuel=@(5.68,5.27,4.83,5.12,5.06,5.01,4.96,4.92,4.89,4.87); GasBasis=-0.65; Tax=0.27; Crack=-1.7; Chem=-12}
 C=@{Name='Constrained Supply'; P=[decimal]0.20; Moat=$true
    Oil=@(85,72,46,79,92,98,93,87,92,92); Up=@(5,5.23,5.03,5.40,5.53,5.65,5.72,5.77,5.79,5.80)
    Fuel=@(5.68,5.48,5.09,5.72,5.83,5.88,5.91,5.94,5.97,5.98); GasBasis=0.75; Tax=0.31; Crack=0.7; Chem=6}
 D=@{Name='Stabroek Reset'; P=[decimal]0.07; Moat=$false
    Oil=@(85,58,36,63,72,77,73,69,72,72); Up=@(5,5.20,4.99,5.18,5.24,5.27,5.30,5.31,5.33,5.34)
    Fuel=@(5.68,5.43,5.05,5.65,5.77,5.79,5.80,5.81,5.82,5.83); GasBasis=0; Tax=0.30; Crack=0; Chem=0}
 E=@{Name='Contracted Power'; P=[decimal]0.02; Moat=$true
    Oil=@(85,58,36,63,72,77,73,69,72,72); Up=@(5,5.20,5.02,5.35,5.48,5.54,5.57,5.58,5.60,5.61)
    Fuel=@(5.68,5.43,5.05,5.65,5.77,5.79,5.80,5.81,5.82,5.83); GasBasis=0; Tax=0.29; Crack=0; Chem=0}
 F=@{Name='Balance Sheet Failure'; P=[decimal]0.01}
}
$industryCycle = [decimal[]]@(0,-2,-7,1,0,0,0,0,0,0)
$matureDevelopment = @{A=[decimal]-1.15; B=[decimal]-3.20; C=[decimal]0.55; D=[decimal]-0.78; E=[decimal]-1.15}
$stateFieldCost = @{A=[decimal]0; B=[decimal]-0.75; C=[decimal]1.15; D=[decimal]0.15; E=[decimal]0}
$chemCycle = [decimal[]]@(-25,-45,-100,-20,0,0,0,0,0,0)
$chemVolumes = [decimal[]]@(21.9,21.0,19.7,22.1,23.0,23.5,24.0,24.4,24.7,25)
$powerSales = [decimal[]]@(0,0,0.1,0.55,1,1.8,2.7,3.6,4.4,5)
$powerCapex = [decimal[]]@(0.10,0.22,0.60,1.15,1.55,1.50,1.45,1.15,0.90,0.70)
$guyanaRamp = [decimal[]]@(0,0,0.10,0.55,0.85,1,1,1,1,1)
$runRate = [decimal]0.365
$r = $treasury + $erp
$latestExcess = $latestCash - $base.CashUsd - $trappedBuffer
$investedCap = $latestCommonBook + $latestDebt - $latestExcess
$L = $latestDebt / $investedCap
$atDateCash = $latestCash + ($stubCfo - $stubCapex - $stubAdvances - $stubBuyback - $stubDebtPaydown) * $stubFraction - $stubDividend
$shares = $septemberDilutedProxy - $stubBuyback * $stubFraction / $repurchasePriceProxy
$excess = $atDateCash - $base.CashUsd - $trappedBuffer
$initialDebt = $latestDebt - $stubDebtPaydown * $stubFraction
$initialPpe = $latestPpe * (1-$minorityShare) + ($stubCapex - $stubDD) * $stubFraction
$initialWc = $latestWc * (1-$minorityShare) + $stubWc * $stubFraction
$initialCapital = $investedCap + ($stubCapex-$stubDD+$stubWc+$stubAdvances)*$stubFraction
$initialOther = $initialCapital - $initialPpe - $initialWc

function Get-GrowthFactor([decimal]$rate, [int]$periods) {
    $factor = [decimal]1
    for ($i=0; $i -lt $periods; $i++) { $factor *= 1 + $rate }
    return $factor
}

function Get-SegmentOperations([string]$id, [int]$period, [switch]$Stub) {
    $s = $scenarios[$id]
    $i = $period-1
    $arrival = [math]::Min([decimal]1,[decimal]($period-1)/3)
    $f = Get-GrowthFactor 0.02 $period
    # Terminal-year nominal growth converges with the separately set g.
    if ($period -gt 6) { $f = (Get-GrowthFactor 0.02 6) * (Get-GrowthFactor $base.LongGrowth ($period-6)) }
    $oil = [decimal]$s.Oil[$i] + $base.BrentShift * $arrival
    if ($period -eq 1) { $oil /= [decimal]1.02 }
    $boe = [decimal]$s.Up[$i] + $base.EndBoeShift * $arrival
    $product = [decimal]$s.Fuel[$i]
    $cashTax = [decimal]0.29 + ([decimal]$s.Tax - [decimal]0.29) * $arrival + $base.TaxShift
    $gas = $base.Gas + [decimal]$s.GasBasis * $arrival + ([decimal]$industryCycle[$i] / 10)
    $crack = $base.RefinerCrack + [decimal]$s.Crack * $arrival + $industryCycle[$i]
    $chem = $chemVolumes[$i] + ([decimal]$s.Chem / 10)*$arrival
    $spec = [decimal]7.91 * (Get-GrowthFactor 0.014 ($period-1))
    if ($period -eq 3) { $spec *= [decimal]0.96 }
    if ($Stub) {
        $f = [decimal]1; $oil=[decimal]100; $boe=[decimal]4.72; $product=[decimal]5.70
        $gas=[decimal]4.70; $crack=[decimal]25; $chem=[decimal]21.75; $spec=[decimal]7.85
    }

    # Upstream production includes affiliate and transferred economics. Reported external share
    # is inferred from Note 3. Purchased resale is added to upstream sales at cost.
    $liquids = $boe * [decimal]0.705
    $gasVolume = ($boe - $liquids) * 6
    $lngMix = [decimal]0.18 + [decimal]0.055*$arrival
    $usGasMix = [decimal]0.425 + [decimal]0.025*$arrival
    $intlGasMix = 1-$lngMix-$usGasMix
    $usGasPrice = [decimal]2.8 + ($gas-$base.Gas)*[decimal]0.80 + ($base.Gas-[decimal]4.4)
    $intlGasPrice = [decimal]5.1 + ($gas-$base.Gas)*[decimal]1.12 + ($base.Gas-[decimal]4.4)
    $lngPrice = [decimal]6.55 + ($gas-$base.Gas)*[decimal]1.25 + ($base.Gas-[decimal]4.4) + ($oil-72)*[decimal]0.025
    $gas = $usGasMix*$usGasPrice + $intlGasMix*$intlGasPrice + $lngMix*$lngPrice
    $upProductionSales = ($liquids * $oil * [decimal]0.84 + $gasVolume * $gas) * $runRate * $f
    $upTrading = (17 + ($oil-[decimal]69.14)*[decimal]0.15)*$f
    $upRevenue = ($upProductionSales + $upTrading)*[decimal]0.387
    $upDD = $boe * $runRate * $f * ([decimal]12.9 + $arrival*[decimal]0.30)
    $upLift = $boe * $runRate * ($base.UpLift + [decimal]2.25 + $stateFieldCost[$id]*$arrival)*$f
    $upOverhead = ([decimal]3.40 + [decimal]0.38*$boe)*$f
    $levies = $upProductionSales * ([decimal]0.025 + [math]::Max([decimal]0,$oil-72)*[decimal]0.00035)
    $reset = [decimal]0
    if ($id -eq 'D') { $reset = $base.GuyanaLoss * $guyanaRamp[$i] * $f }
    $upEbit = $upProductionSales - $upDD - $upLift - $upOverhead - $levies - $reset

    # Reported energy sales include selling-price pass-through and product taxes. The crack
    # is used only on run barrels and separate marketing margin is on purchased resale.
    $throughput = $product * [decimal]0.71
    $resale = $product - $throughput
    $gasolineShare = [decimal]0.41-[decimal]0.03*$arrival
    if ($id -eq 'B') { $gasolineShare -= [decimal]0.035*$arrival }
    $distillateShare = [decimal]0.32+[decimal]0.017*$arrival
    $jetShare = [decimal]0.07+[decimal]0.023*$arrival
    $otherFuelShare = 1-$gasolineShare-$distillateShare-$jetShare
    $fuelPrice = $gasolineShare*($oil*[decimal]0.98+50) + $distillateShare*($oil*[decimal]1.02+58) +
        $jetShare*($oil*[decimal]1.05+56) + $otherFuelShare*($oil*[decimal]0.70+57)
    $fuelRevenue = $product*$runRate*$fuelPrice*$f
    $fuelDD = $throughput*$runRate*[decimal]1.25*$f
    $fuelEbit = (($throughput*$crack + $resale*[decimal]4.20 - $throughput*[decimal]4.10 - $product*[decimal]1.55)*$runRate - [decimal]6.40)*$f - $fuelDD
    $chemPrice = 1042 + 4*($oil-[decimal]69.14) + $chemCycle[$i] + $base.ChemSpread * $arrival + [decimal]$s.Chem*$arrival
    $chemRevenue = $chem*$chemPrice*$f/1000
    $chemDD = $chem*[decimal]52*$f/1000
    $chemFeed = 675 + [decimal]2.5*($oil-[decimal]69.14) + 12*($gas-[decimal]4.40)
    $chemEbit = ($chem*($chemPrice-$chemFeed-120)/1000 - [decimal]3.40)*$f - $chemDD
    $specPrice = (2281 + 9*($oil-[decimal]69.14)) * (Get-GrowthFactor $base.SpecialtyMix ($period-1))
    $specRevenue = $spec*$specPrice*$f/1000
    $specDD = $spec*[decimal]30*$f/1000
    $specEbit = ($spec*($specPrice-1390-8*($oil-[decimal]69.14)-200)/1000 - [decimal]1.40)*$f - $specDD
    $powerRev = [decimal]0; $powerDD=[decimal]0; $powerEbit=[decimal]0; $powerCapital=[decimal]0
    if ($id -eq 'E' -and -not $Stub) {
        $powerRev = $powerSales[$i]*$f
        $powerDD = $powerRev*[decimal]0.10
        $powerEbit = $powerRev*[decimal]0.36 - $powerDD
        $powerCapital = $powerCapex[$i]*$f
    }
    $corporateEbit = (-[decimal]3.55 - [decimal]1.0)*$f
    $corpDD = [decimal]0.92*$f
    $totalRevenue = $upRevenue + $fuelRevenue + $chemRevenue + $specRevenue + $powerRev + [decimal]0.085*$f
    $ebit = $upEbit + $fuelEbit + $chemEbit + $specEbit + $powerEbit + $corporateEbit
    $dd = $upDD + $fuelDD + $chemDD + $specDD + $powerDD + $corpDD

    # Maintenance plus production-driven development and capacity cash outlays.
    $flex = [decimal[]]@(-5.4,-3.5,-8.3,-6.7,-3.0,-1.2,0.5,0.45,0.40,0.40)
    $maturity = [math]::Max([decimal]0,[decimal]($period-6)/4)
    $developmentCost = $base.UpDevelopment + $maturity*$matureDevelopment[$id]
    $upCapex = ($boe*$runRate*$developmentCost + $flex[$i] + [decimal]0.10 + $arrival*[decimal]2.40)*$f
    $fuelCapex = ([decimal]1.4 + [decimal]1.15*$throughput)*$f
    $chemCapex = $chem*[decimal]84*$f/1000
    $specCapex = $spec*[decimal]65*$f/1000
    $capex = $upCapex + $fuelCapex + $chemCapex + $specCapex + $powerCapital + [decimal]0.68*$f
    $otherInvestment = ([decimal]1.55 + $arrival*[decimal]0.30)*$f + $powerRev*[decimal]0.04
    return [pscustomobject]@{
        Oil=$oil; Boe=$boe; FuelVol=$product; Gas=$gas; Crack=$crack; TaxRate=$cashTax
        UpRev=$upRevenue; FuelRev=$fuelRevenue; ChemRev=$chemRevenue; SpecRev=$specRevenue; PowerRev=$powerRev
        UpEbit=$upEbit; FuelEbit=$fuelEbit; ChemEbit=$chemEbit; SpecEbit=$specEbit; PowerEbit=$powerEbit; CorpEbit=$corporateEbit
        Revenue=$totalRevenue; EBIT=$ebit; DD=$dd; Capex=$capex; Other=$otherInvestment
    }
}

function Get-Valuation([string]$id,[decimal]$rate,[switch]$NoBorrow,[switch]$Freeze) {
    $s=$scenarios[$id]
    if ($id -eq 'F') {
        # Distressed estate, inclusive of eventual recoverable cash; no separate excess add.
        $grossEst = $distressCash+$distressOperatingProceeds
        $priority = $distressDebt+$distressRunoff+$distressOtherClaims
        $raw = ($grossEst-$priority)/$shares/(Get-GrowthFactor $rate 5)
        return [pscustomobject]@{ ID=$id; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Rows=@(); Recovery=$grossEst; Claims=$priority }
    }
    $debt=$initialDebt; $ppe=$initialPpe; $wc=$initialWc; $other=$initialOther
    $own = 1-$minorityShare
    $discount=[decimal]1; $pv=[decimal]0
    $stub = Get-SegmentOperations $id 1 -Stub
    $rows = for ($p=1; $p -le 10; $p++) {
        $m = Get-SegmentOperations $id $p
        if ($p -eq 1) {
            $transition = [decimal]15/365
            foreach ($field in 'Oil','Boe','FuelVol','Gas','Crack','UpRev','FuelRev','ChemRev','SpecRev','PowerRev','UpEbit','FuelEbit','ChemEbit','SpecEbit','PowerEbit','CorpEbit','Revenue','EBIT','DD','Capex','Other') {
                $m.$field = $m.$field*(1-$transition) + $stub.$field*$transition
            }
        }
        $revenue=$m.Revenue
        $ebit=$m.EBIT
        $dd=$m.DD*$own
        $capex=$m.Capex*$own
        $targetWc=$base.WcShare*$revenue*$own
        if ($p -eq $fadeReference) {
            $preFade = @{Ebit=$ebit/$revenue; DD=$dd/$revenue; Capex=$capex/$revenue; Wc=$targetWc/$revenue}
        }
        if ($Freeze -and $p -gt $fadeReference) {
            $ebit=$preFade.Ebit*$revenue; $dd=$preFade.DD*$revenue
            $capex=$preFade.Capex*$revenue; $targetWc=$preFade.Wc*$revenue
        }
        $wcInv=$targetWc-$wc
        $otherInv=$m.Other*$own
        $netInv=$capex-$dd+$wcInv+$otherInv
        $debtOpen=$debt
        $interest=$debtOpen*$debtRate
        $tax=[math]::Max([decimal]0,$ebit-$interest)*$m.TaxRate
        $consolidatedNi=$ebit-$interest-$tax
        $nci=[math]::Max([decimal]0,$consolidatedNi)*$minorityShare
        $ni=$consolidatedNi-$nci
        $borrow=$L*$netInv
        if ($NoBorrow) { $borrow=[decimal]0 }
        $ocf=$ni-$netInv+$borrow
        $debt+=$borrow
        $ppe+=$capex-$dd
        $wc=$targetWc
        $other+=$otherInv
        $capital=$ppe+$wc+$other
        $discount*=1+$rate
        $pvPeriod=$ocf/$discount
        $pv+=$pvPeriod
        $equity=$capital-$debt
        $priorEquity=$initialCapital-$initialDebt
        if ($p -gt 1) { $priorEquity=$lastRow.Equity }
        $balance=$capital-$debt-($priorEquity+$ni-$ocf)
        if ([math]::Abs($balance) -gt [decimal]0.00000001) { throw "Operating balance sheet fails for $id/$p" }
        $lastRow = [pscustomobject]@{
          ID=$id; P=$p; Oil=$m.Oil; Boe=$m.Boe; FuelVol=$m.FuelVol
          UpRev=$m.UpRev; FuelRev=$m.FuelRev; ChemRev=$m.ChemRev; SpecRev=$m.SpecRev; PowerRev=$m.PowerRev
          UpEbit=$m.UpEbit; FuelEbit=$m.FuelEbit; ChemEbit=$m.ChemEbit; SpecEbit=$m.SpecEbit; PowerEbit=$m.PowerEbit; CorpEbit=$m.CorpEbit
          Revenue=$revenue; EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; Tax=$tax; NCI=$nci; NI=$ni
          DD=$dd; Capex=$capex; WCInv=$wcInv; OtherInv=$otherInv; NetInv=$netInv; Borrow=$borrow; OCF=$ocf; PV=$pvPeriod
          PPE=$ppe; WC=$wc; Other=$other; Capital=$capital; Debt=$debt; Equity=$equity; Delta=$balance; TaxRate=$m.TaxRate
        }
        $lastRow
    }
    $end=$rows[-1]
    $g=$base.LongGrowth
    $return=$rate
    if ($s.Moat) { $return=$base.FranchiseR }
    if ($g -ge $rate -or $g -ge $return) { throw 'Terminal growth exceeds rate or return' }
    $terminalEbit=$end.EBIT*(1+$g)
    $terminalInterest=$end.Debt*$debtRate
    $terminalTax=($terminalEbit-$terminalInterest)*$end.TaxRate
    $terminalNI=($terminalEbit-$terminalInterest-$terminalTax)*$own
    $terminalNOPAT=$terminalEbit*(1-$end.TaxRate)*$own
    $terminalNetInv=$g/$return*$terminalNOPAT
    $terminalBorrow=$L*$terminalNetInv
    if ($NoBorrow) { $terminalBorrow=0 }
    $terminalOCF=$terminalNI-$terminalNetInv+$terminalBorrow
    $terminalPV=$terminalOCF/($rate-$g)/$discount
    $raw=($pv+$terminalPV+$excess)/$shares
    return [pscustomobject]@{
        ID=$id; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Rows=$rows; Growth=$g; R=$return
        Reinvest=$g/$return; TermNI=$terminalNI; NOPAT=$terminalNOPAT; TermInv=$terminalNetInv
        TermBorrow=$terminalBorrow; TermOCF=$terminalOCF; PVYears=$pv; PVTerminal=$terminalPV; Excess=$excess
    }
}

if ((Get-GrowthFactor 0.10 2) -ne [decimal]1.21 -or (121/(Get-GrowthFactor 0.10 2)) -ne 100) {
    throw 'Known 100 to 121 discounted example failed'
}

$weight=[decimal]0; $probability=[decimal]0
foreach ($id in $scenarios.Keys) {
    $v = Get-Valuation $id $r
    $weight += $v.Value*$scenarios[$id].P
    $probability += $scenarios[$id].P
    if ($Mode -ne 'Base') {
        $v | Select-Object ID,Value,Raw,PVYears,PVTerminal,R,Reinvest,TermNI,NOPAT,TermInv,TermBorrow,TermOCF,Recovery,Claims | ConvertTo-Json -Compress
        if ($Mode -eq 'Detail' -and $v.Rows.Count) { $v.Rows | ConvertTo-Csv -NoTypeInformation }
    }
    if ($Mode -eq 'All') {
        [pscustomobject]@{
          ID=$id; Minus=(Get-Valuation $id ($r-[decimal]0.01)).Value; Plus=(Get-Valuation $id ($r+[decimal]0.01)).Value
          NoBorrow=(Get-Valuation $id $r -NoBorrow).Value; Freeze=(Get-Valuation $id $r -Freeze).Value
        } | ConvertTo-Json -Compress
    }
}
if ($probability -ne 1) { throw 'Scenario probabilities must sum to one' }
[pscustomobject]@{R=$r; L=$L; Excess=$excess; Shares=$shares; Weight=$weight; InitialCapital=$initialCapital; InitialPPE=$initialPpe; InitialWC=$initialWc; InitialOther=$initialOther; InitialDebt=$initialDebt; AtDateCash=$atDateCash} | ConvertTo-Json -Compress
