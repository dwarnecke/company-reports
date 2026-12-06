param(
    [hashtable]$Override = @{},
    [ValidateSet('Base','Revised')][string]$Version = 'Base',
    [switch]$Rank,
    [switch]$Save
)
$ErrorActionPreference = 'Stop'
# USD billions, billions of shares, nominal annual rates, $/physical unit.
# Rates: US Treasury nominal December 3 and Damodaran adjusted payout December 1, 2026.
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$valuationDate = [datetime]'2026-12-04'
$statement = @{
    Cash=12.153; Receivables=66.533; Inventory=24.802; OtherCurrent=4.137; Payables=78.642
    PPE=296.955; LongInvestment=44.293; OtherAssets=22.044; Debt=34.250
    TaxPayable=7.044; Pension=9.111; DeferredTax=39.320; JVPayable=0.567; OtherLiabs=29.463
    ParentEquity=265.789; Minority=6.731
}
$common = @{
    LongBrent=85; RefineryCrack=15.5; UpSustaining=11.3; LongGrowth=0.020
    LiftDelta=0; UpVolumeFactor=1; ChemSpread=298; SpecSpread=750
    ParentTax=0.285; CorporateCost=3.9; AffiliateIncome=5.0; NwcDays=50
    MoatReturn=0.113; DebtRate=0.048; OperatingCash=5; TrappedCash=1
    DilutedShares=4.10145; CapitalProjectFactor=1; TroughBrent=42
    LegacyTaxUse=0.3; GrossSalesBridge=34; DownstreamFixed=6.5
    CompetingCapacity=1; Q4TaxSettlement=2.0; DivPerShare=1.07
}
# Annual drivers P1 = calendar 2027 before the Q4 stub mix. P2-P10 run through 2036.
# Full-year net boe, Permian and Guyana (mm/day); sales (mm b/d or mtpa);
# capex project allowance after unit-driven maintenance, USD bn.
$plans = [ordered]@{
  A=@{Name='Portfolio Rotation'; Prob=0.50; Moat=$true; GrowthDiff=0
      Brent=@(85,42,62,74,78,81,83,84,85,86.7)
      Boe=@(4.94,4.45,4.77,5.15,5.35,5.42,5.45,5.46,5.45,5.45)
      Perm=@(1.98,1.81,1.92,2.09,2.16,2.19,2.20,2.20,2.19,2.18)
      Guy=@(0.43,0.46,0.49,0.55,0.62,0.65,0.66,0.66,0.65,0.64)
      Fuel=@(5.55,4.66,5.11,5.47,5.60,5.62,5.62,5.61,5.60,5.60)
      Capacity=@(4.46,4.46,4.46,4.48,4.49,4.49,4.48,4.48,4.47,4.47)
      Chem=@(22,18,20.8,22,22.7,23.4,24,24.4,24.7,25)
      Spec=@(7.92,6.67,7.35,7.82,8.10,8.20,8.25,8.28,8.30,8.30)
      Rate=@(.91,.77,.86,.90,.92,.92,.91,.91,.91,.91)
      Crack=@(19,7.5,11.6,15,16.4,17,16.8,16.3,15.7,15.5)
      Project=@(5.4,3.0,5.2,5.9,5.1,4.7,4.4,4.1,3.8,3.7)}
  B=@{Name='Replacement Shortfall'; Prob=0.15; Moat=$true; GrowthDiff=0
      Brent=@(85,44,71,86,94,100,104,106,106,108.12)
      Boe=@(4.94,4.50,4.92,5.28,5.55,5.68,5.77,5.82,5.85,5.85)
      Perm=@(1.98,1.83,2.02,2.14,2.25,2.30,2.34,2.36,2.37,2.37)
      Guy=@(0.43,0.47,0.51,0.56,0.64,0.69,0.72,0.75,0.77,0.77)
      Fuel=@(5.55,4.69,5.23,5.54,5.65,5.72,5.78,5.83,5.85,5.85)
      Capacity=@(4.46,4.46,4.47,4.5,4.53,4.55,4.59,4.63,4.65,4.65)
      Chem=@(22,18.2,21,22.3,23,23.7,24.3,24.9,25.3,25.5)
      Spec=@(7.92,6.72,7.42,7.91,8.20,8.32,8.42,8.51,8.56,8.60)
      Rate=@(.91,.77,.87,.92,.94,.94,.94,.93,.93,.93)
      Crack=@(19,7.7,12.8,17.0,18.0,18.7,18.8,18.5,18.0,17.8)
      Project=@(5.4,3.1,5.8,6.7,7.6,7.4,6.5,6.2,5.8,5.8)}
  C=@{Name='Fuel Substitution'; Prob=0.15; Moat=$false; GrowthDiff=-0.005
      Brent=@(85,39,57,66,67,66,64,62,62,62.93)
      Boe=@(4.94,4.40,4.63,4.89,4.95,4.77,4.55,4.37,4.25,4.25)
      Perm=@(1.98,1.77,1.86,1.96,1.99,1.90,1.80,1.69,1.63,1.63)
      Guy=@(0.43,0.46,0.49,0.55,0.61,0.62,0.62,0.61,0.60,0.60)
      Fuel=@(5.55,4.52,4.98,5.25,5.25,5.03,4.83,4.65,4.55,4.55)
      Capacity=@(4.46,4.46,4.43,4.38,4.28,4.14,4.00,3.85,3.79,3.79)
      Chem=@(22,17.7,20.5,21.9,22.4,22.3,22.2,22.0,22.0,22.0)
      Spec=@(7.92,6.55,7.22,7.62,7.70,7.42,7.10,6.80,6.65,6.60)
      Rate=@(.91,.75,.83,.86,.85,.83,.82,.83,.86,.87)
      Crack=@(19,7.1,10.7,13.0,12.7,10.6,10.3,11.5,12.0,12.7)
      Project=@(5.4,2.8,3.9,4.3,3.7,2.5,1.8,1.2,1.0,1.0)}
  D=@{Name='Guyana Reset'; Prob=0.09; Moat=$true; GrowthDiff=0
      Brent=@(85,41,62,74,78,81,83,84,85,86.7)
      Boe=@(4.94,4.43,4.62,4.84,5.00,5.00,4.97,4.92,4.90,4.90)
      Perm=@(1.98,1.80,1.92,2.09,2.16,2.19,2.20,2.20,2.19,2.18)
      Guy=@(0.43,0.44,0.34,0.32,0.31,0.30,0.28,0.27,0.27,0.27)
      Fuel=@(5.55,4.62,5.09,5.42,5.55,5.58,5.58,5.57,5.55,5.55)
      Capacity=@(4.46,4.46,4.46,4.47,4.48,4.48,4.48,4.47,4.46,4.46)
      Chem=@(22,17.9,20.8,22,22.7,23.4,24,24.4,24.7,25)
      Spec=@(7.92,6.65,7.35,7.82,8.10,8.20,8.25,8.28,8.30,8.30)
      Rate=@(.91,.77,.86,.90,.92,.92,.91,.91,.91,.91)
      Crack=@(19,7.4,11.6,14.9,16.4,17,16.8,16.3,15.7,15.5)
      Project=@(5.4,2.8,4.4,4.8,4.4,4.1,3.9,3.7,3.4,3.4)}
  E=@{Name='Shale Exhaustion'; Prob=0.10; Moat=$true; GrowthDiff=0
      Brent=@(85,41,62,74,78,81,83,84,85,86.7)
      Boe=@(4.94,4.43,4.67,4.84,4.95,4.84,4.74,4.61,4.55,4.55)
      Perm=@(1.98,1.80,1.85,1.89,1.81,1.70,1.61,1.51,1.47,1.46)
      Guy=@(0.43,0.46,0.49,0.55,0.62,0.65,0.66,0.66,0.65,0.64)
      Fuel=@(5.55,4.60,5.09,5.40,5.55,5.57,5.58,5.57,5.55,5.55)
      Capacity=@(4.46,4.46,4.46,4.47,4.48,4.48,4.48,4.47,4.46,4.46)
      Chem=@(22,17.9,20.8,22,22.7,23.4,24,24.4,24.7,25)
      Spec=@(7.92,6.65,7.35,7.82,8.10,8.20,8.25,8.28,8.30,8.30)
      Rate=@(.91,.77,.86,.90,.92,.92,.91,.91,.91,.91)
      Crack=@(19,7.4,11.6,14.9,16.4,17,16.8,16.3,15.7,15.5)
      Project=@(5.4,2.9,4.8,5.4,4.9,4.6,4.0,3.7,3.3,3.3)}
  F=@{Name='Parent Restructuring'; Prob=0.01}
}
$quarter = @{ Brent=102; Boe=4.62; Perm=1.90; Guy=.39; Fuel=5.53; Capacity=4.46
             Chem=21.6; Spec=7.91; Rate=.91; Crack=24; Project=11.4 }
$ranges = [ordered]@{
    LongBrent=@(70,100); RefineryCrack=@(11,21); UpSustaining=@(9.25,13.75); LongGrowth=@(.0125,.0275)
    LiftDelta=@(-1.25,2.25); UpVolumeFactor=@(.92,1.07); ChemSpread=@(215,390); SpecSpread=@(655,875)
    ParentTax=@(.25,.33); CorporateCost=@(3.1,5.1); AffiliateIncome=@(3.6,6.7); NwcDays=@(45,57)
    MoatReturn=@(.102,.13); DebtRate=@(.037,.061); OperatingCash=@(3,8); TrappedCash=@(0,2)
    DilutedShares=@(4.08,4.14); CapitalProjectFactor=@(.82,1.25); TroughBrent=@(35,50)
    LegacyTaxUse=@(0,.65); GrossSalesBridge=@(29,41); DownstreamFixed=@(5.7,7.7)
    CompetingCapacity=@(.96,1.02); Q4TaxSettlement=@(0,4)
}
$caseRank = [ordered]@{
    A=@('Boe',5,5.17,5.52); B=@('Boe',9,5.50,6.00); C=@('Fuel',9,4.15,4.95)
    D=@('Guy',9,.10,.37); E=@('Perm',9,1.18,1.69)
}
# After the one-at-a-time review this table records any changes.
$revision = @{ UpSustaining=10.6; RefineryCrack=14.7 }
foreach ($item in @($common.Keys)) { $common[$item] = [decimal]$common[$item] }
foreach ($item in @($quarter.Keys)) { $quarter[$item] = [decimal]$quarter[$item] }
foreach ($item in $statement.Keys | ForEach-Object { $_ }) { $statement[$item] = [decimal]$statement[$item] }
$rs = $treasury + $erp
$nav = $statement.Receivables + $statement.Inventory + $statement.OtherCurrent - $statement.Payables
$longNet = $statement.LongInvestment + $statement.OtherAssets - $statement.TaxPayable - $statement.Pension - $statement.DeferredTax - $statement.JVPayable - $statement.OtherLiabs
$openingCapital = $statement.PPE + $nav + $longNet + $common.OperatingCash + $common.TrappedCash
$leverage = $statement.Debt / $openingCapital
$test = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($test,6) -ne [decimal]82.644628) { throw 'Decimal check failed' }
if ([Math]::Abs($statement.Debt + $statement.ParentEquity + $statement.Minority - ($openingCapital + $statement.Cash - $common.OperatingCash - $common.TrappedCash)) -gt [decimal]0.001) { throw "Opening bridge fails: $openingCapital IC, $nav NWC, $longNet other, $($statement.Debt) debt, $($statement.ParentEquity) equity, $($statement.Minority) NCI" }

function Get-Inputs($o,$i,$p) {
    $line = @{}
    foreach($name in $quarter.Keys) { $line[$name] = [decimal]$o[$name][$i] }
    if ($i -gt 1) {
        $ramp = [decimal][Math]::Min($i-1,5) / [decimal]5
        $line.Brent += ($p.LongBrent - [decimal]85) * $ramp
        $line.Crack += ($p.RefineryCrack - [decimal]15.5) * $ramp
        $line.Boe *= [decimal]1 + ($p.UpVolumeFactor - [decimal]1) * $ramp
        $line.Capacity *= [decimal]1 + ($p.CompetingCapacity - [decimal]1) * $ramp
    }
    if ($i -eq 1) { $line.Brent += $p.TroughBrent - [decimal]42 }
    return $line
}

function Get-Operations($x,$i,$id,$p) {
    # i=-1 is a full-year equivalent for Q4. One downstream basket-price and cost bridge uses matching pass-through.
    $years = [decimal][Math]::Max($i,0)
    $units = [decimal]0.365
    $trend = [decimal]1 + [decimal]0.020 * $years
    $isTrough = $i -eq 1
    $affVol = [decimal]0.76 + $years * [decimal]0.012
    if ($isTrough) { $affVol -= [decimal]0.07 }
    $other = $x.Boe - $x.Perm - $x.Guy - $affVol
    if ($other -le [decimal]0) { throw "$id invalid other upstream volume in period $($i+1)" }

    $crude = $x.Perm * [decimal]0.54 + $x.Guy * [decimal]0.94 + $other * [decimal]0.66
    $ngl = $x.Perm * [decimal]0.24 + $other * [decimal]0.06
    $domGas = $x.Perm * [decimal]0.22 * [decimal]6
    $intlGas = ($other * [decimal]0.28 + $x.Guy * [decimal]0.06) * [decimal]6
    $henry = [decimal]2.90 + [decimal]0.07 * $years
    if ($i -eq -1) { $henry=[decimal]3.35 }
    if ($isTrough) { $henry=[decimal]2.35 }
    $intlGasPrice = $henry + [decimal]1.75 + ($x.Brent - [decimal]75) * [decimal]0.035
    $wellSales = ($crude * ($x.Brent - [decimal]4) + $ngl * [decimal]0.34 * $x.Brent + $domGas * $henry + $intlGas * $intlGasPrice) * $units
    $marketed = $x.Boe * ($x.Brent * [decimal]0.166 + [decimal]4) * $units
    $upGross = $wellSales + $marketed
    $upExternalFraction = [decimal]0.387
    if ($isTrough) { $upExternalFraction = [decimal]0.34 }
    $upRevenue = $upGross * $upExternalFraction
    $permLift = [decimal]10.7 * $trend
    if ($id -eq 'E') { $permLift += [decimal][Math]::Max(0,$i-1) * [decimal]0.52 }
    if ($id -eq 'B') { $permLift += [decimal][Math]::Max(0,$i-1) * [decimal]0.14 }
    $lift = ($x.Perm*$permLift + $x.Guy*[decimal]6.3*$trend + $other*[decimal]12.7*$trend + ($x.Boe-$affVol)*$p.LiftDelta) * $units
    $fieldAndLng = ($x.Boe-$affVol)*[decimal]2.00*$trend*$units + [decimal]0.85*$trend
    $prodTax = $wellSales * [decimal]0.029
    $specialTake = [decimal]0
    if ($id -eq 'D') { $specialTake = [decimal][Math]::Min([Math]::Max(0,$i-1),4)*[decimal]0.54 }
    $upDda = $x.Boe * [decimal]11.40 * $trend * $units
    if ($id -eq 'E') { $upDda += [decimal][Math]::Max(0,$i-1)*[decimal]0.20 }
    $upEbit = $upGross - $marketed*[decimal]0.99 - $lift - $fieldAndLng - $prodTax - $specialTake - $upDda

    $run = $x.Capacity * $x.Rate
    $ownFuel = $run * [decimal]1.025
    $resale = $x.Fuel - $ownFuel
    if ($resale -lt [decimal]0) { throw "$id negative purchased fuels" }
    $motorYield=[decimal]0.41; $distYield=[decimal]0.32; $otherYield=[decimal]0.27
    if ($id -eq 'C') {
        $shift=[decimal][Math]::Max(0,$i-1)*[decimal]0.009
        $motorYield -= $shift
        $distYield += $shift * [decimal]0.65
        $otherYield += $shift * [decimal]0.35
    }
    $gasolinePremium=$x.Crack*[decimal]0.92 + [decimal]1.2
    $distillatePremium=$x.Crack*[decimal]1.43 + [decimal]2.5
    $otherPremium=$x.Crack*[decimal]0.55 - [decimal]1.8
    $basketPremium=$motorYield*$gasolinePremium + $distYield*$distillatePremium + $otherYield*$otherPremium
    $grossBridge=$p.GrossSalesBridge*$trend
    if ($isTrough) { $grossBridge -= [decimal]8 }
    $fuelRevenue=$x.Fuel*$units*($x.Brent+$basketPremium+$grossBridge)
    $fuelDda=[decimal]1.62*$trend*($x.Capacity/[decimal]4.46)
    $fuelFixed=$p.DownstreamFixed*$trend*($x.Capacity/[decimal]4.46)
    $fuelConversion=$run*$units*[decimal]4.30*$trend
    $fuelContribution=($ownFuel*($basketPremium+[decimal]0.75) + $resale*[decimal]1.8*$trend)*$units
    $fuelEbit=$fuelContribution-$fuelConversion-$fuelFixed-$fuelDda

    $chemPriceBase = [decimal]925*$trend+($x.Brent-[decimal]70)*[decimal]3.0
    $chemPricePremium = [decimal]1220*$trend+($x.Brent-[decimal]70)*[decimal]2.0
    $chemValueMix=[decimal]0.37+[decimal]0.004*$years
    $chemRevenue=$x.Chem*($chemPriceBase*(1-$chemValueMix)+$chemPricePremium*$chemValueMix)/[decimal]1000
    $chemDiscount = [decimal]0
    if ($i -lt 3) { $chemDiscount = [decimal]65 - $years*[decimal]11 }
    if ($isTrough) { $chemDiscount = [decimal]145 }
    if ($id -eq 'C' -and $i -ge 4) { $chemDiscount += [decimal]21 }
    $olefinSpread=$p.ChemSpread-[decimal]65
    $differentiatedSpread=$p.ChemSpread+[decimal]105
    $chemSpread=($olefinSpread*(1-$chemValueMix)+$differentiatedSpread*$chemValueMix-$chemDiscount)*$trend
    $chemDda=[decimal]1.31*$trend*($x.Chem/[decimal]22)
    $chemEbit=$x.Chem*($chemSpread-[decimal]85*$trend)/[decimal]1000-[decimal]2.05*$trend-$chemDda

    $specRevenue=$x.Spec*([decimal]2281*$trend+($x.Brent-[decimal]69)*[decimal]5.5)/[decimal]1000
    $specBasicMix=[decimal]0.30-[decimal]0.006*$years
    $specSpread=($p.SpecSpread-[decimal]215*$specBasicMix+[decimal]92*(1-$specBasicMix))*$trend
    if ($isTrough) { $specSpread -= [decimal]110 }
    $specDda=[decimal]0.27*$trend
    $specEbit=$x.Spec*$specSpread/[decimal]1000-[decimal]2.03*$trend-$specDda

    $corporateRevenue=[decimal]0.10*$trend
    $corporateDda=[decimal]1.25*$trend
    $sbc=[decimal]0.92*$trend
    # Operating unit costs modeled above exclude award amortization; the entire award expense is here.
    $closure=[decimal]0
    if ($id -eq 'C' -and $i -ge 4 -and $i -le 7) { $closure=[decimal]0.52 }
    $corpEbit=$corporateRevenue-$p.CorporateCost*$trend-$sbc-$corporateDda-$closure
    $revenue=$upRevenue+$fuelRevenue+$chemRevenue+$specRevenue+$corporateRevenue
    $ebit=$upEbit+$fuelEbit+$chemEbit+$specEbit+$corpEbit
    $dda=$upDda+$fuelDda+$chemDda+$specDda+$corporateDda

    $upCapex=$x.Boe*$units*$p.UpSustaining*$trend + $x.Project*$p.CapitalProjectFactor
    if ($isTrough) { $upCapex -= [decimal]1.5 }
    if ($id -eq 'E') { $upCapex += [decimal][Math]::Max(0,$i-1)*[decimal]0.16 }
    $fuelCapex=$run*$units*[decimal]1.58*$trend
    $chemCapex=$x.Chem*[decimal]0.060*$trend
    $specCapex=$x.Spec*[decimal]0.067*$trend
    $corporateCapex=[decimal]0.68*$trend
    $capex=$upCapex+$fuelCapex+$chemCapex+$specCapex+$corporateCapex
    $otherReinvest=([decimal]0.55 + [decimal]0.020*$x.Project)*$trend
    if ($id -eq 'C' -and $i -ge 4 -and $i -le 7) { $otherReinvest += [decimal]0.40 }

    $affiliate=($p.AffiliateIncome + ($x.Brent-[decimal]72)*[decimal]0.060)*($affVol/[decimal]0.76)
    $affiliate=[Math]::Max([decimal]0.4,$affiliate)
    $minority=[decimal]0.90*$trend+($x.Brent-[decimal]70)*[decimal]0.016
    $minority=[Math]::Max([decimal]0.30,$minority)
    $taxRate=$p.ParentTax
    if ($id -eq 'B') { $taxRate += [decimal]0.012 }
    if ($id -eq 'C') { $taxRate -= [decimal]0.010 }
    $legacyCredit=[decimal]0
    if ($i -ge 0 -and $i -le 3) { $legacyCredit=$p.LegacyTaxUse }
    $operatingTax=[Math]::Max([decimal]0,$ebit*$taxRate-$legacyCredit)
    return @{
        Revenue=$revenue; EBIT=$ebit; DDA=$dda; Capex=$capex; Other=$otherReinvest; TaxOp=$operatingTax
        Affiliate=$affiliate; Minority=$minority; SBC=$sbc; TaxRate=$taxRate
        UpRev=$upRevenue; FuelRev=$fuelRevenue; ChemRev=$chemRevenue; SpecRev=$specRevenue; CorpRev=$corporateRevenue
        UpEBIT=$upEbit; FuelEBIT=$fuelEbit; ChemEBIT=$chemEbit; SpecEBIT=$specEbit; CorpEBIT=$corpEbit
        UpGross=$upGross; Transfers=$upGross-$upRevenue
        UpCapex=$upCapex; FuelCapex=$fuelCapex; ChemCapex=$chemCapex; SpecCapex=$specCapex; CorpCapex=$corporateCapex
        Lifting=$lift; Barrels=$x.Boe; Brent=$x.Brent; FuelVolume=$x.Fuel; Runs=$run; Chemicals=$x.Chem; Specialty=$x.Spec
        Crack=$basketPremium; Crude=$crude; NGL=$ngl; Gas=$domGas+$intlGas; GasPrice=$intlGasPrice
        Decline=$closure; CumTaxTake=$specialTake
    }
}

function Get-WorkingCapital($ops,$p,[bool]$stress) {
    $operatingSpend=[Math]::Max([decimal]0,$ops.Revenue-$ops.EBIT-$ops.DDA)
    $ar=$ops.Revenue*$p.NwcDays/[decimal]365
    $inventoryDays=[decimal]35
    $payablesDays=[decimal]77
    if ($stress) { $inventoryDays=[decimal]44; $payablesDays=[decimal]75 }
    $inventory=$operatingSpend*$inventoryDays/[decimal]365
    $other=$ops.Revenue*[decimal]0.008
    $payables=$operatingSpend*$payablesDays/[decimal]365
    return @{AR=$ar; Inv=$inventory; OtherCurrent=$other; AP=$payables; Net=$ar+$inventory+$other-$payables}
}

function Get-Cutoff($p) {
    $q4=Get-Operations $quarter -1 'A' $p
    $quarterDays=[decimal]92
    $asOfDays=[decimal]65
    $fact=$asOfDays/[decimal]365
    $reportedCash=$statement.Cash
    $minimum=$p.OperatingCash+$p.TrappedCash
    $arAtCut=$statement.Receivables; $invAtCut=$statement.Inventory
    $otherAtCut=$statement.OtherCurrent; $apAtCut=$statement.Payables
    $partialUnwind=[decimal]0.40*$asOfDays/$quarterDays
    $q4WC=Get-WorkingCapital $q4 $p $false
    $arAtCut += ($q4WC.AR-$arAtCut)*$partialUnwind
    $invAtCut += ($q4WC.Inv-$invAtCut)*$partialUnwind
    $otherAtCut += ($q4WC.OtherCurrent-$otherAtCut)*$partialUnwind
    $apAtCut += ($q4WC.AP-$apAtCut)*$partialUnwind
    $wcAtCut=$arAtCut+$invAtCut+$otherAtCut-$apAtCut
    $working=$wcAtCut-$nav
    $taxSettle=$p.Q4TaxSettlement
    $interest=$statement.Debt*$p.DebtRate*$fact
    $cutIncome=($q4.EBIT-$q4.TaxOp+$q4.Affiliate-$q4.Minority)*$fact-$interest*([decimal]1-[decimal]0.23)
    $cashPreBuyback=$cutIncome+($q4.DDA-$q4.Capex-$q4.Other)*$fact-$working-$taxSettle
    $buybacks=([decimal]20-[decimal]15.110)*$asOfDays/$quarterDays
    # December dividend is an opening obligation to the holders of record.
    $dividend=$p.DivPerShare*[decimal]4.079222444
    $cashAfterClaim=$reportedCash+$cashPreBuyback-$buybacks-$dividend
    $excess=[Math]::Max([decimal]0,$cashAfterClaim-$minimum)
    $ppe=$statement.PPE+($q4.Capex-$q4.DDA)*$fact
    $baseLongNet=$longNet+$q4.Other*$fact+$taxSettle
    $cap=$minimum+$ppe+$wcAtCut+$baseLongNet
    $ownerEquity=$statement.ParentEquity+$cutIncome-$buybacks-$dividend
    if ([Math]::Abs($cap+$excess-$statement.Debt-$statement.Minority-$ownerEquity) -gt [decimal]0.002) { throw 'Cutoff cash-to-equity bridge fails' }
    return @{
        Excess=$excess; Operating=$minimum; PPE=$ppe; NetWC=$wcAtCut; LongNet=$baseLongNet
        Debt=$statement.Debt; Equity=$ownerEquity-$excess; IC=$cap
        AR=$arAtCut; Inv=$invAtCut; AP=$apAtCut; OtherCurrent=$otherAtCut
        CashBeforeBuybacks=$cashPreBuyback; Dividend=$dividend; Buyback=$buybacks; TaxSettlement=$taxSettle
        CutoffCashAfterClaim=$cashAfterClaim; Quarter=$q4; Income=$cutIncome; Work=$working
    }
}

function Invoke-Case($id,$p,$rate,$cut,[bool]$borrow,[bool]$held) {
    $o=$plans[$id]
    if ($id -eq 'F') {
        $residual=[decimal]78-[decimal]26-[decimal]44-[decimal]23
        $raw=$residual/$p.DilutedShares
        return [pscustomobject]@{ID=$id; Name=$o.Name; Prob=$o.Prob; Raw=$raw; Value=[Math]::Max([decimal]0,$raw); Equity=$residual}
    }
    $capitalMinimum=$cut.Operating
    $g=$p.LongGrowth+[decimal]$o.GrowthDiff
    if ($rate -le $g) { throw 'Terminal growth must be less than the discount rate.' }
    $returnOnNewCapital=$rate
    if ($o.Moat) { $returnOnNewCapital=[Math]::Max($p.MoatReturn,$rate+[decimal]0.0001) }
    $debt=$cut.Debt
    $equity=$cut.Equity
    $ppe=$cut.PPE
    $long=$cut.LongNet
    $netwc=$cut.NetWC
    $factor=[decimal]1
    $pv=[decimal]0
    $rowSet=@()
    $fade=@{}
    for ($i=0; $i -lt 10; $i++) {
        $drivers=Get-Inputs $o $i $p
        $ops=Get-Operations $drivers $i $id $p
        $wc=Get-WorkingCapital $ops $p ($i -eq 1)
        if ($i -eq 0) {
            # Blend 27 post-valuation days in Q4 2026 with 338 days of calendar 2027.
            foreach ($key in @($ops.Keys)) {
                $ops[$key]=($ops[$key]*[decimal]338+$cut.Quarter[$key]*[decimal]27)/[decimal]365
            }
        }
        if ($i -eq 6) {
            $fade=@{ EBIT=$ops.EBIT/$ops.Revenue; Capex=$ops.Capex/$ops.Revenue; DDA=$ops.DDA/$ops.Revenue
                     NWC=$wc.Net/$ops.Revenue; AR=$wc.AR/$ops.Revenue; Inv=$wc.Inv/$ops.Revenue
                     AP=$wc.AP/$ops.Revenue; OtherCurrent=$wc.OtherCurrent/$ops.Revenue }
        }
        if ($held -and $i -ge 7) {
            foreach ($key in 'EBIT','Capex','DDA') { $ops[$key]=$fade[$key]*$ops.Revenue }
            foreach ($key in 'AR','Inv','AP','OtherCurrent') { $wc[$key]=$fade[$key]*$ops.Revenue }
            $wc.Net=$fade.NWC*$ops.Revenue
            $ops.TaxOp=[Math]::Max([decimal]0,$ops.EBIT*$ops.TaxRate)
        }
        $wcUse=$wc.Net-$netwc
        $netInvestment=$ops.Capex-$ops.DDA+$wcUse+$ops.Other
        $netBorrowing=[decimal]0
        if ($borrow) { $netBorrowing=$leverage*$netInvestment }
        $interest=$debt*$p.DebtRate
        $interestShield=[Math]::Min($ops.TaxOp,$interest*[decimal]0.23)
        $tax=$ops.TaxOp-$interestShield
        $nopat=$ops.EBIT-$ops.TaxOp+$ops.Affiliate-$ops.Minority
        $income=$ops.EBIT+$ops.Affiliate-$interest-$tax-$ops.Minority
        $owner=$income-$netInvestment+$netBorrowing
        $ppe += $ops.Capex-$ops.DDA
        $netwc=$wc.Net
        $long+=$ops.Other
        $debt+=$netBorrowing
        $equity+=$income-$owner
        $invested=$capitalMinimum+$ppe+$netwc+$long
        $check=$invested-$debt-$equity-$statement.Minority
        if ([Math]::Abs($check) -gt [decimal]0.002) { throw "$id balance fails in $($i+1): $check" }

        $factor/=[decimal]1+$rate
        $pv+=$owner*$factor
        $rowSet += [pscustomobject][ordered]@{
            ID=$id; P=$i+1; End=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Revenue=$ops.Revenue; EBIT=$ops.EBIT; Margin=$ops.EBIT/$ops.Revenue
            UpRev=$ops.UpRev; FuelRev=$ops.FuelRev; ChemRev=$ops.ChemRev; SpecRev=$ops.SpecRev; CorpRev=$ops.CorpRev
            UpEBIT=$ops.UpEBIT; FuelEBIT=$ops.FuelEBIT; ChemEBIT=$ops.ChemEBIT; SpecEBIT=$ops.SpecEBIT; CorpEBIT=$ops.CorpEBIT
            Affiliate=$ops.Affiliate; Interest=$interest; Tax=$tax; MinorityProfit=$ops.Minority; NetIncome=$income; SBC=$ops.SBC
            NOPAT=$nopat; DDA=$ops.DDA; Capex=$ops.Capex; UpCapex=$ops.UpCapex; FuelCapex=$ops.FuelCapex; ChemCapex=$ops.ChemCapex
            SpecCapex=$ops.SpecCapex; CorpCapex=$ops.CorpCapex; WCInvestment=$wcUse; Other=$ops.Other
            NetInvestment=$netInvestment; Borrowing=$netBorrowing; OwnerCF=$owner; DiscountFactor=$factor; PVCF=$owner*$factor
            Cash=$capitalMinimum; AR=$wc.AR; Inv=$wc.Inv; OtherCurrent=$wc.OtherCurrent; AP=$wc.AP
            NWC=$netwc; PPE=$ppe; OtherNetOpAssets=$long; InvestedCapital=$invested
            Debt=$debt; Equity=$equity; NCI=$statement.Minority; BalanceCheck=$check
            BOE=$ops.Barrels; Brent=$ops.Brent; EnergyVolume=$ops.FuelVolume; Throughput=$ops.Runs
            ChemTons=$ops.Chemicals; SpecTons=$ops.Specialty; ProductSpread=$ops.Crack; UpGross=$ops.UpGross; Transfers=$ops.Transfers
            Crude=$ops.Crude; NGL=$ops.NGL; Gas=$ops.Gas; LNGAndIntlGasPrice=$ops.GasPrice; Lifting=$ops.Lifting
        }
    }
    $last=$rowSet[-1]
    $terminalRevenue=$last.Revenue*([decimal]1+$g)
    $terminalNOPAT=$last.NOPAT*([decimal]1+$g)
    $terminalInterest=$debt*$p.DebtRate
    $afterTaxInterest=$terminalInterest*([decimal]1-[decimal]0.23)
    $terminalIncome=$terminalNOPAT-$afterTaxInterest
    $reinvestmentShare=$g/$returnOnNewCapital
    $terminalNetInvestment=$terminalNOPAT*$reinvestmentShare
    $terminalBorrowing=[decimal]0
    if ($borrow) { $terminalBorrowing=$terminalNetInvestment*$leverage }
    $terminalFCFE=$terminalIncome-$terminalNetInvestment+$terminalBorrowing
    $terminalValue=$terminalFCFE/($rate-$g)
    $pvTerminal=$terminalValue*$factor
    $equityValue=$pv+$pvTerminal+$cut.Excess
    $raw=$equityValue/$p.DilutedShares
    return [pscustomobject][ordered]@{
        ID=$id; Name=$o.Name; Prob=[decimal]$o.Prob; Raw=$raw; Value=[Math]::Max([decimal]0,$raw)
        PV=$pv; PVTerminal=$pvTerminal; Excess=$cut.Excess; Equity=$equityValue
        R=$returnOnNewCapital; G=$g; ReinvestmentShare=$reinvestmentShare; TerminalRevenue=$terminalRevenue
        TerminalEBIT=$last.EBIT*([decimal]1+$g); TerminalNOPAT=$terminalNOPAT; TerminalInterest=$terminalInterest
        TerminalNetIncome=$terminalIncome; TerminalNetInvestment=$terminalNetInvestment; TerminalBorrowing=$terminalBorrowing
        TerminalCF=$terminalFCFE; TerminalValue=$terminalValue; Rows=$rowSet
    }
}

function Invoke-Portfolio($p,$rate,[bool]$borrow,[bool]$held) {
    $cut=Get-Cutoff $p
    $weight=[decimal]0
    $values=@(foreach ($id in $plans.Keys) {
        $v=Invoke-Case $id $p $rate $cut $borrow $held
        $weight+=[decimal]$v.Prob*[decimal]$v.Value
        $v
    })
    return @{Weight=$weight; Values=$values; Cutoff=$cut}
}

function Get-Ranking($p) {
    $ranked=foreach ($name in $ranges.Keys) {
        $low=$p.Clone(); $high=$p.Clone()
        $low[$name]=[decimal]$ranges[$name][0]
        $high[$name]=[decimal]$ranges[$name][1]
        $a=(Invoke-Portfolio $low $rs $true $false).Weight
        $b=(Invoke-Portfolio $high $rs $true $false).Weight
        [pscustomobject][ordered]@{Assumption=$name; Base=$p[$name]; Low=$low[$name]; High=$high[$name]; ValueLow=$a; ValueHigh=$b; Span=[Math]::Abs($b-$a)}
    }
    $ranked += foreach ($id in $caseRank.Keys) {
        $case=$caseRank[$id]; $field=$case[0]; $slot=$case[1]; $old=$plans[$id][$field][$slot]
        $plans[$id][$field][$slot]=$case[2]
        $lo=(Invoke-Portfolio $p $rs $true $false).Weight
        $plans[$id][$field][$slot]=$case[3]
        $hi=(Invoke-Portfolio $p $rs $true $false).Weight
        $plans[$id][$field][$slot]=$old
        [pscustomobject][ordered]@{Assumption="$id-$field-P$($slot+1)"; Base=$old; Low=$case[2]; High=$case[3]; ValueLow=$lo; ValueHigh=$hi; Span=[Math]::Abs($hi-$lo)}
    }
    return $ranked | Sort-Object Span -Descending
}

$p=$common.Clone()
if ($Version -eq 'Revised') {
    foreach ($key in $revision.Keys) { $p[$key]=[decimal]$revision[$key] }
}
foreach ($key in $Override.Keys) {
    if (!$p.Contains($key)) { throw "Unknown override: $key" }
    $p[$key]=[decimal]$Override[$key]
}
$prob=[decimal]0
foreach ($plan in $plans.Values) { $prob += [decimal]$plan.Prob }
if ($prob -ne [decimal]1) { throw 'Probabilities must sum to one.' }
$main=Invoke-Portfolio $p $rs $true $false
$lowRate=Invoke-Portfolio $p ($rs-[decimal]0.01) $true $false
$highRate=Invoke-Portfolio $p ($rs+[decimal]0.01) $true $false
$unfunded=Invoke-Portfolio $p $rs $false $false
$preFade=Invoke-Portfolio $p $rs $true $true
$sens=@(for ($j=0;$j -lt $main.Values.Count;$j++) {
    [pscustomobject][ordered]@{ID=$main.Values[$j].ID; Base=$main.Values[$j].Value
        Minus100bp=$lowRate.Values[$j].Value; Plus100bp=$highRate.Values[$j].Value
        NoNewBorrowing=$unfunded.Values[$j].Value; Prefade=$preFade.Values[$j].Value}
})
"Decimal check: $test"
"r=$rs ($treasury + $erp) | L=$leverage | Sept invested capital=$openingCapital | As-of excess=$($main.Cutoff.Excess) | diluted shares=$($p.DilutedShares) | weighted per share=$($main.Weight)"
$main.Cutoff.GetEnumerator() | Where-Object {$_.Name -ne 'Quarter'} | Sort-Object Name | Format-Table Name,Value -AutoSize
$main.Values | Select-Object ID,Prob,@{n='Raw';e={[decimal]::Round($_.Raw,3)}},@{n='Value';e={[decimal]::Round($_.Value,3)}},@{n='PV';e={if($_.ID -ne 'F'){[decimal]::Round($_.PV,2)}}},@{n='PVTerminal';e={if($_.ID -ne 'F'){[decimal]::Round($_.PVTerminal,2)}}} | Format-Table -AutoSize
$sens | Format-Table -AutoSize
foreach ($v in $main.Values | Where-Object {$_.ID -ne 'F'}) {
    "Outcome $($v.ID): $($v.Name)"
    $v.Rows | Select-Object P,@{n='Revenue';e={[decimal]::Round($_.Revenue,2)}},@{n='Margin pct';e={[decimal]::Round($_.Margin*100,2)}},@{n='Income';e={[decimal]::Round($_.NetIncome,2)}},@{n='FCFE';e={[decimal]::Round($_.OwnerCF,2)}},@{n='Capex';e={[decimal]::Round($_.Capex,2)}},@{n='Debt';e={[decimal]::Round($_.Debt,2)}} | Format-Table -AutoSize
}
if ($Rank) {
    $ranked=Get-Ranking $p
    $ranked | Format-Table -AutoSize
}
if ($Save) {
    $suffix=$Version.ToLowerInvariant()
    $main.Values | Where-Object {$_.ID -ne 'F'} | ForEach-Object {$_.Rows} | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-$suffix-schedules.csv")
    $main.Values | Select-Object * -ExcludeProperty Rows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-$suffix-values.csv")
    $sens | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-$suffix-sensitivities.csv")
    if ($Rank) { $ranked | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "02-model-$suffix-ranking.csv") }
}





