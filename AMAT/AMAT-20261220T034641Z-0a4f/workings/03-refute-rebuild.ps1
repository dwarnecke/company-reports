param([switch]$NoFiles)

$ErrorActionPreference = 'Stop'
$date = [datetime]'2026-12-19'
$r = [double]([decimal]0.0498 + [decimal]0.0462)
$g = .03
$shares = .792127571
$oldPrices = [decimal[]]@(260.50,347.87,184.09,214.28,199.27,178.55,173.60,0)
$taxRate = @(.148,.153,.156,.163,.172,.180,.185,.190,.190,.190)
$rateOnDebt = @(.043,.048,.050,.052,.054,.055,.056,.057,.057,.057)
$grant = @(.385,.4465,.4465,0,0,0,0,0,0,0)
$factory = @(0,0,0,.004,.009,.016,.024,.032,.039,.044)
$industryWeights = @(.37,.20,.30,.07,.06)
$betas = @(1.02,.65,1.14,1.04,1.33)
$migration = @(0,-.009,.004,-.012,.025)
$firstQuarter = @(8.7,2,.4)
$openingDebt = 6.532
$cashInvestments = 7.239 + 2.100 + 4.756
$minimumCash = 2.5
$bookCapital = 26.106 + $openingDebt - $cashInvestments + $minimumCash - 1.383
$L = $openingDebt / $bookCapital
$stubFraction = 55 / 98
$stubEbit = ((11.10*.507)-1.780)*$stubFraction
$stubNI = ($stubEbit - $openingDebt*.042*55/365)*(.862)
$stubWC = .780 + .420 - .350 - .200
$openingWC = 8.998 + 6.889 - (6.696-.126) - 3.585 + $stubWC
$openingPlant = 5.854 + .339 + .420 -.130
$openingCapital = $bookCapital + .420 - .130 + $stubWC
$stubBuyback = (.790-.787127571+.00025)*420.72
$oldExcess = $cashInvestments-.538-$minimumCash+$stubNI-.420+.130-$stubWC+.110-$stubBuyback-.53*.790

# FX and register positions from ECB and AFM. The 23 Oct issuer repurchase VWAP
# estimates the Besi component of opening public-equity fair value. The balance
# of the 10-K portfolio is carried at book. Dec 18 exchange closing price is €145.80.
$fx = 1.0704
$priorStake = .007303206
$currentStake = .016064104
$priorPrice = 147.79
$currentPrice = 145.80
$paidBesi = 1.2*$fx
$oldBesiEstimate = $priorStake*$priorPrice*$fx
$endBesi = $currentStake*$currentPrice*$fx
$besiAdjustment = $endBesi - $oldBesiEstimate - $paidBesi

# Historical valuation assumptions enter at driver level only. Read the literal
# driver block without running the Model script or using any generated schedules.
$modelSource = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$inputText = [regex]::Match($modelSource,'(?ms)^\$forecasts\s*=\s*@''\r?\n(.*?)\r?\n''@').Groups[1].Value
if (!$inputText) { throw 'Original forecast drivers missing.' }
$inputs = @($inputText | ConvertFrom-Csv)

function Get-Nonnegative([double]$amount,[bool]$legacy) {
    if ($legacy) { return [math]::Max(0,$amount) }
    return [math]::Max(0.0,$amount)
}

function Get-OperatingLines($scenario,[double]$subscriptionShare,[switch]$LegacyMath) {
    $systemsFirst = $firstQuarter[0]*43/98+9+9.9+10.7+11.2*49/91
    $servicesFirst = $firstQuarter[1]*43/98+2+2.2+2.35+2.39*49/91
    $otherFirst = $firstQuarter[2]*43/98+.4+.42+.43+.43*49/91
    $d = @{}
    foreach ($key in @('Demand','Mix','Wins','Price','Attach','Use','Access','CostShock','WCShock',
        'OtherSales','CorporateCapex','Research','Financing')) {
        $d[$key] = [double[]]($scenario.$key -split '/')
    }
    $physical = @(1.,1.,1.,1.,1.)
    $content = $price = $fleet = 1.
    $attachment = $subscriptionShare
    $termRetention = [math]::Pow(.90,1/2.5)
    $conversion = (1-$termRetention)*$attachment/(1-$attachment)
    $depreciable = $openingPlant
    $creditPool = .450
    for ($n=0; $n -lt 10; $n++) {
        $access = $use = $financing = 1.
        $shock = $stress = 0.
        $s = $systemsFirst
        $a = $servicesFirst
        $o = $otherFirst
        $rd = 5.75
        $lab = 2.65
        if ($n -gt 0) {
            $i = $n-1
            $decay = (9-$n)/8
            $volume = 0.
            for ($j=0; $j -lt 5; $j++) {
                $industry = $d.Demand[$i]/100*(1+($betas[$j]-1)*$decay) + $migration[$j]*$decay
                $physical[$j] *= (1+$industry)*(1+$d.Wins[$i]/100)
                $volume += $industryWeights[$j]*$physical[$j]
            }
            $content *= 1+$d.Mix[$i]/100
            $price *= 1+$d.Price[$i]/100
            $s *= $volume*$content*$price
            $fleet = .935*$fleet+.125*$volume
            $replacement = $conversion*(1-$attachment)+$d.Attach[$i]/100*$subscriptionShare
            $attachment = $termRetention*$attachment + (Get-Nonnegative $replacement $LegacyMath.IsPresent)
            $access = $d.Access[$i]
            $use = $d.Use[$i]
            $a *= $access*($fleet*($attachment*[math]::Pow(1.018,$n)+(.94-$subscriptionShare)*$use*[math]::Pow(1.015,$n)) + .06*[math]::Pow(1.04,$n))
            $o = $d.OtherSales[$i]
            $rd = $d.Research[$i]
            $lab = $d.CorporateCapex[$i]
            $shock = $d.CostShock[$i]/100
            $stress = $d.WCShock[$i]/100
            $financing = $d.Financing[$i]
        }
        $sales = $s+$a+$o
        $systemCosts = $s*(.455+$factory[$n]+$shock)
        $serviceCosts = $a*(.654+.3*$shock+.06*(1-$access))
        $otherCosts = $o*.66
        $cogs = $systemCosts+$serviceCosts+$otherCosts
        $sga = .048*$s+.041*$a+.13*[math]::Pow(1.025,$n)+.05*(Get-Nonnegative $shock $LegacyMath.IsPresent)*$systemsFirst
        $ebit = $sales-$cogs-$rd-$sga
        $ar = $s*(.238+$stress/2)+.17*$a+.19*$o
        $inv = .435*$systemCosts+.32*$serviceCosts+.25*$otherCosts+$sales*$stress/2
        $ap = .255*($cogs+$rd+$sga)
        $deposits = .083*$s+.135*$a+.04*$o
        $cap = .021*$s+.020*$a+$lab
        $da = .100*$depreciable+.025*$cap
        $depreciable += $cap-$da
        $credit = [math]::Min($creditPool,[math]::Min(.075,.006*(Get-Nonnegative ($ebit-3) $LegacyMath.IsPresent)))
        $creditPool -= $credit
        $spread = 0.
        if ($n -in 1,2) {
            if ($scenario.ID -eq 'F') { $spread = .01 }
            if ($scenario.ID -eq 'G') { $spread = .02 }
        }
        [pscustomobject]@{Year=$n+1; System=$s; AGS=$a; Other=$o; Sales=$sales; COGS=$cogs; RD=$rd; SGA=$sga;
            EBIT=$ebit; Margin=$ebit/$sales; AR=$ar; Inventory=$inv; AP=$ap; Deposits=$deposits;
            WC=$ar+$inv-$ap-$deposits; Capex=$cap; DA=$da; Grant=$grant[$n]; TaxRate=$taxRate[$n];
            Credit=$credit; DebtRate=$rateOnDebt[$n]+$spread; Financing=$financing}
    }
}

function Measure-OwnerValue($operating,$scenario,[double]$discount,[double]$excess,[switch]$FreezeDebt,[switch]$Peak,[switch]$LegacyMath) {
    $normalizedReturn = if ($scenario.M1 -eq '1') { .105 } else { $discount }
    $highest = $operating | Sort-Object @{Expression='Margin';Descending=$true},Year | Select-Object -First 1
    $debt = $openingDebt
    $priorWC = $openingWC
    $capital = $openingCapital
    $sensitivityCreditPool = .450
    $explicit = 0.
    $rows = foreach ($op in $operating) {
        $ebit,$cap,$da,$wc = $op.EBIT,$op.Capex,$op.DA,$op.WC
        if ($Peak -and $op.Year -ge $highest.Year) {
            $scale = $op.Sales/$highest.Sales
            $ebit,$cap,$da,$wc = ($scale*$highest.EBIT),($scale*$highest.Capex),($scale*$highest.DA),($scale*$highest.WC)
        }
        $interest = $debt*$op.DebtRate
        $taxable = $ebit-$interest
        $grossTax = (Get-Nonnegative $taxable $LegacyMath.IsPresent)*$op.TaxRate
        $credit = $op.Credit
        if ($Peak -and !$LegacyMath) {
            $credit = [math]::Min($sensitivityCreditPool,[math]::Min(.075,.006*[math]::Max(0.0,($ebit-3))))
            $sensitivityCreditPool -= $credit
        }
        $tax = $grossTax-[math]::Min($grossTax,$credit)
        $netIncome = $taxable-$tax
        $wcUse = $wc-$priorWC
        $investment = $cap-$da+$wcUse-$op.Grant
        $borrow = if ($FreezeDebt) { 0. } else { [math]::Max(-$debt,$L*$investment*$op.Financing) }
        $cash = $netIncome-$investment+$borrow
        $opEquity = $capital-$debt+$netIncome-$cash
        $capital += $investment
        $debt += $borrow
        if ([math]::Abs($capital-$debt-$opEquity) -gt 1e-8) { throw "Unbalanced scenario $($scenario.ID)." }
        $present = $cash/[math]::Pow(1+$discount,$op.Year)
        $explicit += $present
        $priorWC = $wc
        [pscustomobject][ordered]@{ID=$scenario.ID; P=$op.Year; Sys=$op.System; AGS=$op.AGS; Other=$op.Other;
            Revenue=$op.Sales; COGS=$op.COGS; RD=$op.RD; SGA=$op.SGA; EBIT=$ebit; Margin=$ebit/$op.Sales;
            Tax=$tax; Interest=$interest; NI=$netIncome; Capex=$cap; DA=$da; WC=$wc; DeltaWC=$wcUse; Grant=$op.Grant;
            NetInv=$investment; Borrow=$borrow; OCF=$cash; PV=$present; IC=$capital; Debt=$debt; OpEquity=$opEquity}
    }
    $last = $rows[-1]
    $terminalEbit = (1+$g)*$last.EBIT
    $terminalNopat = $terminalEbit*.81
    $terminalNi = ($terminalEbit-.057*$debt)*.81
    $terminalInv = $g/$normalizedReturn*$terminalNopat
    $terminalBorrow = if ($FreezeDebt) { 0. } else { $L*$terminalInv }
    $terminalCf = $terminalNi-$terminalInv+$terminalBorrow
    $terminalPV = ($terminalCf/($discount-$g))/[math]::Pow(1+$discount,10)
    [pscustomobject]@{Value=($explicit+$terminalPV+$excess)/$shares; Rows=$rows; PVExplicit=$explicit;
        PVTerminal=$terminalPV; Peak=$highest.Year; R=$normalizedReturn; TV=$terminalCf/($discount-$g);
        TEBIT=$terminalEbit; TNOPAT=$terminalNopat; TNI=$terminalNi; TInv=$terminalInv;
        TBorrow=$terminalBorrow; TCF=$terminalCf}
}

function Get-Cents([double]$x) { [decimal][math]::Round($x,2,[MidpointRounding]::AwayFromZero) }

$allRows = @()
$results = for ($j=0; $j -lt $inputs.Count; $j++) {
    $spec = $inputs[$j]
    $before = @(Get-OperatingLines $spec .58 -LegacyMath)
    $asModeled = Measure-OwnerValue $before $spec $r $oldExcess -LegacyMath
    if ((Get-Cents $asModeled.Value) -ne $oldPrices[$j]) {
        $detail = $asModeled.Rows | Format-Table P,Sys,AGS,Other,Revenue,COGS,EBIT,Tax,NetInv,OCF,Debt | Out-String
        throw "Rebuild differs for $($spec.ID): $($asModeled.Value). r=$r excess=$oldExcess L=$L $detail"
    }
    $e = $oldExcess+$besiAdjustment
    $bridge = Measure-OwnerValue $before $spec $r $e -LegacyMath
    $mathFixed = Measure-OwnerValue @(Get-OperatingLines $spec .58) $spec $r $e
    $corrected = @(Get-OperatingLines $spec .66)
    $final = Measure-OwnerValue $corrected $spec $r $e
    $down = Measure-OwnerValue $corrected $spec ($r-.01) $e
    $up = Measure-OwnerValue $corrected $spec ($r+.01) $e
    $no = Measure-OwnerValue $corrected $spec $r $e -FreezeDebt
    $peak = Measure-OwnerValue $corrected $spec $r $e -Peak
    $allRows += $final.Rows
    [pscustomobject][ordered]@{ID=$spec.ID; Name=$spec.Name; Probability=[decimal]$spec.Probability; Before=$oldPrices[$j];
        Rebuilt=Get-Cents $asModeled.Value; F1=Get-Cents $bridge.Value; F2=Get-Cents $mathFixed.Value; Value=Get-Cents $final.Value;
        Minus100=Get-Cents $down.Value; Plus100=Get-Cents $up.Value; Unlevered=Get-Cents $no.Value; PeakValue=Get-Cents $peak.Value;
        P5=$final.Rows[4].Revenue; P10=$final.Rows[9].Revenue; P5Gap=$final.Rows[4].Revenue/[double]$spec.P5Anchor-1;
        P10Gap=$final.Rows[9].Revenue/[double]$spec.P10Anchor-1; M10=$final.Rows[9].Margin; Peak=$final.Peak;
        R=$final.R; Explicit=$final.PVExplicit; Terminal=$final.PVTerminal; TV=$final.TV; TEBIT=$final.TEBIT;
        TNOPAT=$final.TNOPAT; TNI=$final.TNI; TInv=$final.TInv; TBorrow=$final.TBorrow; TCF=$final.TCF}
}
$recoverable = .55+.45*8.998+.22*6.889+.32*5.854+2+.30
$claims = 6.60+2.30+5.40
$unfloored = ($recoverable-$claims)/[math]::Pow(1+$r,3)/$shares
$h = [pscustomobject]@{ID='H'; Name='Creditor Restructuring'; Probability=[decimal]0.01; Before=0;
    Rebuilt=Get-Cents ([math]::Max(0.0,$unfloored)); F1=0; F2=0; Value=0; Minus100=0; Plus100=0; Unlevered=0; PeakValue=$null}
$results = @($results) + $h
$weight = [decimal]0
foreach ($case in $results) { $weight += $case.Probability }
if ($weight -ne 1) { throw 'Outcome probabilities do not add to 1.' }
$stageTotals = foreach ($column in @('Before','F1','F2','Value')) {
    $amount = [decimal]0
    foreach ($case in $results) { $amount += $case.Probability*[decimal]$case.$column }
    [math]::Round($amount,2,[MidpointRounding]::AwayFromZero)
}

[pscustomobject]@{L=$L; P1StartWC=$openingWC; OldExcess=$oldExcess; BesiUSDOut=$paidBesi; OldBesi=$oldBesiEstimate;
    NewBesi=$endBesi; Delta=$besiAdjustment; NewExcess=$oldExcess+$besiAdjustment; HAssets=$recoverable;
    HClaims=$claims; HUnfloored=$unfloored; Weights=$weight; OldFair=$stageTotals[0]; AfterF1=$stageTotals[1];
    AfterF2=$stageTotals[2]; FinalFair=$stageTotals[3]; F1Effect=$stageTotals[1]-$stageTotals[0];
    F2Effect=$stageTotals[2]-$stageTotals[1]; F3Effect=$stageTotals[3]-$stageTotals[2]} | Format-List
$results | Format-Table ID,Probability,Before,Rebuilt,F1,F2,Value,Minus100,Plus100,Unlevered,PeakValue -AutoSize
$results | Format-Table ID,P5,P10,P5Gap,P10Gap,M10,Peak,Explicit,Terminal,TCF -AutoSize
if (!$NoFiles) {
    $results | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv') -NoTypeInformation -Encoding UTF8
    $allRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation -Encoding UTF8
}
