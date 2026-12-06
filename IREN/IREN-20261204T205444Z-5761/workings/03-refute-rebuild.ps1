param([switch]$Export)
$exportAudit = $Export
$ErrorActionPreference='Stop'
# Read the declared driver block only. No original forecasting functions or schedules are used.
$driverFile=Join-Path $PSScriptRoot '02-model-dcf.ps1'
$raw=Get-Content -Raw -LiteralPath $driverFile
$driverText=$raw.Substring(0,$raw.IndexOf('function Dec('))
. ([scriptblock]::Create($driverText))
function D($v) {[decimal]$v}
function Positive([decimal]$v) {if($v -gt 0){$v}else{[decimal]0}}
function Smaller([decimal]$a,[decimal]$b){if($a -lt $b){$a}else{$b}}
function AbsD([decimal]$v){if($v -lt 0){-$v}else{$v}}

# Reported September figures, retained operating reserve, and stated post-balance-sheet estimates.
$datedRate = [decimal]'.0508' + [decimal]'.0462'
$startReserve = [decimal]'.750'
$bookDebt = [decimal]'10.041' + [decimal]'.311'
$bookIC = [decimal]'5.116' + $bookDebt - ([decimal]'3.522'-$startReserve) - [decimal]'.410'
$loanWeight = $bookDebt / $bookIC
$shareCount = ([decimal]424357381 + [decimal]5050763 + [decimal]31720097)/1000000
$test = [decimal]1
foreach($year in 1..2){$test*= [decimal]'1.1'}
if([decimal]121/$test -ne 100){throw 'Discount test failed'}

function Rebuild([string]$id,[decimal]$rate,[string]$variant='base',[string[]]$fix=@()){
    $v=$cases[$id]
    $periods=[System.Collections.Generic.List[object]]::new()
    $admin= D $overheadFixed[$id]
    $adminVariable = D $overheadRate[$id]
    $g=D $inputs.Growth
    $taxRate=D $inputs.Tax
    $release=[decimal]'.525'
    $cash=[decimal]'3.522'+[decimal]'.630'+[decimal]'.388'+$release+[decimal]'.900'+[decimal]'.800'-[decimal]'.180'-[decimal]'2.900'
    $freeCash=$cash-$startReserve
    $balance=@{PPE=[decimal]'15.114';Trade=[decimal]'.287';Adv=[decimal]'3.344';Vendor=[decimal]'-1.924';Restricted=[decimal]'2.256'-$release;Other=[decimal]'1.117';Cash=$startReserve}
    $loans=$bookDebt+[decimal]'.388'+[decimal]'.900'
    $openingAssets=$balance.PPE+$balance.Trade-$balance.Adv+$balance.Vendor+$balance.Restricted+$balance.Other+$balance.Cash
    $commonBook=$openingAssets-$loans
    $lossBank=[decimal]'.850'
    $totalPV=[decimal]0
    $discountFactor=[decimal]1
    $priorClose=[decimal]0
    $priorHostClose=[decimal]0
    $priorAvg=[decimal]0
    $priorTotal=[decimal]0
    foreach($year in 1..10){
        $j=$year-1
        $discountFactor*=1+$rate
        $ownAvg=D $v.AverageMW[$j]
        $hostAvg=D $v.Host[$j]
        $cloudSales=[decimal]0
        $mine=[decimal]0
        if($year -eq 1){
            $dayCount=@(27,181,157)
            foreach($s in 0..2){
                $part=(D $dayCount[$s])/365
                $ownAvg+=$part*(D $v.StubMW[$s])
                $cloudSales+=$part*(D $v.StubMW[$s])*(D $stubUse[$s])*(D $stubBill[$s])/1000
            }
            $mine=D $v.P1Mine
            $end=D $v.P1End
            $hostEnd=2*$hostAvg
        }else{
            $cloudSales=$ownAvg*(D $v.Use[$j])*(D $v.Bill[$j])/1000
            if($year -lt 10){
                $end=($ownAvg+(D $v.AverageMW[$j+1]))/2
                $hostEnd=($hostAvg+(D $v.Host[$j+1]))/2
            }else{
                $end=$ownAvg*(1+$g/2)
                $hostEnd=$hostAvg*(1+$g/2)
            }
        }
        $hostSales=$hostAvg*(D $hostRate[$j])/1000
        $sales=$cloudSales+$hostSales+$mine
        $lease=$cloudSales*(D $v.LeaseShare)*(1-(D $j)/20)
        $hardwareUnit= D $gpuCost[$j]
        if($year -eq 1){$hardwareUnit=D $inputs.OpeningGpuCost}
        if($year -eq 2){$hardwareUnit=D $inputs.SecondGpuCost}
        $staff=$admin+$sales*$adminVariable
        $sbc=[decimal]'.095'+$sales*(D $sbcRate[$j])
        if($id -eq 'D' -and $year -ge 3){
            $hardwareUnit*=[decimal]'.80'
            $staff-=[decimal]'.14'
            $sbc-=[decimal]'.045'
        }
        $life=D $inputs.GpuLife
        $shell=D $inputs.SiteUnit
        $economicDep=($ownAvg*$hardwareUnit/$life+($ownAvg+$hostAvg)*$shell/20)/1000+[decimal]'.100'
        if($year -eq 1){
            $equipment=(D $v.P1Gpu)*(D $inputs.OpeningGpuCost)/24
            $plant=(D $v.P1Site)*$shell/[decimal]'10.5'
        }else{
            $equipment=((Positive ($end-$priorClose))+$priorAvg*(D $refresh[$j])*5/$life)*$hardwareUnit/1000
            $plant=((Positive ($end+$hostEnd-$priorClose-$priorHostClose))*$shell+($ownAvg+$hostAvg)*[decimal]'.365')/1000
        }
        $grossCapex=$equipment+$plant
        $endTrade=$sales*(D $inputs.WC)
        $endAdvance=D $v.AdvanceEnd[$j]
        $endVendor=$grossCapex*(D $capitalWCRatio[$j])
        if($variant -eq 'hold' -and $year -ge 8){
            $p7=$periods[6]
            $economicDep=$sales*($p7.DA/$p7.Revenue)
            $grossCapex=$sales*($p7.Capex/$p7.Revenue)
            $endTrade=$sales*($p7.Trade/$p7.Revenue)
            $endAdvance=$sales*($p7.Adv/$p7.Revenue)
            $endVendor=$sales*($p7.Vendor/$p7.Revenue)
        }
        $power=($ownAvg*(D $inputs.PowerCost)*(D $powerLoad[$j])+$hostAvg*[decimal]'.12')/1000
        $ops=($ownAvg*[decimal]'.94'+$hostAvg*[decimal]'.31')/1000
        $variable=$cloudSales*(D $inputs.SupportCost)+$mine*[decimal]'.66'
        $research=[decimal]'.028'+$cloudSales*[decimal]'.014'
        $opIncome=$sales-$power-$ops-$variable-$research-$staff-$sbc-$economicDep
        if($variant -eq 'hold' -and $year -ge 8){$opIncome=$sales*$p7.Margin}
        $financeRate= D $v.DebtRate[$j]
        $interest=$loans*$financeRate
        $earningsBeforeTax=$opIncome-$interest
        $lossApplied=Smaller $lossBank ((Positive $earningsBeforeTax)*[decimal]'.8')
        $cashTax=(Positive ($earningsBeforeTax-$lossApplied))*$taxRate
        $lossBank+=(Positive (-$earningsBeforeTax))*[decimal]'.50'-$lossApplied
        $netIncome=$earningsBeforeTax-$cashTax
        $wcUse=($endTrade-$balance.Trade)-($endAdvance-$balance.Adv)
        $netNewOther=$sales*[decimal]'.006'
        $endCash=$startReserve+(Positive ($sales*[decimal]'.018'-$startReserve))
        $endRestricted= D $restrictedEnd[$j]
        $disposal= D $v.Sale[$j]
        $costDisposed= D $v.SaleBook[$j]
        $otherUse=$netNewOther+$endVendor-$balance.Vendor+$endRestricted-$balance.Restricted+$endCash-$balance.Cash-$disposal
        $investment=$grossCapex-$economicDep+$wcUse+$otherUse
        $netNewCredit=[decimal]0
        $scheduledReduction=D $runoff[$id][$j]
        if($year -eq 1){
            $netNewCredit=Positive (D $v.P1Debt)
            $scheduledReduction+=Positive (- (D $v.P1Debt))
        }elseif($id -eq 'D' -and $year -le 3){
            $scheduledReduction+=$disposal*[decimal]'.85'+[decimal]'.80'
        }else{
            $supply=Smaller $loanWeight (D $v.TermLoanShare)
            if($investment+$disposal -ge 0){$netNewCredit=$supply*($investment+$disposal)}
            else{$scheduledReduction-=$supply*($investment+$disposal)}
            if($id -eq 'C' -and $year -le 5){$scheduledReduction+=$disposal*[decimal]'.82'}
        }
        if($variant -eq 'nodebt'){$netNewCredit=0}
        $netLoan=$netNewCredit-$scheduledReduction
        if($netLoan -lt -$loans){$netLoan=-$loans}
        $fcfe=$netIncome-$investment+$netLoan
        $totalPV+=$fcfe/$discountFactor
        $balance.PPE+=$grossCapex-$economicDep-$costDisposed
        $balance.Other+=$netNewOther
        $balance.Trade=$endTrade
        $balance.Adv=$endAdvance
        $balance.Vendor=$endVendor
        $balance.Restricted=$endRestricted
        $balance.Cash=$endCash
        $loans+=$netLoan
        $commonBook+=$netIncome-($costDisposed-$disposal)-$fcfe
        $netOperatingAssets=$balance.PPE+$balance.Other+$endTrade-$endAdvance+$endVendor+$endRestricted+$endCash
        $residual=$netOperatingAssets-$loans-$commonBook
        if((AbsD $residual) -gt [decimal]'.000000001'){throw "$id P$year balance mismatch $residual"}
        $growthRate=[decimal]0
        if($priorTotal -ne 0){$growthRate=$sales/$priorTotal-1}
        $periods.Add([pscustomobject]@{
            ID=$id;Period=$year;Revenue=$sales;Service=$cloudSales-$lease;Lease=$lease;Host=$hostSales;Mine=$mine;Growth=$growthRate
            EBIT=$opIncome;Margin=$opIncome/$sales;Interest=$interest;Tax=$cashTax;NI=$netIncome;SBC=$sbc;DA=$economicDep;Capex=$grossCapex
            Trade=$endTrade;Adv=$endAdvance;Vendor=$endVendor;NWC=$wcUse;OtherUse=$otherUse;NetInvestment=$investment;NewDebt=$netLoan;Owner=$fcfe
            PPE=$balance.PPE;OperatingAssets=$netOperatingAssets;Debt=$loans;Equity=$commonBook;DetailBalance=$residual;Losses=$lossBank;Factor=$discountFactor
        })
        $priorClose=$end;$priorHostClose=$hostEnd;$priorAvg=$ownAvg;$priorTotal=$sales
    }
    $p10=$periods[9]
    $terminalEBIT=$p10.EBIT*(1+$g)
    $terminalPretax=$terminalEBIT-$loans*(D $v.DebtRate[9])
    $termTax=$terminalPretax*$taxRate
    if($fix -contains 'TaxFloor'){$termTax=(Positive $terminalPretax)*$taxRate}
    $newReturn=$rate+(D $v.Premium)*(D $inputs.ReturnPremium)
    if(($fix -contains 'HostingReturn') -and $id -eq 'C'){$newReturn=$rate}
    $nopat=$terminalEBIT*(1-$taxRate)
    $terminalCap=$g/$newReturn*$nopat
    $newTerminalDebt=$loanWeight*$terminalCap
    if($variant -eq 'nodebt'){$newTerminalDebt=0}
    $terminalOwner=$terminalPretax-$termTax-$terminalCap+$newTerminalDebt
    $terminalPV=$terminalOwner/(($rate-$g)*$discountFactor)
    $dollars=1000*($totalPV+$terminalPV+$freeCash)/$shareCount
    [pscustomobject]@{
        ID=$id;Rows=$periods;P1=$periods[0].Revenue;P5=$periods[4].Revenue;P10=$p10.Revenue;P10Growth=$p10.Growth
        TerminalReturn=$newReturn;TerminalEBIT=$terminalEBIT;TerminalTax=$termTax;TerminalNI=$terminalPretax-$termTax;NOPAT=$nopat
        TerminalInvest=$terminalCap;TerminalDebtFlow=$newTerminalDebt;TerminalOwner=$terminalOwner;PV=$totalPV;TerminalPV=$terminalPV
        Unfloored=$dollars;Value=(Positive $dollars)
    }
}
$independent=[ordered]@{}
foreach($id in $cases.Keys){$independent[$id]=Rebuild $id $datedRate}
$selected=@('TaxFloor','HostingReturn')
$report=foreach($id in $cases.Keys){
    $old=$independent[$id]
    $current=Rebuild $id $datedRate 'base' $selected
    $low=Rebuild $id ($datedRate-[decimal]'.01') 'base' $selected
    $high=Rebuild $id ($datedRate+[decimal]'.01') 'base' $selected
    $none=Rebuild $id $datedRate 'nodebt' $selected
    $hold=Rebuild $id $datedRate 'hold' $selected
    $unfixedNone=Rebuild $id $datedRate 'nodebt'
    $unfixedHold=Rebuild $id $datedRate 'hold'
    if($exportAudit){$current.Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "03-refute-cash-flow-$id.csv")}
    [pscustomobject]@{
        ID=$id;P1=$current.P1;P5=$current.P5;P10=$current.P10;P10Growth=$current.P10Growth
        Replicated=$old.Value;OriginalRaw=$old.Unfloored;Corrected=$current.Value;CorrectedRaw=$current.Unfloored
        Minus100=$low.Value;Plus100=$high.Value;NoBorrow=$none.Value;Frozen=$hold.Value
        FrozenBeforeTax=$unfixedHold.TerminalTax;NoBorrowBeforeTax=$unfixedNone.TerminalTax
        NoBorrowTerminalTax=$none.TerminalTax;FrozenTerminalTax=$hold.TerminalTax
        R=$current.TerminalReturn; NOPAT=$current.NOPAT; Invest=$current.TerminalInvest;TerminalBorrow=$current.TerminalDebtFlow;Owner11=$current.TerminalOwner;NI11=$current.TerminalNI;PV1to10=$current.PV;PV11=$current.TerminalPV
    }
}
$sum=[decimal]'.05'
$weighted=[decimal]0
foreach($row in $report){
    $sum+=D $cases[$row.ID].Probability
    $weighted+=(D $cases[$row.ID].Probability)*[decimal]::Round($row.Corrected,2)
}
if((AbsD ($sum-1)) -gt [decimal]'.000000001'){throw 'probability check failed'}
if($exportAudit){$report | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '03-refute-independent-summary.csv')}
"Rate=$datedRate L=$loanWeight probability=$sum weighted from printed=$([decimal]::Round($weighted,2))"
$report | Format-List

