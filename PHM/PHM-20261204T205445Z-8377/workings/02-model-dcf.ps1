param(
    [string]$Override = '',
    [decimal]$Value = 0,
    [switch]$SummaryOnly,
    [switch]$Rank,
    [switch]$Export
)
$ErrorActionPreference='Stop'
if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal arithmetic check' }

# Dollars in millions except ASP and home costs (thousands of dollars per unit).
$inputs = [ordered]@{
    Treasury = [decimal]'0.0508'; ERP = [decimal]'0.0462'; G = [decimal]'0.025'
    CommonShares = [decimal]'185.291754'; MinCash = [decimal]'500'; Tax = [decimal]'0.250'
    BorrowCost = [decimal]'0.0575'; Rmoat = [decimal]'0.120'
    Price = [decimal]0; Build = [decimal]0; Land = [decimal]0; Volume = [decimal]0
    LandYears = [decimal]0; Wip = [decimal]0; FixedSGA = [decimal]0; MortgageYield = [decimal]'0.034'
    FixedCapex = [decimal]'0.0065'; DandA = [decimal]'0.0058'
    BuybacksQ4 = [decimal]350; Q4Closings = [decimal]7250; Q4Price = [decimal]555
    CyclePace = [decimal]0; NOL = [decimal]40; RecoveryLand = [decimal]'0.40'; RecoveryWip = [decimal]'0.58'
}
$sep = [ordered]@{
    Cash=1369.902; Restricted=38.125; Wip=5667.088; Land=8423.421; CapInterest=126.222
    Loans=433.947; Warehouse=383.245; JV=141.741; Other=2303.038; Option=1245.207
    PPandE=230; Intangibles=21.973; Goodwill=40.377; DTA=45.294; DTL=469.179
    AP=747.157; Deposits=515.886; Accrued=1464.582; ParentDebt=1808.896; Equity=13095.961
}
$prob = [ordered]@{A=[decimal]'0.65';B=[decimal]'0.15';C=[decimal]'0.15';D=[decimal]'0.05'}
# Segment order: Northeast, Southeast, Florida, Midwest, Texas, West.
$regions = @('NE','SE','FL','MW','TX','West')
$backlog9 = @(708,1845,3097,2082,988,1578)
$close9 = @(955,3903,5468,3347,2976,3326)
$q3closings = @(363,1305,1904,1197,989,1118)
$q3orders = @(316,1132,1823,1130,862,945)
$regionalPrice = @(1.26,.94,1.02,1.05,.79,1.18)
$regionalCost = @(.995,1.018,.965,.974,1.060,1.042)
$regionalCancel = @(-.03,.02,-.02,-.04,.04,.06)
$q4 = @{
    Communities=1080; Orders=5440; CashGross=.250; Sga=.102; Capex=30; DA=25; Tax=.245
    Wip=5210; Land=8030; Option=1230; OtherWC=1010; APRatio=.050; Customer=435; Accrued=1490
    Loans=596; Warehouse=.877; JV=145; Buybacks=350; Dividend=48; Debt=1800.472
}
$paths = @{
 A = @{
    Communities=@(1080,1035,1090,1140,1180,1210,1230,1245,1260,1275)
    Pace=@(24.0,18.9,24.0,27.0,27.7,28.35,28.6,28.8,28.95,29.2)
    ASP=@(552,535,567,596,620,641,660,678,695,710)
    Land=@(127,130,133,139,142,149,155,161,166,171)
    Build=@(273,273,283,293,302,311,321,332,344,353)
    LandYears=@(2.30,2.52,2.36,2.27,2.22,2.20,2.18,2.16,2.15,2.15)
    WipFactor=@(.50,.56,.49,.47,.46,.46,.46,.46,.46,.46)
    Options=@(.55,.55,.57,.59,.60,.61,.62,.62,.62,.62)
    Fixed=@(.76,.79,.81,.83,.85,.88,.91,.94,.96,.98)
    Rotate=@(0,.002,-.008,.003,-.003,.006)
 }
 B = @{
    Communities=@(1090,1065,1140,1240,1340,1400,1460,1515,1550,1570)
    Pace=@(24.2,18.5,25.0,29.0,30.7,31.3,31.6,31.9,32.0,32.25)
    ASP=@(552,537,573,610,640,662,680,699,713,725)
    Land=@(127,130,135,140,148,154,160,165,170,174)
    Build=@(273,273,284,294,305,316,328,337,346,354)
    LandYears=@(2.30,2.48,2.34,2.25,2.14,2.07,2.02,2.00,1.99,1.99)
    WipFactor=@(.50,.55,.48,.46,.45,.45,.44,.44,.44,.44)
    Options=@(.55,.56,.59,.62,.65,.67,.68,.69,.70,.70)
    Fixed=@(.77,.80,.82,.84,.86,.88,.90,.91,.93,.95)
    Rotate=@(-.004,.015,.007,-.003,-.022,.007)
 }
 C = @{
    Communities=@(1060,980,970,985,1000,1000,995,990,985,980)
    Pace=@(24.0,19.4,23.0,24.8,25.4,25.2,25.1,25.2,25.4,25.5)
    ASP=@(550,526,551,571,590,606,621,635,649,660)
    Land=@(127,130,134,139,146,153,158,162,167,171)
    Build=@(273,273,279,289,299,309,318,326,334,341)
    LandYears=@(2.33,2.55,2.41,2.28,2.21,2.18,2.17,2.18,2.18,2.18)
    WipFactor=@(.51,.57,.51,.49,.49,.49,.49,.49,.49,.49)
    Options=@(.55,.54,.53,.53,.54,.54,.54,.54,.54,.54)
    Fixed=@(.77,.80,.82,.84,.86,.88,.90,.92,.94,.96)
    Rotate=@(.019,.002,-.014,.012,-.009,-.010)
 }
}
# Each range is one isolated assumption. Price, cost and volume adjustments ramp through P5.
$ranges = [ordered]@{
    Price=@(-.065,.055); Build=@(-.055,.060); Land=@(-.085,.10); Volume=@(-.14,.11)
    G=@(.015,.0325); Rmoat=@(.105,.15); LandYears=@(-.42,.46); Wip=@(-.075,.09)
    FixedSGA=@(-.13,.16); MortgageYield=@(.030,.0395); Tax=@(.235,.264)
    BorrowCost=@(.048,.073); MinCash=@(250,850); FixedCapex=@(.0052,.0081); DandA=@(.0048,.0064)
    BuybacksQ4=@(230,420); Q4Closings=@(7000,7500); Q4Price=@(550,560)
    CyclePace=@(-.14,.095); NOL=@(0,46.094); RecoveryLand=@(.34,.49); RecoveryWip=@(.50,.68)
}
$moneyFlow=@('Units','Orders','GrossOrders','Home','LandCost','BuildCost','Warranty','Site','HomeSga','AncRev','AncCost','LoanCount','Principal','MortRev','Title','Insurance','FinanceCost','WarehouseCost','JVProfit','Capex','DA')
$stocks=@('Wip','Land','Option','OtherWC','AP','Customer','Accrued','Loans','WarehouseDebt','JV','Backlog')

function Sum-Decimal($items) {
    [decimal]$sum=0
    foreach($item in $items) { $sum += [decimal]$item }
    $sum
}

function Get-Fiscal($id,$p,$last,$a) {
    $s=$paths[$id]; $j=$p-1
    $f=@{ Seg=@(); BacklogVec=@() }
    foreach($key in $moneyFlow) { $f[$key]=[decimal]0 }
    [decimal]$ramp=[decimal]$p/5
    if($ramp -gt 1) { $ramp=1 }
    if($p -eq 0) {
        [decimal]$communities=$q4.Communities; [decimal]$asp=$a.Q4Price
        [decimal]$grossPace=[decimal]$q4.Orders/([decimal]$communities*[decimal]'.84')
        [decimal]$cancelBase='.16'; [decimal]$siteRate='.012'
    } else {
        [decimal]$communities=$s.Communities[$j]; [decimal]$asp=[decimal]$s.ASP[$j]*(1+$a.Price*$ramp)
        [decimal]$cancelBase='.15'
        if($p -eq 2){$cancelBase='.21'}
        if($p -eq 3){$cancelBase='.17'}
        [decimal]$grossPace=[decimal]$s.Pace[$j]*(1+$a.Volume*$ramp)/ (1-$cancelBase)
        [decimal]$siteRate='.011'
        if($p -eq 2){$siteRate='.021'}
        if($p -eq 3){$siteRate='.015'}
        if($id -eq 'C' -and $p -ge 4){$siteRate='.014'}
    }
    if($p -eq 2){$grossPace*=1+$a.CyclePace}
    $f.Communities=$communities
    [decimal]$basePriceWeight=0
    foreach($i in 0..5){$basePriceWeight += [decimal]$regionalPrice[$i]*[decimal]$q3closings[$i]/6876}
    foreach($i in 0..5) {
        [decimal]$closeweight=[decimal]$q3closings[$i]/6876
        [decimal]$communityweight=[decimal]$q3orders[$i]/6208
        if($p -gt 0){$communityweight += [decimal]$s.Rotate[$i]*$ramp}
        $siteCommunities=$communities*$communityweight
        $gross=$siteCommunities*$grossPace
        $c=$cancelBase+[decimal]$regionalCancel[$i]
        $orders=$gross*(1-$c)
        if($p -eq 0){
            $units=$a.Q4Closings*$closeweight
            $orderingStock=[decimal]$backlog9[$i]+$orders-$units
        } else {
            [decimal]$oldConvert='.90'; [decimal]$newConvert='.68'
            if($p -eq 1){$oldConvert='.86';$newConvert='.64'}
            if($p -eq 2){$oldConvert='.86';$newConvert='.64'}
            $units=[decimal]$last.BacklogVec[$i]*$oldConvert+$orders*$newConvert
            $orderingStock=[decimal]$last.BacklogVec[$i]+$orders-$units
        }
        $price=$asp*[decimal]$regionalPrice[$i]/$basePriceWeight
        $rev=$units*$price/1000
        if($p -eq 0) {
            $land=$rev*[decimal]'.229'; $build=$rev*(1-[decimal]$q4.CashGross-[decimal]'.241'-$siteRate)
            $sga=$rev*[decimal]$q4.Sga
        } else {
            $mix=[decimal]$regionalPrice[$i]/$basePriceWeight*[decimal]$regionalCost[$i]
            $land=$units*[decimal]$s.Land[$j]*$mix*(1+$a.Land*$ramp)/1000
            $build=$units*[decimal]$s.Build[$j]*$mix*(1+$a.Build*$ramp)/1000
            $sga=$rev*[decimal]'.051'+$siteCommunities*[decimal]$s.Fixed[$j]*(1+$a.FixedSGA*$ramp)+[decimal]180*$communityweight
        }
        $f.Seg+=,[pscustomobject]@{
            Region=$regions[$i]; Communities=$siteCommunities; GrossOrders=$gross; NetOrders=$orders
            Backlog=$orderingStock; Closings=$units; ASP=$price; Revenue=$rev
            LandCost=$land; BuildCost=$build; Warranty=$rev*[decimal]'.012'; SiteCost=$rev*$siteRate; SGandA=$sga
        }
        $f.BacklogVec+= $orderingStock
        $f.Units+=$units; $f.Orders+=$orders; $f.GrossOrders+=$gross; $f.Home+=$rev
        $f.LandCost+=$land; $f.BuildCost+=$build; $f.Warranty+=$rev*[decimal]'.012'; $f.Site+=$rev*$siteRate; $f.HomeSga+=$sga
    }
    $f.Backlog=Sum-Decimal $f.BacklogVec
    $f.AncRev=$f.Home*[decimal]'.0100'; $f.AncCost=$f.AncRev*[decimal]'.92'
    [decimal]$capture='.845'
    if($id -eq 'C' -and $p -ge 3){$capture='.81'}
    $f.LoanCount=$f.Units*[decimal]'.770' * $capture
    $f.Principal=$f.LoanCount * ($f.Home*1000/$f.Units) * [decimal]'.780'/1000
    [decimal]$yield=$a.MortgageYield
    if($p -eq 0){$yield='.0350'}
    if($id -eq 'C' -and $p -ge 3){$yield-=[decimal]'.0010'}
    $f.MortRev=$f.Principal*$yield
    $f.Title=$f.Units*[decimal]'.92'*[decimal]'.00365'*(1+[decimal]'.015'*$p)
    $f.Insurance=$f.Units*[decimal]'.43'*[decimal]'.00185'*(1+[decimal]'.02'*$p)
    $f.WarehouseCost=$f.Principal*[decimal]'.085'*[decimal]'.88'*[decimal]'.056'
    $f.FinanceCost=$f.Principal*[decimal]'.0167'+($f.Title+$f.Insurance)*[decimal]'.52'+$f.WarehouseCost
    $f.JVProfit=$f.Home*[decimal]'.00030'
    if($p -eq 0){
        foreach($key in @('Wip','Land','Option','OtherWC','Customer','Accrued','Loans','JV','Capex','DA')){$f[$key]=[decimal]$q4[$key]}
        $f.AP=[decimal]690; $f.WarehouseDebt=$f.Loans*[decimal]$q4.Warehouse
    } else {
        $cost=$f.BuildCost+$f.LandCost+$f.Site+$f.Warranty
        $f.Wip=$cost*([decimal]$s.WipFactor[$j]+$a.Wip*$ramp)
        $f.Land=$f.LandCost*([decimal]$s.LandYears[$j]+$a.LandYears*$ramp)
        $f.Option=$f.LandCost*[decimal]$s.Options[$j]*[decimal]'.585'
        $f.OtherWC=([decimal]500+$f.Home*[decimal]'.031')
        $f.AP=$cost*[decimal]'.060'
        $f.Customer=$f.Backlog*($f.Home/$f.Units)*[decimal]'.080'
        $f.Accrued=[decimal]500+$f.Home*[decimal]'.0585'
        $f.Loans=$f.Principal*[decimal]'.0735'
        $f.WarehouseDebt=$f.Loans*[decimal]'.88'
        $f.JV=[decimal]75+$f.Home*[decimal]'.0043'
        $f.Capex=$f.Home*$a.FixedCapex+[decimal]'.035' * $communities
        $f.DA=$f.Home*$a.DandA+[decimal]'.012' * $communities
    }
    $f
}

function Get-WC($f) {
    $f.Wip+$f.Land+$f.Option+$f.OtherWC+$f.Loans-$f.WarehouseDebt-$f.AP-$f.Customer-$f.Accrued
}

function Get-Income($f) {
    $f.Home+$f.AncRev+$f.MortRev+$f.Title+$f.Insurance-$f.LandCost-$f.BuildCost-$f.Warranty-$f.Site-$f.HomeSga-$f.AncCost-$f.FinanceCost+$f.JVProfit
}

function Get-Opening($a) {
    $cut=[datetime]'2026-12-04'
    $qStart=[datetime]'2026-09-30'
    $qEnd=[datetime]'2026-12-31'
    $elapsed=[decimal]($cut-$qStart).Days/[decimal]($qEnd-$qStart).Days
    $q=Get-Fiscal 'A' 0 $null $a
    $b=@{
        Wip=([decimal]$sep.Wip-[decimal]$sep.CapInterest*[decimal]'.4')
        Land=([decimal]$sep.Land-[decimal]$sep.CapInterest*[decimal]'.6')
        Option=[decimal]$sep.Option
        OtherWC=([decimal]$sep.Other-[decimal]$sep.Option-[decimal]$sep.PPandE+[decimal]$sep.Restricted)
        AP=[decimal]$sep.AP; Customer=[decimal]$sep.Deposits; Accrued=[decimal]$sep.Accrued
        Loans=[decimal]$sep.Loans; WarehouseDebt=[decimal]$sep.Warehouse; JV=[decimal]$sep.JV
        Backlog=[decimal]10298
        PPandE=([decimal]$sep.PPandE+[decimal]$sep.Intangibles)
        Goodwill=[decimal]$sep.Goodwill
        Deferred=([decimal]$sep.DTA-[decimal]$sep.DTL)
    }
    $startWC=Get-WC $b
    $qWC=(Get-WC $q)-$startWC
    $qNet=((Get-Income $q)-[decimal]$sep.ParentDebt*$a.BorrowCost/4)*(1-[decimal]$q4.Tax)
    $qDebt=[decimal]$q4.Debt-[decimal]$sep.ParentDebt
    $qCashGenerated=($qNet+$q.DA-$q.Capex-$qWC-($q.JV-$b.JV)+$qDebt)
    $movedCash=($qCashGenerated-$a.BuybacksQ4-[decimal]$q4.Dividend)*$elapsed
    foreach($key in $stocks){$b[$key] += ($q[$key]-$b[$key])*$elapsed}
    $b.PPandE+=($q.Capex-$q.DA)*$elapsed
    $b.Debt=[decimal]$sep.ParentDebt+$qDebt*$elapsed
    $b.Cash=$a.MinCash; $b.Unrestricted=[decimal]$sep.Cash+$movedCash
    $b.Excess=[math]::Max([decimal]0,($b.Unrestricted-$a.MinCash))
    $b.IC=$a.MinCash+(Get-WC $b)+$b.JV+$b.PPandE+$b.Goodwill+$b.Deferred
    $sepIC=[decimal]$sep.Equity+[decimal]$sep.ParentDebt-([decimal]$sep.Cash-$a.MinCash)-[decimal]$sep.CapInterest
    $b.L=[decimal]$sep.ParentDebt/$sepIC
    $b.SepIC=$sepIC; $b.Equity=$b.IC-$b.Debt; $b.Q4=$q; $b.Q4Net=$qNet; $b.Q4WC=$qWC
    $b.Q4OperatingCash=$qCashGenerated; $b.Elapsed=$elapsed; $b.CashMoved=$movedCash
    $b
}

function Invoke-Outcome($id,$a,$start,[decimal]$discount,[bool]$noBorrow,[bool]$hold) {
    $L=$start.L
    if($noBorrow){$L=[decimal]0}
    $q=$start.Q4
    $lastFiscal=$q
    $opening=$start
    $rows=@(); $regional=@()
    $v=[datetime]'2026-12-04'
    [decimal]$df=1; [decimal]$pv=0
    foreach($p in 1..10) {
        $end=$v.AddYears($p)
        $prev=$end.AddYears(-1)
        $priorDec=[datetime]::new($end.Year-1,12,31)
        $currentDec=[datetime]::new($end.Year,12,31)
        [decimal]$left=[decimal]($priorDec-$prev).Days/([decimal]($priorDec.AddYears(-1)-$priorDec).Days * -1)
        if($p -eq 1){$left=1-$start.Elapsed}
        [decimal]$right=[decimal]($end-$priorDec).Days / [decimal]($currentDec-$priorDec).Days
        $fy=Get-Fiscal $id $p $lastFiscal $a
        $f=@{Period=$p; Date=$end.ToString('yyyy-MM-dd')}
        foreach($key in $moneyFlow){$f[$key]=$fy[$key]*$right+$lastFiscal[$key]*$left}
        foreach($key in $stocks){$f[$key]=$fy[$key]*$right+$lastFiscal[$key]*(1-$right)}
        $f.Communities=$fy.Communities*$right+$lastFiscal.Communities*(1-$right)
        $f.Revenue=$f.Home+$f.AncRev+$f.MortRev+$f.Title+$f.Insurance
        $f.EBIT=Get-Income $f
        # The fixed-ratio sensitivity anchors P5 composition, with P6-P10 revenue unchanged.
        if($p -gt 5 -and $hold){
            $base=$rows[4]
            [decimal]$scale=$f.Revenue/$base.Revenue
            foreach($key in @('Wip','Land','Option','OtherWC','Loans','WarehouseDebt','AP','Customer','Accrued','Capex','DA')){$f[$key]=[decimal]$base[$key]*$scale}
            $f.EBIT=[decimal]$base.EBIT*$scale
        }
        $f.Margin=$f.EBIT/$f.Revenue
        $f.ASP=$f.Home*1000/$f.Units
        $f.WC=Get-WC $f
        $f.NOLUsed=$a.NOL*[decimal]0.125
        if($p -gt 5){$f.NOLUsed=$a.NOL*[decimal]0.075}
        $f.Deferred=$opening.Deferred-$f.NOLUsed
        $f.WCUse=$f.WC-(Get-WC $opening)+$f.Deferred-$opening.Deferred
        $f.OtherInvestment=$f.JV-$opening.JV
        $f.NetInvestment=$f.Capex-$f.DA+$f.WCUse+$f.OtherInvestment
        $f.Borrowing=$L*$f.NetInvestment
        $f.Debt=$opening.Debt+$f.Borrowing
        $f.Interest=$opening.Debt*$a.BorrowCost
        $f.Pretax=$f.EBIT-$f.Interest
        $f.Tax=$f.Pretax*$a.Tax
        $f.CashTax=$f.Tax-$f.NOLUsed
        $f.NetIncome=$f.Pretax-$f.Tax
        $f.OwnerCF=$f.NetIncome-$f.NetInvestment+$f.Borrowing
        $f.Cash=$a.MinCash; $f.Goodwill=$opening.Goodwill
        $f.PPandE=$opening.PPandE+$f.Capex-$f.DA
        $f.OpAssets=$f.Cash+$f.Wip+$f.Land+$f.Option+$f.OtherWC+$f.Loans+$f.JV+$f.PPandE+$f.Goodwill
        $f.OpLiabilities=$f.AP+$f.Customer+$f.Accrued+$f.WarehouseDebt-$f.Deferred
        $f.Equity=$opening.Equity+$f.NetIncome-$f.OwnerCF
        $f.BalanceCheck=$f.OpAssets-$f.OpLiabilities-$f.Debt-$f.Equity
        if([math]::Abs($f.BalanceCheck) -gt [decimal]'.000001'){throw "$id P$p balance error $($f.BalanceCheck)"}
        $df=$df*(1+$discount)
        $f.PV=$f.OwnerCF/$df
        $pv+=$f.PV
        foreach($k in 0..5){
            $x=$lastFiscal.Seg[$k]; $y=$fy.Seg[$k]
            $row=[ordered]@{ID=$id;Period=$p;Region=$y.Region}
            foreach($key in @('Communities','GrossOrders','NetOrders','Closings','Revenue','LandCost','BuildCost','Warranty','SiteCost','SGandA')){
                $weight=$left
                if($key -eq 'Communities'){$weight=1-$right}
                $row[$key]=$x.$key*$weight+$y.$key*$right
            }
            $row['Backlog']=$x.Backlog*(1-$right)+$y.Backlog*$right
            $row['ASP']=$row.Revenue*1000/$row.Closings
            $row['Contribution']=$row.Revenue-$row.LandCost-$row.BuildCost-$row.Warranty-$row.SiteCost-$row.SGandA
            $regional+=,[pscustomobject]$row
        }
        $rows+=,$f
        $lastFiscal=$fy; $opening=$f
    }
    $R=$discount
    if($id -in @('A','B')){$R=$a.Rmoat}
    $last=$rows[-1]
    $terminalEBIT=$last.EBIT*(1+$a.G)
    $nopat=$terminalEBIT*(1-$a.Tax)
    $terminalNI=($terminalEBIT-$last.Debt*$a.BorrowCost)*(1-$a.Tax)
    $terminalInvestment=$nopat*$a.G/$R
    $terminalCF=$terminalNI-$terminalInvestment+$L*$terminalInvestment
    $tv=$terminalCF/($discount-$a.G); $pvTerminal=$tv/$df
    $value=($pv+$pvTerminal+$start.Excess)/$a.CommonShares
    [pscustomobject]@{
        ID=$id; Price=[math]::Max([decimal]0,$value); Raw=$value; PVFlow=$pv; PVTerminal=$pvTerminal
        Excess=$start.Excess; Revenue5=$rows[4].Revenue; Revenue10=$last.Revenue
        TerminalRevenue=$last.Revenue*(1+$a.G); TerminalEBIT=$terminalEBIT; TerminalNI=$terminalNI
        TerminalNOPAT=$nopat; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$L*$terminalInvestment
        TerminalFCFE=$terminalCF; TerminalValue=$tv; R=$R; NopatReinvest=$a.G/$R; Rows=$rows; Segments=$regional
    }
}

function Invoke-Distress($a,[decimal]$discount){
    # P4 resolution. Conditional failure draws available revolver and adds rescue financing.
    $w=@{
        Cash=[decimal]175; Wip=[decimal]3950*$a.RecoveryWip; Land=[decimal]6300*$a.RecoveryLand
        LoanResidual=[decimal]35; Option=[decimal]310; Other=[decimal]400
        ParentDebt=[decimal]1809; Rescue=[decimal]1925; TradeAndDeposit=[decimal]900
        OtherClaims=[decimal]855; Administration=[decimal]305; ClosingCost=[decimal]170
    }
    $gross=$w.Cash+$w.Wip+$w.Land+$w.LoanResidual+$w.Option+$w.Other
    $claims=$w.ParentDebt+$w.Rescue+$w.TradeAndDeposit+$w.OtherClaims+$w.Administration+$w.ClosingCost
    [decimal]$d=1
    foreach($p in 1..4){$d*=1+$discount}
    $raw=($gross-$claims)/$d/$a.CommonShares
    [pscustomobject]@{ID='D';Price=[math]::Max([decimal]0,$raw);Raw=$raw;Gross=$gross;Claims=$claims;Waterfall=$w}
}

function Invoke-Model($a,[decimal]$rateShock=0,[bool]$noBorrow=$false,[bool]$hold=$false){
    $rate=$a.Treasury+$a.ERP+$rateShock
    $start=Get-Opening $a
    $cases=@(foreach($id in @('A','B','C')){ Invoke-Outcome $id $a $start $rate $noBorrow $hold })
    $cases+=Invoke-Distress $a $rate
    [decimal]$weighted=0
    foreach($case in $cases){$weighted+=$prob[$case.ID]*$case.Price}
    [pscustomobject]@{Rate=$rate;Start=$start;Cases=$cases;Weighted=$weighted}
}

if($Override){
    if(-not $inputs.Contains($Override)){throw "Unknown input $Override"}
    $inputs[$Override]=$Value
}
$base=Invoke-Model $inputs
if($Rank){
    $results=foreach($key in $ranges.Keys){
        $lo=@{}; $hi=@{}; foreach($inputName in $inputs.Keys) { $lo[$inputName]=$inputs[$inputName]; $hi[$inputName]=$inputs[$inputName] }
        $lo[$key]=[decimal]$ranges[$key][0]; $hi[$key]=[decimal]$ranges[$key][1]
        $down=(Invoke-Model $lo).Weighted; $up=(Invoke-Model $hi).Weighted
        [pscustomobject]@{Input=$key;Base=$inputs[$key];Low=$lo[$key];High=$hi[$key];LowValue=[decimal]::Round($down,4);HighValue=[decimal]::Round($up,4);Span=[decimal]::Round([math]::Abs($up-$down),4)}
    }
    $results | Sort-Object Span -Descending | Format-Table -AutoSize
    if($Export){$results | Sort-Object Span -Descending | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-ranked.csv')}
    return
}
$minus=Invoke-Model $inputs ([decimal]'-.01')
$plus=Invoke-Model $inputs ([decimal]'.01')
$no=Invoke-Model $inputs 0 $true
$held=Invoke-Model $inputs 0 $false $true
"Rate $($base.Rate) | Excess $($base.Start.Excess) | L $($base.Start.L) | Shares $($inputs.CommonShares) | Weighted $($base.Weighted)"
$base.Start.GetEnumerator() | Where-Object { $_.Key -ne 'Q4' } | Sort-Object Key | Format-Table -AutoSize
$metrics=@('ID','Price','Raw','PVFlow','PVTerminal','Excess','Revenue5','Revenue10','TerminalRevenue','TerminalEBIT','TerminalNI','TerminalNOPAT','TerminalInvestment','TerminalBorrowing','TerminalFCFE','TerminalValue','R','NopatReinvest','Gross','Claims')
$base.Cases | Select-Object $metrics | Format-List
$sens = foreach($idx in 0..3){
    [pscustomobject]@{
        ID=$base.Cases[$idx].ID; Minus100=$minus.Cases[$idx].Price; Plus100=$plus.Cases[$idx].Price
        NoNewBorrow=$no.Cases[$idx].Price; PreFadeP5=$held.Cases[$idx].Price
    }
}
$sens += [pscustomobject]@{ID='Weighted';Minus100=$minus.Weighted;Plus100=$plus.Weighted;NoNewBorrow=$no.Weighted;PreFadeP5=$held.Weighted}
$sens | Format-Table -AutoSize
if(-not $SummaryOnly -or $Export){
    $scalar=@('Period','Date','Communities','GrossOrders','Orders','Units','ASP','Backlog','Home','AncRev','LoanCount','Principal','MortRev','Title','Insurance','FinanceCost','WarehouseCost','LandCost','BuildCost','Warranty','Site','HomeSga','AncCost','JVProfit','Revenue','EBIT','Margin','Interest','Pretax','Tax','CashTax','NOLUsed','NetIncome','DA','Capex','WCUse','OtherInvestment','NetInvestment','Borrowing','OwnerCF','PV','Cash','Wip','Land','Option','OtherWC','Loans','JV','PPandE','Goodwill','WarehouseDebt','AP','Customer','Accrued','Deferred','WC','OpAssets','OpLiabilities','Debt','Equity','BalanceCheck')
    foreach($case in $base.Cases | Where-Object {$_.ID -ne 'D'}){
        $flow=foreach($item in $case.Rows){
            $row=[ordered]@{}
            foreach($key in $scalar){$row[$key]=$item[$key]}
            [pscustomobject]$row
        }
        if($Export){
            $flow | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-$($case.ID)-annual.csv")
            $case.Segments | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-$($case.ID)-segments.csv")
        }
        if(-not $SummaryOnly){
            "Outcome $($case.ID)"
            $flow | Select-Object Period,Units,ASP,Revenue,EBIT,NetIncome,WCUse,NetInvestment,OwnerCF,Debt,Equity | Format-Table -AutoSize
        }
    }
    if($Export){
        $sens | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
        $base.Cases | Select-Object $metrics | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-values.csv')
    }
}





