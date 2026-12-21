param(
    [ValidateRange(0,4)][int]$Stage = 4,
    [switch]$Save
)
$ErrorActionPreference = 'Stop'
# Import assumptions and source inputs only. No model functions, annual schedules or valuations are used to build the forecast.
. "$PSScriptRoot/02-model-inputs.ps1"

function MinD([decimal]$a,[decimal]$b) { if ($a -lt $b) {$a} else {$b} }
function MaxD([decimal]$a,[decimal]$b) { if ($a -gt $b) {$a} else {$b} }
function SumD($items) { $s=[decimal]0; foreach($n in $items){$s += [decimal]$n}; return $s }
function GrowthFactor([decimal]$rate,[int]$years) {
    $f=[decimal]1
    foreach($yearNumber in 1..$years) { $f *= 1+$rate }
    return $f
}
function AssertClose([decimal]$x,[decimal]$y,[string]$reason) {
    if ([math]::Abs($x-$y) -gt [decimal]0.0000001) { throw "$reason $x != $y" }
}
function Money([decimal]$inputAmount) { return ([math]::Round($inputAmount,2,[MidpointRounding]::AwayFromZero)) }
AssertClose (121 / (GrowthFactor .10 2)) 100 'Known PV'
AssertClose (SumD @(.0498,.0462)) .0960 'Treasury + ERP'
AssertClose (SumD @($cases.A.Probability,$cases.B.Probability,$cases.C.Probability,.05)) 1 'Probability'

function Get-SourceOpening {
    # Reconstruct directly from October-31 balance sheet and the stated valuation-date assumptions.
    $cash = [decimal]318 + (([decimal]815-251)*[decimal]0.60) - 35 - ([decimal]197.824759*[decimal]0.20) - 20 - 2
    $reserve = [decimal]150 + 141
    $debt = [decimal]3367 + 25
    $bookCap = $debt - 1109 - 81 - 35 - ([decimal]318-$reserve)
    $exAssets = $cash-$reserve+73+28-2
    $assetRemainder = [decimal]628+165+108+93-35
    $liabilityRemainder = [decimal]118+84-15+60
    $receivables = [decimal]185
    $inventory = [decimal]981
    $prepaid = [decimal]134
    $payables = [decimal]756
    $accrual = [decimal]524
    $ppe = [decimal]1103
    $finLease = [decimal]23
    $opLease = [decimal]1112
    $leaseAsset = [decimal]996
    $noteDebt = SumD $notePrincipal
    $wc = $receivables+$inventory+$prepaid-$payables-$accrual
    $assets = $reserve+$receivables+$inventory+$prepaid+$ppe+$leaseAsset+$assetRemainder
    $liabs = $payables+$accrual+$opLease+$liabilityRemainder+$noteDebt+$finLease
    AssertClose $noteDebt 3382 'Filed principal'
    return @{
        Cash=$cash; Reserve=$reserve; DebtShare=$debt/$bookCap; BookCapital=$bookCap; Excess=$exAssets
        LongAssets=$assetRemainder; LongLiabs=$liabilityRemainder; PPE=$ppe; WC=$wc
        FinLease=$finLease; Equity=$assets-$liabs
    }
}

function Make-OperatingLedger($driver,[string]$variant) {
    # Start at reported 39-week channel totals plus the conditional holiday midpoint, not prior model output.
    $holidaySales = [decimal]2724*(1-[decimal]0.0375)
    # Domestic wholesale/foreign split is the original model's estimate within the filed combined class.
    $holiday = [decimal[]]@(1930,570,45,($holidaySales-1930-570-45))
    $start = [decimal[]]@((3363+$holiday[0]),(827+$holiday[1]),(40+$holiday[2]),(239+$holiday[3]))
    $priorSale = SumD $start
    $old = [decimal[]]@($holiday[0],$holiday[1],$holiday[2],$holiday[3],
        ($holidaySales*[decimal]0.408),($holidaySales*[decimal]0.168),($holidaySales*[decimal]0.144),
        ($holidaySales*[decimal]0.039),($holidaySales*[decimal]0.067),10,60,58)
    $season = [decimal[]]@(($holiday[0]/$start[0]),($holiday[1]/$start[1]),($holiday[2]/$start[2]),($holiday[3]/$start[3]),
        .367,.28,.32,.34,.275,.25,.28,.25)
    $storeIndex=[decimal]1; $directIndex=[decimal]1; $wholesaleIndex=[decimal]1
    $retailPerPartner=[decimal]1.45; $productPerPartner=$start[3]/600-$retailPerPartner*[decimal]0.07
    $hold = $null
    foreach($y in 1..10) {
        $i=$y-1
        $count=[decimal]$driver.StoreCount[$i]
        $storeIndex *= (1+[decimal]$driver.StoreTraffic[$i])*(1+[decimal]$driver.StoreItems[$i])*(1+[decimal]$driver.StorePrice[$i])
        $directIndex *= (1+[decimal]$driver.SiteTraffic[$i])*(1+[decimal]$driver.Conversion[$i])*
            (1+[decimal]$driver.DirectItems[$i])*(1+[decimal]$driver.DirectPrice[$i])
        $wholesaleIndex *= (1+[decimal]$driver.WholesaleUnits[$i])*[decimal]1.012
        $retailPerPartner *= 1+[decimal]$driver.IntlProductivity[$i]
        $productPerPartner *= 1+[decimal]$driver.IntlProductivity[$i]
        $stores=$start[0]*($count/[decimal]1945)*$storeIndex
        $direct=$start[1]*$directIndex
        $wholesale=$start[2]*$wholesaleIndex
        $intl=[decimal]$driver.IntlDoors[$i] * ($retailPerPartner*[decimal]0.07+$productPerPartner)
        $owned=$stores+$direct; $partners=$wholesale+$intl; $fiscalRevenue=$owned+$partners
        $cost = $owned*[decimal]$driver.OwnedCost[$i]+$direct*[decimal]0.043+$wholesale*[decimal]0.61+$intl*[decimal]0.52
        $buy = [decimal]$driver.OccBase[$i]+$fiscalRevenue*[decimal]0.062+$partners*[decimal]0.008
        $sell = [decimal]$driver.StorePayroll[$i]+$owned*[decimal]0.083+$partners*[decimal]0.032
        $marketing = $fiscalRevenue*([decimal]$driver.Brand[$i]+[decimal]0.003)
        $overhead = [decimal]$driver.OHBase[$i]+$fiscalRevenue*[decimal]0.024
        $physical = $count*[decimal]0.041*(GrowthFactor .015 $y)+[decimal]$driver.Openings[$i]*[decimal]0.62*(GrowthFactor .018 $y)+$driver.Tech[$i]
        $fiscal = [decimal[]]@($stores,$direct,$wholesale,$intl,$cost,$buy,$sell,$marketing,$overhead,
            [decimal]$driver.CloseCost[$i],$physical,($fiscalRevenue*[decimal]$driver.DA[$i]))
        $calendar=[decimal[]]::new(12)
        $nextStub=[decimal]0
        foreach($j in 0..11) {
            $q4=$season[$j]*$fiscal[$j]
            $calendar[$j]=($fiscal[$j]-$q4)+[decimal]0.6*$q4+[decimal]0.4*$old[$j]
            $old[$j]=$q4
            if($j -lt 4){$nextStub += [decimal]0.6*$q4}
        }
        $sales = SumD $calendar[0..3]
        $assetsWC = [decimal[]]@(
            ([decimal]0.018*($calendar[0]+$calendar[1])+[decimal]0.163*($calendar[2]+$calendar[3])),
            ($calendar[4]*[decimal]0.338*[decimal]$driver.InventoryTilt[$i]),($sales*[decimal]0.019)
        )
        $liabsWC = [decimal[]]@(($calendar[4]*[decimal]0.260),($sales*[decimal]0.073))
        if ($y -eq 7) {
            $hold=@{Revenue=$sales; Costs=$calendar[4..11]; A=$assetsWC.Clone(); L=$liabsWC.Clone()}
        }
        if ($variant -eq 'Hold' -and $y -gt 7) {
            $scale=$sales/$hold.Revenue
            foreach($j in 4..11){$calendar[$j]=$hold.Costs[$j-4]*$scale}
            foreach($j in 0..2){$assetsWC[$j]=$hold.A[$j]*$scale}
            foreach($j in 0..1){$liabsWC[$j]=$hold.L[$j]*$scale}
        }
        $rent=$count*[decimal]0.145*(GrowthFactor .019 $y)
        $lease=([decimal]1112/$storeBaseCount)*$count*(GrowthFactor .019 $y)
        $wc=(SumD $assetsWC)-(SumD $liabsWC)
        [pscustomobject]@{
            Year=$y; Date=$valuationDate.AddYears($y).ToString('yyyy-MM-dd'); Revenue=$sales; Growth=$sales/$priorSale-1
            S=$calendar[0]; D=$calendar[1]; W=$calendar[2]; I=$calendar[3]
            COGS=$calendar[4]; Buy=$calendar[5]; Sell=$calendar[6]; Marketing=$calendar[7]; GA=$calendar[8]; Closing=$calendar[9]
            EBIT=$sales-(SumD $calendar[4..9]); DA=$calendar[11]; Physical=$calendar[10]; Rent=$rent
            Lease=$lease; AR=$assetsWC[0]; Inv=$assetsWC[1]; Prepaid=$assetsWC[2]; AP=$liabsWC[0]; Accrual=$liabsWC[1]
            WC=$wc; CurrentHoliday=$nextStub; FYRevenue=$fiscalRevenue
        }
        $priorSale=$sales
    }
}

function Settle-Tax([decimal]$ebit,[decimal]$da,[decimal]$interest,[decimal]$carry) {
    $deductible=MinD ($interest+$carry) ((MaxD 0 ($ebit+$da))*[decimal]0.27)
    return @(((MaxD 0 ($ebit-$deductible))*[decimal]0.255), ($interest+$carry-$deductible))
}

function Independently-Value([string]$id,[decimal]$rate,[int]$correction,[string]$variant='Base') {
    if($id -eq 'D'){
        $proceeds=SumD @(240,110,370,220,390,65)
        $priority=SumD @(90,450,140,2900)
        $raw=($proceeds-$priority)/(GrowthFactor $rate 4)/[decimal]198.824759
        return [pscustomobject]@{ID='D';Probability=[decimal]0.05;Raw=$raw;Value=(MaxD 0 $raw)}
    }
    $d=$cases[$id]
    $rNew = if($id -eq 'A' -and $correction -lt 4) {[decimal]0.13}else{$rate}
    $rt = [decimal]0.025/$rNew
    $opening=Get-SourceOpening
    $wc=[decimal]$opening.WC
    $asset=$opening.PPE
    $equity=$opening.Equity
    $financeLease=$opening.FinLease
    $abl=[decimal]0
    $carry=[decimal]0
    $pv=[decimal]0
    $noteLedger=@(for($i=0;$i -lt $notePrincipal.Count;$i++){
        [pscustomobject]@{Principal=$notePrincipal[$i];Rate=$noteCoupon[$i];Expiry=$noteMaturity[$i]}
    })
    $rows=@(foreach($o in (Make-OperatingLedger $d $variant)){
        $y=$o.Year
        $deltaWC=$o.WC-$wc
        $netBeforeGrowth=$o.Physical-$o.DA+$deltaWC
        $phase = [decimal[]]@(0,0,0,0,0,0,0,.30,.65,1)
        $extra = if($variant -ne 'Hold') {(MaxD 0 ($o.EBIT*[decimal]0.745*$rt-$netBeforeGrowth))*$phase[$y-1]} else {[decimal]0}
        $netI=$netBeforeGrowth+$extra
        $totalCapex=$o.Physical+$extra
        $ebitdar=$o.EBIT+$o.DA+$o.Rent
        $noteOpen=SumD ($noteLedger.Principal)
        $collateral=([decimal]0.75*([decimal]0.85*$o.AR+[decimal]0.495*$o.Inv))
        $revolverLimit=(MinD 750 $collateral)-84
        $termRoom=MaxD 0 ($ebitdar*[decimal]$d.MaxLeverage-$o.Lease-$noteOpen-$abl)
        $roomForNew=if($variant -eq 'NoNew'){[decimal]0}else{MinD (MaxD 0 ($revolverLimit-$abl)) $termRoom}
        $need=MinD ($opening.DebtShare*$netI) $roomForNew
        if($need -gt 0){$need=MinD $need $netI}
        $mandate=[decimal]$d.Paydown[$y-1]
        if($mandate -gt 0){$need=MinD $need (-$mandate)}
        $need=MaxD $need (-$noteOpen-$abl)
        $ablDelta=if($need -gt 0){$need}else{MaxD $need (-$abl)}
        if($abl -gt $revolverLimit){$ablDelta=MinD $ablDelta ($revolverLimit-$abl)}
        $termDelta=MinD 0 ($need-$ablDelta)
        $leasePay=MinD $financeLease $financeLeaseRunoff[$y-1]
        $deltaDebt=$ablDelta+$termDelta-$leasePay

        $interest=$financeLease*[decimal]0.06+$abl*[decimal]0.06+(MaxD 0 ((750-$abl)*[decimal]0.003))
        $grossDue=[decimal]0
        $rolled=[decimal]0
        $reduction=-$termDelta
        foreach($note in $noteLedger) {
            $interest += $note.Principal*$note.Rate
            if($note.Expiry -eq $y){
                $grossDue += $note.Principal
                $paid=MinD $reduction $note.Principal
                $reduction-=$paid
                $note.Principal-=$paid
                $rolled+=$note.Principal
                $note.Rate=[decimal]$d.Refi
                $note.Expiry=$y+7
            }
        }
        if($reduction -gt 0){
            $remain=SumD ($noteLedger.Principal)
            foreach($note in $noteLedger){$note.Principal *= ($remain-$reduction)/$remain}
        }
        $charge = if($correction -ge 1){$rolled}else{MaxD 0 ($grossDue-$mandate)}
        $interest+=$charge*[decimal]0.008
        $oldDebt=$noteOpen+$abl+$financeLease
        $abl+=$ablDelta
        $financeLease-=$leasePay
        $closingTerm=SumD ($noteLedger.Principal)
        $closeDebt=$closingTerm+$financeLease+$abl
        AssertClose $closeDebt ($oldDebt+$deltaDebt) "$id/$y debt roll"

        $taxResult=Settle-Tax $o.EBIT $o.DA $interest $carry
        $tax=[decimal]$taxResult[0]
        $carry=[decimal]$taxResult[1]
        $ni=$o.EBIT-$interest-$tax
        $fcfe=$ni-$netI+$deltaDebt
        $pvY=$fcfe/(GrowthFactor $rate $y)
        $pv+=$pvY
        $asset+=$totalCapex-$o.DA
        $equity+=$ni-$fcfe
        $bsAssets=($opening.Reserve+$o.AR+$o.Inv+$o.Prepaid+$asset+($o.Lease-116)+$opening.LongAssets)
        $bsLiabilities=$o.AP+$o.Accrual+$o.Lease+$opening.LongLiabs+$closeDebt
        AssertClose $bsAssets ($bsLiabilities+$equity) "$id/$y assets versus claims"
        $wc=$o.WC
        [pscustomobject]@{
            ID=$id;P=$y;End=$o.Date;Revenue=$o.Revenue;Growth=$o.Growth;Stores=$o.S;Direct=$o.D;Wholesale=$o.W;Intl=$o.I
            Product=$o.COGS;Buying=$o.Buy;Selling=$o.Sell;Marketing=$o.Marketing;GA=$o.GA;Closing=$o.Closing
            EBIT=$o.EBIT;Margin=$o.EBIT/$o.Revenue;EBITDAR=$ebitdar;Interest=$interest;Tax=$tax;NI=$ni;DA=$o.DA
            Capex=$totalCapex;GrowthRenewal=$extra;WCInvestment=$deltaWC;NetInvestment=$netI
            Borrowing=$deltaDebt;OwnerCF=$fcfe;PV=$pvY;AR=$o.AR;Prepaid=$o.Prepaid;Inventory=$o.Inv;AP=$o.AP;Accrual=$o.Accrual
            WC=$o.WC;PPE=$asset;LeaseAsset=$o.Lease-116;OpLease=$o.Lease;ABL=$abl;ABLLimit=$revolverLimit;Debt=$closeDebt
            Equity=$equity;Assets=$bsAssets;Liabilities=$bsLiabilities
            FeeBase=$charge;Issued=$rolled;FYRevenue=$o.FYRevenue;CurrentHoliday=$o.CurrentHoliday
        }
    })
    $last=$rows[-1]
    $g=[decimal]0.025
    $tEBIT=$last.EBIT*(1+$g)
    $tDA=$last.DA*(1+$g)
    $tInterest=$abl*[decimal]0.06+((750-$abl)*[decimal]0.003)
    $period11Due=[decimal]0
    foreach($note in $noteLedger){
        $tInterest+=$note.Principal*$note.Rate
        if($note.Expiry -eq 11){$period11Due+=$note.Principal}
    }
    $termPrincipal=SumD $noteLedger.Principal
    $tInterest += [decimal]0.008 * $(if($correction -ge 2){$termPrincipal/7}else{$period11Due})
    $tTax=(Settle-Tax $tEBIT $tDA $tInterest 0)[0]
    $tNI=$tEBIT-$tInterest-$tTax
    $tNOPAT=$tEBIT*[decimal]0.745
    $tNet=$g/$rNew*$tNOPAT
    $lenderMaximum=MaxD 0 (($last.EBITDAR*[decimal]$d.MaxLeverage-$last.OpLease)*(1+$g)-$last.Debt)
    $inflatedLimit=$last.ABLLimit*(1+$g)
    $terminalABLCap=if($correction -ge 3){MinD (750-84) $inflatedLimit}else{$inflatedLimit}
    $lending = if($variant -eq 'NoNew'){[decimal]0}else{
        MinD (MinD ($opening.DebtShare*$tNet) ($last.Debt*$g)) (MinD $lenderMaximum (MaxD 0 ($terminalABLCap-$last.ABL)))
    }
    $tFCFE=$tNI-$tNet+$lending
    $tValue=$tFCFE/($rate-$g)
    $pvTerm=$tValue/(GrowthFactor $rate 10)
    $raw=($pv+$pvTerm+$opening.Excess)/[decimal]198.824759
    return [pscustomobject]@{
        ID=$id;Probability=$d.Probability;Raw=$raw;Value=(MaxD 0 $raw);PVForecast=$pv;PVTerminal=$pvTerm;Excess=$opening.Excess
        R=$rNew;TNOPAT=$tNOPAT;TNI=$tNI;TInterest=$tInterest;TNetInvestment=$tNet;TBorrow=$lending;TValue=$tValue;TCF=$tFCFE
        CurrentABLCap=$last.ABLLimit;TerminalABLCap=$terminalABLCap
        Rows=$rows
    }
}

$ids=@('A','B','C','D')
$all = @(foreach($i in 0..$Stage) {
    foreach($id in $ids) {
        $r=Independently-Value $id ([decimal]0.096) $i
        Add-Member -InputObject $r -NotePropertyName Stage -NotePropertyValue $i -PassThru
    }
})
$original=@($all | Where-Object Stage -eq 0)
$final=@($all | Where-Object Stage -eq $Stage)
$weighted=SumD @($final | ForEach-Object {$_.Probability*(Money $_.Value)})
foreach($r in $final){AssertClose $r.Probability ((Money ($r.Probability*100))/100) 'Probability increment'}
AssertClose (SumD $final.Probability) 1 'Final weights'
$sens=@(foreach($id in $ids){
    [pscustomobject]@{ID=$id
        Minus100bp=(Independently-Value $id .086 $Stage).Value
        Plus100bp=(Independently-Value $id .106 $Stage).Value
        NoNewBorrowing=(Independently-Value $id .096 $Stage 'NoNew').Value
        HoldP7=(Independently-Value $id .096 $Stage 'Hold').Value}
})
if($Save) {
    $all | Select-Object * -ExcludeProperty Rows | Export-Csv -NoTypeInformation "$PSScriptRoot/03-refute-rebuilt-values.csv"
    ($original | Where-Object ID -ne D).Rows | Export-Csv -NoTypeInformation "$PSScriptRoot/03-refute-rebuilt-baseline.csv"
    ($final | Where-Object ID -ne D).Rows | Export-Csv -NoTypeInformation "$PSScriptRoot/03-refute-rebuilt-final.csv"
    $sens | Export-Csv -NoTypeInformation "$PSScriptRoot/03-refute-sensitivities.csv"
}
$all | Select-Object Stage,ID,@{n='Value';e={Money $_.Value}},@{n='R';e={$_.R}},@{n='Terminal net investment';e={Money $_.TNetInvestment}} | Format-Table -AutoSize
"Weighted from printed values: $(Money $weighted)"



