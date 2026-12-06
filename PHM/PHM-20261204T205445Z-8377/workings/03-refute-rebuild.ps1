param([switch]$Export)
$ErrorActionPreference='Stop'
if(([decimal]'1.01' * [decimal]'1.01') -ne [decimal]'1.0201'){throw 'Decimal check failed'}

# Reuse only literal research/model inputs. No prior forecast or valuation function is invoked.
$prior=Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$literal=[regex]::Match($prior,'(?ms)^\$inputs = .*?(?=^# Each range)').Value
if(!$literal -or $literal -match '(?m)^function'){throw 'Expected literal-only reference configuration'}
. ([scriptblock]::Create($literal))

[decimal]$r=[decimal]'0.0508'+[decimal]'0.0462'
[decimal]$tax='.250'; [decimal]$interestRate='.0575'; [decimal]$g='.0250'
[decimal]$shares=[decimal]'184.086754'+[decimal]'1.205'
[decimal]$minimumCash=500
[decimal]$septDebt=1808.896
[decimal]$decDebt=1800.472
[decimal]$latestCapital=13095.961+$septDebt-([decimal]'1369.902'-$minimumCash)-[decimal]'126.222'
[decimal]$leverage=$septDebt/$latestCapital
[decimal]$elapsed=[decimal]65/92
[decimal]$legacyDividend=48
[decimal]$actualOctoberDividend=48.632
$homePeriodKeys=@('Units','Orders','Backlog','Home','LandExpense','BuildExpense','Warranty','Site','Sga','LandRev','SupportExpense','LoanInterest','FinancialRevenue','FinancialExpense','JointIncome','DA','Capex')
$stockPeriodKeys=@('Wip','Land','Options','OtherWC','Payables','Customer','Accrued','Loans','WarehouseDebt','Joint')
$results=@(); $auditedRows=@(); $size=@{A=@(20400,26300); B=@(25700,36600); C=@(15100,16900)}

function SumD($values){
    [decimal]$s=0
    foreach($x in $values){ $s += [decimal]$x }
    return $s
}
function Nwc($s){
    $s.Wip+$s.Land+$s.Options+$s.OtherWC+$s.Loans-$s.WarehouseDebt-$s.Payables-$s.Customer-$s.Accrued
}
function OperatingIncome($s){
    $s.Home+$s.LandRev+$s.FinancialRevenue-($s.LandExpense+$s.BuildExpense+$s.Warranty+$s.Site+$s.Sga+$s.SupportExpense+$s.FinancialExpense)+$s.JointIncome
}
function Get-AnnualDrivers($id){
    $path=$paths[$id]; $schedule=@()
    $back=[decimal[]]$backlog9.Clone()
    $historicalPriceMix=SumD (0..5 | ForEach-Object { [decimal]$q3closings[$_]*[decimal]$regionalPrice[$_] / 6876 })
    foreach($p in 0..10){
        $row=@{Year=2026+$p}
        foreach($k in $homePeriodKeys){$row[$k]=[decimal]0}
        $i=$p-1
        [decimal]$change=[decimal]$p/5
        if($p -gt 5){$change=1}
        [decimal]$drop=.15; [decimal]$sitePct=.011
        if($p -eq 0){$drop=.16;$sitePct=.012}
        if($p -eq 2){$drop=.21;$sitePct=.021}
        if($p -eq 3){$drop=.17;$sitePct=.015}
        if($id -eq 'C' -and $p -ge 4){$sitePct=.014}
        if($p -eq 0){
            $row.Communities=[decimal]1080; [decimal]$price=555
            [decimal]$totalNormalOrders=5440
        }else{
            $row.Communities=[decimal]$path.Communities[$i]; [decimal]$price=$path.ASP[$i]
            [decimal]$totalNormalOrders=$row.Communities*[decimal]$path.Pace[$i]
        }
        [decimal]$weightedPrice=0
        foreach($j in 0..5){
            [decimal]$portion=[decimal]$q3orders[$j]/6208+$change*[decimal]$path.Rotate[$j]
            $regionOrders=$totalNormalOrders*$portion*(1-[decimal]$regionalCancel[$j]/(1-$drop))
            [decimal]$marketPrice=$price*[decimal]$regionalPrice[$j]/$historicalPriceMix
            if($p -eq 0){
                $unit=[decimal]7250*[decimal]$q3closings[$j]/6876
                $sale=$unit*$marketPrice/1000
                $land=$sale*[decimal]'.229'
                $build=$sale*[decimal]'.497'
                $sga=$sale*[decimal]'.102'
            }else{
                [decimal]$c0=.90; [decimal]$c1=.68
                if($p -le 2){$c0=.86;$c1=.64}
                $unit=$back[$j]*$c0+$regionOrders*$c1
                $sale=$unit*$marketPrice/1000
                $mix=$marketPrice/$price*[decimal]$regionalCost[$j]
                $land=$mix*[decimal]$path.Land[$i]*$unit/1000
                $build=$mix*[decimal]$path.Build[$i]*$unit/1000
                $sga=($row.Communities*[decimal]$path.Fixed[$i]+180)*$portion+$sale*[decimal]'.051'
            }
            $back[$j]+=$regionOrders-$unit
            $row.Units+=$unit; $row.Orders+=$regionOrders; $row.Home+=$sale
            $row.LandExpense+=$land; $row.BuildExpense+=$build; $row.Sga+=$sga
        }
        $row.Backlog=SumD $back
        $row.Warranty=$row.Home*[decimal]'.012'
        $row.Site=$row.Home*$sitePct
        $row.LandRev=$row.Home*[decimal]'.01'
        $row.SupportExpense=$row.LandRev*[decimal]'.92'
        $row.JointIncome=$row.Home*[decimal]'.0003'
        [decimal]$capture=.845; [decimal]$loanYield=.034
        if($p -eq 0){$loanYield=.035}
        if($id -eq 'C' -and $p -ge 3){$capture=.81;$loanYield=.033}
        $principal=$row.Home*$capture*[decimal]'.77'*[decimal]'.78'
        $fee=$row.Units*([decimal]'.92'*[decimal]'.00365'*(1+[decimal]'.015'*$p)+[decimal]'.43'*[decimal]'.00185'*(1+[decimal]'.02'*$p))
        $row.LoanInterest=$principal*[decimal]'.085'*[decimal]'.88'*[decimal]'.056'
        $row.FinancialRevenue=$principal*$loanYield+$fee
        $row.FinancialExpense=$principal*[decimal]'.0167'+$fee*[decimal]'.52'+$row.LoanInterest
        $cost=$row.LandExpense+$row.BuildExpense+$row.Warranty+$row.Site
        if($p -eq 0){
            $row.Wip=[decimal]5210; $row.Land=[decimal]8030; $row.Options=[decimal]1230
            $row.OtherWC=[decimal]1010; $row.Payables=[decimal]690; $row.Customer=[decimal]435
            $row.Accrued=[decimal]1490; $row.Loans=[decimal]596; $row.WarehouseDebt=[decimal]596*[decimal]'.877'
            $row.Joint=[decimal]145; $row.Capex=[decimal]30; $row.DA=[decimal]25
        }else{
            $row.Wip=$cost*[decimal]$path.WipFactor[$i]
            $row.Land=$row.LandExpense*[decimal]$path.LandYears[$i]
            $row.Options=$row.LandExpense*[decimal]$path.Options[$i]*[decimal]'.585'
            $row.OtherWC=500+[decimal]'.031'*$row.Home
            $row.Payables=$cost*[decimal]'.06'
            $row.Customer=$row.Backlog*$row.Home/$row.Units*[decimal]'.080'
            $row.Accrued=500+[decimal]'.0585'*$row.Home
            $row.Loans=$principal*[decimal]'.0735'
            $row.WarehouseDebt=$row.Loans*[decimal]'.88'
            $row.Joint=75+[decimal]'.0043'*$row.Home
            $row.Capex=$row.Home*[decimal]'.0065'+$row.Communities*[decimal]'.035'
            $row.DA=$row.Home*[decimal]'.0058'+$row.Communities*[decimal]'.012'
        }
        $schedule+=,$row
    }
    return $schedule
}
function Opening-Book($fourthQuarter){
    $s=@{
        Wip=[decimal]5667.088-[decimal]'.4'*[decimal]126.222
        Land=[decimal]8423.421-[decimal]'.6'*[decimal]126.222
        Options=[decimal]1245.207; OtherWC=[decimal]2303.038-1245.207-230+38.125
        Payables=[decimal]747.157; Customer=[decimal]515.886; Accrued=[decimal]1464.582
        Loans=[decimal]433.947; WarehouseDebt=[decimal]383.245; Joint=[decimal]141.741
    }
    [decimal]$ppe=251.973; [decimal]$goodwill=40.377; [decimal]$deferred=423.885
    $cashNet=(OperatingIncome $fourthQuarter)-$septDebt*$interestRate/4
    $cashNet*=1-[decimal]'.245'
    $q4Generated=$cashNet-($fourthQuarter.Capex-$fourthQuarter.DA+(Nwc $fourthQuarter)-(Nwc $s)+$fourthQuarter.Joint-$s.Joint)+$decDebt-$septDebt
    $priorExcess=[decimal]1369.902+($q4Generated-350-$legacyDividend)*$elapsed-$minimumCash
    $actualExcess=[decimal]1369.902+($q4Generated-350)*$elapsed-$actualOctoberDividend-$minimumCash
    foreach($k in $stockPeriodKeys){$s[$k]=$s[$k]+$elapsed*($fourthQuarter[$k]-$s[$k])}
    $s.PPE=$ppe+$elapsed*($fourthQuarter.Capex-$fourthQuarter.DA)
    $s.Debt=$septDebt+$elapsed*($decDebt-$septDebt)
    $s.Deferred=$deferred; $s.Goodwill=$goodwill
    $s.Equity=$minimumCash+(Nwc $s)+$s.Joint+$s.PPE+$goodwill-$deferred-$s.Debt
    $s.OldExcess=$priorExcess; $s.NewExcess=$actualExcess
    $s.Q4Generated=$q4Generated; $s.Q4NI=$cashNet
    return $s
}
function Solve($id,$calendar,[decimal]$discount,[int]$stage,[bool]$unfunded,[bool]$freeze){
    $before=Opening-Book $calendar[0]
    $excess=$before.OldExcess
    if($stage -ge 1){$excess=$before.NewExcess}
    $borrowRatio=$leverage
    if($unfunded){$borrowRatio=[decimal]0}
    [decimal]$discountFactor=1; [decimal]$pv=0; $periods=@()
    foreach($p in 1..10){
        $this=$calendar[$p]; $previous=$calendar[$p-1]
        [decimal]$oldFraction=[decimal]27/365
        if([datetime]::IsLeapYear($previous.Year)){$oldFraction=[decimal]27/366}
        if($p -eq 1){$oldFraction=[decimal]27/92}
        [decimal]$right=1-[decimal]27/365
        if([datetime]::IsLeapYear($this.Year)){$right=1-[decimal]27/366}
        $row=@{Period=$p; ID=$id}
        foreach($key in $homePeriodKeys){$row[$key]=$oldFraction*$previous[$key]+$right*$this[$key]}
        foreach($key in $stockPeriodKeys){$row[$key]=$this[$key]+(1-$right)*($previous[$key]-$this[$key])}
        $row.Backlog=$right*$this.Backlog+(1-$right)*$previous.Backlog
        $row.Revenue=$row.Home+$row.LandRev+$row.FinancialRevenue
        $row.EBIT=OperatingIncome $row
        if($freeze -and $p -gt 5){
            $anchor=$periods[4]; $factor=$row.Revenue/$anchor.Revenue
            foreach($key in @('Wip','Land','Options','OtherWC','Payables','Customer','Accrued','Loans','WarehouseDebt','DA','Capex','EBIT')){
                $row[$key]=$anchor[$key]*$factor
            }
        }
        $row.Interest=$before.Debt*$interestRate
        $row.NI=($row.EBIT-$row.Interest)*(1-$tax)
        [decimal]$stateBenefit=5
        if($p -gt 5){$stateBenefit=3}
        $row.WcInvestment=(Nwc $row)-(Nwc $before)-$stateBenefit
        $row.OtherInvestment=$row.Joint-$before.Joint
        $row.Investment=$row.WcInvestment+$row.OtherInvestment+$row.Capex-$row.DA
        $row.Borrowing=$row.Investment*$borrowRatio
        $row.Debt=$before.Debt+$row.Borrowing
        $row.FCFE=$row.NI-$row.Investment+$row.Borrowing
        $row.PPE=$before.PPE+$row.Capex-$row.DA
        $row.Goodwill=$before.Goodwill
        $row.Deferred=$before.Deferred+$stateBenefit
        $row.Assets=$minimumCash+$row.Wip+$row.Land+$row.Options+$row.OtherWC+$row.Loans+$row.PPE+$row.Goodwill+$row.Joint
        $row.Liabilities=$row.Payables+$row.Customer+$row.Accrued+$row.WarehouseDebt+$row.Deferred
        $row.Equity=$before.Equity+$row.NI-$row.FCFE
        $row.Residual=$row.Assets-$row.Liabilities-$row.Debt-$row.Equity
        if([math]::Abs($row.Residual) -gt [decimal]'.000001'){throw "Balance error $id P$p"}
        $discountFactor/=(1+$discount)
        $row.PV=$row.FCFE*$discountFactor
        $pv+=$row.PV
        $periods+=,$row
        $before=$row
    }
    $last=$periods[-1]
    $newReturn=$discount
    if($stage -lt 2 -and $id -in @('A','B')){$newReturn=[decimal]'.12'}
    $terminalNopat=(1+$g)*$last.EBIT*(1-$tax)
    $terminalReinvest=$terminalNopat*$g/$newReturn
    $terminalBorrow=$terminalReinvest*$borrowRatio
    $terminalNI=$terminalNopat-$last.Debt*$interestRate*(1-$tax)
    $terminalCash=$terminalNI-$terminalReinvest+$terminalBorrow
    $terminalValue=$terminalCash/($discount-$g)
    $raw=($pv+$terminalValue*$discountFactor+$excess)/$shares
    [pscustomobject]@{
        ID=$id; Price=[math]::Max([decimal]0,$raw); Unfloored=$raw; Stages=$stage; R=$newReturn
        TRevenue=$last.Revenue*(1+$g); TNopat=$terminalNopat; TNI=$terminalNI
        TInvestment=$terminalReinvest; TBorrowing=$terminalBorrow; TCash=$terminalCash; TV=$terminalValue
        TPV=$terminalValue*$discountFactor; VP=$pv; Excess=$excess; Periods=$periods
    }
}
function Failure([decimal]$discount){
    [decimal]$assets=3950*[decimal]'.58'+6300*[decimal]'.40'+175+35+310+400
    [decimal]$claims=1809+1925+900+855+305+170
    [decimal]$t=1
    foreach($i in 1..4){$t*=1+$discount}
    ($assets-$claims)/($shares*$t)
}
$priorValues=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$openingCheck=Opening-Book (Get-AnnualDrivers 'A')[0]
"r=$r; shares=$shares; L=$leverage; September invested capital=$latestCapital"
"Opening excess before=$($openingCheck.OldExcess); corrected=$($openingCheck.NewExcess); Q4 generated cash=$($openingCheck.Q4Generated)"
foreach($id in @('A','B','C')){
    $calendar=Get-AnnualDrivers $id
    $base=Solve $id $calendar $r 0 $false $false
    $f1=Solve $id $calendar $r 1 $false $false
    $final=Solve $id $calendar $r 2 $false $false
    $priorCSV=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-annual.csv")
    $maxDifference=[decimal]0
    foreach($i in 0..9){
        $curr=$base.Periods[$i]; $old=$priorCSV[$i]
        $pairs=@(@('Revenue','Revenue'),@('Units','Units'),@('EBIT','EBIT'),@('NI','NetIncome'),@('FCFE','OwnerCF'),@('PV','PV'),@('Assets','OpAssets'),@('Liabilities','OpLiabilities'),@('Equity','Equity'),@('Debt','Debt'))
        foreach($k in $pairs){
            $diff=[math]::Abs([decimal]$curr[$k[0]]-[decimal]$old.($k[1]))
            if($diff -gt $maxDifference){$maxDifference=$diff}
        }
        $auditedRows+=,[pscustomobject]$curr
    }
    $result=[pscustomobject]@{
        ID=$id; Name=@{A='Local Franchise';B='Community Replication';C='Land Advantage Erodes'}[$id]; P=$prob[$id]
        Original=[decimal]($priorValues | Where-Object ID -eq $id).Price; Rebuilt=$base.Price
        Dividend=$f1.Price; Final=$final.Price
        Minus=(Solve $id $calendar ($r-[decimal]'.01') 2 $false $false).Price
        Plus=(Solve $id $calendar ($r+[decimal]'.01') 2 $false $false).Price
        NoBorrow=(Solve $id $calendar $r 2 $true $false).Price
        Hold=(Solve $id $calendar $r 2 $false $true).Price
        P1Revenue=$base.Periods[0].Revenue; P1NI=$base.Periods[0].NI; P1Units=$base.Periods[0].Units
        P2Revenue=$base.Periods[1].Revenue; P2NI=$base.Periods[1].NI; P2Units=$base.Periods[1].Units
        Rev5=$base.Periods[4].Revenue; Rev10=$base.Periods[9].Revenue
        Gap5=100*($base.Periods[4].Revenue/[decimal]$size[$id][0]-1)
        Gap10=100*($base.Periods[9].Revenue/[decimal]$size[$id][1]-1)
        TNopat=$final.TNopat; TNI=$final.TNI; TInvestment=$final.TInvestment; TBorrowing=$final.TBorrowing
        OldTInvestment=$base.TInvestment; TCash=$final.TCash; TV=$final.TV; TPV=$final.TPV
        ExplicitPV=$final.VP; Excess=$final.Excess; MaxAnnualDifference=$maxDifference
    }
    if([math]::Abs($result.Rebuilt-$result.Original) -gt [decimal]'.000001' -or $maxDifference -gt [decimal]'.000001'){
        throw "Rebuild discrepancy $id $($result.Rebuilt) vs $($result.Original); max annual $maxDifference"
    }
    $results+=,$result
}
$failure=Failure $r
$results+=,[pscustomobject]@{ID='D';Name='Liquidity Break';P=$prob.D;Original=[decimal]0;Rebuilt=[decimal]0;Dividend=[decimal]0;Final=[decimal]0;Minus=[decimal]0;Plus=[decimal]0;NoBorrow=[decimal]0;Hold=[decimal]0}
if((SumD $results.P) -ne 1){throw 'Probability error'}
$weighted0=SumD ($results | ForEach-Object {$_.P*$_.Rebuilt})
$weighted1=SumD ($results | ForEach-Object {$_.P*$_.Dividend})
$weighted2=SumD ($results | ForEach-Object {$_.P*$_.Final})
$weightedPrint=SumD ($results | ForEach-Object {$_.P*[decimal]::Round($_.Final,2)})
"Unfloored D=$failure"
"Weighted original=$weighted0; F1 delta=$($weighted1-$weighted0); F2 delta=$($weighted2-$weighted1); final=$weighted2; from printed=$weightedPrint"
$results | Format-List
if($Export){
    $results | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
    $auditedRows | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-driver-check.csv')
}

