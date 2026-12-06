param([switch]$Json)
$ErrorActionPreference = 'Stop'

# Rebuild the DCF from the filed starting balances and the model's literal drivers.
# The prior executable and its cash-flow schedules are not called by this audit.
$source = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$tree = [System.Management.Automation.Language.Parser]::ParseFile($source, [ref]$tokens, [ref]$parseErrors)
if ($parseErrors.Count) { throw 'Model source did not parse.' }
$drivers = @{}
foreach ($entry in $tree.EndBlock.Statements) {
    if ($entry -is [System.Management.Automation.Language.AssignmentStatementAst] -and $entry.Left.VariablePath.UserPath -in @('cases','q4','replacementEligibility')) {
        $drivers[$entry.Left.VariablePath.UserPath] = & ([scriptblock]::Create($entry.Right.Extent.Text))
    }
}
if ($drivers.Count -ne 3) { throw 'Expected literal input blocks.' }

$sec = @{
    Recourse = [decimal]41.600; NonRecourse = [decimal]5.273; FinanceLeases = [decimal]0.649
    Equity = [decimal]4.025; Cash = [decimal]4.122; TreasuryBills = [decimal]0.062; Restricted = [decimal]2.282
    PPE = [decimal]56.778; ROU = [decimal]18.922; OperatingLeases = [decimal]18.697
    AR = [decimal]4.280; Prepaids = [decimal]0.937; AP = [decimal]2.928; Accrued = [decimal]5.641
    PurchaseAccrual = [decimal]4.476; Deferred = [decimal]10.002; Refundable = [decimal]1.915
    Principal = [decimal]47.505
}
$basic = [decimal]465847732 + [decimal]90277992
$shares = ($basic + [decimal]23000000 + [decimal]30000000 + [decimal]4000000) / [decimal]1000000000
$debtAtFiling = $sec.Recourse + $sec.NonRecourse + $sec.FinanceLeases
$capitalAtFiling = $debtAtFiling + $sec.Equity
$fundingRatio = $debtAtFiling / $capitalAtFiling
$eft = [decimal]0.21
$otherRate = [decimal]0.03
$discountRate = [decimal]0.0508 + [decimal]0.0462
$growth = [decimal]0.03
$q4 = $drivers.q4
$q4Part = [decimal]27 / 92
$fy27Part = [decimal]338 / 365
$elapsed = 1 - $q4Part
$constantOperatingCash = $sec.Cash + $sec.TreasuryBills
$filingWC = $sec.AR + $sec.Prepaids - $sec.AP - ($sec.Accrued - $sec.PurchaseAccrual) - $sec.Deferred - $sec.Refundable
$rentDifference = $sec.ROU - $sec.OperatingLeases
$otherCapital = $capitalAtFiling - ($sec.PPE + $filingWC + $constantOperatingCash + $sec.Restricted + $rentDifference)
$cashBeforeDate = $q4.Ebit - $q4.Interest - $q4.CashTax + $q4.Da - $q4.Capex - $q4.Nwc - $q4.Other + $q4.Borrowing
$opening = @{
    Debt = $debtAtFiling + $q4.Borrowing * $elapsed
    PPE = $sec.PPE + ($q4.Capex - $q4.Da) * $elapsed
    Cash = $constantOperatingCash + $cashBeforeDate * $elapsed
    WC = $filingWC + $q4.Nwc * $elapsed
    OtherCapital = $otherCapital + $q4.Other * $elapsed
}
$opening.Equity = $opening.PPE + $opening.Cash + $opening.WC + $opening.OtherCapital + $sec.Restricted + $rentDifference - $opening.Debt

function MinD([decimal]$a,[decimal]$b) { [decimal][math]::Min($a,$b) }
function Pos([decimal]$x) { [decimal][math]::Max([decimal]0,$x) }
function CloseEnough([decimal]$a,[decimal]$b) {
    if ([math]::Abs($a-$b) -gt [decimal]0.000000001) { throw "Independent check failed: $a versus $b" }
}
function Discount([decimal]$Rate,[int]$N) {
    $factor = [decimal]1
    for ($k=0; $k -lt $N; $k++) { $factor /= 1 + $Rate }
    $factor
}
CloseEnough (Discount ([decimal]0.25) 2) ([decimal]0.64)
CloseEnough $opening.Cash ([decimal]6.6532934782608695652173913044)

function TaxLedger([decimal]$Sales,[decimal]$EBIT,[decimal]$Dep,[decimal]$Interest,[decimal]$Timing,$Ledger) {
    $deductible = MinD ($Interest + $Ledger.Carry) ([decimal]0.30 * (Pos ($EBIT+$Dep)))
    $federalBase = $EBIT - $Timing - $deductible
    $fedNolUsed = MinD $Ledger.FederalNol ([decimal]0.80 * (Pos $federalBase))
    $fedBill = $eft * (Pos ($federalBase-$fedNolUsed))
    $fedCreditUsed = MinD $fedBill $Ledger.FedCredit
    $stateBase = Pos ($EBIT-$Interest)
    $stateNolUsed = MinD $Ledger.StateNol ([decimal]0.80*$stateBase)
    $stateBill = $otherRate * ($stateBase-$stateNolUsed)
    $taxFloor = [decimal]0.0015*$Sales
    $stateCreditUsed = MinD $Ledger.StateCredit (Pos ($stateBill-$taxFloor))
    $cashTax = $fedBill-$fedCreditUsed+$taxFloor+(Pos ($stateBill-$stateCreditUsed-$taxFloor))
    $Ledger.FederalNol += (Pos (-$federalBase)) - $fedNolUsed
    $Ledger.StateNol -= $stateNolUsed
    $Ledger.Carry += $Interest-$deductible
    $Ledger.FedCredit -= $fedCreditUsed
    $Ledger.StateCredit -= $stateCreditUsed
    return $cashTax
}

function Project([string]$Id,[decimal]$Rate,[int]$Stage,[string]$Mode = 'Base') {
    $p = $drivers.cases[$Id]
    $legacy = [decimal[]]@(10,10,9.8,9.5,8.8,7,3,1.2,0.6,0.25)
    # A placed-in-service midpoint yields a half-year first/last charge.
    $depreciationWeights = [decimal[]]@(0.5,1,1,1,1,1,0.5,0,0,0)
    $cashCapexByPeriod = [decimal[]]::new(10)
    $rows = [System.Collections.Generic.List[object]]::new()
    $previousGw = [decimal]1.78
    $previousWC = $opening.WC + $opening.Cash - $constantOperatingCash
    for ($i=0; $i -lt 10; $i++) {
        $gw = [decimal]$p.Gw[$i]
        $annualSales = $gw * [decimal]$p.Price[$i]
        $paid = $gw
        if ($i -eq 2) {
            $paid -= $gw * $p.Exposed * [decimal]0.20
            $annualSales -= $annualSales * $p.Exposed * (1-[decimal]0.52*[decimal]0.80)
        }
        if ($i -eq 3) { $annualSales *= $p.Recovery }
        $fullYearCapex = (Pos ($gw-$previousGw)) * [decimal]$p.GrowthCost[$i] + $previousGw*[decimal]$p.Refresh[$i]*$drivers.replacementEligibility[$i]
        $rent = $gw*[decimal]$p.Rent[$i]
        $power = ([decimal]0.40*$gw+[decimal]0.60*$paid)*$p.Power
        $service = $gw*[decimal]$p.Engineering[$i]
        $oh = $annualSales*[decimal]$p.Overhead[$i]
        $sbc = $annualSales*[decimal]$p.Sbc[$i]
        $sales = $annualSales
        $capex = $fullYearCapex
        $other = [decimal]$p.Other[$i]
        if ($i -eq 0) {
            $sales = $q4Part*$q4.Revenue+$fy27Part*$annualSales
            $capex = $q4Part*$q4.Capex+$fy27Part*$fullYearCapex
            $other = $q4Part*$q4.Other+$fy27Part*$other
            $fyCosts = $rent+$power+$service+$oh+$sbc
            $stubDirect = $q4Part*($q4.Revenue-$q4.Da-$q4.Ebit)
            $scale = $fy27Part+$stubDirect/$fyCosts
            $rent *= $scale; $power *= $scale; $service *= $scale; $oh *= $scale; $sbc *= $scale
        }
        $dep = $legacy[$i]*$opening.PPE/[decimal]60.165
        for ($v=0; $v -le $i; $v++) {
            $elapsedYears = $i-$v
            $chargeBasis = $cashCapexByPeriod[$v]
            if ($v -eq $i) {
                $chargeBasis = $capex
                if ($Stage -ge 1 -and $i -eq 0) { $chargeBasis = $fullYearCapex }
            }
            $siteFraction = [decimal]1
            if ($elapsedYears -eq 0) { $siteFraction = [decimal]0.5 }
            $dep += $chargeBasis * ([decimal]0.78*$depreciationWeights[$elapsedYears]/6+[decimal]0.22*$siteFraction/12)
        }
        if ($i -eq 0) { $dep = $dep*$fy27Part+$q4.Da*$q4Part }
        $wc = $sales*$p.WcRatio-[decimal]$p.Advances[$i]
        $ebit = $sales-$rent-$power-$service-$oh-$sbc-$dep
        if ($Mode -eq 'PreFade' -and $i -gt 5) {
            $fixed = $rows[5]
            $factor = $sales/$fixed.Sales
            $capex = $fixed.Capex*$factor; $dep = $fixed.Dep*$factor; $wc = $fixed.WC*$factor; $ebit = $fixed.EBIT*$factor
        }
        $cashCapexByPeriod[$i] = $capex
        $delta = $wc-$previousWC
        $rows.Add([pscustomobject]@{
            P=$i+1; Gw=$gw; Sales=$sales; Rent=$rent; Power=$power; Delivery=$service; OH=$oh; SBC=$sbc
            Dep=$dep; EBIT=$ebit; Capex=$capex; WC=$wc; ChangeWC=$delta; Other=$other
            NetInvestment=$capex-$dep+$delta+$other
        })
        $previousWC=$wc; $previousGw=$gw
    }
    $terminalR = $Rate
    if ($Id -eq 'A') { $terminalR = [decimal]0.135 }
    if ($Id -eq 'B' -and $Stage -lt 3) { $terminalR = [decimal]0.120 }
    $k = 1+$growth
    $terminalRevenue = $rows[9].Sales*$k
    $terminalEBIT = $rows[9].EBIT*$k
    $terminalDep = $rows[9].Dep*$k
    $terminalNOPAT = $terminalEBIT-(Pos ($terminalEBIT*($eft+$otherRate)))
    $terminalNetInv = Pos ($growth/$terminalR*$terminalNOPAT)
    $stableDebt = $fundingRatio*$terminalNetInv/$growth
    $rateOnLoans = [decimal]0.083 + $p.RateAdjustment
    $debt = $opening.Debt; $equity = $opening.Equity; $ppe = $opening.PPE; $otherCapital = $opening.OtherCapital
    $taxLedger = @{FederalNol=[decimal]5; StateNol=[decimal]0.905; Carry=[decimal]0; FedCredit=[decimal]0.063; StateCredit=[decimal]0.013}
    $depTimingBalance = [decimal]0
    $flowPV = [decimal]0
    $p5debt = [decimal]0
    $largestBalance = [decimal]0
    foreach ($row in $rows) {
        $year = $row.P
        $loanInterest = $debt*$rateOnLoans
        if ($year -eq 1) { $loanInterest = $loanInterest*$fy27Part+$q4.Interest*$q4Part }
        $netBorrow = [decimal]0
        if ($Mode -ne 'NoBorrow') {
            $netBorrow = $row.NetInvestment*([decimal]0.60+$p.LenderAdjustment)
            if ($year -gt 5) { $netBorrow = ($stableDebt-$p5debt)/5 }
        }
        $newTiming = [decimal]0.25*(Pos ($row.Capex-$row.Dep))
        if ($year -gt 5) { $newTiming *= [decimal](10-$year)/5 }
        $periodTiming = $newTiming-[decimal]0.15*$depTimingBalance
        $depTimingBalance += $periodTiming
        $tax = TaxLedger $row.Sales $row.EBIT $row.Dep $loanInterest $periodTiming $taxLedger
        $income = $row.EBIT-$loanInterest-$tax
        $owner = $income+$row.Dep-$row.Capex-$row.ChangeWC-$row.Other+$netBorrow
        $pv = $owner*(Discount $Rate $year)
        $flowPV += $pv
        $debt += $netBorrow; $equity += $income-$owner; $ppe += $row.Capex-$row.Dep; $otherCapital += $row.Other
        if ($year -eq 5) { $p5debt=$debt }
        $opCapital = $ppe+$row.WC+$otherCapital+$constantOperatingCash+$sec.Restricted+$rentDifference
        CloseEnough $opCapital ($debt+$equity)
        $largestBalance = [math]::Max($largestBalance,[math]::Abs($opCapital-$debt-$equity))
        $row | Add-Member NoteProperty Interest $loanInterest
        $row | Add-Member NoteProperty Tax $tax
        $row | Add-Member NoteProperty Income $income
        $row | Add-Member NoteProperty Borrow $netBorrow
        $row | Add-Member NoteProperty Owner $owner
        $row | Add-Member NoteProperty PV $pv
        $row | Add-Member NoteProperty Debt $debt
        $row | Add-Member NoteProperty Equity $equity
        $row | Add-Member NoteProperty PPE $ppe
        $row | Add-Member NoteProperty OpCapital $opCapital
    }
    $terminalInterest = $debt*$rateOnLoans
    $empty = @{FederalNol=[decimal]0; StateNol=[decimal]0; Carry=[decimal]0; FedCredit=[decimal]0; StateCredit=[decimal]0}
    $terminalTax = TaxLedger $terminalRevenue $terminalEBIT $terminalDep $terminalInterest 0 $empty
    $terminalBorrow = $fundingRatio*$terminalNetInv
    if ($Mode -eq 'NoBorrow') { $terminalBorrow=0 }
    $terminalOwner = $terminalEBIT-$terminalInterest-$terminalTax-$terminalNetInv+$terminalBorrow
    $terminalCore = $terminalOwner/($Rate-$growth)
    $terminalAdjustment = [decimal]0
    if ($Stage -ge 2) {
        # Separate finite existing tax balances from the recurring Gordon value.
        # A constant nominal debt stock in the zero-net-borrowing sensitivity
        # also leaves a constant nominal coupon rather than a growing coupon.
        $scale=[decimal]1; $df=[decimal]1; $remaining=$depTimingBalance
        for ($n=1; $n -le 500; $n++) {
            $df /= 1+$Rate
            $interestThisYear = $terminalInterest*$scale
            if ($Mode -eq 'NoBorrow') { $interestThisYear=$terminalInterest }
            $release = [decimal]0.15*$remaining
            $remaining -= $release
            $taxThisYear = TaxLedger ($terminalRevenue*$scale) ($terminalEBIT*$scale) ($terminalDep*$scale) $interestThisYear (-$release) $taxLedger
            $saving = $terminalTax*$scale-$taxThisYear + ($terminalInterest*$scale-$interestThisYear)
            $terminalAdjustment += $df*$saving
            $scale *= $k
        }
    }
    $pvRecurring = $terminalCore*(Discount $Rate 10)
    $pvAdjustment = $terminalAdjustment*(Discount $Rate 10)
    $raw = ($flowPV+$pvRecurring+$pvAdjustment)/$shares
    [pscustomobject]@{
        Id=$Id; Name=$p.Name; Probability=$p.P; Value=(Pos $raw); Unfloored=$raw
        PVInterim=$flowPV; PVRecurring=$pvRecurring; PVAdjustment=$pvAdjustment; R=$terminalR; EndDebt=$debt
        TerminalSales=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalNOPAT=$terminalNOPAT; TerminalNetInv=$terminalNetInv
        TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; TerminalCore=$terminalCore; EndTaxTiming=$depTimingBalance
        LargestBalance=$largestBalance; Rows=$rows
    }
}

function Recover([decimal]$Rate) {
    $assets = $sec.PPE*[decimal]0.58+$sec.AR*[decimal]0.70+$constantOperatingCash+$sec.Restricted+3
    $claims = $sec.Principal+$sec.FinanceLeases+$sec.AP+$sec.Accrued+$sec.Refundable+10
    $raw = ($assets-$claims)*(Discount $Rate 2)/$shares
    [pscustomobject]@{Id='D';Name='Balance Sheet Restructuring';Probability=[decimal]0.20;Value=(Pos $raw);Unfloored=$raw;Assets=$assets;Claims=$claims}
}

function Run([int]$Stage,[decimal]$Rate,[string]$Mode='Base') {
    $cases = @(foreach ($id in @('A','B','C')) { Project $id $Rate $Stage $Mode }) + @(Recover $Rate)
    $weighted=[decimal]0; $weight=[decimal]0
    foreach ($x in $cases) { $weighted += $x.Probability*$x.Value; $weight += $x.Probability }
    CloseEnough $weight 1
    [pscustomobject]@{Stage=$Stage;Weighted=$weighted;Cases=$cases}
}
$steps = @(for ($s=0; $s -le 3; $s++) { Run $s $discountRate })
$sensitivity = foreach ($x in @(@('Minus',($discountRate-[decimal]0.01),'Base'),@('Plus',($discountRate+[decimal]0.01),'Base'),@('NoBorrow',$discountRate,'NoBorrow'),@('PreFade',$discountRate,'PreFade'))) {
    $test = Run 3 $x[1] $x[2]
    [pscustomobject]@{Name=$x[0];Cases=@($test.Cases | Select-Object Id,Value,Unfloored)}
}
foreach ($case in $steps[0].Cases) {
    if ($case.Id -eq 'A') { CloseEnough $case.Value ([decimal]5.5388378768850171736254352313) }
    if ($case.Id -eq 'B') { CloseEnough $case.Unfloored ([decimal]-185.60204996282550240880588236) }
    if ($case.Id -eq 'C') { CloseEnough $case.Unfloored ([decimal]-144.07089267111680902612890608) }
    if ($case.Id -eq 'D') { CloseEnough $case.Unfloored ([decimal]-31.503751548860593979014181958) }
}
$output=[pscustomobject]@{Rate=$discountRate;L=$fundingRatio;Shares=$shares;Opening=$opening;Steps=$steps;Sensitivities=$sensitivity}
if ($Json) { $output | ConvertTo-Json -Depth 10; return }
foreach ($step in $steps) {
    "Stage $($step.Stage) weighted $($step.Weighted)"
    $step.Cases | Format-Table Id,Value,Unfloored,PVInterim,PVRecurring,PVAdjustment,R,TerminalNetInv
}
$sensitivity | ConvertTo-Json -Depth 4
