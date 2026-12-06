param([switch]$Export)
$ErrorActionPreference = 'Stop'

# USD millions. Each scenario is rebuilt from the driver inputs below.
$r = [decimal]'0.0508' + [decimal]'0.0462'
$g = [decimal]'0.024'
$shares = [decimal]'668.523'
$reserve = [decimal]1200
$pref = [decimal]1673 / 1000 * [decimal]'4.50' + [decimal]700 / 1000 * [decimal]'3.50'
$annualSales = [decimal]7410
$q4Sales = $annualSales - 5357
$q4Ebitda = ([decimal]1100 + 1125) / 2 - 943
$q4Dna = [decimal]105
$stub = [decimal]27 / 92
$elapsed = 1 - $stub
$starting = @{
    Receivables = [decimal]4106 + (4300-4106)*$elapsed
    Inventory = [decimal]2661 + (2550-2661)*$elapsed
    Payables = [decimal]2514 + (2600-2514)*$elapsed
    Deferred = [decimal]67 + (280-67)*$elapsed
    Plant = [decimal]1729 + (65-66)*$elapsed
    Intangibles = [decimal]978 - 39*$elapsed
    Debt = [decimal]1004
    Goodwill = [decimal]5152
    Advance = [decimal]200
}
$filedWc = [decimal](4106 + 2661 - 2514 - 67)
$startWc = $starting.Receivables+$starting.Inventory-$starting.Payables-$starting.Deferred
$dividend = [decimal]'667.323'*[decimal]0.05
$insurance = [decimal]39
$quarterKnownDrivers = $q4Ebitda-16-16-65-28
$cash = [decimal]1798 + $filedWc - $startWc + $quarterKnownDrivers*$elapsed + $insurance - $dividend
$cashTarget = [decimal]1500
$deferredRevised = 346 - ([decimal]100+150)/2
$openingDefAdjustment = ([decimal]280-$deferredRevised)*$elapsed
$yearEndRevisedWc = [decimal]4300+2550-2600-$deferredRevised
$guidedQuarterOperations = $cashTarget-1798-$insurance+$dividend
$guidedCashOnDate = [decimal]1798+$insurance-$dividend+$guidedQuarterOperations*$elapsed
$cashResidualStub = ($quarterKnownDrivers+$filedWc-$yearEndRevisedWc-$guidedQuarterOperations)*$stub
$taxMatters = [decimal]187
$currentPension = [decimal]16
$legacyAmortFiscal = [decimal[]](150,128,105,95,95)
$indefiniteIP = [decimal]56
$l = $starting.Debt / ($reserve + $filedWc + 1729 + 978 + 5152 + 200)
$cropTax = [decimal]0.245
$cropRate = [decimal]0.062
$seedTax = [decimal]0.25
$seedRate = [decimal]0.054
$seedInterestShare = [decimal]0.25
$pension = [decimal]789
$basePayments = [decimal[]](52,52,50,46,43,42,40,38,37,35,25,25,25,25,25,16,16,16,16,16,10,10,10,10,10)
$pfasWeights = [decimal[]](.02,.09,.20,.18,.14,.11,.09,.07,.06,.04)
$credit = [decimal[]](16,12,8,4,0,0,0,0,0,0)
$decline = [decimal]0.13
$registrationLossFactors = [decimal[]](0,0,1.10,1.06,1.00,.98,.96,.94,.92,.90)
$originalEnlist = [decimal]650
$disclosedEnlist = [decimal]500
$recoverySales = [decimal[]](1,1,1,.92,.96,.99,1,1,1,1)
$recoveryPrice = [decimal[]](1,1,.96,.975,.99,.997,1,1,1,1)
$fade = [decimal[]](0,0,0,0,0,0,0,.33,.67,1)
$geo = [decimal[]](.36,.21,.31,.12)
$georate = [decimal[]](1.002,1.003,1.012,1.007)
$mix = [decimal[]](.42,.43,.08,.07)
$applications = [decimal[]](.994,1.002,1,1)
$unitCost = [decimal[]](.628,.485,.450,.470)

# Arrays within a driver are legacy, protected, biological, treatment.
$portfolio = @{
    A=@{Ad=@(-.008,.048,.075,.067,-.006,.024,.050,.034);Px=@(-.009,.015,.014,.012,.003,.019,.016,.016);Mature=@(.583,.162,.063);Buy=38;Cap=.033;Risk=0}
    B=@{Ad=@(-.008,.070,.110,.098,-.004,.052,.084,.066);Px=@(-.009,.027,.025,.021,.003,.027,.024,.022);Mature=@(.557,.156,.071);Buy=77;Cap=.038;Risk=0}
    C=@{Ad=@(-.026,.018,.043,.026,-.016,.005,.035,.020);Px=@(-.034,-.010,.005,.003,-.010,.005,.012,.009);Mature=@(.628,.164,.057);Buy=20;Cap=.030;Risk=.025}
    D=@{Ad=@(-.010,.033,.058,.049,-.008,.018,.040,.026);Px=@(-.011,.013,.012,.010,.003,.017,.015,.015);Mature=@(.590,.165,.061);Buy=27;Cap=.032;Risk=.025}
    G=@{Ad=@(-.008,.048,.075,.067,-.006,.024,.050,.034);Px=@(-.009,.015,.014,.012,.003,.019,.016,.016);Mature=@(.593,.165,.064);Buy=45;Cap=.033;Risk=.005}
}
$portfolio.E = $portfolio.A
$names = [ordered]@{
    A='Portfolio Renewal'; B='Platform Breakthrough'; C='Generic Substitution'
    D='Legacy Encumbrance'; E='Court-Ordered Recombination'; F='Creditor Restructuring'; G='Registration Loss'
}
$probs = [ordered]@{A=[decimal]0.45;B=[decimal]0.20;C=[decimal]0.15;D=[decimal]0.10;E=[decimal]0.04;F=[decimal]0.01;G=[decimal]0.05}

function Sum-Amounts($Amounts) {
    $total = [decimal]0
    foreach ($item in $Amounts) { $total += $item }
    $total
}

function Pension-Portion([int]$p) {
    if ($p -le 5) { return [decimal]0.08 }
    if ($p -le 10) { return [decimal]0.07 }
    if ($p -le 15) { return [decimal]0.05 }
    [decimal]0
}

function Assert-Balance($assets,$debts,$capital,$label) {
    if ([math]::Abs([decimal]($assets-$debts-$capital)) -gt [decimal]0.000000001) {
        throw "Balance error, $label"
    }
}

function New-CropCommercial([string]$id,[decimal]$enlist) {
    $inputSet = $portfolio[$id]
    $area = [decimal[]]$geo.Clone()
    $units = [decimal[]]($mix | ForEach-Object { $_*$annualSales })
    $price = [decimal[]](1,1,1,1)
    $previous = $annualSales
    for ($i=0; $i -lt 10; $i++) {
        $lastArea = Sum-Amounts $area
        for ($j=0; $j -lt 4; $j++) { $area[$j] *= $georate[$j] }
        $areaGrowth = (Sum-Amounts $area) / $lastArea
        $use = $inputSet
        if ($id -eq 'B' -and $i -eq 0) { $use = $portfolio.A }
        $offset = 0
        if ($i -ge 5) { $offset = 4 }
        $blend = $fade[$i] * [decimal]0.95
        $billings = [decimal[]](0,0,0,0)
        for ($j=0; $j -lt 4; $j++) {
            $steadyVolume = [decimal]0.003
            if ($id -eq 'B') { $steadyVolume = [decimal]0.010 }
            $steadyPrice = [decimal]0.018
            if ($id -eq 'C' -and $j -eq 0) { $steadyPrice = [decimal]0.008 }
            $adoption = [decimal]$use.Ad[$j+$offset]*(1-$blend)+$steadyVolume*$blend
            $repricing = [decimal]$use.Px[$j+$offset]*(1-$blend)+$steadyPrice*$blend
            $units[$j] *= $areaGrowth * $applications[$j] * (1+$adoption)
            $price[$j] *= 1+$repricing
            $billings[$j] = $units[$j]*$price[$j]
        }
        $baseSales = Sum-Amounts $billings
        $sales = $baseSales * $recoverySales[$i]
        if ($i -eq 0) { $sales = $baseSales*(1-$stub*[decimal]0.275)+$stub*$q4Sales }
        if ($i -eq 2) { $sales = $previous*(1-$decline) }
        $previous = $baseSales
        $lost = [decimal]0
        if ($id -eq 'G') { $lost = $enlist*$registrationLossFactors[$i] }
        $unitBill = [decimal]0
        for ($j=0; $j -lt 4; $j++) {
            $bookedSales = $billings[$j]*($sales/$baseSales)
            if ($j -eq 1) { $bookedSales -= $lost }
            $unitBill += $bookedSales / ($price[$j] * $recoveryPrice[$i]) * $unitCost[$j]
        }
        [pscustomobject]@{Sales=$sales-$lost; UnitBill=$unitBill}
    }
}

function New-SeedSchedule([decimal]$fraction,[switch]$Hold) {
    $cornSoyOther = [decimal[]](6952.32,1860.48,979.20)
    $volRate = [decimal[]](1.013,1.012,1.016)
    $pxRate = [decimal[]](.023,.020,.017)
    $royalty = [decimal]408
    $b = [decimal]4000
    $factory = [decimal]2454
    $ip = [decimal]6867
    $wc = [decimal](650+3356+2817-1910-373)
    $equity = $wc+$factory+$ip+5264-$b
    for ($p=1; $p -le 10; $p++) {
        for ($j=0; $j -lt 3; $j++){
            $priceGrowth = $pxRate[$j]
            if ($p -ge 8) { $priceGrowth -= [decimal]0.007 }
            $cornSoyOther[$j] *= $volRate[$j]*(1+$priceGrowth)
        }
        $royalArea = [decimal]1.045
        if ($p -ge 8) { $royalArea = [decimal]1.02 }
        $royalty *= $royalArea * [decimal]1.018
        if ($p -lt 4) { continue }
        $down = [decimal]1
        if ($p -le 5) { $down = [decimal]0.98 }
        $licenceSales = $royalty*$down
        $sale = ((Sum-Amounts $cornSoyOther)+$royalty)*$down
        $fixed = $factory * [decimal]0.127
        $amort = $ip * [decimal]0.081
        $spend = $sale * [decimal]0.032
        $other = $sale * [decimal]0.003
        $gross = $sale - ($sale-$licenceSales)*[decimal]0.525 - $licenceSales*[decimal]0.10
        $earn = $gross-$sale*[decimal]0.219-$fixed-$amort
        if ($Hold -and $p -gt 7) {
            $fixed=$sale*$snapshot.Dep; $amort=$sale*$snapshot.Amort
            $spend=$sale*$snapshot.Capex; $earn=$sale*$snapshot.Margin
        }
        if ($p -eq 7) {
            $snapshot=@{ Dep=$fixed/$sale; Amort=$amort/$sale; Capex=$spend/$sale; Margin=$earn/$sale }
        }
        $noncash = $fixed+$amort
        $wkAssets = $sale*([decimal]0.063 + [decimal]0.323 + [decimal]0.257)
        $wkDebts = $sale*([decimal]0.183 + [decimal]0.042)
        $current = $wkAssets-$wkDebts
        $netInv = $spend-$noncash+($current-$wc)+$other
        $interest = $seedRate*$b
        $ni = ($earn-$interest)*(1-$seedTax)
        $borrow = [math]::Max(-$b,$fraction*$netInv)
        $owner = $ni-$netInv+$borrow
        $factory += $spend-$fixed; $ip += $other-$amort
        $b += $borrow; $equity += $ni-$owner
        $assets=$wkAssets+$factory+$ip+5264; $debts=$wkDebts+$b
        Assert-Balance $assets $debts $equity "Seed $p"
        [pscustomobject]@{
            P=$p; Sale=$sale; Royalty=$licenceSales; EBIT=$earn; Interest=$interest; NI=$ni
            DA=$noncash; Capex=$spend; WC=$current-$wc; Other=$other; Borrow=$borrow
            Owner=$owner; Debt=$b; Assets=$assets; Liab=$debts; Equity=$equity
        }
        $wc=$current
    }
}

function Get-Recovery([decimal]$discount,[hashtable]$changes) {
    $cashAtStress=$cash
    $deferredAtStress=$starting.Deferred
    $additionalClaims=[decimal]0
    if ($changes.Cash) {
        $cashAtStress=$guidedCashOnDate
        $deferredAtStress-=$openingDefAdjustment
        $additionalClaims+=$cashResidualStub
    }
    if ($changes.TaxMatters) { $additionalClaims+=$taxMatters }
    if ($changes.CurrentPension) { $additionalClaims+=$currentPension }
    $proceeds = $cashAtStress + $starting.Receivables*[decimal]0.65 + $starting.Inventory*[decimal]0.35 +
        $starting.Plant*[decimal]0.45 + $starting.Intangibles*[decimal]0.25 + 200
    $claims = $starting.Payables+$deferredAtStress+900+$starting.Debt+$pension+239+575+2500+300+$additionalClaims
    $raw = ($proceeds-$claims)/(1+$discount)/(1+$discount)/$shares
    [pscustomobject]@{Id='F'; PerShare=[math]::Max([decimal]0,$raw); Raw=$raw; Proceeds=$proceeds; Claims=$claims}
}

function Get-Rebuilt([string]$id,[decimal]$discount,[hashtable]$changes,[switch]$NoBorrow,[switch]$Hold) {
    if ($id -eq 'F') { return Get-Recovery $discount $changes }
    $c=$portfolio[$id]
    $enlist=$originalEnlist
    if ($changes.Enlist) { $enlist=$disclosedEnlist }
    $volume=@(New-CropCommercial $id $enlist)
    $marginCore=[decimal]0.49
    $debtShare=$l
    if ($NoBorrow) { $debtShare=[decimal]0 }
    $seed=@()
    if ($id -eq 'E') { $seed=@(New-SeedSchedule $debtShare -Hold:$Hold) }
    $fixed=$starting.Plant; $intang=$starting.Intangibles; $advance=$starting.Advance; $debt=$starting.Debt
    $wc=$reserve+$startWc; $accruedPension=$pension
    $cashAtDate=$cash
    $separateClaims=[decimal]0
    if ($changes.Cash) {
        $cashAtDate=$guidedCashOnDate
        $wc+=$openingDefAdjustment
        $separateClaims+=$cashResidualStub
    }
    if ($changes.TaxMatters) { $separateClaims+=$taxMatters }
    if ($changes.CurrentPension) { $accruedPension+=$currentPension }
    $excess=$cashAtDate+1-$reserve
    $amortizedLegacy=$starting.Intangibles-$indefiniteIP
    $amortizedNew=[decimal]0
    $legalAccrual=Sum-Amounts $basePayments
    if ($id -eq 'D') { $legalAccrual+=1750 }
    $equity=$wc+$fixed+$intang+$advance+$starting.Goodwill-$debt-$accruedPension-$legalAccrual-$separateClaims-239
    $money=[decimal]1; $site=[decimal]390; $sellingBase=[decimal]285
    $df=[decimal]1; $pv=[decimal]0
    $rows = for ($i=0; $i -lt 10; $i++) {
        $p=$i+1; $df*=1+$discount
        $sales=$volume[$i].Sales
        $blend=$fade[$i]
        $money*=[decimal]1.013; $site*=[decimal]1.017; $sellingBase*=[decimal]1.018
        $cashCosts=(1-$blend)*($volume[$i].UnitBill*$money+$site)+$blend*$sales*[decimal]$c.Mature[0]
        $selling=(1-$blend)*($sales*[decimal]0.122+$sellingBase)+$blend*$sales*[decimal]$c.Mature[1]
        $rd=(1-$blend)*($sales*[decimal]0.025+272*(1+[decimal]0.021*$p))+$blend*$sales*[decimal]$c.Mature[2]
        $sbc=$sales*[decimal]0.005
        $spend=$sales*[decimal]$c.Cap
        if ($p -lt 5) { $spend=$spend*[decimal]0.76+55 }
        $dep=$fixed*[decimal]0.144; $amort=$intang*[decimal]0.168
        $legacyAmort=[decimal]0
        if ($changes.Amort) {
            $legacyAmort=$amortizedLegacy*[decimal]0.168
            if ($p -le $legacyAmortFiscal.Count) {
                $priorFiscalTail=[decimal]39
                if ($p -gt 1) { $priorFiscalTail=$legacyAmortFiscal[$i-1]/4 }
                $legacyAmort=$priorFiscalTail*$stub+$legacyAmortFiscal[$i]*(1-$stub/4)
            }
            $amort=$legacyAmort+$amortizedNew*[decimal]0.168
        }
        $bought=[decimal]$c.Buy*(1+[decimal]0.02*$i)
        $draw=[decimal]0
        if ($p -ge 3 -and $p -le 7) { $draw=40 }
        $restructure=18+$sales*[decimal]0.0014
        if ($id -eq 'G' -and $p -eq 3) { $restructure+=45 }
        $wcRatio=$marginCore+[decimal]$c.Risk
        if ($p -eq 3) { $wcRatio-=[decimal]0.020 }
        if ($p -le 4) { $wcRatio+=[decimal]0.035-[decimal]0.006*$i }
        $arRate=[decimal]0.543-[decimal]0.012*$blend+[decimal]$c.Risk
        $invRate=[decimal]0.347-[decimal]0.020*$blend
        $dfRate=[decimal]0.032+[decimal]0.005*$blend
        if ($Hold -and $p -gt 7) {
            $cashCosts=$sales*$snap.Cogs; $selling=$sales*$snap.Sell; $rd=$sales*$snap.Rd
            $spend=$sales*$snap.Capex; $dep=$sales*$snap.Dep; $amort=$sales*$snap.Amort
            $restructure=$sales*$snap.Restructure; $wcRatio=$snap.Wc
            $arRate=$snap.Ar; $invRate=$snap.Inv; $dfRate=$snap.Def
        }
        if ($p -eq 7) {
            $snap=@{ Cogs=$cashCosts/$sales; Sell=$selling/$sales; Rd=$rd/$sales; Capex=$spend/$sales; Dep=$dep/$sales
                Amort=$amort/$sales; Restructure=$restructure/$sales; Wc=$wcRatio; Ar=$arRate; Inv=$invRate; Def=$dfRate }
        }
        $noncash=$dep+$amort
        $op=$sales-$cashCosts-$selling-$rd-$sbc-$restructure-$noncash
        if ($p -eq 1) { $op=$op*(1-$stub*$q4Sales/$sales)+$stub*($q4Ebitda-$q4Dna) }
        $cashNeeded=$reserve*$sales/$annualSales
        $ar=$sales*$arRate; $inv=$sales*$invRate; $deferred=$sales*$dfRate
        $ap=$ar+$inv-$deferred-$sales*$wcRatio
        $newWc=$cashNeeded+$ar+$inv-$ap-$deferred
        $wcUse=$newWc-$wc
        $other=$bought-$draw
        $netInv=$spend-$noncash+$wcUse+$other
        $interest=$cropRate*$debt
        $tax=($op-$interest)*$cropTax-$credit[$i]
        $ni=$op-$interest-$tax-$pref
        $pensionCash=$pension*(Pension-Portion $p)
        if ($changes.CurrentPension -and $p -eq 1) { $pensionCash+=$currentPension }
        $legalCash=$basePayments[$i]
        if ($id -eq 'D') { $legalCash+=1750*$pfasWeights[$i] }
        $nonrecurring=[decimal]0
        if ($changes.Cash -and $p -eq 1) { $nonrecurring+=$cashResidualStub }
        if ($changes.TaxMatters -and $p -eq 2) { $nonrecurring+=$taxMatters }
        $borrowing=[math]::Max(-$debt,$debtShare*$netInv)
        $owner=$ni-$netInv+$borrowing-$legalCash-$nonrecurring-$pensionCash*(1-$cropTax)
        $fixed+=$spend-$dep; $intang+=$bought-$amort; $advance-=$draw
        $amortizedLegacy-=$legacyAmort
        $amortizedNew+=$bought-($amort-$legacyAmort)
        $debt+=$borrowing; $accruedPension-=$pensionCash; $legalAccrual-=$legalCash; $separateClaims-=$nonrecurring
        $equity+=$ni+$pensionCash*$cropTax-$owner
        $asset=$cashNeeded+$ar+$inv+$fixed+$intang+$advance+$starting.Goodwill
        $lib=$ap+$deferred+$debt+$accruedPension+$legalAccrual+$separateClaims+239
        Assert-Balance $asset $lib $equity "Crop $id $p"
        $allSales=$sales; $allEbit=$op; $common=$ni; $allAssets=$asset; $allLib=$lib; $allEquity=$equity
        $seedSales=[decimal]0; $implementation=[decimal]0
        if ($seed.Count -gt 0 -and $p -ge 4) {
            $s=$seed[$p-4]
            $seedSales=$s.Sale
            $allSales+=$s.Sale-60*$sales/$volume[3].Sales
            $allEbit+=$s.EBIT; $common+=$s.NI*$seedInterestShare
            $allAssets+=$s.Assets; $allLib+=$s.Liab; $allEquity+=$s.Equity
            if ($p -eq 4) { $implementation=250 }
            $owner+=$s.Owner*$seedInterestShare-$implementation
        }
        $pv+=$owner/$df
        [pscustomobject]@{
            Id=$id; P=$p; Revenue=$allSales; Crop=$allSales-$seedSales; Seed=$seedSales; EBIT=$allEbit; Margin=$allEbit/$allSales
            Interest=$interest; Tax=$tax; Common=$common; Owner=$owner; PV=$owner/$df; Assets=$allAssets; Liab=$allLib; Equity=$allEquity
            DA=$noncash+$seedInterestShare*$s.DA; Capex=$spend+$seedInterestShare*$s.Capex
            WC=$wcUse+$seedInterestShare*$s.WC; Other=$other+$seedInterestShare*$s.Other
            Borrow=$borrowing+$seedInterestShare*$s.Borrow; Claims=$legalCash+$implementation+$nonrecurring+$pensionCash*(1-$cropTax)
            Debt=$debt; CropOp=$op; CropDep=$dep; CropAmort=$amort
            CropReceivables=$ar; CropInventory=$inv; CropPayables=$ap; CropDeferred=$deferred
        }
        $wc=$newWc
    }
    $last=$rows[-1]
    $roic=$discount
    if ($id -eq 'B') { $roic=[decimal]0.113 }
    if ($id -eq 'E') { $roic=[decimal]0.109 }
    $p11Ebit=$last.CropOp*(1+$g)
    $terminalNOPAT=$p11Ebit*(1-$cropTax)
    $terminalNI=($p11Ebit-$cropRate*$last.Debt)*(1-$cropTax)-$pref
    if ($id -eq 'E') {
        $s=$seed[-1]
        $terminalNOPAT+=$s.EBIT*(1+$g)*(1-$seedTax)*$seedInterestShare
        $terminalNI+=($s.EBIT*(1+$g)-$s.Debt*$seedRate)*(1-$seedTax)*$seedInterestShare
    }
    $terminalInvest=$g*$terminalNOPAT/$roic
    $terminalDebt=$terminalInvest*$debtShare
    $p11Cash=$terminalNI-$terminalInvest+$terminalDebt
    $term=$p11Cash/($discount-$g)
    $tail=[decimal]0; $tailDivisor=[decimal]1
    for ($p=11; $p -le $basePayments.Count; $p++) {
        $tailDivisor*=1+$discount
        $tailPay=$basePayments[$p-1]+$pension*(Pension-Portion $p)*(1-$cropTax)
        $tail+=$tailPay/$tailDivisor
    }
    $pvTerm=($term-$tail)/$df
    $raw=($pv+$pvTerm+$excess)/$shares
    [pscustomobject]@{
        Id=$id; PerShare=[math]::Max([decimal]0,$raw); Raw=$raw; Explicit=$pv; PVTerm=$pvTerm; Exit=$term
        Tail=$tail; R=$roic; NOPAT=$terminalNOPAT; P11NI=$terminalNI; Investment=$terminalInvest
        TerminalDebt=$terminalDebt; TerminalCash=$p11Cash; Rows=$rows
    }
}

$test=[decimal]100
for ($p=0; $p -lt 2; $p++) { $test*=[decimal]1.10 }
if ($test -ne 121 -or $r -ne [decimal]0.097) { throw 'Compounding or rate check failed' }
if ((Sum-Amounts $probs.Values) -ne 1) { throw 'Probability sum failed' }
$findings=[ordered]@{F1='Cash';F2='TaxMatters';F3='CurrentPension';F4='Amort';F5='Enlist'}
$changes=@{}
$ledger=foreach ($stage in @('Base')+$findings.Keys) {
    if ($stage -ne 'Base') { $changes[$findings[$stage]]=$true }
    foreach ($id in $names.Keys) {
        $audit=Get-Rebuilt $id $r $changes
        [pscustomobject]@{Finding=$stage;Id=$id;Probability=$probs[$id];Value=$audit.PerShare;Unfloored=$audit.Raw}
    }
}
$results = foreach ($id in $names.Keys) {
    $z=Get-Rebuilt $id $r $changes
    $minor=Get-Rebuilt $id ($r-[decimal]0.01) $changes
    $major=Get-Rebuilt $id ($r+[decimal]0.01) $changes
    $no=Get-Rebuilt $id $r $changes -NoBorrow
    $hold=Get-Rebuilt $id $r $changes -Hold
    [pscustomobject]@{
        Id=$id; Name=$names[$id]; Probability=$probs[$id]; Value=$z.PerShare; Raw=$z.Raw
        Minus=$minor.PerShare; Plus=$major.PerShare; NoBorrow=$no.PerShare; Hold=$hold.PerShare
        Details=$z
    }
}
$weighted=Sum-Amounts ($results|ForEach-Object {$_.Probability*$_.Value})
$centValues=Sum-Amounts ($results|ForEach-Object {$_.Probability*[math]::Round($_.Value,2)})
'r={0}; L={1}; Prior cash={2}; Revised cash={3}; Excess={4}; Cash claims P1-10={5}; Weighted={6}; From printed rows={7}' -f $r,$l,$cash,$guidedCashOnDate,($guidedCashOnDate+1-$reserve),(Sum-Amounts $basePayments[0..9]),$weighted,$centValues
'Guided Q4 ordinary net cash={0}; Remaining residual={1}; Opening deferred change={2}' -f $guidedQuarterOperations,$cashResidualStub,$openingDefAdjustment
$results|Select-Object Id,Value,Raw,Minus,Plus,NoBorrow,Hold|Format-Table -AutoSize
if ($Export) {
    $results|Select-Object Id,Name,Probability,Value,Raw,Minus,Plus,NoBorrow,Hold|Export-Csv -NoTypeInformation -Path '03-refute-values.csv'
    $results|Where-Object Id -ne 'F'|ForEach-Object {$_.Details.Rows}|Export-Csv -NoTypeInformation -Path '03-refute-schedules.csv'
    $results|Where-Object Id -ne 'F'|ForEach-Object {$_.Details}|Select-Object * -ExcludeProperty Rows|Export-Csv -NoTypeInformation -Path '03-refute-terminal.csv'
    $ledger|Export-Csv -NoTypeInformation -Path '03-refute-ledger.csv'
}
