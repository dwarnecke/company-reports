param([switch]$Export)
$ErrorActionPreference = 'Stop'

# Transcribed driver knots from the model, with filed anchors separately entered below.
$cases = [ordered]@{
    A = @{Name='Balanced Crush'; P=0.55; Sales=@(96000,97400,74024,103000,115100,118000); Soy=@(47,48,46,48.5,50.4,51.2); Soft=@(14,14.1,13.7,14.2,14.6,14.8); Grain=@(98,100,96,102,107,109); Cap=@(1580,1475,1180,1310,1500,1570); Oil=0; Route=0; WC=0; OldPremium=0.015}
    B = @{Name='Mandates Pull Oil'; P=0.20; Sales=@(96500,105300,80028,112000,134500,138000); Soy=@(47,50,48,52.5,57.5,59); Soft=@(14,14.6,14.2,15.5,17.5,18); Grain=@(98,102,98,106,112,114); Cap=@(1690,1820,1470,1790,1870,1950); Oil=1; Route=0; WC=0.008; OldPremium=0.015}
    C = @{Name='Feedstocks Displace Oil'; P=0.15; Sales=@(95000,93400,70984,96000,102500,105000); Soy=@(47,47.5,45,46.5,47.3,48); Soft=@(14,13.8,13.3,13.4,12.9,13); Grain=@(98,99,94,98,101,102); Cap=@(1450,1250,900,1110,1290,1310); Oil=-1; Route=0; WC=-0.006; OldPremium=0.015}
    D = @{Name='Routing Advantage Fails'; P=0.09; Sales=@(94700,91000,69160,94000,104300,107000); Soy=@(47,46.5,44,44.5,44.4,45); Soft=@(14,13.5,12.8,11.8,10.2,10); Grain=@(98,96,90,94,96,97); Cap=@(1480,1300,980,1140,1190,1210); Oil=0; Route=1; WC=0.006; OldPremium=0}
    E = @{Name='Liquidity Restructuring'; P=0.01}
}
$treasury = [decimal]0.0484
$premium = [decimal]0.0462
$r = $treasury+$premium
$growth = [decimal]0.025
$shares = ([decimal]192143784+1759199)/1000000
$q3Debt = [decimal](6471+1331+8944)
$inventoryDebt = [decimal]252
$opDebt = $q3Debt-$inventoryDebt
$excess = [decimal](524-500+145)
$minorityBook = [decimal](1506+78)
$opCapital = $opDebt+16296+$minorityBook+277-$excess
$Leverage = $opDebt/$opCapital
$q3Working = [decimal](500+16624+4137+7171-145-5576-5311+277-252)
$q3Plant = [decimal](11942+278)
$q3Disposals = [decimal](753-266)
$q3FixedOther = [decimal](3366+1616+1340+825+1080-480-1048-920-1429)
if ($opCapital -ne ($q3Working+$q3Plant+$q3Disposals+$q3FixedOther)) { throw 'September funding and operations differ' }
$trailingSales = [decimal](70329+69706-46567)
$quarterSpent = [decimal]77/92
$q4Net = ([decimal](640+330+45+140-125-177))*[decimal]0.76-30
$divPaid = [decimal]192.143784*[decimal]0.72
$openingWorking = $q3Working-2800*$quarterSpent
$openingPlant = $q3Plant+(517-233)*$quarterSpent
$openingOther = $q3FixedOther+25*$quarterSpent+$q3Disposals
$openingDebt = $opDebt-($q4Net+2800-517+233-25)*$quarterSpent+$divPaid
$openingEquity = $opCapital-$opDebt-$minorityBook+$q4Net*$quarterSpent-$divPaid
$q4AnnualRemainder = [decimal]15/92
$fy27InFirst = [decimal]350/365

$phase = @(0,0.18,0.35,0.55,0.75,0.8125,0.875,0.9375,1,1)
$routePhase = @(0,0.18,0.45,0.725,1,1,1,1,1,1)
$ratePhase = @(0,0.2,0.45,0.725,1,1,1,1,1,1)
$capturePhase = @(0,0.3,0.65,0.825,1,1,1,1,1,1)
$settled = @(0,0.45,0.7,0.85,1,1,1,1,1,1)
$crushCycle = @(0,-4,-21,-11.5,-2,-1.5,-1,-0.5,0,0)
$taxAttribute = @(18,18,14,10,5,0,0,0,0,0)
$largeInventory = @(0,0,0.024,0.011,0,0,0,0,0,0)
$unitFiscalGrowth = [decimal]1.02

function Expand-Knots($Series) {
    $x1,$x2,$x3,$x5,$x9,$x10 = $Series | ForEach-Object { [decimal]$_ }
    $step = ($x9-$x5)/4
    @($x1,$x2,$x3,(($x3+$x5)/2),$x5,($x5+$step),($x5+2*$step),($x9-$step),$x9,$x10)
}

function Independent-Forecast($Case,[decimal]$Discount,[decimal]$ExtraR,[bool]$NoFunding=$false,[int]$HoldYear=0) {
    $salesPath = Expand-Knots $Case.Sales
    $soyPath = Expand-Knots $Case.Soy
    $softPath = Expand-Knots $Case.Soft
    $grainPath = Expand-Knots $Case.Grain
    $capexPath = Expand-Knots $Case.Cap
    $debt = $openingDebt
    $equity = $openingEquity
    $working = $openingWorking
    $plant = $openingPlant
    $otherAssets = $openingOther
    $pvTotal = [decimal]0
    $disc = [decimal]1
    $priceGrowth = [decimal]1
    $companyDebtShare = if ($NoFunding) { [decimal]0 } else { $Leverage }
    $rows = for ($i=0; $i -lt 10; $i++) {
        $s = $soyPath[$i]
        $f = $softPath[$i]
        $m = $grainPath[$i]
        $t = 1+[decimal]0.018*$i
        $oil = [decimal]$phase[$i]*[decimal]$Case.Oil
        $route = [decimal]$routePhase[$i]*[decimal]$Case.Route
        $delta = [decimal]$crushCycle[$i]
        $blend = [decimal]$settled[$i]
        $savings = 130*[decimal]$capturePhase[$i]*(1-[decimal]0.65*$route)
        $soyDA = 8*$s+2
        $softDA = [decimal]12.7*$f+2
        $tropDA = 136*$t
        $grainDA = [decimal]3.02*$m+3

        $soyPlant = if ($s -ge 45) { 45+($s-45)*[decimal]0.68 } else { 45+($s-45)*[decimal]0.20 }
        $softPlant = if ($f -ge [decimal]13.8) { [decimal]13.8+($f-[decimal]13.8)*[decimal]0.70 } else { [decimal]13.8+($f-[decimal]13.8)*[decimal]0.32 }
        $soyContribution = $s*(106-2*$blend+$delta+13*$oil-8*$route+[decimal]0.5423*10+[decimal]0.0835*42)
        $softContribution = $f*(153-9*$blend+$delta*[decimal]1.2+[decimal]16.25*$oil-8*$route+[decimal]0.332*12+[decimal]0.2524*55)
        $grainContribution = $m*(19+[decimal]0.16*$delta-[decimal]2.4*$route)
        $tropContribution = $t*(970+3*$delta)
        $baseExpense = ($soyPlant*820/[decimal]34.026+$s*472/[decimal]34.026+481*[decimal]4/3+($s-46)*8)
        $baseExpense += ($softPlant*418/[decimal]10.377+$f*230/[decimal]10.377+194*[decimal]4/3+($f-[decimal]13.8)*12)
        $baseExpense += ((97+($m-97)*[decimal]0.35)*515/[decimal]74.216+$m*79/[decimal]74.216+389*[decimal]4/3+($m-98)*2)
        $baseExpense += 708*$t+17*[decimal]4/3+535
        $da = ($soyDA+$softDA+$tropDA+$grainDA+26)*$priceGrowth
        $sales = $salesPath[$i]
        $coupon = [decimal]0.049+[decimal]0.004*[decimal]$ratePhase[$i]*[decimal]$Case.Route
        $ebit = ($soyContribution+$softContribution+$grainContribution+$tropContribution+35-$baseExpense+$savings)*$priceGrowth-$inventoryDebt*$sales/$trailingSales*$coupon-$da
        $capex = $capexPath[$i]
        $other = (55+22*[decimal]$Case.Oil+20*$route)*$priceGrowth
        $nci = (86+12*$oil-8*$route)*$priceGrowth
        $rentalSale = [decimal]0
        $debtAtStart = $debt
        $interest = $debtAtStart*$coupon
        if ($i -eq 0) {
            $firstFYRevenue = $sales
            $firstFYEBIT = $ebit
            $firstFYNCI = $nci
            $firstFYInterest = $interest
            $sales = $sales*$fy27InFirst+([decimal](11750+4320+1290+6850+1))*$q4AnnualRemainder
            $ebit = $ebit*$fy27InFirst+1030*$q4AnnualRemainder
            $da = $da*$fy27InFirst+233*$q4AnnualRemainder
            $capex = $capex*$fy27InFirst+517*$q4AnnualRemainder
            $other = $other*$fy27InFirst+25*$q4AnnualRemainder
            $nci = $nci*$fy27InFirst+30*$q4AnnualRemainder
            $interest = $interest*$fy27InFirst+$debtAtStart/$opDebt*177*$q4AnnualRemainder
            $rentalSale = $q3Disposals
        }
        $wcRatio = [decimal]0.149+[decimal]$Case.WC*$blend+[decimal]$largeInventory[$i]
        if ($HoldYear -gt 0 -and $i -eq ($HoldYear-1)) {
            $held = @{Margin=$ebit/$sales; Capex=$capex/$sales; DA=$da/$sales; WC=$wcRatio}
        }
        if ($HoldYear -gt 0 -and $i -ge $HoldYear) {
            $ebit = $sales*$held.Margin
            $capex = $sales*$held.Capex
            $da = $sales*$held.DA
            $wcRatio = $held.WC
        }
        $nextWorking = $sales*$wcRatio
        $wcChange = $nextWorking-$working
        $tax = [math]::Max([decimal]0,($ebit-$interest)*[decimal]0.25-[decimal]$taxAttribute[$i])
        $commonIncome = $ebit-$interest-$tax-$nci
        $cashInvested = $capex-$da+$wcChange+$other-$rentalSale
        $incrementalDebt = $cashInvested*$companyDebtShare
        $ownerCash = $commonIncome+$da-$capex-$wcChange-$other+$rentalSale+$incrementalDebt
        $debt += $incrementalDebt
        $equity += $commonIncome-$ownerCash
        $plant += $capex-$da
        $otherAssets += $other-$rentalSale
        $working = $nextWorking
        $balance = $working+$plant+$otherAssets-$debt-$minorityBook-$equity
        if ([math]::Abs($balance) -gt [decimal]0.00000001) { throw 'The independent balance sheet does not balance' }
        $disc *= 1+$Discount
        $pv = $ownerCash/$disc
        $pvTotal += $pv
        $priceGrowth *= $unitFiscalGrowth
        [pscustomobject]@{P=$i+1; Sales=$sales; Ebit=$ebit; Income=$commonIncome; Interest=$interest; Tax=$tax; NCI=$nci; DA=$da; Capex=$capex; WCChange=$wcChange; OtherNet=$other-$rentalSale; NetInvestment=$cashInvested; NetBorrowing=$incrementalDebt; OwnerCash=$ownerCash; PV=$pv; Working=$working; Plant=$plant; OtherNetAssets=$otherAssets; Debt=$debt; CommonEquity=$equity; Balance=$balance}
    }
    $final = $rows[-1]
    $termEbit = $final.Ebit*(1+$growth)
    $termNopat = $termEbit*[decimal]0.75
    $termInterest = $final.Debt*$coupon
    $termIncome = ($termEbit-$termInterest)*[decimal]0.75-$final.NCI*(1+$growth)
    $terminalR = $Discount+$ExtraR
    $invest = $termNopat*$growth/$terminalR
    $terminalDA = $final.DA*(1+$growth)
    $terminalWC = $final.Working*$growth
    $terminalOther = $final.OtherNet*(1+$growth)
    $terminalCapex = $terminalDA+$invest-$terminalWC-$terminalOther
    if ($HoldYear -gt 0) {
        $terminalCapex = $final.Sales*(1+$growth)*$held.Capex
        $terminalOther = $invest-$terminalCapex+$terminalDA-$terminalWC
    }
    $borrow = $invest*$companyDebtShare
    $terminalOwner = $termIncome-$invest+$borrow
    $terminalValue = $terminalOwner/($Discount-$growth)
    $termPV = $terminalValue/$disc
    $unfloored = ($pvTotal+$termPV+$excess)/$shares
    [pscustomobject]@{Value=[math]::Max([decimal]0,$unfloored); Raw=$unfloored; Rows=$rows; InterimPV=$pvTotal; TerminalPV=$termPV; TermSales=$final.Sales*(1+$growth); TermEbit=$termEbit; Nopat=$termNopat; Income=$termIncome; Interest=$termInterest; R=$terminalR; TerminalInvestment=$invest; TerminalDA=$terminalDA; TerminalWC=$terminalWC; TerminalOther=$terminalOther; TerminalCapex=$terminalCapex; Borrowing=$borrow; Owner=$terminalOwner; TermValue=$terminalValue; FY27Sales=$firstFYRevenue; FY27Ebit=$firstFYEBIT; FY27NCI=$firstFYNCI; FY27Interest=$firstFYInterest}
}

# September 2026 filing recovery balances, independently applied to the stated haircut schedule.
$recoveryAssets = [decimal]890*[decimal]0.95+14696*[decimal]0.85+1928*[decimal]0.45+4137*[decimal]0.80+6805*[decimal]0.46+11942*[decimal]0.48+1616*[decimal]0.25+278*[decimal]0.20+1340*[decimal]0.45+1080*[decimal]0.30+753*[decimal]0.62
$recoveryRaw = ($recoveryAssets-($q3Debt+470)-(5576+480+266+5311-277+1048+1429)-180-1100-78)/$shares
$test = [decimal]1
for ($i=1;$i -le 2;$i++) { $test *= [decimal]1.10 }
if ([decimal]121/$test -ne 100) { throw 'Decimal test failed' }

# Prior outputs are read only after recomputing the inputs and building forecasts.
$original = @{}
$base = @{}
$final = @{}
foreach ($id in 'A','B','C','D') {
    $base[$id] = Independent-Forecast $cases[$id] $r ([decimal]$cases[$id].OldPremium)
    $final[$id] = Independent-Forecast $cases[$id] $r 0
}
foreach ($old in (Import-Csv (Join-Path $PSScriptRoot '02-model-outcomes.csv'))) { $original[$old.ID]=[decimal]$old.Value }
$summary = foreach ($id in $cases.Keys) {
    $prior = if ($id -eq 'E') { [math]::Max([decimal]0,$recoveryRaw) } else { $base[$id].Value }
    $new = if ($id -eq 'E') { $prior } else { $final[$id].Value }
    if ([math]::Abs($original[$id]-$prior) -gt [decimal]0.000001) { throw "Model reproduction failed for $id" }
    [pscustomobject]@{ID=$id; Name=$cases[$id].Name; P=[decimal]$cases[$id].P; Model=$original[$id]; Recomputed=$prior; Final=$new; Printed=[math]::Round($new,2)}
}
$sensitivity = foreach ($id in 'A','B','C') {
    [pscustomobject]@{ID=$id; Minus=(Independent-Forecast $cases[$id] ($r-[decimal]0.01) 0).Value; Plus=(Independent-Forecast $cases[$id] ($r+[decimal]0.01) 0).Value; NoDebt=(Independent-Forecast $cases[$id] $r 0 $true).Value; Hold=(Independent-Forecast $cases[$id] $r 0 $false 5).Value}
}
$priorHold = foreach ($id in 'A','B','C','D') {
    [pscustomobject]@{ID=$id; P5=(Independent-Forecast $cases[$id] $r ([decimal]$cases[$id].OldPremium) $false 5).Value; P9=(Independent-Forecast $cases[$id] $r ([decimal]$cases[$id].OldPremium) $false 9).Value}
}
$weight = [decimal]0
$oldWeighted = [decimal]0
$newWeighted = [decimal]0
$printedWeighted = [decimal]0
foreach ($row in $summary) {
    $weight += $row.P
    $oldWeighted += $row.P*$row.Recomputed
    $newWeighted += $row.P*$row.Final
    $printedWeighted += $row.P*$row.Printed
    if ($row.P -ge [decimal]0.10 -and $row.P%[decimal]0.05 -ne 0) { throw 'Probability step failed' }
    if ($row.P%[decimal]0.01 -ne 0) { throw 'Probability precision failed' }
}
if ([math]::Abs($weight-1) -gt [decimal]0.000000001) { throw 'Weights do not sum to one' }
$reportedWeighted = [math]::Round($printedWeighted,2)

$table = foreach ($row in $summary) {
    $p = $row.P.ToString('0.00',[cultureinfo]::InvariantCulture)
    $perShare = $row.Printed.ToString('0.00',[cultureinfo]::InvariantCulture)
    '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $row.Name,$p,$perShare
}
$json = "[`n"+($table -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
$parsedWeighted = [decimal]0
for ($i=0; $i -lt $summary.Count; $i++) {
    $row = $parsed[$i]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $row.name -ne $summary[$i].Name -or [decimal]$row.probability -ne $summary[$i].P -or [decimal]$row.fair_value -ne $summary[$i].Printed) { throw 'JSON does not match the printed table' }
    $parsedWeighted += [decimal]$row.probability*[decimal]$row.fair_value
}
if ([math]::Round($parsedWeighted,2) -ne $reportedWeighted) { throw 'JSON does not reproduce the printed weighted value' }

$summary | Format-Table ID,P,Model,Recomputed,Printed -AutoSize
$sensitivity | Format-Table ID,Minus,Plus,NoDebt,Hold -AutoSize
$priorHold | Format-Table -AutoSize
"Opening capital $opCapital; valuation-date opening debt $openingDebt; opening common operating equity $openingEquity"
"Recovery before floor $recoveryRaw per share"
"Weighted old $oldWeighted; weighted new $newWeighted; change $($newWeighted-$oldWeighted); from printed outcomes $printedWeighted; report $reportedWeighted"
$json

if ($Export) {
    $prefix = Join-Path $PSScriptRoot '03-refute'
    $summary | Export-Csv "$prefix-outcomes.csv" -NoTypeInformation
    $sensitivity | Export-Csv "$prefix-sensitivities.csv" -NoTypeInformation
    $priorHold | Export-Csv "$prefix-fade-audit.csv" -NoTypeInformation
    foreach ($id in 'A','B','C','D') { $final[$id].Rows | Export-Csv "$prefix-final-$id.csv" -NoTypeInformation }
    $terminals = foreach ($id in 'A','B','C','D') { $final[$id] | Select-Object @{n='ID';e={$id}},* -ExcludeProperty Rows }
    $terminals | Export-Csv "$prefix-final-terminal.csv" -NoTypeInformation
    $json | Set-Content "$prefix-outcomes.json" -Encoding Ascii
}
