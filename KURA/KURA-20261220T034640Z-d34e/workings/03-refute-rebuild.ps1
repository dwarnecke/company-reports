$ErrorActionPreference = 'Stop'

# Independent estimates. No Model scripts, annual schedules or valuations are inputs.
# All dollar inputs and outputs are millions. Array entries are operating landmarks.
$r = [decimal]0.0960
$g = 0.0200
$shares = 95.244949
$cashReserve = 45.0
$decemberLiquidity = 492.096 + 50.0 + 5.0 - 11.6 - 1.0 - 60.0 * 80 / 92
$excess = $decemberLiquidity - $cashReserve + 3.0
$openingDebt = 50.0 + 50.0 * 0.076 * 0.5 * 40 / 365
$terminalDebtShare = 9.833 / (9.833 + 17.960)
$taxRate = 0.055 + 0.21 * (1 - 0.055)
$firstYearFraction = 353 / 365
$stubSales = 19.5 * 12 / 92
$firstCollaboration = 100.0 * $firstYearFraction + (42.5 - 33.168) * 12 / 92
$startingWorkingCapital = -28.5
$annual = [System.Collections.Generic.List[object]]::new()

# Period, US salvage courses, paid net/course, frontline courses and paid net/course,
# solid courses, territorial royalties, cash R&D, cash selling and general costs, SBC.
# Patients follow cohort size and commercial penetration; the course value reflects
# paid months and rebate allowances rather than nominal duration in a trial.
$cases = [ordered]@{
    A = @{ Far=20; Research=@(520,850); Milestones=@{1=70;2=110;4=75;5=50;8=50}; Draws=@{2=50}; Points=@'
1,600,.117,0,0,0,0,250,104,29
2,750,.125,0,0,0,5,255,112,28
3,720,.129,520,.23,0,17,205,119,26
5,660,.130,1630,.234,0,50,136,130,25
10,610,.130,2680,.242,0,120,110,159,29
14,580,.129,3175,.260,0,175,127,181,34
16,540,.127,3240,.270,0,193,137,194,36
17,510,.124,3200,.265,0,188,139,192,35
18,400,.096,2220,.194,0,135,106,138,29
19,270,.071,710,.153,0,69,38,60,12
20,270,.07242,710,.15606,0,70.38,39,61,12.2
'@ }
    B = @{ Far=10; Research=@(110,130); Milestones=@{1=70;2=40}; Draws=@{}; Points=@'
1,600,.117,0,0,0,0,248,103,29
2,700,.124,0,0,0,5,192,95,25
3,720,.127,0,0,0,9,61,57,13
5,735,.130,0,0,0,14,25,34,5
8,800,.129,0,0,0,19,17,32,5
10,845,.127,0,0,0,21,16,31,5
'@ }
    C = @{ Far=10; Research=@(45,25); Milestones=@{1=45}; Draws=@{}; Points=@'
1,575,.115,0,0,0,0,218,94,26
2,550,.115,0,0,0,4,142,74,18
3,480,.114,0,0,0,7,38,35,8
5,333,.111,0,0,0,8,8,14,2
7,205,.110,0,0,0,5.8,3,8.5,1
9,175,.111,0,0,0,4.8,3,7.4,.8
10,178,.112,0,0,0,5,3,7.4,.8
'@ }
    D = @{ Far=20; Research=@(150,360); Milestones=@{1=70}; Draws=@{1=50}; Points=@'
1,600,.117,0,0,0,0,255,103,29
2,712,.124,0,0,0,5,196,94,25
3,745,.127,0,0,0,8,130,76,21
4,755,.129,0,0,65,11,97,65,18
5,770,.130,0,0,230,14,84,69,17
8,815,.130,0,0,1000,19,83,93,19
10,850,.130,0,0,1530,20,84,107,21
13,680,.117,0,0,2240,17,92,123,24
16,440,.097,0,0,2780,10,96,134,26
17,380,.092,0,0,2680,9,94,128,24
19,335,.080,0,0,2200,8.5,75,95,18
20,335,.0816,0,0,2200,8.67,76.5,97,18.4
'@ }
    E = @{ Far=10; Research=@(100,30); Milestones=@{1=70;2=40}; Draws=@{}; Points=@'
1,600,.117,0,0,0,0,248,103,29
2,703,.124,0,0,0,4,178,94,23
3,730,.127,0,0,0,8,54,51,12
5,695,.129,0,0,0,11,21,29,4
6,610,.120,0,0,0,11,12,23,3
7,438,.092,0,0,0,11,9,17,2
9,280,.070,0,0,0,10,4,9.5,1
10,285,.070,0,0,0,10,4,9.5,1
'@ }
    G = @{ Far=10; Research=@(10,5); Milestones=@{1=45}; Draws=@{}; Points=@'
1,595,.117,0,0,0,0,242,104,29
2,550,.116,0,0,0,3,120,70,21
3,65,.110,0,0,0,6,23,19,7
4,0,0,0,0,0,9.6,4,7,1.5
5,0,0,0,0,0,10,1.3,2.3,.5
7,0,0,0,0,0,6.75,.7,1.6,.3
9,0,0,0,0,0,4.9,.6,1.35,.24
10,0,0,0,0,0,5,.6,1.35,.24
'@ }
    H = @{ Far=10; Research=@(75,100); Milestones=@{}; Draws=@{}; Points=@'
1,595,.117,0,0,0,0,242,104,29
2,590,.119,0,0,0,0,151,81,23
3,480,.121,0,0,0,0,45,38,10
5,530,.127,0,0,0,7.5,17,29,4
8,650,.127,0,0,0,9.3,15,30,4
10,710,.127,0,0,0,10,15,30,4
'@ }
}

function Get-Landmark($points, $year) {
    for ($i = 1; $i -lt $points.Count; $i++) {
        if ($year -le $points[$i][0]) {
            $previous = $points[$i - 1]
            $next = $points[$i]
            $weight = ($year-$previous[0])/($next[0]-$previous[0])
            $row = for ($column = 1; $column -lt $previous.Length; $column++) {
                $previous[$column] + $weight*($next[$column]-$previous[$column])
            }
            return ,$row
        }
    }
    throw "Missing independent landmark for period $year."
}

$workings = foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $points = @($case.Points -split '\r?\n' | ForEach-Object { ,([double[]]($_ -split ',')) })
    $receipts = [System.Collections.Generic.List[object]]::new()
    $capital = $startingWorkingCapital
    $reserve = $cashReserve
    $debt = $openingDebt
    $principal = 50.0
    $paidLenderRoyalty = 0.0
    $federalNol = 510.5
    $stateNol = 650.0
    $taxCredit = 50.0
    $netFixed = 7.6
    $pv = 0.0
    for ($p = 1; $p -le $case.Far; $p++) {
        $pt = Get-Landmark $points $p
        $us = $pt[0]*$pt[1]+$pt[2]*$pt[3]
        $solidPrice = if ($p -le 10) {0.150} elseif ($p -le 16) {0.154} elseif ($p -ge 19) {0.117 * [math]::Pow(1.02,$p-19)} else {0.141-0.013*($p-17)}
        $solid = $pt[4]*$solidPrice
        $royalty = $pt[5]
        $rd = $pt[6]
        $sga = $pt[7]
        $sbc = $pt[8]
        if ($p -eq 1) {
            $us = $us*$firstYearFraction+$stubSales
            $rd = $rd*$firstYearFraction+62*12/92
            $sga = $sga*$firstYearFraction+27*12/92
            $sbc = $sbc*$firstYearFraction+8*12/92
        }
        $netSales = $us+$solid+$royalty
        $usCogs = $us*(@(0.05,0.065,0.07)[[math]::Min($p-1,2)])
        $cogs = $usCogs+$solid*0.10+$royalty*0.08
        $fieldFraction = if ($p -le 2) {0.72} elseif ($p -le 4) {0.70} else {0.69}
        $eligibleKuraCost = $sga*$fieldFraction*0.9*$us/[math]::Max(1.0,$us+$solid)
        $settlement = if ($id -eq 'H' -and $p -ge 3) {($us+$royalty)*0.05} elseif ($us -gt 0) {0.5*($us-$usCogs-0.8*$eligibleKuraCost)} else {0.0}
        $dep = 0.22*$netFixed
        $capex = if ($id -eq 'G' -and $p -ge 4) {0.08} else {0.35+0.012*$rd+0.003*($us+$solid)}
        $netFixed += $capex-$dep
        $ebit = $netSales-$cogs-$rd-$sga-$sbc-$settlement-$dep
        $draw = [double]$case.Draws[$p]
        $principal += $draw
        $interest = $debt*$(if ($p -ge 8) {0.08} else {0.076})
        $pik = if ($p -le 2) {0.5*$interest} elseif ($p -eq 3) {0.5*0.89*$interest} else {0.0}
        if ($id -eq 'A' -and $p -in @(4,5)) {$pik = 50.0*0.038}
        if ($id -eq 'D' -and $p -eq 4) {$pik = 50.0*0.038}
        $loanCost = 0.0
        $retire = 0.0
        if ($p -eq 7 -and $debt -gt 0) {$loanCost += 0.02*$principal}
        if ($p -eq 7 -and $id -in @('C','E')) {$retire = $debt/2}
        if ($id -eq 'G' -and $p -eq 4) {$retire = $debt; $loanCost += 0.03*$principal}
        if ($p -ge 2 -and $p -le 10 -and -not ($id -eq 'G' -and $p -gt 4)) {
            $royaltyFee = [math]::Min([math]::Max(0.0,$principal*0.20-$paidLenderRoyalty), 0.03*[math]::Min(250.0,$us)*$(if ($p -eq 2) {0.216} else {1.0}))
            if ($p -eq 10 -or ($id -eq 'G' -and $p -eq 4)) {$royaltyFee = [math]::Max(0.0,$principal*0.20-$paidLenderRoyalty)}
            $loanCost += $royaltyFee
            $paidLenderRoyalty += $royaltyFee
        }
        $debt += $draw+$pik-$retire
        $milestone = [double]$case.Milestones[$p]
        $taxable = $ebit+$milestone-$interest-$loanCost
        $tax = 0.03
        if ($taxable -lt 0) {$federalNol -= $taxable; $stateNol -= $taxable}
        else {
            $stateUsed = [math]::Min($stateNol,0.80*$taxable)
            $stateNol -= $stateUsed
            $localTax = [math]::Max(0.03,0.055*($taxable-$stateUsed))
            $taxable -= $localTax
            $federalUsed = [math]::Min($federalNol,0.80*$taxable)
            $federalNol -= $federalUsed
            $federalTax = 0.21*($taxable-$federalUsed)
            $creditUsed = [math]::Min($taxCredit,[math]::Min(10.0,$federalTax*0.75))
            $taxCredit -= $creditUsed
            $tax = $localTax+$federalTax-$creditUsed
        }
        $nextCapital = 48.0/365*($us+$solid)+90.0/365*$royalty+180.0/365*(0.04*$us+0.08*$solid)+0.055*($rd+$sga)-0.18*$rd-0.17*$sga-0.15*$cogs-0.025*$us
        $nextReserve = [math]::Max(2.0,[math]::Min(65.0,0.115*($rd+$sga+$cogs)))
        $investment = $capex-$dep+$nextCapital-$capital+$nextReserve-$reserve
        $capital = $nextCapital
        $reserve = $nextReserve
        $ownerCash = $ebit+$milestone-$interest-$loanCost-$tax-$investment+$draw+$pik-$retire
        $pv += $ownerCash/[math]::Pow(1+$r,$p)
        $accrual = if ($p -eq 1) {$firstCollaboration} elseif ($p -eq 2) {100.0} else {0.0}
        $receipts.Add([pscustomobject]@{ Period=$p; Recurring=$netSales; PAndLRevenue=$netSales+$accrual; PAndLNet=$ebit+$accrual-$interest-$loanCost-$tax; EBIT=$ebit; Cash=$ownerCash })
        $annual.Add([pscustomobject]@{ ID=$id; Period=$p; Recurring=$netSales; EBIT=$ebit; RD=$rd; SGAndA=$sga; SBC=$sbc; CostOfSales=$cogs; Kyowa=$settlement; PartnerCash=$milestone; InterestFees=$interest+$loanCost; CashTax=$tax; NetInvestment=$investment; NetBorrowing=$draw+$pik-$retire; OwnerCash=$ownerCash; CashPV=$ownerCash/[math]::Pow(1+$r,$p) })
    }
    $ending = $receipts[$case.Far-1]
    $nopat = $ending.EBIT*(1+$g)*(1-$taxRate)
    $reinvest = $g/$r*$nopat
    $terminalCF = $nopat-$debt*0.08*(1-$taxRate)-$reinvest*(1-$terminalDebtShare)
    $terminalPV = $terminalCF/($r-$g)/[math]::Pow(1+$r,$case.Far)
    $raw = $excess+$pv+$terminalPV
    [pscustomobject]@{ ID=$id; P1Revenue=$receipts[0].PAndLRevenue; P1NI=$receipts[0].PAndLNet; P2Revenue=$receipts[1].PAndLRevenue; P2NI=$receipts[1].PAndLNet; P5=$receipts[4].Recurring; P10=$receipts[9].Recurring; Gap5=($receipts[4].Recurring/$case.Research[0]-1); Gap10=($receipts[9].Recurring/$case.Research[1]-1); Explicit=$pv; Terminal=$terminalPV; RawPerShare=$raw/$shares; PerShare=[math]::Max(0.0,[double]$raw)/$shares }
}

$failureCash = $decemberLiquidity + 100.0 - (230.0 + 215.0 + 115.0 + 10.0)
$failureAssets = $failureCash + 40.0 + 8.0 + 8.0 + 3.0
$failureClaims = 110.0 + 20.0 + 3.0 + 13.0 + 24.0 + 16.0 + 12.0
$failureRaw = ($failureAssets-$failureClaims)/[math]::Pow(1+$r,3)/$shares
$workings += [pscustomobject]@{ ID='F'; P1Revenue=$null; P1NI=$null; P2Revenue=$null; P2NI=$null; P5=$null; P10=$null; Gap5=$null; Gap10=$null; Explicit=$null; Terminal=$null; RawPerShare=$failureRaw; PerShare=[math]::Max(0.0,$failureRaw) }

$annual | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-independent-annual.csv')
$workings | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-independent.csv')
$workings | Format-Table -AutoSize
