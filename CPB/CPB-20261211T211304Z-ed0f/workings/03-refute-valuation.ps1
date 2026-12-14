[CmdletBinding()]
param([switch]$Export)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Read only the prior model's declared assumption vectors, not its functions or output.
$priorText = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$start = $priorText.IndexOf('$cases=[ordered]@{')
$finish = $priorText.IndexOf('$ranges=[ordered]@{')
if ($start -lt 0 -or $finish -le $start) { throw 'Missing driver declarations' }
. ([scriptblock]::Create($priorText.Substring($start,$finish-$start)))
# Independent source transcriptions. Dollar figures are millions.
$history = @{
    Meals = @(6041,1699,1681,1746,1265,205); Snacks = @(3703,978,883,897,684,166)
    Capex = @(361,127,100,107); DA = @(413,99,102,100)
}
$shareCount = [decimal]298.971614 + [decimal]1 + [decimal]6
$discountRate = [decimal]'.0493' + [decimal]'.0462'
$growthRate = [decimal]'.0225'
$datedPayments = @{ Dividend = 77; Minority = 357; HybridFace = 300 }
$openingCash = [decimal]103 + [decimal]100
$excess = [decimal]283 - $datedPayments.Dividend - $openingCash
$initialDebt=[decimal]648+6432
$startingEquity = [decimal]3869 + (140-3) - $excess
$initialMinority = [decimal]309
$operatingWC = [decimal]804+1631+126-1544-(812-137)-17
$startingNetLong = [decimal]538-604-1398
$startingPlant = [decimal]2828
$startingIntangible = [decimal]4187
$goodwill = [decimal]5313
$initialCapital = $openingCash+$operatingWC+$startingNetLong+$startingPlant+$startingIntangible+$goodwill
$debtShare=$initialDebt/$initialCapital
$caseWeight = @{ A = [decimal]'.55'; B = [decimal]'.20'; C = [decimal]'.20'; D = [decimal]'.05' }
$testCovenant = [decimal]'3.25'

function Percent([decimal]$x) { $x / [decimal]100 }
function AssertNear([decimal]$a,[decimal]$b,[decimal]$tol,[string]$description) {
    if ($a-$b -gt $tol -or $b-$a -gt $tol) { throw "$description : $a vs $b" }
}
function YearOneAmounts([decimal[]]$base,[decimal[]]$next,[decimal[]]$prior) {
    $left = ($base[0]-$prior[3])*(1-($prior[2]*40/[decimal]91)/($prior[0]-$prior[1]))
    $right = $next[0]*($prior[1]+$prior[2]*41/[decimal]91)/$prior[0]
    @{
        Left=$left; Right=$right; Revenue=$left+$right
        Cost=($left*$base[1]+$right*$next[1])/[decimal]100
        Selling=($left*$base[2]+$right*$next[2])/[decimal]100
        WholeFY27=($prior[3]-$prior[4]-$prior[5])+($base[0]-$prior[3])*(1-($base[1]+$base[2])/[decimal]100)
    }
}
function YearOneInvest([decimal[]]$fiscal,[decimal[]]$history) {
    ($fiscal[0]-$history[3])*(1-$history[2]*40/([decimal]91*($history[0]-$history[1])))+
    $fiscal[1]*($history[1]+$history[2]*41/[decimal]91)/$history[0]
}
function Get-Operation($case,[string]$id,[bool]$removeMoat,[bool]$prefade) {
    $a=YearOneAmounts $case.FY27Meals $case.FY28Meals $history.Meals
    $b=YearOneAmounts $case.FY27Snacks $case.FY28Snacks $history.Snacks
    $labels=@('Core','Cooking','Premium','SnackCore','Salty')
    $productSales=@(
        ($a.Revenue*[decimal]'.68'), ($a.Revenue*[decimal]'.15'), ($a.Revenue*[decimal]'.17'),
        ($b.Revenue*[decimal]'.66'), ($b.Revenue*[decimal]'.34')
    )
    $volume=@([decimal]1,[decimal]1,[decimal]1,[decimal]1,[decimal]1)
    $price=@([decimal]1,[decimal]1)
    $prevWC=$operatingWC
    $previousSales=[decimal]9744
    $fiscalDays=[decimal]([datetime]'2027-08-01' - [datetime]'2026-12-11').Days
    $list=[System.Collections.Generic.List[object]]::new()
    $explicitReturn=$discountRate
    if ($id -ne 'C' -and -not $removeMoat) { $explicitReturn=[decimal]'.11' }
    for ($year=1; $year -le 10; $year++) {
        $i=$year-1
        $program=[decimal]$case.CashProgram[$i]
        if ($year -eq 1) {
            $m=$a.Revenue; $s=$b.Revenue; $mc=$a.Cost; $sc=$b.Cost
            $ms=$a.Selling; $ss=$b.Selling
            $corporate=([decimal]$case.Corporate[0]*$fiscalDays+[decimal]$case.Corporate[1]*(365-$fiscalDays))/365
            $da=YearOneInvest $case.FiscalDA $history.DA
            $capex=YearOneInvest $case.FiscalCapex $history.Capex
        } else {
            $j=$year-2
            for ($k=0;$k -lt 5;$k++) {
                $label=$labels[$k]
                $volume[$k] *= (1+(Percent $case[$label+'Door'][$j]))*(1+(Percent $case[$label+'Velocity'][$j]))
            }
            $price[0]*=1+(Percent $case.MealPrice[$j])
            $price[1]*=1+(Percent $case.SnackPrice[$j])
            $m=($productSales[0]*$volume[0]+$productSales[1]*$volume[1]+$productSales[2]*$volume[2])*$price[0]
            $s=($productSales[3]*$volume[3]+$productSales[4]*$volume[4])*$price[1]
            $fixedM=[decimal]500 + [decimal]'9.5' * $j
            $fixedS=[decimal]315 + [decimal]'5.04' * $j
            if ($id -eq 'B') { $fixedM += 17*$j }
            if ($id -eq 'C') { $fixedM -= 3*$j; $fixedS -= 4*$j }
            $mc=$m*(Percent $case.MealUnitCost[$j])+$fixedM
            $sc=$s*(Percent $case.SnackUnitCost[$j])+$fixedS
            $ms=$m*(Percent $case.MealSelling[$j])
            $ss=$s*(Percent $case.SnackSelling[$j])
            $corporate=[decimal]$case.Corporate[1]+[decimal]'2.8'*$j
            $da=($m+$s)*(Percent $case.DA[$i])
            $capex=($m+$s)*(Percent $case.Capex[$i])
        }
        $sales=$m+$s
        $ebit=$sales-$mc-$sc-$ms-$ss-$corporate-$program
        $phase=[decimal]$i/7
        if ($phase -gt 1) { $phase=[decimal]1 }
        # Net current operating assets = net trade and accrual ratios, in sales and COGS.
        $inventoryGap=[decimal]'.015' - [decimal]'.012' * $phase
        if ($id -eq 'B') { $inventoryGap += [decimal]'.009' * $phase }
        $wc=$sales*([decimal]'.02525'-[decimal]'.002'*$phase)+($mc+$sc)*$inventoryGap
        $taxRate=[decimal]'.245'
        if ($year -le 2) { $taxRate=[decimal]'.235' }
        $routes=[decimal]$case.Routes[$i]
        if ($year -eq 5) {
            $holdAt=@{ EBIT=$ebit/$sales; DA=$da/$sales; Capex=$capex/$sales; WC=$wc/$sales; Routes=$routes/$sales }
        }
        if ($year -gt 5) {
            if ($prefade) {
                $ebit=$holdAt.EBIT*$sales
                $da=$holdAt.DA*$sales
                $capex=$holdAt.Capex*$sales
                $wc=$holdAt.WC*$sales
                $routes=$holdAt.Routes*$sales
            } else {
                $bridgeWeight=[decimal]($year-5)/5
                $targetNet=$growthRate/$explicitReturn*$ebit*(1-$taxRate)
                $steadyCapex=$targetNet+$da-$wc+$prevWC-$routes
                $capex+=$bridgeWeight*($steadyCapex-$capex)
            }
        }
        $coupon=Percent $case.Coupon[$i]
        if ($id -ne 'C' -and $year -ge 3) { $coupon += [decimal]'.002' }
        $hybrid=[decimal]'.085'
        if ($year -ge 6) { $hybrid=[decimal]'.0875' }
        $minorityProfit=[decimal]0
        if ($year -le 4) { $minorityProfit=[decimal]$case.Minority[$i] }
        $settlement=[decimal]0
        if ($year -eq 4) { $settlement=[decimal]$datedPayments.Minority }
        $lenderProxy=$ebit+$da+$program+$sales*[decimal]'.0059'
        $list.Add([pscustomobject][ordered]@{
            P=$year; Sales=$sales; Meal=$m; Snack=$s; SalesGrowth=$sales/$previousSales-1
            EBIT=$ebit; Margin=$ebit/$sales; DA=$da; Capex=$capex; Working=$wc
            WCI=$wc-$prevWC; Routes=$routes; CashProgram=$program; MinorityProfit=$minorityProfit
            Buyout=$settlement; Rate=$coupon; HybridRate=$hybrid; TaxRate=$taxRate; LoanEBITDA=$lenderProxy
        })
        $previousSales=$sales
        $prevWC=$wc
    }
    @{
        Periods=$list; HoldAt=$holdAt
        Fy27Sales=[decimal]$case.FY27Meals[0]+[decimal]$case.FY27Snacks[0]
        Fy27Clean=$a.WholeFY27+$b.WholeFY27-$case.Corporate[0]; StubLeft=$a.Left+$b.Left; StubRight=$a.Right+$b.Right
    }
}
function Get-Value([string]$id,[decimal]$rate,[bool]$removeMoat,[bool]$separateMinority,[bool]$requireCoverage,[string]$sensitivity='Base') {
    if ($id -eq 'D') {
        $raw=([decimal]720*[decimal]'6.5'+100-7080-300-160)
        $factor=[decimal]1
        for ($t=1;$t -le 3;$t++) { $factor*=1+$rate }
        return [pscustomobject]@{ ID=$id; Raw=$raw/($factor*$shareCount); Value=[decimal]0; Shortfall=$raw }
    }
    $s=$cases[$id]
    $op=Get-Operation $s $id $removeMoat ($sensitivity -eq 'Hold')
    $loanShare=$debtShare
    if ($sensitivity -eq 'NoBorrow') { $loanShare=[decimal]0 }
    $plant=$startingPlant
    $intangible=$startingIntangible
    $other=$startingNetLong
    $minority=$initialMinority
    $equity=$startingEquity
    $debt=$initialDebt
    $factor=[decimal]1
    $pv=[decimal]0
    $rows=[System.Collections.Generic.List[object]]::new()
    $termCoupon=Percent $s.Coupon[10]
    if ($id -ne 'C') { $termCoupon += [decimal]'.002' }
    $last=$op.Periods[9]
    foreach ($line in $op.Periods) {
        $year=$line.P
        $interest=$debt*$line.Rate+[decimal]$datedPayments.HybridFace*($line.HybridRate-$line.Rate)
        $credit=[decimal]0
        if ($year -le 2) { $credit=1 }
        $tax=($line.EBIT-$interest)*$line.TaxRate-$credit
        $income=$line.EBIT-$interest-$tax-$line.MinorityProfit
        $opInvestment=$line.Capex-$line.DA+$line.WCI+$line.Routes
        $investment=$opInvestment+$line.Buyout
        $financed=$investment
        if ($separateMinority) { $financed=$opInvestment }
        $borrowing=$financed*$loanShare
        $debtCeiling=$null
        if ($id -eq 'C' -and $requireCoverage) {
            # Close each period with debt the following year's operations can finance.
            # This is a conservative annual proxy, not a forecast of covenant certification.
            $nextHybrid=[decimal]'.0875'
            if ($year -lt 10) {
                $next=$op.Periods[$year]
                $nextEbitda=$next.LoanEBITDA
                $nextCoupon=$next.Rate
                $nextHybrid=$next.HybridRate
            } else {
                $nextEbitda=$last.LoanEBITDA*(1+$growthRate)
                $nextCoupon=$termCoupon
            }
            $hybridInterest=[decimal]$datedPayments.HybridFace*$nextHybrid
            $debtCeiling=[decimal]$datedPayments.HybridFace+($nextEbitda/$testCovenant-$hybridInterest)/$nextCoupon
            if ($debt+$borrowing -gt $debtCeiling) { $borrowing=$debtCeiling-$debt }
        }
        $fcfe=$income-$investment+$borrowing
        $charge=[decimal]41-[decimal]'1.5'*($year-1)
        if ($charge -lt 28) { $charge=28 }
        $plant+=$line.Capex-$line.DA+$charge
        $intangible-=$charge
        $other+=$line.Routes
        $openingDebt=$debt
        $debt+=$borrowing
        $equity+=$income-$fcfe
        if ($line.Buyout -gt 0) {
            $equity-=$line.Buyout-$minority
            $minority=0
        }
        $capital=$openingCash+$goodwill+$plant+$intangible+$other+$line.Working
        AssertNear $capital ($debt+$equity+$minority) ([decimal]'.000000001') "$id P$year balance"
        $factor*=1+$rate
        $discounted=$fcfe/$factor
        $pv+=$discounted
        $rows.Add([pscustomobject][ordered]@{
            P=$year; Meal=$line.Meal; Snack=$line.Snack; Sales=$line.Sales; EBIT=$line.EBIT
            LoanCoverage=$line.LoanEBITDA/$interest; CoverageCeiling=$debtCeiling
            Interest=$interest; CashTax=$tax; NI=$income; DA=$line.DA; Capex=$line.Capex
            WCI=$line.WCI; OtherInvestment=$line.Routes; Buyout=$line.Buyout
            Investment=$investment; NetBorrow=$borrowing; FCFE=$fcfe; PV=$discounted
            WC=$line.Working; Plant=$plant; Intangible=$intangible; NetOther=$other; Capital=$capital
            OpeningDebt=$openingDebt; Debt=$debt; Equity=$equity; NCI=$minority
        })
    }
    $return=$rate
    if (-not $removeMoat -and $id -ne 'C') { $return=[decimal]'.11' }
    $termEBIT=$last.EBIT*(1+$growthRate)
    $termInterest=$debt*$termCoupon+[decimal]$datedPayments.HybridFace*([decimal]'.0875'-$termCoupon)
    $termNOPAT=$termEBIT*[decimal]'.755'
    $termNI=($termEBIT-$termInterest)*[decimal]'.755'
    $normalNet=$termNOPAT*$growthRate/$return
    $termInvest=$normalNet
    if ($sensitivity -eq 'Hold') {
        $fixed=$op.HoldAt
        $termSales=$last.Sales*(1+$growthRate)
        $termInvest=$termSales*($fixed.Capex-$fixed.DA+$fixed.Routes)+$last.Sales*$growthRate*$fixed.WC
    } else {
        AssertNear ($termInvest*$return) ($termNOPAT*$growthRate) ([decimal]'.000000001') "$id terminal reinvestment"
    }
    $perpetualBorrow=$termInvest*$loanShare
    $termOwner=$termNI-$termInvest+$perpetualBorrow
    $termValue=$termOwner/($rate-$growthRate)
    $raw=($pv+$termValue/$factor+$excess)/$shareCount
    $value=$raw
    if ($value -lt 0) { $value=0 }
    [pscustomobject]@{
        ID=$id; Value=$value; Raw=$raw; FY27Sales=$op.Fy27Sales; FY27Clean=$op.Fy27Clean
        StubLeft=$op.StubLeft; StubRight=$op.StubRight; PV=$pv; R=$return
        TermNI=$termNI; TermNOPAT=$termNOPAT; TermInvest=$termInvest; TermBorrow=$perpetualBorrow
        TermFCFE=$termOwner; Terminal=$termValue; TerminalPV=$termValue/$factor; Rows=$rows
    }
}
function Get-Weight($table,[bool]$round) {
    [decimal]$total=0
    foreach ($id in @('A','B','C','D')) {
        $value=$table[$id].Value
        if ($round) { $value=[decimal]::Round($value,2) }
        $total+=$value*$caseWeight[$id]
    }
    $total
}
$check=[decimal]1
for ($n=0;$n -lt 2;$n++) { $check *= [decimal]'1.1' }
AssertNear ([decimal]121/$check) 100 0 'Known PV'
AssertNear $initialCapital ($initialDebt+$startingEquity+$initialMinority) 0 'Opening balance'
AssertNear ($caseWeight.A+$caseWeight.B+$caseWeight.C+$caseWeight.D) 1 ([decimal]'.000000001') 'Probabilities'

$stages=@( @{ID='Checked';Moat=$false;Minority=$false;Coverage=$false},
           @{ID='F1';Moat=$true;Minority=$false;Coverage=$false},
           @{ID='F2';Moat=$true;Minority=$true;Coverage=$false},
           @{ID='F3';Moat=$true;Minority=$true;Coverage=$true} )
$sequence=[ordered]@{}
foreach ($stage in $stages) {
    $table=[ordered]@{}
    foreach ($id in @('A','B','C','D')) { $table[$id]=Get-Value $id $discountRate $stage.Moat $stage.Minority $stage.Coverage }
    $sequence[$stage.ID]=$table
    [pscustomobject]@{
        Stage=$stage.ID; A=$table.A.Value; B=$table.B.Value; C=$table.C.Value
        D=$table.D.Value; Weighted=(Get-Weight $table $false); FromPrinted=(Get-Weight $table $true)
    } | Format-List
}
$original=$sequence.Checked
$final=$sequence.F3
foreach ($id in @('A','B','C','D')) {
    $ordinary=$final[$id]
    $minus=Get-Value $id ($discountRate-[decimal]'.01') $true $true $true
    $plus=Get-Value $id ($discountRate+[decimal]'.01') $true $true $true
    $noBorrow=Get-Value $id $discountRate $true $true $true 'NoBorrow'
    $hold=Get-Value $id $discountRate $true $true $true 'Hold'
    '{0} {1:N2} {2:N2} {3:N2} {4:N2}' -f $id,$minus.Value,$plus.Value,$noBorrow.Value,$hold.Value
    if ($id -eq 'D') { continue }
    $original[$id] | Select-Object ID,PV,TermNOPAT,TermInvest,TermNI,TerminalPV,Raw | Format-List
    $ordinary | Select-Object ID,FY27Sales,FY27Clean,StubLeft,StubRight,R,PV,TermNOPAT,TermInvest,TermNI,TermBorrow,TermFCFE,TerminalPV,Raw | Format-List
    if ($Export) {
        $ordinary.Rows | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot ('03-refute-'+$id+'-schedule.csv'))
        $original[$id].Rows | Export-Csv -Encoding UTF8 -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot ('03-refute-'+$id+'-original.csv'))
    }
}

