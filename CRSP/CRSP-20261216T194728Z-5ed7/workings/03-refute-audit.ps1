param(
    [ValidateSet('Baseline','F1','F2','F3','Final','All')][string]$Run='All',
    [switch]$WriteFiles
)
$ErrorActionPreference = 'Stop'
# The only inherited executable file is the data-only driver list. The original DCF and its outputs are never used in calculations.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
[decimal]$riskFree = 0.0484
[decimal]$premium = 0.0462
[decimal]$modelRate = $riskFree + $premium
[decimal]$seedGrossCash = [decimal]192.027 + 2080.521 + 4.021
[decimal]$capitalRatio = [decimal]586.934 / ([decimal]586.934 + 1648.068)
[decimal]$diluted = ([decimal]97000813 + 6647199 + 1976199 + 5179)/1000000
[decimal]$voucherFace = 43
[decimal]$g = 0.02
[decimal]$displacementUnit = 0.52
[decimal]$actualFen = 0.4
$liquidation = @(575,37,97,-600,-40,-69)
$probCheck = [decimal]0
foreach ($id in $cases.Keys) { $probCheck += $cases[$id].Probability }
if ($probCheck -ne 1 -or [decimal]121 / ([decimal]1.1 * [decimal]1.1) -ne 100) { throw 'Probability or discount unit test failed.' }

function Audit-TaxState {
    $loss = [ordered]@{}
    for ($y=2027; $y -le 2032; $y++) { $loss["$y"] = [decimal]2017.4/6 }
    $loss['2033'] = [decimal]220
    return @{
        ConfedLoss=$loss; USStateLoss=[decimal]9.4; Orphan=[decimal]27
        Research=[decimal]31.1; USStateCredit=[decimal]25.1
    }
}

function Audit-Tax([decimal]$earnings,[int]$year,[hashtable]$taxState,[decimal]$zg) {
    [decimal]$ch = $earnings * [decimal]0.65
    [decimal]$us = [math]::Max([decimal]0,$earnings-$ch)
    if ($ch -lt 0) {
        $expiry = [string]($year+7)
        $taxState.ConfedLoss[$expiry] = [decimal]$taxState.ConfedLoss[$expiry]-$ch
        $ch = 0
    } else {
        foreach ($expiry in @($taxState.ConfedLoss.Keys)) {
            if ([int]$expiry -lt $year) { continue }
            $draw = [math]::Min($ch,[decimal]$taxState.ConfedLoss[$expiry])
            $taxState.ConfedLoss[$expiry] -= $draw
            $ch -= $draw
        }
    }
    $fed = $us*[decimal]0.21
    $budget = $fed*[decimal]0.70
    if ($year -le 2040) {
        $used = [math]::Min($budget,[decimal]$taxState.Orphan)
        $taxState.Orphan -= $used
        $budget -= $used
        $fed -= $used
    }
    if ($year -le 2041) {
        $used = [math]::Min($budget,[decimal]$taxState.Research)
        $taxState.Research -= $used
        $fed -= $used
    }
    $used = [math]::Min($us,[decimal]$taxState.USStateLoss)
    $taxState.USStateLoss -= $used
    $state = ($us-$used)*[decimal]0.06
    if ($year -le 2035) {
        $used = [math]::Min($state*[decimal]0.50,[decimal]$taxState.USStateCredit)
        $taxState.USStateCredit -= $used
        $state -= $used
    }
    return [decimal]3 + $fed + $state + $ch*$zg
}

function Heme-Drivers($case,[int]$n) {
    if ($n -eq 1) {
        $daysQ = [decimal]15/92
        $daysFY = [decimal]350/365
        [decimal]$oldYear = 123*$daysQ
        [decimal]$newYear = 520*$daysFY
        $units = $oldYear / [decimal]1.66 + $newYear / [decimal]1.65
        return @{
            Units=$units; Rev=($oldYear+$newYear)*$actualFen
            Direct=($oldYear/[decimal]1.66*[decimal]0.64+$newYear/[decimal]1.65*[decimal]0.63)*$actualFen
            Fixed=54*$daysQ+211*$daysFY
        }
    }
    $raw = switch ($case.Heme) {
        Erosion { $hemeErosion }
        Successor { $hemeSuccessor }
        default { $hemeStandard }
    }
    $idx = [math]::Min($n-2,$raw.Units.Count-1)
    [decimal]$units = $raw.Units[$idx]
    [decimal]$price = $raw.Prices[$idx]
    [decimal]$perUnit = $raw.UnitCosts[$idx]
    [decimal]$fixed = $raw.Fixed[$idx]
    for ($m=11; $m -le $n -and $case.Heme -eq 'Standard'; $m++) {
        $units *= [decimal]1.006
        $price *= [decimal]1.014
        $perUnit *= [decimal]1.015
        $fixed *= [decimal]1.02
    }
    return @{ Units=$units; Rev=$units*$price*$actualFen; Direct=$units*$perUnit*$actualFen; Fixed=$fixed }
}

function Other-Drivers($case,[int]$i) {
    $other = @{ Revenue=[decimal]0; Cost=[decimal]0; Fixed=[decimal]0 }
    foreach ($item in $case.Products) {
        $book = $products[$item]
        [decimal]$quantity = $book.Units[$i]
        [decimal]$price = $book.Prices[$i]
        [decimal]$share = $distributionShares[$item]
        if ($item -eq 'Lipid') { $price *= [decimal]0.085/[decimal]0.10 }
        $other.Revenue += $quantity*$price*$share
        $other.Cost += $quantity*[decimal]$book.UnitCosts[$i]*$share
        $other.Fixed += [decimal]$book.Fixed[$i]
    }
    return $other
}

function Audit-Case(
    [string]$id,[decimal]$r,[int]$fix,[switch]$SameDebt,[switch]$Freeze
) {
    $case = $cases[$id]
    if ($id -eq 'G') {
        $absolute = [decimal]0
        foreach ($claim in $liquidation) { $absolute += [decimal]$claim }
        [decimal]$discount = 1
        for ($i=0; $i -lt 5; $i++) { $discount *= 1+$r }
        return [pscustomobject][ordered]@{
            ID=$id; Name=$case.Name; Prob=$case.Probability; Price=$absolute/$discount/$diluted
            Unfloored=$absolute/$discount/$diluted; PvCash=[decimal]0; PvTerminal=[decimal]0; Excess=[decimal]0
        }
    }
    $years = $case.Rd.Count
    [decimal]$incrementalReturn = $r
    if ($id -eq 'A' -and $fix -lt 1) { $incrementalReturn = 0.11 }
    [decimal]$qRev = 123*$actualFen
    $qManufacture = $qRev / [decimal]1.66 * [decimal]0.64
    $qCash = $qRev+[decimal]0.35-$qManufacture-54-72-18-[decimal]0.75+20+18+4-1-3-1
    [decimal]$elapsed = [decimal]77/92
    [decimal]$excess = $seedGrossCash+$qCash*$elapsed-[decimal]12.5-110+[decimal]31.9
    $wcAssets = [decimal]12.531-[decimal]0.377
    $wcLiab = [decimal]140.962-[decimal]18.680-[decimal]0.9-[decimal]12.5-3*$elapsed
    $depAsset = [decimal]104.295-3*$elapsed
    $leaseBill = [decimal]192.893-4*$elapsed
    $leaseAsset = [decimal]122.611-3*$elapsed
    [decimal]$startingLeaseDebt = $leaseBill
    [decimal]$startGap = $leaseBill-$leaseAsset
    [decimal]$cash = 110
    [decimal]$longDebt = 600
    $otherDebt = [decimal]6.235-[decimal]0.877
    [decimal]$programAsset = 0
    $netBook = $cash+$wcAssets-$wcLiab+$depAsset+$leaseAsset-$leaseBill-$otherDebt-$longDebt
    [decimal]$rate2031 = 0.0625
    if ($id -in @('B','C','F')) { $rate2031 -= [decimal]0.004 }
    elseif ($id -eq 'D') { $rate2031 += [decimal]0.0125 }
    $ledger = Audit-TaxState
    [decimal]$unsettled = 221.8
    [decimal]$unappliedVoucher = 0
    if ($fix -ge 2) { $unappliedVoucher = $voucherFace }
    $historicSales = [System.Collections.Generic.List[decimal]]::new()
    $annual = [System.Collections.Generic.List[object]]::new()
    [decimal]$discountFactor = 1
    [decimal]$pv = 0
    [decimal]$maxBalance = 0
    [decimal]$previousRevenue = 0
    [decimal]$ownerDraw = 0
    [decimal]$cumFlow = 0
    for ($n=1; $n -le $years; $n++) {
        $i=$n-1
        $heme = Heme-Drivers $case $n
        $pipeline = Other-Drivers $case $i
        [decimal]$grant = 0
        [decimal]$costRd = $case.Rd[$i]
        [decimal]$costGa = $case.Ga[$i]
        [decimal]$cap = $case.Capex[$i]
        if ($n -eq 1) {
            $tail=[decimal]15/92; $year1=[decimal]350/365
            $grant=[decimal]0.35*$tail+$year1
            $costRd=72*$tail+299*$year1
            $costGa=18*$tail+73*$year1
            $cap=$tail+5*$year1
        }
        $rev=$heme.Rev+$pipeline.Revenue+$grant
        [decimal]$zug = 0.119
        $largeYears = 0
        for ($p=[math]::Max(0,$historicSales.Count-4);$p -lt $historicSales.Count;$p++) {
            if ($historicSales[$p] -ge 810) { $largeYears++ }
        }
        if ($largeYears -ge 2) { $zug=0.15 }
        $historicSales.Add($pipeline.Revenue+$grant)
        $steadyTax=[decimal]0.65*$zug+[decimal]0.35*[decimal]0.27

        $preRecovery = $rev-$heme.Direct-$heme.Fixed-$pipeline.Cost-$pipeline.Fixed-$costRd-$costGa
        $collabProfit=$heme.Rev-$heme.Direct-$heme.Fixed
        $deduction=[math]::Min($unsettled,[math]::Min([decimal]55,[math]::Max([decimal]0,$collabProfit)))
        $unsettled -= $deduction
        [decimal]$voucherOffset=[math]::Min($unappliedVoucher,$deduction)
        $unappliedVoucher -= $voucherOffset
        $amort = $depAsset*[decimal]0.165
        $cashEnd=110+([decimal]$case.MatureCash-110)*([decimal]$n/$years)
        $tradeAssets=6+$heme.Rev*[decimal]0.07+$pipeline.Revenue*[decimal]0.205
        $tradeLiab=6+($heme.Direct+$heme.Fixed)*[decimal]0.18+$pipeline.Revenue*[decimal]0.115+($costRd+$costGa)*[decimal]0.10
        $endLease=$startingLeaseDebt+([decimal]$case.EndLease-$startingLeaseDebt)*([decimal]$n/$years)
        $endLeaseAsset=$endLease-($startGap+([decimal]$case.EndLeaseGap-$startGap)*([decimal]$n/$years))
        if ($Freeze -and $n -gt $case.Fade) {
            $anchor=$annual[$case.Fade-1]
            $multiple=$rev/$anchor.Revenue
            $preRecovery=$multiple*$anchor.RecurringEbit
            $cap=$multiple*$anchor.Capex
            $amort=$multiple*$anchor.DA
            $cashEnd=$multiple*$anchor.Cash
            $tradeAssets=$multiple*$anchor.WCA
            $tradeLiab=$multiple*$anchor.WCL
        }
        $wcChange=($cashEnd-$cash)+($tradeAssets-$wcAssets)-($tradeLiab-$wcLiab)
        $opLeaseMovement=($endLeaseAsset-$leaseAsset)-($endLease-$leaseBill)
        [decimal]$ip = 0
        if ($id -eq 'E' -and $siriusRemaining.ContainsKey($n)) { $ip=[decimal]$siriusRemaining[$n] }
        $regularCapital=$cap-$amort+$wcChange+$opLeaseMovement
        [decimal]$growthCapital=0
        if ($n -gt $years-3) {
            $ongoingCapital = $g/$incrementalReturn * [math]::Max([decimal]0,$preRecovery*(1-$steadyTax))
            $growthCapital = ([decimal]($n-$years+3)/3)*[math]::Max([decimal]0,$ongoingCapital-$regularCapital)
        }
        $invest=$regularCapital+$ip+$growthCapital
        $operating=$preRecovery-$deduction+$voucherOffset
        [decimal]$interest=$longDebt*[decimal]0.017308
        [decimal]$fee=0
        if ($n -eq 5) {
            $oldFraction=[decimal]([datetime]'2031-03-01'-[datetime]'2030-12-16').Days/365
            $interest=$longDebt*($oldFraction*[decimal]0.017308+(1-$oldFraction)*$rate2031)
            $fee=[decimal]9
        }
        elseif ($n -gt 5) { $interest=$longDebt*$rate2031 }
        $incomeBeforeTax=$operating-$interest-$fee
        $tax=Audit-Tax ($incomeBeforeTax-$ip) (2026+$n) $ledger $zug
        $ni=$incomeBeforeTax-$tax
        $adjustedEbitda=$preRecovery+$amort
        [decimal]$netDebt=0
        if (!$SameDebt -and $n -gt 5 -and $adjustedEbitda -gt 0) {
            $netDebt=$invest*$capitalRatio
            if ($netDebt -gt 0) {
                $capacity=[math]::Max([decimal]0,3*$adjustedEbitda-$longDebt)
                $netDebt=[math]::Min($netDebt,$capacity)
            }
        }
        if ($id -eq 'D' -and $n -ge 6 -and $n -le 9) {
            $delever=@(200,180,140,55)
            $netDebt -= [decimal]$delever[$n-6]
        }
        $netDebt=[math]::Max(-$longDebt,$netDebt)
        # Recompute cash flow directly from income and each use of cash.
        $flow=$ni+$amort-$cap-$wcChange-$opLeaseMovement-$ip-$growthCapital+$netDebt
        $discountFactor *= 1+$r
        $pv += $flow/$discountFactor
        $cumFlow += $flow
        $ownerDraw=[math]::Max($ownerDraw,-$cumFlow)
        $programAsset += $growthCapital
        $depAsset += $cap-$amort
        $longDebt += $netDebt
        $netBook += $ni-$ip-$flow
        $assetTotal=$cashEnd+$tradeAssets+$depAsset+$endLeaseAsset+$programAsset
        $liabTotal=$tradeLiab+$endLease+$longDebt+$otherDebt
        $err=[math]::Abs($assetTotal-$liabTotal-$netBook)
        $maxBalance=[math]::Max($maxBalance,$err)
        if ($err -gt [decimal]0.000001) { throw "$id P$n audit balance-sheet difference $err" }
        [decimal]$periodGrowth=0
        if ($previousRevenue -gt 0) { $periodGrowth=$rev/$previousRevenue-1 }
        $annual.Add([pscustomobject][ordered]@{
            ID=$id; P=$n; End=$valuationDate.AddYears($n).ToString('yyyy-MM-dd')
            Revenue=$rev; Heme=$heme.Rev; NonHeme=$pipeline.Revenue; Grant=$grant; Growth=$periodGrowth
            CollaborationBeforeRecovery=$collabProfit; VertexRecovery=$deduction; VoucherOffset=$voucherOffset
            RnD=$costRd; GAndA=$costGa; RecurringEbit=$preRecovery; EBIT=$operating-$ip
            Interest=$interest; RefinancingFee=$fee; Tax=$tax; NormalizedNI=$ni; BookNI=$ni-$ip
            DA=$amort; Capex=$cap; WCInvestment=$wcChange; LeaseNetInvestment=$opLeaseMovement
            PurchasedIP=$ip; OtherInvestment=$opLeaseMovement+$ip+$growthCapital
            GrowthInvestment=$growthCapital; NetInvestment=$invest; NetBorrow=$netDebt
            OwnerCF=$flow; DiscountFactor=1/$discountFactor; PresentValue=$flow/$discountFactor
            Cash=$cashEnd; WCA=$tradeAssets; WCL=$tradeLiab; PPAndE=$depAsset; ROU=$endLeaseAsset
            LeaseLiab=$endLease; NewRights=$programAsset; Assets=$assetTotal
            Liabilities=$liabTotal; Debt=$longDebt; Equity=$netBook
        })
        $cash=$cashEnd; $wcAssets=$tradeAssets; $wcLiab=$tradeLiab
        $leaseBill=$endLease; $leaseAsset=$endLeaseAsset; $previousRevenue=$rev
    }
    $last=$annual[$years-1]
    $tr=$last.Revenue*(1+$g)
    $te=$last.RecurringEbit*(1+$g)
    $tNopat=$te*(1-$steadyTax)
    $tInvest=$g/$incrementalReturn*$tNopat
    $tInterest=$longDebt*$rate2031
    $tTax=[math]::Max([decimal]0,$te-$tInterest)*$steadyTax
    $tNi=$te-$tInterest-$tTax
    [decimal]$tBorrow=0
    if (!$SameDebt) { $tBorrow=$tInvest*$capitalRatio }
    $tCash=$tNi-$tInvest+$tBorrow
    $tv=$tCash/($r-$g)
    $pvTerm=$tv/$discountFactor
    $unfloored=($pv+$pvTerm+$excess)/$diluted
    return [pscustomobject][ordered]@{
        ID=$id; Name=$case.Name; Prob=$case.Probability; Price=[math]::Max([decimal]0,$unfloored)
        Unfloored=$unfloored; PvCash=$pv; PvTerminal=$pvTerm; Excess=$excess
        P1=$annual[0].Revenue; P5=$annual[4].Revenue; P10=$annual[9].Revenue; LastPeriod=$years
        LastGrowth=$last.Growth; LastMargin=$last.RecurringEbit/$last.Revenue; LastDebt=$last.Debt
        R=$incrementalReturn; TRevenue=$tr; TEbit=$te; TTax=$tTax; TInterest=$tInterest; TNopat=$tNopat
        TNet=$tNi; TInvestment=$tInvest; TBorrow=$tBorrow; TOwner=$tCash; TV=$tv
            IssuedVoucher=[decimal](@($annual | ForEach-Object VoucherOffset) | Measure-Object -Sum).Sum
            MaxBalanceError=$maxBalance; PeakOwnerDraw=$ownerDraw
        Annual=$annual
    }
}

$casesByStage=[ordered]@{ Baseline=0; F1=1; F2=2; F3=3; Final=3 }
$steps = @($Run)
if ($Run -eq 'All') { $steps=@('Baseline','F1','F2','Final') }
$allOutcomes = [System.Collections.Generic.List[object]]::new()
foreach ($step in $steps) {
    $version = $casesByStage[$step]
    $current = foreach ($id in $cases.Keys) { Audit-Case $id $modelRate $version }
    [decimal]$raw = 0
    [decimal]$printedWeighted = 0
    foreach ($outcome in $current) {
        $raw += $outcome.Price*$outcome.Prob
        $printedWeighted += [decimal]::Round($outcome.Price,2,[MidpointRounding]::AwayFromZero)*$outcome.Prob
        $allOutcomes.Add([pscustomobject][ordered]@{
            Stage=$step; ID=$outcome.ID; Probability=$outcome.Prob; FairValue=$outcome.Price
            P1=$outcome.P1; P5=$outcome.P5; P10=$outcome.P10; NPVFlows=$outcome.PvCash; NPVTerminal=$outcome.PvTerminal
            OperatingReturn=$outcome.R; TerminalInvestment=$outcome.TInvestment; TerminalBorrow=$outcome.TBorrow
            TerminalNOPAT=$outcome.TNopat; TerminalEBIT=$outcome.TEbit; TerminalNI=$outcome.TNet; TerminalOwner=$outcome.TOwner
            TerminalValue=$outcome.TV; Voucher=$outcome.IssuedVoucher; BalanceError=$outcome.MaxBalanceError
        })
    }
    "Stage $step, rate $modelRate, shares $diluted, L $capitalRatio, weighted (raw) $raw, weighted (printed rows) $printedWeighted"
    if ($WriteFiles -and $step -in @('Baseline','Final')) {
        $current | Where-Object ID -ne 'G' | ForEach-Object { $_.Annual } |
            Export-Csv (Join-Path $PSScriptRoot "03-refute-$($step.ToLowerInvariant())-schedule.csv") -NoTypeInformation
        $current | Select-Object -Property * -ExcludeProperty Annual |
            Export-Csv (Join-Path $PSScriptRoot "03-refute-$($step.ToLowerInvariant())-values.csv") -NoTypeInformation
    }
    if ($step -in @('Baseline','Final')) {
        $alternative = foreach ($id in $cases.Keys) {
            [pscustomobject][ordered]@{
                ID=$id
                Lower=(Audit-Case $id ($modelRate-[decimal]0.01) $version).Price
                Higher=(Audit-Case $id ($modelRate+[decimal]0.01) $version).Price
                NoBorrow=(Audit-Case $id $modelRate $version -SameDebt).Price
                PreFade=(Audit-Case $id $modelRate $version -Freeze).Price
            }
        }
        if ($WriteFiles) {
            $sensitivityName = "03-refute-$($step.ToLowerInvariant())-sensitivities.csv"
            $alternative | Export-Csv (Join-Path $PSScriptRoot $sensitivityName) -NoTypeInformation
        }
    }
}
if ($WriteFiles) { $allOutcomes | Export-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv') -NoTypeInformation }
$allOutcomes | Select-Object Stage,ID,Probability,@{Name='USD';Expression={[decimal]::Round($_.FairValue,6)}},
    @{Name='P1';Expression={[decimal]::Round([decimal]$_.P1,3)}},P5,P10,@{Name='TerminalInvest';Expression={[decimal]::Round([decimal]$_.TerminalInvestment,3)}} |
    Format-Table -AutoSize
