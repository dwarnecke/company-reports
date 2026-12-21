$ErrorActionPreference = 'Stop'
$asOf = [datetime]'2026-12-19'
$r = [decimal]'0.0498' + [decimal]'0.0462'
$g = [decimal]'0.0325'
$normalTax = [decimal]'0.25'
$shares = [decimal]'1.037917' + [decimal]'0.008069'
$carryingDebt = [decimal]'5.438' + [decimal]'2.086'
$faceDebt = [decimal]'5.500' + [decimal]'2.100'
$liquid = [decimal]'2.393' + [decimal]'2.214' + [decimal]'2.354'
$strategic = [decimal]'2.050'
$reserve = [decimal]'0.850'
$L = $carryingDebt / ([decimal]'13.096' + $carryingDebt - $liquid - $strategic + $reserve)
$q4Sub26 = [decimal]'4.250'
$q4Svc26 = [decimal]'0.119'
$q4Revenue = $q4Sub26 + $q4Svc26
$rev26 = [decimal]'11.863' + $q4Revenue
$rest = [decimal](($asOf.AddDays(12) - $asOf).Days) / 92
$elapsed = 1 - $rest
$life = 5
$amort = [decimal[]]@(.783,.730,.702,.649,.320,.150,.063)
$earlyRates = [decimal[]]@(.043,.046,.048,.049,.050)
$refi = @{A=[decimal]'0.052'; B=[decimal]'0.051'; C=[decimal]'0.055'; D=[decimal]'0.062'; E=[decimal]'0.057'; F=[decimal]'0.056'}
$event = @{E=[decimal[]]@(.12,.29,.14); F=[decimal[]]@(.15,.14,.06)}

# Only import the disclosed driver data. No previous schedules, valuation functions or values are used here.
$astTokens = $null
$astErrors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile(
    (Join-Path $PSScriptRoot '02-model-dcf.ps1'), [ref]$astTokens, [ref]$astErrors)
$table = $ast.Find({
    param($n)
    $n -is [System.Management.Automation.Language.AssignmentStatementAst] -and $n.Left.Extent.Text -eq '$cases'
}, $false)
if ($astErrors -or !$table) { throw 'Cannot parse operating driver inputs.' }
$drivers = & ([scriptblock]::Create($table.Right.Extent.Text))

# Assets and liabilities are rolled from the September 10-Q and the original FY26 model close assumptions.
$sepAssets = [decimal[]]@(2.222,1.764,1.042,.457,.779,2.145,3.594,10.012,.804)
$decAssets = [decimal[]]@(3,1.840,1.090,.460,.789,2.170,3.397,10.012,.729)
$sepLiabs = [decimal[]]@(.231,1.760,7.733,.891,.595)
$decLiabs = [decimal[]]@(.257,1.925,9.960,.905,.590)
function Sum-Exact($items) {
    $total = [decimal]0
    foreach ($number in $items) { $total += $number }
    $total
}
function At-Year([decimal[]]$points, [int]$year) {
    if ($year -le 5) { $left=0; $progress=([decimal]($year-1))/4 }
    elseif ($year -le 10) { $left=1; $progress=([decimal]($year-5))/5 }
    else { $left=2; $progress=([decimal]($year-10))/10 }
    ((1-$progress)*$points[$left]+$progress*$points[$left+1])
}
$openAssets = for ($j=0; $j -lt $sepAssets.Count; $j++) { $rest*$sepAssets[$j]+$elapsed*$decAssets[$j] }
$openLiabs = for ($j=0; $j -lt $sepLiabs.Count; $j++) { $rest*$sepLiabs[$j]+$elapsed*$decLiabs[$j] }
$openCapital = (Sum-Exact $openAssets) + $reserve - (Sum-Exact $openLiabs)
$sepCapital = (Sum-Exact $sepAssets) + $reserve - (Sum-Exact $sepLiabs)
$workingOpen = $openCapital - (Sum-Exact $openAssets[5..8])
$q4SbcOld = $q4Revenue*[decimal]'0.147'
$q4EbitOld = $q4Revenue*[decimal]'0.32' - $q4SbcOld - [decimal]'0.197' - [decimal]'0.070'
$q4EbitNew = $q4Revenue*[decimal]'0.12'
$q4SbcNew = $q4Revenue*[decimal]'0.14'
function Get-Excess([bool]$guided) {
    $ebit = if ($guided) { $q4EbitNew } else { $q4EbitOld }
    $sbc = if ($guided) { $q4SbcNew } else { $q4SbcOld }
    $cash = (($ebit-[decimal]'0.081')*[decimal]'0.74'+$sbc-[decimal]'0.230')*$elapsed - ($openCapital-$sepCapital)
    [pscustomobject]@{PreDate=$cash; Total=$liquid-$reserve+$strategic*[decimal]'0.70'+$cash}
}

function Review-Case($case, [decimal]$discount, [string]$run, [decimal]$lateShift=0, [bool]$oldBound=$false) {
    $id = $case.ID
    if ($case.Years -eq 0) {
        $senior = if ($run -eq 'Original') { $carryingDebt } else { $faceDebt }
        $net = [decimal]'7.000' - $senior - [decimal]'1.300'
        return [pscustomobject]@{ID=$id; Value=[Math]::Max([decimal]0,$net/$shares); Unfloored=$net/$shares; Recovery=$net}
    }
    $steps = $case.Years
    $preFade = 5
    if ($steps -eq 20) { $preFade=10 }
    $book = [decimal[]]@(14.70,1.15,.65)
    $lastQuarter = [decimal[]]@($q4Sub26,$q4Svc26)
    $lastAmort = [decimal]'0.197'
    $ppe = [decimal]$openAssets[5]
    $intang = [decimal]$openAssets[6]
    $goodwill = [decimal]$openAssets[7]
    $dta = [decimal]$openAssets[8]
    $taxPool = [decimal]'0.500'
    $wc = $workingOpen
    $debt = $carryingDebt
    $equity = $openCapital-$debt
    $discountFactor = [decimal]1
    $pv = [decimal]0
    $cumulative = $openCapital
    $all = [System.Collections.Generic.List[object]]::new()
    $purchases = [System.Collections.Generic.List[decimal]]::new()
    for ($t=1; $t -le $steps; $t++) {
        $p = @{}
        foreach ($key in @('Churn','Downs','Major','Other','Logos','AIVol','AIPrice','AcqGrow','SBC','Hosting','Sales','RD','GA','Services','ServiceCost','Capex','Dep','Def','AR','Acq')) {
            $p[$key] = At-Year $case[$key] $t
        }
        $phase = [Math]::Min([decimal]1, [decimal]$t/9)
        $p.Sales += [decimal]'0.015' * $phase
        $p.AdvCommission = [decimal]'0.111' - [Math]::Min([decimal]'0.014',[decimal]$t/1250)
        $p.Prepaid = [decimal]'0.064' - [Math]::Min([decimal]'0.010',[decimal]$t/1650)
        $p.Accrual = [decimal]'0.117' - [Math]::Min([decimal]'0.006',[decimal]$t/2700)
        $lateWeight = [Math]::Max([decimal]0, ([decimal]$t-4)/6)
        if ($oldBound) { $lateWeight = [decimal][Math]::Min(1,$lateWeight) }
        else { $lateWeight = [Math]::Min([decimal]1,$lateWeight) }
        $crossSell = [decimal]'0.67' * $p.Major + [decimal]'0.33' * $p.Other + $lateWeight*$lateShift
        $retained = (1-$p.Churn)*(1-$p.Downs)
        $newLogoACV = $p.Logos * ([decimal]'0.05'*[decimal]'0.003' + [decimal]'0.95'*[decimal]'0.00068')
        $ending = [decimal[]]@(
            ($book[0]*$retained*(1+$crossSell)+$newLogoACV),
            ($book[1]*(1+$p.AIVol)*(1+$p.AIPrice)),
            ($book[2]*(1+$p.AcqGrow))
        )
        $newDeal = ((Sum-Exact $book) + (Sum-Exact $ending))*$p.Acq/2
        $ending[2] += $newDeal/5
        $hostLicense = [decimal]'1.03'-[Math]::Min([decimal]'0.010',[decimal]$t/1800)
        $fiscalSub = ((Sum-Exact $book) + (Sum-Exact $ending))*$hostLicense/2
        $fiscalSvc = $fiscalSub*$p.Services/(1-$p.Services)
        $quarter = [decimal[]]@(((Sum-Exact $ending)*$hostLicense/4),($fiscalSvc/4))
        $subs = $fiscalSub + $rest*($lastQuarter[0]-$quarter[0])
        $svc = $fiscalSvc + $rest*($lastQuarter[1]-$quarter[1])
        $rev = $subs+$svc

        $oldVintage = [decimal]0
        if ($t -le $amort.Count) { $oldVintage=$amort[$t-1] }
        $newVintage = [decimal]0
        for ($prior=[Math]::Max(0, $purchases.Count-$life); $prior -lt $purchases.Count; $prior++) { $newVintage += $purchases[$prior]*[decimal]'0.12' }
        $intDA = [Math]::Min($intang, $oldVintage+$rest*($lastAmort-$oldVintage/4)+$newVintage)
        $expense = $p
        if ($t -eq $preFade) { $frozen = $p.Clone() }
        if ($run -eq 'Held' -and $t -gt $preFade) { $expense = $frozen }
        $capex = $rev*$expense.Capex
        $equipDA = [Math]::Min($rev*$expense.Dep,$ppe+$capex)
        $special = [decimal]0
        if ($event.ContainsKey($id) -and $t -le 3) { $special=$event[$id][$t-1] }
        $overhead = $expense.Sales+$expense.RD+$expense.GA+$expense.SBC
        $grossCash = $subs*(1-$expense.Hosting)+$svc*(1-$expense.ServiceCost)
        $stub = [decimal]0
        if ($t -eq 1 -and $run -notin @('Original','Guidance')) {
            # The normal date roll applied FY27 line ratios to the old quarter. Replace its estimated
            # total operating cost with filed guidance on the same revenue and amortization basis.
            $oldQuarterAtFutureCost = $q4Sub26*(1-$p.Hosting)+$q4Svc26*(1-$p.ServiceCost)-$q4Revenue*($overhead+$p.Dep)
            $stub = $rest*($q4EbitNew+[decimal]'0.197'-$oldQuarterAtFutureCost)
        }
        $ebit = $grossCash-$rev*$overhead-$special-$equipDA-$intDA+$stub
        if ($t -eq $preFade) {
            $frozen.Margin = $ebit/$rev
            $frozen.DA = ($equipDA+$intDA)/$rev
        }
        if ($run -eq 'Held' -and $t -gt $preFade) {
            $ebit = $rev*$frozen.Margin
            $equipDA = [Math]::Min($ppe+$capex,[Math]::Max([decimal]0,$rev*$frozen.DA-$intDA))
        }
        $da = $equipDA+$intDA
        $interestRate = $refi[$id]
        if ($t -le 5) {
            $interestRate = $earlyRates[$t-1]+($interestRate-[decimal]'0.052')*($t-1)/4
        }
        $openingDebt = $debt
        $interest = $debt*$interestRate
        $pretax = $ebit-$interest
        $taxRate = $normalTax + [Math]::Max([decimal]0,[decimal]'0.025'-[decimal]'0.008'*($t-1))
        $bookTax = [Math]::Max([decimal]0,$taxRate*$pretax)
        $taxUse = [Math]::Min($taxPool,[Math]::Min([decimal]'0.15',[decimal]'0.38'*$bookTax))
        $ni = $pretax-$bookTax
        $positiveWC = $rev*(($reserve+[decimal]'0.460'+[decimal]'0.789')/$rev26+$expense.AR+$expense.AdvCommission+$expense.Prepaid)
        $opLiab = $rev*(([decimal]'0.905'+[decimal]'0.590')/$rev26+[decimal]'0.017'+$expense.Accrual+$expense.Def)
        $nextWC = $positiveWC-$opLiab
        $wci = $nextWC-$wc
        $other = $newDeal-$taxUse
        $invest = $capex-$da+$wci+$other
        $borrow = [Math]::Max(-$debt,$L*$invest)
        if ($run -eq 'NoIssue') { $borrow = [Math]::Min([decimal]0,$borrow) }
        $debt += $borrow
        $owner = $ni-$invest+$borrow
        $equity += $ni-$owner
        $ppe += $capex-$equipDA
        $intang += [decimal]'0.60' * $newDeal-$intDA
        $goodwill += [decimal]'0.40' * $newDeal
        $dta -= $taxUse
        $taxPool -= $taxUse
        $assets = $positiveWC+$ppe+$intang+$goodwill+$dta
        $balanceError = $assets-$opLiab-$debt-$equity
        $cumulative += $invest
        if ([Math]::Abs($balanceError) -gt [decimal]'0.000000001' -or
            [Math]::Abs($cumulative-($assets-$opLiab)) -gt [decimal]'0.000000001') { throw "$id P$t does not balance." }
        $discountFactor *= (1+$discount)
        $pv += $owner/$discountFactor
        $all.Add([pscustomobject]@{
            ID=$id; T=$t; Date=$asOf.AddYears($t).ToString('yyyy-MM-dd'); Revenue=$rev; FiscalRevenue=$fiscalSub+$fiscalSvc
            Q4Revenue=($quarter[0]+$quarter[1]); Subscription=$subs; Services=$svc; Core=$ending[0]; AI=$ending[1]; Acquired=$ending[2]
            Q4NormalizedNI=($ni*$quarter[0]+$ni*$quarter[1])/$rev
            EBIT=$ebit; StubEBIT=$stub; Margin=$ebit/$rev; Interest=$interest; Tax=$bookTax; NI=$ni; DA=$da; Capex=$capex
            WCI=$wci; Other=$other; Invest=$invest; TaxUse=$taxUse; OpenDebt=$openingDebt; Borrow=$borrow; OwnerCF=$owner
            Factor=$discountFactor; PV=$owner/$discountFactor; Assets=$assets; OpLiab=$opLiab; Debt=$debt; Equity=$equity
            BalanceError=$balanceError; DAFadeGap=($da/$rev-$expense.DA)
        })
        $book=$ending
        $lastQuarter=$quarter
        $lastAmort=$oldVintage/4
        $wc=$nextWC
        $purchases.Add($newDeal)
    }
    $last = $all[$all.Count-1]
    $terminalR = if ($case.Moat) { [decimal]'0.12' } else { $discount }
    $nopat = $last.EBIT*(1+$g)*(1-$normalTax)
    $net = $nopat-$debt*$refi[$id]*(1-$normalTax)
    $reinvest = $g*$nopat/$terminalR
    $newDebt = $L*$reinvest
    if ($run -eq 'NoIssue') { $newDebt = [decimal]0 }
    $terminalCF = $net-$reinvest+$newDebt
    $pvTerminal = $terminalCF/($discount-$g)/$discountFactor
    $excess = (Get-Excess ($run -ne 'Original')).Total
    $unfloored = ($pv+$pvTerminal+$excess)/$shares
    $interestDiagnostic = $refi[$id]*(1-$normalTax)*($newDebt/$g-$debt)*(1/($discount-$g)-1/$discount)/$discountFactor/$shares
    [pscustomobject]@{
        ID=$id; Value=[Math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; PVExplicit=$pv; PVTerminal=$pvTerminal
        TerminalR=$terminalR; TerminalNOPAT=$nopat; TerminalNI=$net; TerminalInvest=$reinvest; TerminalBorrow=$newDebt
        TerminalCF=$terminalCF; LastDebt=$debt; ConstantDebtDiagnostic=$interestDiagnostic; Series=$all
    }
}

if ([decimal]'1.1'*[decimal]'1.1' -ne [decimal]'1.21') { throw 'Decimal test failed.' }
$weighted = [ordered]@{Original=[decimal]0; Guidance=[decimal]0; Revised=[decimal]0; Table=[decimal]0; NoIssue=[decimal]0; TerminalDiagnostic=[decimal]0}
$impliedP = [decimal]0
$basisAudit = foreach ($case in $drivers) {
    $impliedP += $case.Probability
    $prior = Review-Case $case $r 'Original'
    $guidance = Review-Case $case $r 'Guidance'
    $base = Review-Case $case $r 'Revised'
    $minus = Review-Case $case ($r-[decimal]'0.01') 'Revised'
    $plus = Review-Case $case ($r+[decimal]'0.01') 'Revised'
    $held = Review-Case $case $r 'Held'
    $noNew = Review-Case $case $r 'NoIssue'
    $weighted.Original += $case.Probability*$prior.Value
    $weighted.Guidance += $case.Probability*$guidance.Value
    $weighted.Revised += $case.Probability*$base.Value
    $weighted.Table += $case.Probability*[Math]::Round($base.Value,2)
    $weighted.NoIssue += $case.Probability*$noNew.Value
    $weighted.TerminalDiagnostic += $case.Probability*[decimal]$base.ConstantDebtDiagnostic
    [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Original=$prior.Value; Guided=$guidance.Value
        Value=$base.Value; UnflooredBefore=$prior.Unfloored; Unfloored=$base.Unfloored; Minus100=$minus.Value; Plus100=$plus.Value
        NoIssue=$noNew.Value; Held=$held.Value; PVExplicit=$base.PVExplicit; PVTerminal=$base.PVTerminal
        TerminalNOPAT=$base.TerminalNOPAT; TerminalNI=$base.TerminalNI; TerminalR=$base.TerminalR; TerminalInvest=$base.TerminalInvest
        TerminalBorrow=$base.TerminalBorrow; TerminalCF=$base.TerminalCF; LastDebt=$base.LastDebt
        ConstantDebtDiagnostic=$base.ConstantDebtDiagnostic; Series=$base.Series; OriginalSeries=$prior.Series; HeldSeries=$held.Series; NoIssueSeries=$noNew.Series
    }
}
if ($impliedP -ne 1) { throw 'Probabilities do not sum to 1.' }
$basisAudit | Select-Object -Property * -ExcludeProperty Series,OriginalSeries,HeldSeries,NoIssueSeries |
    Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
foreach ($schedule in @('Series','OriginalSeries','HeldSeries','NoIssueSeries')) {
    $basisAudit | Where-Object { $null -ne $_.$schedule } | ForEach-Object { $_.$schedule } |
        Export-Csv (Join-Path $PSScriptRoot "03-refute-$schedule.csv") -NoTypeInformation
}
$ranges = foreach ($shift in [decimal[]]@(-.025,.032)) {
    $old = $new = [decimal]0
    foreach ($case in $drivers) {
        $old += $case.Probability*(Review-Case $case $r 'Original' $shift $true).Value
        $new += $case.Probability*(Review-Case $case $r 'Revised' $shift).Value
    }
    [pscustomobject]@{Shift=$shift; Old=$old; New=$new}
}
$ranges | Export-Csv (Join-Path $PSScriptRoot '03-refute-range.csv') -NoTypeInformation
Write-Output ('FY26={0}; r={1}; L={2}; shares={3}; Q4 EBIT old={4}, new={5}; excess old={6}, new={7}; invested capital at date={8}' -f
    $rev26,$r,$L,$shares,$q4EbitOld,$q4EbitNew,(Get-Excess $false).Total,(Get-Excess $true).Total,$openCapital)
Write-Output ($weighted | ConvertTo-Json -Compress)
$basisAudit | Format-Table ID,Original,Guided,Value,NoIssue,Held,ConstantDebtDiagnostic -AutoSize
$ranges | Format-Table -AutoSize
