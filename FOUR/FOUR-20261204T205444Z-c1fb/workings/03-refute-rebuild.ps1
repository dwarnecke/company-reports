param([decimal]$Treasury = 0.0508, [switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'
$d = [decimal]1
$erp = [decimal]0.0462
$g = [decimal]0.035
$shareCount = [decimal]88.178732
$probability = @{A=[decimal]0.45; B=[decimal]0.25; C=[decimal]0.15; D=[decimal]0.07; E=[decimal]0.08}
$name = @{A='Vertical Expansion'; B='Global Cross-Sell'; C='Routing Unbundles'; D='Refund Bypass'; E='Creditor Restructuring'}
$ids = 'A','B','C','D','E'
# Reported primary inputs, in millions unless indicated.
$balance = @{ assets=9470; liabilities=7890; cash=1242; bookBorrowings=5483; principal=[decimal]5539;
    taxAgreement=227; minimum=180; trade=-41; tangible=307; software=178; activation=109; acquired=2586; goodwill=2739 }
$quarter = @{ gross9=3735; retained9=1821; flow9=178000; retainedGuide=2455; flowGuide=245000;
    refund=123; software=109; feeBps=102; q4PurchasedAmort=57; fy27PurchasedAmort=223 }
$forecast = @{
    A = @{
        cohort=[decimal[]](1,0.390,0.099); core=[decimal[]](.072,.070,.064,.055,.043,.031,.024,.020,.015)
        expansion=[decimal[]](.17,.16,.14,.13,.11,.09,.065,.039,.026); tourist=[decimal[]](.06,.055,.05,.045,.04,.035,.03,.025,.023)
        mature=[decimal[]](62,55,.245,.34,.42,.283,.034,.052,.047,.029,.063,.110); sizes=[decimal[]](7400,10400)
    }
    B = @{
        cohort=[decimal[]](1.025,0.390,0.099); core=[decimal[]](.09,.09,.08,.07,.06,.048,.030,.020,.012)
        expansion=[decimal[]](.35,.33,.30,.26,.22,.17,.112,.065,.038); tourist=[decimal[]](.09,.085,.08,.075,.063,.05,.041,.03,.025)
        mature=[decimal[]](62,54,.230,.315,.40,.263,.034,.052,.050,.033,.061,.130); sizes=[decimal[]](9450,15700)
    }
    C = @{
        cohort=[decimal[]](.975,0.390,0.099); core=[decimal[]](-.012,-.018,-.008,-.008,-.004,.005,.010,.012,.013)
        expansion=[decimal[]](.045,.036,.025,.025,.028,.031,.030,.023,.016); tourist=[decimal[]](.055,.050,.046,.04,.036,.029,.026,.023,.020)
        mature=[decimal[]](51,48,.281,.35,.46,.325,.035,.047,.044,.024,.075,0); sizes=[decimal[]](5100,5900)
    }
    D = @{
        cohort=[decimal[]](.997,0.390,0.099); core=[decimal[]](.070,.065,.060,.052,.041,.031,.024,.020,.015)
        expansion=[decimal[]](.14,.12,.095,.085,.077,.069,.054,.035,.022); tourist=[decimal[]](.060,.047,.036,.032,.030,.027,.023,.020,.018)
        mature=[decimal[]](61,54,.25,.48,.43,.293,.034,.052,.047,.028,.069,.108); sizes=[decimal[]](6700,9400)
    }
}
$baseRatios = [decimal[]](63.5,58,.255,.34,.49,.302,.036,.059,.051,.031)
$contractualRefundRetention = [decimal[]](1,.95,.82,.62,.50,.49,.49,.49,.49,.49)
$taxRelief = [decimal[]](22,22,20,16,12,8,4,0,0,0)
$tra = [decimal[]](16,20,22,24,27,28,29,26,20,15)
$earnout = [decimal[]](0,20,30,30,0,0,0,0,0,0)
$purchasedCalendar = [decimal[]](223,208,197,191)
$purchasedTail = [decimal[]](0,209,198,192,181,174,165,155,145,135)
$asOf = [datetime]'2026-12-04'
$recent = [datetime]'2026-09-30'
$maturity = [datetime]'2027-08-01'
$originalRate = [decimal]0.0970
$creditNote = [decimal]633
$creditCoupon = [decimal]0.005
$refiCoupon = [decimal]0.0615
$purchasePaid = [decimal]143
$stubCash = [decimal]80
$stubOther = [decimal]6
$prefUnits = [decimal]10.253296
$fullDividend = $prefUnits * 100 * [decimal]0.06
$currentCoupon = $fullDividend / 4
$accruedPreferred = [decimal]10
$startingInvested = [decimal]$balance.assets - $balance.cash + $balance.minimum -
    ($balance.liabilities-$balance.bookBorrowings-$balance.taxAgreement)
$leveredShare = $balance.principal/$startingInvested
$correctedInvested = $startingInvested + $accruedPreferred
$correctedDebtShare = $balance.principal/$correctedInvested
$stubQ4 = [decimal]([datetime]'2026-12-31' - $asOf).Days / 92
$stubFY = [decimal]($asOf.AddYears(1) - [datetime]'2026-12-31').Days / 365
$omittedStubInterest = $creditNote*$refiCoupon*
    [decimal]($asOf.AddYears(1)-$maturity).Days/365 -
    $creditNote*$creditCoupon*[decimal]($asOf-$recent).Days/365

if (([decimal]121 / (($d+[decimal]0.10)*($d+[decimal]0.10))) -ne [decimal]100) { throw 'Decimal test failed' }
$pTotal = [decimal]0
foreach ($id in $ids) { $pTotal += $probability[$id] }
if ([math]::Abs($pTotal-[decimal]1) -gt [decimal]0.000000001) { throw 'Probability sum' }

function Invoke-AuditCase {
    param([string]$Id, [int]$Stage, [decimal]$Rate, [string]$Mode='Base', $BaseRows)
    $disc = $d
    if ($Id -eq 'E') {
        for ($period=1; $period -le 6; $period++) { $disc *= $d+$Rate }
        return [pscustomobject]@{Id=$Id; Raw=([decimal]3850+350-5350-250)/$disc/$shareCount; Value=[decimal]0}
    }
    $case = $forecast[$Id]
    $end = $case.mature
    $roc = if ($end[11] -eq 0) { $Rate } else { $end[11] }
    $capitalAtReportingDate = $startingInvested
    $debtFraction = $leveredShare
    $opTrade = [decimal]$balance.trade
    if ($Stage -ge 5) {
        $capitalAtReportingDate = $correctedInvested
        $debtFraction = $correctedDebtShare
        $opTrade += $accruedPreferred
    }
    $funding = if ($Mode -eq 'NoBorrowing') { [decimal]0 } else { $debtFraction }
    $economicDebt = $balance.principal
    $opCash = [decimal]$balance.minimum
    $wcBook = $opTrade
    $deviceBook = [decimal]$balance.tangible
    $programBook = [decimal]$balance.software
    $clientBook = [decimal]$balance.activation
    $preAmort = ($d-$stubQ4)*$quarter.q4PurchasedAmort
    $oldBook = [decimal]$balance.acquired-$preAmort
    $goodBook = [decimal]$balance.goodwill+$purchasePaid
    $otherBook = $capitalAtReportingDate-($opCash+$wcBook+$deviceBook+$programBook+$clientBook+$balance.acquired+$balance.goodwill)+$stubOther
    $bookEquity = $capitalAtReportingDate+$purchasePaid-$preAmort+$stubOther-$economicDebt
    $core = $case.cohort[0]*$case.cohort[1]
    $exp = $case.cohort[0]*$case.cohort[2]
    $baseVolumeCore = [decimal]8.2*67*1000
    $baseVolumeExp = [decimal]8.25*62*1000
    $tfs = [decimal]44*[decimal]11.75
    $modules = [decimal]0.192*1900
    $subOther = [decimal]115
    $previousNet = [decimal]$quarter.retainedGuide
    $replacementBook = [decimal]0
    $baseSell = [decimal]$quarter.retainedGuide-$quarter.retained9
    $baseFlow = [decimal]$quarter.flowGuide-$quarter.flow9
    $q4Pay = $baseSell-$quarter.refund-$quarter.software
    $beginAcqFixed = [decimal]0
    $cashPV = [decimal]0
    $claimPV = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($i=0; $i -lt 10; $i++) {
        $p = $i+1
        $mix = [decimal]$i/9
        $blend = for ($k=0; $k -lt 10; $k++) { $baseRatios[$k]*($d-$mix)+$end[$k]*$mix }
        if ($i -gt 0) {
            $core *= $d+$case.core[$i-1]
            $exp *= $d+$case.expansion[$i-1]
            $locationSpendGrowth = [decimal]1.023*[decimal]1.004
            $baseVolumeCore *= $locationSpendGrowth
            $baseVolumeExp *= $locationSpendGrowth
            $tfs *= ($d+$case.tourist[$i-1])*[decimal]1.019
            $modules *= ($d+$case.core[$i-1]*[decimal]0.69+$case.expansion[$i-1]*[decimal]0.16+[decimal]0.005)*[decimal]1.02
            $subOther *= [decimal]1.025
        }
        $useCore = $core*$baseVolumeCore
        $useExp = $exp*$baseVolumeExp
        $refund = $tfs
        if ($Id -eq 'D') { $refund *= $contractualRefundRetention[$i] }
        $subs = $modules+$subOther
        $extraOH = [decimal]0
        if ($p -eq 5) {
            $useCore *= [decimal]0.94; $useExp *= [decimal]0.97
            $refund *= [decimal]0.94; $subs *= [decimal]0.99; $extraOH += [decimal]0.012
        }
        if ($Id -eq 'B' -and $p -in 2,3,4) { $extraOH += [decimal]0.010 }
        if ($Id -in 'C','D' -and $p -in 3,4,5,6) { $extraOH += [decimal]0.022 }
        $pay = ($useCore*$blend[0]+$useExp*$blend[1])/10000
        $fees = ($useCore*104+$useExp*96)/10000
        if ($p -eq 1) {
            $pay = $pay*$stubFY+$q4Pay*$stubQ4
            $fees = $fees*$stubFY+$baseFlow*$quarter.feeBps/10000*$stubQ4
            $refund = $refund*$stubFY+$quarter.refund*$stubQ4
            $subs = $subs*$stubFY+$quarter.software*$stubQ4
        }
        $retained = $pay+$refund+$subs
        $gross = $retained+$fees
        $sbc = $retained*$blend[6]
        $payDirect = $pay*$blend[2]
        $refundDirect = $refund*$blend[3]
        $subDirect = $subs*$blend[4]
        $overhead = $retained*($blend[5]+$extraOH)
        $hardSpend = $retained*$blend[7]
        $softSpend = $retained*$blend[8]
        $boarding = $retained*$blend[9]
        $hardDA = [math]::Min($deviceBook+$hardSpend,$retained*[decimal]0.040)
        $softDA = [math]::Min($programBook+$softSpend,$retained*[decimal]0.037)
        $clientDA = [math]::Min($clientBook+$boarding,$retained*[decimal]0.020)
        $portion = $purchasedTail[$i]
        if ($p -eq 1) { $portion = $stubQ4*$quarter.q4PurchasedAmort+$stubFY*$quarter.fy27PurchasedAmort }
        if ($Stage -ge 3 -and $p -in 2,3,4) {
            $firstYear = 2025+$p
            $lastEnd = $asOf.AddYears($p-1)
            $newEnd = $asOf.AddYears($p)
            $split = [datetime]::new($firstYear,12,31)
            $priorYearDays = 365+[int][datetime]::IsLeapYear($firstYear)
            $nextYearDays = 365+[int][datetime]::IsLeapYear($firstYear+1)
            $portion = $purchasedCalendar[$i-1]*[decimal]($split-$lastEnd).Days/$priorYearDays +
                $purchasedCalendar[$i]*[decimal]($newEnd-$split).Days/$nextYearDays
        }
        $amortReplacement = $replacementBook/18
        $legacyDA = [math]::Min($oldBook,$portion+$retained*[decimal]0.007*$mix+$amortReplacement)
        $targetCash = [math]::Max([decimal]$balance.minimum,$retained*[decimal]0.07)
        $tradeChange = ($retained-$previousNet)*[decimal]0.035
        $wcSpend = $tradeChange+$targetCash-$opCash
        $da = $hardDA+$softDA+$clientDA+$legacyDA
        $ebit = $retained-$payDirect-$refundDirect-$subDirect-$overhead-$sbc-$da
        if ($p -eq 7) {
            $fixedGrossMargin = $ebit/$gross
            $fixed = @($hardSpend,$softSpend,$hardDA,$softDA,$clientDA,$legacyDA,$wcSpend) | ForEach-Object { $_/$retained }
        }
        if ($Mode -eq 'Held' -and $p -ge 8) {
            $hardSpend = $fixed[0]*$retained
            $softSpend = $fixed[1]*$retained
            $hardDA = $fixed[2]*$retained
            $softDA = $fixed[3]*$retained
            $clientDA = $fixed[4]*$retained
            $legacyDA = [math]::Min($oldBook,$fixed[5]*$retained)
            $unassigned = $fixed[5]*$retained-$legacyDA
            $softDA += [math]::Min($unassigned,[math]::Max([decimal]0,$programBook+$softSpend-$softDA))
            $hardDA = ($fixed[2]+$fixed[3]+$fixed[5])*$retained-$softDA-$legacyDA
            $da = $hardDA+$softDA+$clientDA+$legacyDA
            $wcSpend = $fixed[6]*$retained
            $tradeChange = $wcSpend-$targetCash+$opCash
            $ebit = $gross*$fixedGrossMargin
        }
        $coupon = if ($p -eq 1) {[decimal]0.05525} elseif ($p -le 5) {$refiCoupon} else {$end[10]}
        $interest = $economicDebt*$coupon
        if ($p -eq 1 -and $Stage -ge 4) { $interest += $omittedStubInterest }
        $tax = [math]::Max([decimal]0,($ebit-$interest)*[decimal]0.25-$taxRelief[$i])
        $minority = $refund/[decimal]123*2
        $dividend = if ($p -eq 1) {[decimal]61.52} elseif ($p -eq 2) {[decimal]25.56} else {[decimal]0}
        if ($Stage -ge 1) {
            $dividend = if ($p -eq 1) {$fullDividend} elseif ($p -eq 2) {$fullDividend/2} else {[decimal]0}
        }
        $netIncome = $ebit-$interest-$tax-$minority-$dividend
        $tuckIn = $retained*[decimal]0.008
        if ($Id -eq 'B' -and $p -le 6) { $tuckIn += $retained*[decimal]0.012 }
        $dealSpend = $tuckIn+$earnout[$i]
        if ($Id -in 'C','D' -and $p -gt 3) {
            $dealSpend = if ($Stage -ge 2) { $tuckIn*[decimal]0.60+$earnout[$i] } else { $dealSpend*[decimal]0.60 }
        }
        $misc = if ($p -eq 1) {[decimal]8} else {[decimal]0}
        $addSpend = [decimal]0
        $netBeforeTransition = $hardSpend+$softSpend+$boarding+$dealSpend+$misc+$wcSpend-$da
        if ($p -ge 8) {
            $addSpend = if ($Mode -eq 'Held') { $BaseRows[$i].Distribution } else {
                [math]::Max([decimal]0,$ebit*[decimal]0.75*$g/$roc-$netBeforeTransition)*($p-7)/3
            }
        }
        $dealSpend += $addSpend
        $replacementBook += $addSpend*[decimal]0.30-$amortReplacement
        $reinvestment = $netBeforeTransition+$addSpend
        $debtRaised = $funding*$reinvestment
        $fcfe = $netIncome+$da-$hardSpend-$softSpend-$wcSpend-$boarding-$dealSpend-$misc+$debtRaised
        $economicDebt += $debtRaised
        $bookEquity += $netIncome-$fcfe
        $opCash = $targetCash
        $wcBook += $tradeChange
        $deviceBook += $hardSpend-$hardDA
        $programBook += $softSpend-$softDA
        $clientBook += $boarding-$clientDA
        $oldBook += $dealSpend*[decimal]0.30-$legacyDA
        $goodBook += $dealSpend*[decimal]0.70
        $otherBook += $misc
        $assets = $opCash+$wcBook+$deviceBook+$programBook+$clientBook+$oldBook+$goodBook+$otherBook
        $imbalance = $assets-$economicDebt-$bookEquity
        if ([math]::Abs($imbalance) -gt [decimal]0.000000001) { throw "Unbalanced $Id/$p" }
        $disc *= $d+$Rate
        $cashPV += $fcfe/$disc
        $claimPV += $tra[$i]/$disc
        $rows.Add([pscustomobject]@{P=$p; Pay=$pay; TFS=$refund; Subscription=$subs; Network=$fees; Gross=$gross; Net=$retained;
            EBIT=$ebit; DAndA=$da; Interest=$interest; Tax=$tax; Pref=$dividend; Minority=$minority; Common=$netIncome;
            Capex=$hardSpend+$softSpend; Wc=$wcSpend; Other=$boarding+$dealSpend+$misc;
            Distribution=$addSpend; Reinvestment=$reinvestment; Borrowing=$debtRaised; Owner=$fcfe; Discount=$d/$disc; Present=$fcfe/$disc;
            OpCash=$opCash; TradeWC=$wcBook; Tangible=$deviceBook; Software=$programBook; Activation=$clientBook; Intangibles=$oldBook; Goodwill=$goodBook; OtherNet=$otherBook;
            Capital=$assets; Debt=$economicDebt; Equity=$bookEquity; BalanceCheck=$imbalance})
        $previousNet = $retained
    }
    $nopat = $ebit*($d+$g)*[decimal]0.75
    $tEbt = $ebit*($d+$g)-$economicDebt*$coupon
    $tCommon = $tEbt-[math]::Max([decimal]0,$tEbt*[decimal]0.25)-$minority*($d+$g)
    $tInvest = $g/$roc*$nopat
    $tCf = $tCommon-$tInvest+$funding*$tInvest
    $terminalPresent = $tCf/($Rate-$g)/$disc
    $lastCashDividend = if ($Stage -ge 1) {$currentCoupon} else {[decimal]15.38}
    $surplus = [decimal]$balance.cash+$stubCash-$purchasePaid-$lastCashDividend-$balance.minimum-$claimPV
    $beforeFloor = ($cashPV+$terminalPresent+$surplus)/$shareCount
    [pscustomobject]@{Id=$Id; Raw=$beforeFloor; Value=[math]::Max([decimal]0,$beforeFloor); Rows=$rows;
        ExplicitPV=$cashPV; TerminalPV=$terminalPresent; Excess=$surplus; TInterest=$economicDebt*$coupon; TNopat=$nopat;
        TCommon=$tCommon; TInvestment=$tInvest; TBorrowing=$funding*$tInvest; TFCFE=$tCf}
}

$stages = [ordered]@{}
for ($step=0; $step -le 5; $step++) {
    $cost = if ($step -ge 5) {$Treasury+$erp} else {$originalRate}
    $stages[[string]$step] = @($ids | ForEach-Object { Invoke-AuditCase $_ $step $cost })
}
$final = $stages['5']
$work = for ($j=0; $j -lt 5; $j++) {
    $id = $ids[$j]
    $c = $final[$j]
    $lower = Invoke-AuditCase $id 5 (($Treasury+$erp)-[decimal]0.01)
    $higher = Invoke-AuditCase $id 5 (($Treasury+$erp)+[decimal]0.01)
    $zero = Invoke-AuditCase $id 5 ($Treasury+$erp) 'NoBorrowing'
    $held = Invoke-AuditCase $id 5 ($Treasury+$erp) 'Held' $c.Rows
    [pscustomobject]@{Id=$id; Name=$name[$id]; Probability=$probability[$id]; Original=$stages['0'][$j].Value;
        F1=$stages['1'][$j].Value; F2=$stages['2'][$j].Value; F3=$stages['3'][$j].Value; F4=$stages['4'][$j].Value;
        Final=$c.Value; Raw=$c.Raw; Down100=$lower.Value; Up100=$higher.Value; NoBorrow=$zero.Value; Held=$held.Value}
}
$weighted = [decimal]0
foreach ($row in $work) { $weighted += $row.Probability*[math]::Round([decimal]$row.Final,2) }
'L before={0:N10}; L after={1:N10}; corrected coupon stub={2:N6}m; printed weighted={3:N2}' -f $leveredShare,$correctedDebtShare,$omittedStubInterest,$weighted
foreach ($step in $stages.Keys) {
    $ev = [decimal]0
    foreach ($oneCase in $stages[$step]) { $ev += $oneCase.Value*$probability[$oneCase.Id] }
    'Stage {0}: {1:N8}' -f $step,$ev
}
$work | Format-Table Id,Original,F1,F2,F3,F4,Final,Down100,Up100,NoBorrow,Held -AutoSize
if ($WriteSchedules) {
    foreach ($c in $final) {
        if ($c.Rows) { $c.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot "03-refute-$($c.Id).csv") }
    }
    $work | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-checks.csv')
    $final | Select-Object * -ExcludeProperty Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-terminal.csv')
}
