param([switch]$Full)
$ErrorActionPreference = 'Stop'
# Source anchors from the FY26 10-K, quarterly results and transaction records, USD millions.
[decimal]$r = [decimal]'.0493' + [decimal]'.0441'
[decimal]$shares = '299.956460'
[decimal]$tax = '.24'
[decimal]$sbc = '.00575'
[decimal]$floor = 200
[decimal]$vie = 92
[decimal]$junior = 300
[decimal]$juniorCoupon = '.085'
[decimal]$covenant = '3.25'
[decimal]$augDebt = 7137
[decimal]$debtAtValuation = 7141
[decimal]$augCash = 394
[decimal]$augPlant = 2868
[decimal]$augSeller = 135
[decimal]$augNci = 304
[decimal]$swap = 26
[decimal]$sellerCash = [decimal]'113.58805792' + [decimal]'26.44967108'
[decimal]$leaseCap = 35
$base = @(
    @(2026,5928,3816,852,1181,405,403,394,413,361,56,21,-89,-3,-90,56,53,1,42),
    @(2025,6179,4074,1124,1487,602,602,602,434,426,57,26,-80,-14,-167,144,121,0,37),
    @(2024,5381,4255,1000,1454,567,567,567,411,517,99,-16,11,4,-128,29,34,-2617,55))
$target = [ordered]@{A='34.7841';B='24.2442';C='11.0829';D='21.3743';E='0';F='14.4163'}
$sourceSensitivities = @{
    A=@('40.71','30.29','31.31','36.85')
    B=@('28.03','21.32','22.21','25.12')
    C=@('12.42','10.00','11.08','11.01')
    D=@('24.77','18.76','19.31','20.82')
    F=@('16.55','12.74','12.96','12.32')
}
# Import only the declared driver data, excluding every calculation and schedule in stage 03.
$raw = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$inputStart = $raw.IndexOf('$cases = [ordered]@{')
$inputEnd = $raw.IndexOf('$keys =', $inputStart)
if ($inputStart -lt 0 -or $inputEnd -le $inputStart) { throw 'Driver input block missing' }
$inputText = $raw.Substring($inputStart,$inputEnd-$inputStart)
$inputExpression = $inputText.Substring($inputText.IndexOf('[ordered]@{')).Trim()
$parsed = [System.Management.Automation.Language.Parser]::ParseInput($inputExpression,[ref]$null,[ref]$null)
$literal = $parsed.EndBlock.Statements[0].PipelineElements[0].Expression
# SafeGetValue reads the table as literals without executing earlier-stage code.
$cases = $literal.Child.SafeGetValue()
$probs = [ordered]@{A='.25';B='.45';C='.20';D='.05';E='.03';F='.02'}
$columns = @('MV','MP','SV','SP','GM','GS','Mkt','Admin','RD','Cap','DA','WC','Transition','Other')
$nearCase = @{ GM='.293'; GS='.255'; Mkt='.094'; Admin='.05575'; RD='.0105'; Transition=70 }
$initialQuarter = [datetime]'2026-08-02'
$estimatedQuarter = [datetime]'2026-11-02'
$valuation = [datetime]'2026-11-30'
$nextFiscalEnd = [datetime]'2027-08-01'

function Assert-Close([decimal]$actual,[decimal]$expected,[string]$label) {
    if ([math]::Abs($actual-$expected) -gt [decimal]'.0000001') { throw "$label mismatch ($actual vs $expected)" }
}
[decimal]$known = '1.10'
Assert-Close (121/($known*$known)) 100 'Known decimal discount check'
[decimal]$probSum = 0
foreach ($p in $probs.Values) { $probSum += [decimal]$p }
Assert-Close $probSum 1 'probability sum'
foreach ($b in $base) {
    $wc = -($b[11]+$b[12]+$b[13]+$b[14])
    Write-Output ('Baseline FY{0}: sales {1}; EBIT {2}/{3}; NI {4}/{5}/{6}; DA {7}; cash capex {8}; SBC {9}; WC {10}; routes {11}; acquisition {12}; lease additions {13}' -f $b[0],($b[1]+$b[2]),$b[3],$b[4],$b[5],$b[6],$b[7],$b[8],$b[9],$b[10],$wc,($b[15]-$b[16]),$b[17],$b[18])
}
function Build-Drivers($case) {
    $data = @($case.Rows | ForEach-Object { ,([decimal[]]$_.Split(',')) })
    $expanded = @{}
    for ($j=1; $j -lt $data.Count; $j++) {
        $u = $data[$j-1]; $v = $data[$j]
        for ($year=[int]$u[0]; $year -le [int]$v[0]; $year++) {
            $fraction = ($year-$u[0])/($v[0]-$u[0])
            $d = @{}
            for ($k=0; $k -lt $columns.Length; $k++) { $d[$columns[$k]] = $u[$k+1]*(1-$fraction)+$v[$k+1]*$fraction }
            $expanded[$year] = $d
        }
    }
    $expanded
}
function PAndL([decimal]$m,[decimal]$s,$d,[decimal]$transition) {
    $rev = $m+$s
    $income = @{M=$m; S=$s; Rev=$rev; GM=($m*[decimal]$d.GM); GS=($s*[decimal]$d.GS); SBC=($rev*$sbc)
        Selling=($rev*[decimal]$d.Mkt); Admin=($rev*[decimal]$d.Admin); RD=($rev*[decimal]$d.RD)
        Corporate=($rev*[decimal]'.0017'); Transition=$transition}
    $income.EBIT = $income.GM+$income.GS-$income.Selling-$income.Admin-$income.SBC-$income.RD-$income.Corporate-$transition
    $income
}
function Target-Stub($p,[decimal]$targetMargin) {
    $changed = $p.Rev*$targetMargin-$p.Transition
    $p.Selling += $p.EBIT-$changed
    $p.EBIT = $changed
}
function Get-StartingInputs([int]$step) {
    [decimal]$elapsedDays = ($valuation-$initialQuarter).Days
    [decimal]$forwardDays = ($valuation.AddYears(1)-$nextFiscalEnd).Days
    [decimal]$q1Days = 91
    if ($step -ge 3) { $q1Days = ($estimatedQuarter-$initialQuarter).Days }
    $elapsed = $elapsedDays/364
    $forward = $forwardDays/364
    $q2 = ($elapsedDays-$q1Days)/91
    $nextQ2 = ($forwardDays-91)/91
    $fisc = PAndL ([decimal]5928*(1-[decimal]'.026'+[decimal]'.011')+12) ([decimal]3816*(1-[decimal]'.070'+[decimal]'.017')) $nearCase 70
    $q1Meals = 1665*(1-[decimal]'.028')
    $q1Snacks = 1012*(1-[decimal]'.075')
    $elapsedPnl = PAndL ($q1Meals+1650*$q2*$fisc.M/5928) ($q1Snacks+914*$q2*$fisc.S/3816) $nearCase (70*$elapsed)
    Target-Stub $elapsedPnl ([decimal]'.10')
    $stubCfo = 224+516*$q2+($elapsedPnl.EBIT+$elapsedPnl.Transition-383-282*$q2)*(1-$tax)-7-15
    $plantCash = 300*([decimal]127+100*$q2)/361
    $cashInUse = $floor+$vie
    $cash = $augCash+$stubCfo-$plantCash-$leaseCap*$elapsed-118-$shares*[decimal]'.25'-3
    $baseWC = 578+1612+136-1377-(860-110-135-106)
    $baseOther = 5321+4198+541-603-106-4-1393
    $swapFinance = [decimal]0
    if ($step -ge 1) { $swapFinance = $swap }
    $baseOther += $swapFinance
    $capital = $cashInUse+$baseWC+$augPlant+$baseOther
    $finance = $augDebt+3850+304+2+110+$swapFinance+135+118-($augCash-$cashInUse)
    Assert-Close $capital $finance 'August capital'
    $plant = $augPlant+$plantCash+$leaseCap*$elapsed-360*$elapsed
    $wc = $baseWC+140-217*$q2
    $other = $baseOther+3-40*$elapsed
    $openCommon = $cashInUse+$plant+$wc+$other-$debtAtValuation-110-$swapFinance-$augSeller-$augNci-2
    @{ Fisc=$fisc; Stub=$elapsedPnl; Elapsed=$elapsed; Forward=$forward; StubCFO=$stubCfo; Cap=$plantCash
        Q1=($q1Meals+$q1Snacks); Cash=$cash; InUse=$cashInUse; Excess=([math]::Max([decimal]0,($cash-$cashInUse)))
        Capital=$capital; L=($augDebt/$capital); Plant=$plant; WC=$wc; Other=$other; Common=$openCommon
        Accrual=(110+$swapFinance); MWeight=((1665+1650*$nextQ2)/5928); SWeight=((1012+914*$nextQ2)/3816)
        CapWeight=((127+100*$nextQ2)/361)}
}
function Get-Operations($case,$open,[bool]$freeze) {
    $drivers = Build-Drivers $case
    $d2 = $drivers[2]
    $fy28 = PAndL ($open.Fisc.M*(1+$d2.MV+$d2.MP)) ($open.Fisc.S*(1+$d2.SV+$d2.SP)) $d2 $d2.Transition
    $forward = PAndL ($fy28.M*$open.MWeight) ($fy28.S*$open.SWeight) $d2 ($d2.Transition*$open.Forward)
    Target-Stub $forward (($fy28.EBIT+$fy28.Transition)/$fy28.Rev-[decimal]'.007')
    $p1 = @{}
    foreach ($item in $open.Fisc.Keys) { $p1[$item] = $open.Fisc[$item]-$open.Stub[$item]+$forward[$item] }
    $p1.Cap = 300-$open.Cap+$fy28.Rev*$d2.Cap*$open.CapWeight+$leaseCap
    $p1.DA = 400*(1-$open.Elapsed)+$fy28.Rev*$d2.DA*$open.Forward
    $p1.WC = $d2.WC*$p1.Rev
    $p1.Other = $d2.Other
    $p1.ForwardSales = $forward.Rev
    $p1.ForwardEbit = $forward.EBIT
    $rows = @($p1)
    $m = $p1.M; $s = $p1.S
    for ($y=2; $y -le 10; $y++) {
        $d = $drivers[$y]
        $m *= 1+$d.MV+$d.MP
        $s *= 1+$d.SV+$d.SP
        $pnl = PAndL $m $s $d $d.Transition
        $ratio = $d
        if ($freeze -and $y -gt 5) {
            $old = $rows[4]
            foreach ($item in @('GM','GS','SBC','Selling','Admin','RD','Corporate','Transition','EBIT')) {
                $pnl[$item] = $old[$item]*$pnl.Rev/$old.Rev
            }
            $ratio = $drivers[5]
        }
        $pnl.Cap = $ratio.Cap*$pnl.Rev+$leaseCap
        $pnl.DA = $ratio.DA*$pnl.Rev
        $pnl.WC = $ratio.WC*$pnl.Rev
        $pnl.Other = $d.Other
        $rows += $pnl
    }
    ,$rows
}
function Credit-Ebitda($period,[int]$step) {
    $result = $period.EBIT+$period.Transition+$period.DA
    if ($step -ge 4) { $result += $period.SBC }
    $result
}
function Cash-Interest([decimal]$book,[decimal]$rate) {
    ($book-$junior)*$rate+$junior*$juniorCoupon
}
function Debt-Headroom([decimal]$ebitda,[decimal]$rate,[decimal]$book) {
    $junior+($ebitda/$covenant-$junior*$juniorCoupon)/$rate-$book
}
function Revalue([string]$id,[decimal]$rate,[int]$step,$open,[bool]$noBorrow,[bool]$freeze) {
    if ($id -eq 'E') {
        $gross = $open.Cash+[decimal]'.85'*578+[decimal]'.55'*1612+[decimal]'.25'*136+
            [decimal]'.55'*$open.Plant+[decimal]'.40'*(5321+4198)+[decimal]'.20'*(541-20)
        $claims = $debtAtValuation+$open.Accrual+$augSeller+1377+350
        $rawValue = ($gross-$claims)/(1+$rate)/$shares
        return @{Value=([math]::Max([decimal]0,$rawValue)); Raw=$rawValue; Gross=$gross; Claims=$claims}
    }
    $case = $cases[$id]
    $ops = Get-Operations $case $open $freeze
    $g = [decimal]$case.G
    $return = $rate
    if ($null -ne $case.R -and ($step -lt 5 -or $id -ne 'D')) { $return = [decimal]$case.R }
    $last = $ops[-1]
    $ebit11 = $last.EBIT*(1+$g)
    $ebitda11 = (Credit-Ebitda $last $step)*(1+$g)
    $sellerBook = $augSeller
    $cashPaid = [decimal]140
    if ($step -ge 2) { $cashPaid = $sellerCash }
    $nci = $augNci
    $book = $debtAtValuation
    $cash = $open.InUse
    $wc = $open.WC
    $plant = $open.Plant
    $other = $open.Other
    $equity = $open.Common
    $requiredCash = $floor/$ops[0].Rev
    [decimal]$discountFactor = 1
    [decimal]$pv = 0
    $schedule = @()
    $capped = $step -ge 4 -and $id -in @('C','F')
    for ($i=0; $i -lt 10; $i++) {
        $p = $ops[$i]; $y = $i+1
        $rateOnDebt = [decimal]$case.Rates[$i]
        $interest = Cash-Interest $book $rateOnDebt
        $sellerFraction = [decimal]0; $principal = [decimal]0
        if ($y -eq 1) { $sellerFraction = $cashPaid-$sellerBook; $principal = $sellerBook }
        $interestForCovenant = $interest
        if ($step -ge 4) { $interestForCovenant += $sellerFraction }
        $covenantEbitda = Credit-Ebitda $p $step
        $coverage = $covenantEbitda/$interestForCovenant
        $taxable = $p.EBIT-$interest
        if ($step -ge 2) { $taxable -= $sellerFraction }
        $taxExpense = [math]::Max([decimal]0,($taxable*$tax))
        if ($y -eq 2) { $taxExpense -= [math]::Min([decimal]2,$taxExpense) }
        $minor = [decimal]0
        if ($y -le $case.Buy) { $minor = [decimal]$case.Nci }
        if ($id -eq 'F' -and $y -ge 3) { $minor = 0 }
        if ($y -eq 1) { $minor = 17 }
        $netIncome = $p.EBIT-$interest-$sellerFraction-$taxExpense-$minor
        $newCash = $vie+$requiredCash*$p.Rev
        $wci = $p.WC-$wc+$newCash-$cash
        $invest = $p.Cap-$p.DA+$wci+$p.Other
        $flowDebt = $open.L*$invest
        if (($noBorrow -or $covenantEbitda-$covenant*$interestForCovenant -lt [decimal]'-.0000001') -and $flowDebt -gt 0) { $flowDebt = 0 }
        $capacityCorrection = [decimal]0
        if ($capped -and ($id -eq 'C' -or $y -ge 3)) {
            $nextEbitda = $ebitda11
            $nextRate = $rateOnDebt
            if ($y -lt 10) { $nextEbitda = Credit-Ebitda $ops[$i+1] $step; $nextRate = [decimal]$case.Rates[$i+1] }
            $capacityCorrection = [math]::Max([decimal]0,($flowDebt-(Debt-Headroom $nextEbitda $nextRate $book)))
            $flowDebt -= $capacityCorrection
        }
        $buy = [decimal]0; $released = [decimal]0
        if ($y -eq $case.Buy) { $buy = 584*[decimal]'.51'*[decimal]'1.20'; $released = $nci }
        $cashToOwners = $netIncome-$invest-$buy+$flowDebt-$principal
        $book += $flowDebt
        $sellerBook -= $principal
        $nci -= $released
        $amort = 40-[decimal]'1.5'*$i
        $plant += $p.Cap-$p.DA+$amort
        $other += $p.Other-$amort
        $cash = $newCash; $wc = $p.WC
        $equity += $netIncome-$cashToOwners-$buy+$released
        $ic = $plant+$other+$cash+$wc
        $sources = $book+$sellerBook+$nci+$equity+$open.Accrual+2
        Assert-Close $ic $sources "$id P$y capital"
        Assert-Close ($p.GM+$p.GS-$p.Selling-$p.Admin-$p.SBC-$p.RD-$p.Corporate-$p.Transition) $p.EBIT "$id P$y costs"
        Assert-Close ($p.M+$p.S) $p.Rev "$id P$y sales"
        $discountFactor *= 1+$rate
        $pv += $cashToOwners/$discountFactor
        $schedule += [pscustomobject]@{Y=$y; Meals=$p.M; Snacks=$p.S; Sales=$p.Rev; EBIT=$p.EBIT; NI=$netIncome; DA=$p.DA; Cap=$p.Cap
            WCInvest=$wci; Other=$p.Other; Invest=$invest; Buy=$buy; Seller=$principal; DebtFlow=$flowDebt; CashFlow=$cashToOwners
            Interest=($interest+$sellerFraction); Tax=$taxExpense; Minority=$minor; IC=$ic; Sources=$sources
            ClosingDebt=$book; Coverage=$coverage; Correction=$capacityCorrection; DF=$discountFactor }
    }
    $endRate = [decimal]$case.Rates[-1]
    $interest11 = Cash-Interest $book $endRate
    $nopat = $ebit11*(1-$tax)
    $ni11 = $nopat-$interest11*(1-$tax)
    $investment11 = ($g/$return)*$nopat
    $borrowing11 = [decimal]0
    if (!$noBorrow -and $ebitda11-$covenant*$interest11 -ge [decimal]'-.0000001') {
        $borrowing11 = $open.L*$investment11
        if ($capped) {
            $headroom = Debt-Headroom ($ebitda11*(1+$g)) $endRate $book
            $borrowing11 = [math]::Min($borrowing11,([math]::Max([decimal]0,$headroom)))
        }
    }
    $owner11 = $ni11-$investment11+$borrowing11
    $tv = $owner11/($rate-$g)
    $pvTV = $tv/$discountFactor
    $rawValue = ($pv+$pvTV+$open.Excess)/$shares
    @{Value=([math]::Max([decimal]0,$rawValue)); Raw=$rawValue; Rows=$schedule; R=$return; G=$g; NOPAT=$nopat; NI11=$ni11
        Invest=$investment11; Borrow=$borrowing11; Owner=$owner11; TV=$tv; PV=$pv; PVTV=$pvTV; Coverage11=($ebitda11/$interest11)
        Fwd=$ops[0].ForwardSales; FwdEBIT=$ops[0].ForwardEbit; Interest11=$interest11}
}
$prev = @{}
[decimal]$prevWeighted = 0
for ($step=0; $step -le 5; $step++) {
    $open = Get-StartingInputs $step
    [decimal]$weighted = 0
    Write-Output ('Opening {0}: r {1}, p {2}, cap {3}, L {4}, cash/excess {5:F4}/{6:F4}, stub CFO {7:F4}, elapsed sales/EBIT {8:F4}/{9:F4}, FY27 {10:F4}/{11:F4}, Q1 sale {12:F4}' -f $step,$r,$probSum,$open.Capital,$open.L,$open.Cash,$open.Excess,$open.StubCFO,$open.Stub.Rev,$open.Stub.EBIT,$open.Fisc.Rev,($open.Fisc.EBIT+$open.Fisc.Transition),$open.Q1)
    foreach ($id in $probs.Keys) {
        $v = Revalue $id $r $step $open $false $false
        if ($step -eq 0) { Assert-Close ([math]::Round($v.Value,4)) ([decimal]$target[$id]) "$id source model value" }
        $weighted += $v.Value*[decimal]$probs[$id]
        if ($step -eq 0 -or $v.Value -ne $prev[$id]) {
            Write-Output ('Change {0} {1}: {2:F8} -> {3:F8}; raw {4:F8}; weighted delta {5:F8}' -f $step,$id,$prev[$id],$v.Value,$v.Raw,(($v.Value-[decimal]$prev[$id])*[decimal]$probs[$id]))
        }
        $prev[$id] = $v.Value
        if ($step -notin @(0,5)) { continue }
        if ($id -eq 'E') {
            Write-Output ('Recovery {0}: gross {1:F4}, claims {2:F4}, raw {3:F6}' -f $step,$v.Gross,$v.Claims,$v.Raw)
            continue
        }
        $one = $v.Rows[0]; $five = $v.Rows[4]; $ten = $v.Rows[9]
        $growth10 = $ten.Sales/$v.Rows[8].Sales-1
        $incremental = ($ten.EBIT-$one.EBIT)/($ten.Sales-$one.Sales)
        Write-Output ('Checks {0} {1}: P1 rev/EBIT/owner {2:F2}/{3:F2}/{4:F2}, fwd rev/EBIT {5:F2}/{6:F2}; P10 rev/margin/growth/invest/debt/Snacks {7:F2}/{8:P3}/{9:P3}/{10:F2}/{11:F2}/{12:P2}; P5 margin {13:P3}; incremental EBIT/revenue {14:P2}' -f $step,$id,$one.Sales,$one.EBIT,$one.CashFlow,$v.Fwd,$v.FwdEBIT,$ten.Sales,($ten.EBIT/$ten.Sales),$growth10,$ten.Invest,$ten.ClosingDebt,($ten.Snacks/$ten.Sales),($five.EBIT/$five.Sales),$incremental)
        Write-Output ('Terminal {0} {1}: g/R {2:P2}/{3:P2}, NOPAT/NI {4:F2}/{5:F2}, invest/borrow/OCF/TV {6:F2}/{7:F2}/{8:F2}/{9:F2}, PV flows/PV TV {10:F2}/{11:F2}, divisor {12:F8}, coverage {13:F4}, interest {14:F2}' -f $step,$id,$v.G,$v.R,$v.NOPAT,$v.NI11,$v.Invest,$v.Borrow,$v.Owner,$v.TV,$v.PV,$v.PVTV,$ten.DF,$v.Coverage11,$v.Interest11)
        $low = Revalue $id ($r-[decimal]'.01') $step $open $false $false
        $high = Revalue $id ($r+[decimal]'.01') $step $open $false $false
        $noNew = Revalue $id $r $step $open $true $false
        $held = Revalue $id $r $step $open $false $true
        if ($step -eq 0) {
            $results = @($low.Value,$high.Value,$noNew.Value,$held.Value)
            for ($j=0; $j -lt $results.Count; $j++) {
                Assert-Close ([math]::Round($results[$j],2)) ([decimal]$sourceSensitivities[$id][$j]) "$id source sensitivity $j"
            }
        }
        Write-Output ('Sensitivity {0} {1}: {2:F6} {3:F6} {4:F6} {5:F6}' -f $step,$id,$low.Value,$high.Value,$noNew.Value,$held.Value)
        if ($step -eq 5) {
            $flows = ($v.Rows | ForEach-Object { '{0:F2}' -f $_.CashFlow }) -join ', '
            Write-Output "Owner cash $id P1 to P10: $flows"
        }
        if ($id -in @('C','F')) {
            foreach ($row in $v.Rows) {
                Write-Output ('Credit {0} {1} P{2}: coverage {3:F4}, closing debt {4:F2}, debt flow {5:F2}, owner cash {6:F2}, financing reduction {7:F2}' -f $step,$id,$row.Y,$row.Coverage,$row.ClosingDebt,$row.DebtFlow,$row.CashFlow,$row.Correction)
            }
        }
        if ($Full -and $step -eq 5) {
            Write-Output 'Year | Meals | Snacks | Sales | EBIT | NI | DA | Capex | WC invested | Other | Buyout | Seller principal | New debt | Owner cash | Operating assets | Financing'
            foreach ($row in $v.Rows) {
                Write-Output ('{0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F2} | {15:F2}' -f $row.Y,$row.Meals,$row.Snacks,$row.Sales,$row.EBIT,$row.NI,$row.DA,$row.Cap,$row.WCInvest,$row.Other,$row.Buy,$row.Seller,$row.DebtFlow,$row.CashFlow,$row.IC,$row.Sources)
            }
        }
    }
    Write-Output ('Weighted {0}: {1:F9}; delta {2:F9}' -f $step,$weighted,($weighted-$prevWeighted))
    $prevWeighted = $weighted
}
