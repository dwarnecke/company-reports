param([switch]$Save)
$ErrorActionPreference = 'Stop'

# Independent reconstruction from the valuation conventions, filed inputs and stated driver assumptions.
# USD billions except shares in billions, rates as decimals, prices in USD.
$yield10 = [decimal]0.0508
$erp = [decimal]0.0462
$r = $yield10+$erp
$g = [decimal]0.035
$shares = [decimal]2.660010
$reportedCommon = [decimal]351.328
$reportedPreferred = [decimal]21.040
$reportedEligible = [decimal]255.300
$reportedCET = [decimal]304.146
$reportedRWA = [decimal]2177.516
$reportedReserve = [decimal]26.272
$parentShare = $reportedEligible/($reportedCommon+$reportedPreferred+$reportedEligible)
$appleCommitmentAllowance = [decimal]2.300
$applePrincipal = [decimal]24
$close = [datetime]'2027-12-30'
$quarterStart = [datetime]'2026-10-01'
$cutoff = [datetime]'2026-12-04'
$quarterEnd = [datetime]'2027-01-01'
$elapsed = [decimal]($cutoff-$quarterStart).Days/($quarterEnd-$quarterStart).Days
$stub = 1-$elapsed
$fiscal = [decimal]337/365
$q4 = @{
    Revenue=[decimal[]](21,22.5,7,-0.5)
    Costs=[decimal[]](11.7,10.75,4.45,0.6)
    Credit=[decimal]3.0; Loss=[decimal]2.55; Hybrid=[decimal]0.34
}
$taxRate = [decimal]0.225
$seed = [decimal[]](1106.118,257.684,343.622,2158,666.335,1251,3000,128,22,19,36,5210,309,183,28,263.675)
$increment = [decimal[]](0.004,0.01,-0.007,0.01,0.004,0.007,0.004,-0.004,-0.005,0.002,0.005,0.009,0.001,-0.004,-0.013,0)
$line = @(0,0,0,0,1,1,1,1,1,1,1,2,2,2,3,3)
$fixedBase = [decimal[]](46.8,43,17.8,2.4)
$variable = [decimal[]](0.52,0.65,0.68,0.20)
$revenueBase = [decimal[]](84,90,28)
$fadeByYear = [decimal[]](0,0,0,0,0,0,0.25,0.5,0.75,1)
$adoptionByYear = [decimal[]](0,0.25,0.52,0.78,1,1,1,1,1,1)
$stressByYear = [decimal[]](0,0,0,0,1,0.42,0.15,0,0,0)
$lossByYear = [decimal[]](0,0,0,0,1,0.58,0.16,0,0,0)
$cases = [ordered]@{
    A=@{ Name='Franchise Compounding'; Probability=[decimal]0.60; Growth=[decimal[]](0.046,0.046,0.055,0.035); CET=[decimal]0.137; Return=[decimal]0.120; Spread=[decimal]0; Coupon=[decimal]0; Capex=[decimal]0; Cost=[decimal]0; Size5=224; Size10=314 }
    B=@{ Name='Relationship Deepening'; Probability=[decimal]0.20; Growth=[decimal[]](0.065,0.064,0.074,0.037); CET=[decimal]0.139; Return=[decimal]0.130; Spread=[decimal]0.001; Coupon=[decimal]0; Capex=[decimal]0.006; Cost=[decimal]0.012; Size5=241; Size10=378 }
    C=@{ Name='Deposit Disintermediation'; Probability=[decimal]0.15; Growth=[decimal[]](0.020,0.038,0.049,0.035); CET=[decimal]0.142; Return=[decimal]0.105; Spread=[decimal]-0.005; Coupon=[decimal]0.004; Capex=[decimal]-0.003; Cost=[decimal]0.017; Size5=208; Size10=261 }
    D=@{ Name='Regulatory Retrenchment'; Probability=[decimal]0.04; Growth=[decimal[]](0.031,0.018,0.041,0.025); CET=[decimal]0.153; Return=[decimal]0.105; Spread=[decimal]-0.001; Coupon=[decimal]0.006; Capex=[decimal]-0.003; Cost=[decimal]0.027; Size5=202; Size10=243 }
    E=@{ Name='Parent Resolution'; Probability=[decimal]0.01 }
}
$published = @{ A=[decimal]308.30; B=[decimal]367.75; C=[decimal]224.31; D=[decimal]219.41; E=[decimal]0 }

function Sum-Amounts([array]$items) {
    $sum = [decimal]0
    foreach ($amount in $items) { $sum += [decimal]$amount }
    return $sum
}

function Assert-Reconciles([decimal]$got,[decimal]$expected,[string]$name) {
    if ([math]::Abs($got-$expected) -gt [decimal]0.00000001) { throw "$name did not reconcile ($got vs $expected)" }
}

function Trace-Case($id,[decimal]$discount,[int]$stage,[bool]$noDebt=$false,[bool]$freeze=$false) {
    if ($id -eq 'E') { return [pscustomobject]@{ Id='E'; Value=[decimal]0; Explicit=0; PvTerminal=0; Rows=@() } }
    $c = $cases[$id]
    $incomeStub = ((50-[decimal]27.5-$q4.Credit)*(1-$taxRate)-$q4.Hybrid)*$elapsed
    $initialBook = $reportedCommon+$incomeStub
    $initialParentDebt = $reportedEligible+[decimal]1.5
    $initialRisk = $reportedRWA+27
    $initialInvested = $initialBook+$reportedPreferred+$initialParentDebt
    $fixedStart = [decimal]39.178
    $bookBridge = $reportedCommon-$reportedCET
    $nonDebtBase = [decimal]979.692+[decimal]7-([decimal]1.65*[decimal]2.655609509)
    $state = @{
        Balances=$seed.Clone(); Book=$initialBook; Debt=$initialParentDebt; Invested=$initialInvested
        Fixed=$fixedStart; WC=[decimal]3.5; Reserve=$reportedReserve; UnusedTax=[decimal]0
    }
    if ($stage -ge 2) { $state.Reserve += ($q4.Credit-$q4.Loss)*$elapsed }
    $rows = [System.Collections.Generic.List[object]]::new()
    $activity = [decimal[]](1,1,1,1)
    $cumulativePV = [decimal]0
    $discountMultiplier = [decimal]1
    $costGrowth = [decimal]1
    $costDivisor = [decimal]1
    for ($j=0; $j -lt 10; $j++) {
        $p = $j+1
        $from = $cutoff.AddYears($j)
        $to = $cutoff.AddYears($p)
        $fade = $fadeByYear[$j]
        $ramp = $adoptionByYear[$j]
        $stress = $stressByYear[$j]
        $creditStress = $lossByYear[$j]
        $marketCut = [decimal]0
        if ($id -eq 'D' -and $p -eq 3) { $marketCut = [decimal]0.135 }
        $pace = [decimal[]]::new(4)
        for ($k=0; $k -lt 4; $k++) {
            $pace[$k] = $g*$fade+$c.Growth[$k]*(1-$fade)
            $activity[$k] *= 1+$pace[$k]
        }
        $end = [decimal[]]::new(16)
        $mean = [decimal[]]::new(16)
        for ($k=0; $k -lt 16; $k++) {
            $change = $pace[$line[$k]] + $increment[$k]*(1-$fade)
            switch ($k) {
                0 { if ($id -eq 'C') { $change -= [decimal]0.016*$ramp }; $change += [decimal]0.006*$stress }
                4 { $change -= $marketCut }
                5 { $change += [decimal]0.006*$stress }
                8 { $change -= $marketCut }
                9 { $change -= $marketCut }
                11 { $change -= [decimal]0.105*$stress; if ($p -in @(6,7)) { $change += [decimal]0.052 } }
                13 { $change += [decimal]0.006*$stress }
                15 { $change += [decimal]0.006*$stress }
            }
            $end[$k] = $state.Balances[$k]*(1+$change)
            $mean[$k] = ($state.Balances[$k]+$end[$k])/2
        }
        $appleEnd = [decimal]0
        $appleAverage = [decimal]0
        if ($p -ge 2) { $appleEnd=$applePrincipal; $appleAverage=$applePrincipal }
        if ($stage -ge 1 -and $p -eq 2) { $appleAverage *= [decimal]($to-$close).Days/($to-$from).Days }
        $cardEnd = $end[1]+$appleEnd
        $cardMean = $mean[1]+$appleAverage
        $loanGross = $cardEnd+$end[2]+$end[4]+$end[12]+$end[14]
        $customerDeposits = $end[0]+$end[5]+$end[13]+$end[15]
        $coupon = [decimal]0.05+$c.Coupon*$ramp+[decimal]0.004*$stress
        $debtInterest = $state.Debt*$coupon
        $retailPrice = [decimal]0.028+($c.Spread-[decimal]0.0005)*$ramp
        $cardFeeYield = [decimal]0.0066
        if ($id -eq 'C') { $cardFeeYield -= [decimal]0.0011*$ramp }
        $attach = [decimal]0
        if ($id -eq 'B') { $attach = $ramp }
        $priceExposed = [decimal[]](
            ($mean[0]*$retailPrice+$mean[3]*$cardFeeYield),
            ($mean[7]*[decimal]0.091+($mean[8]+$mean[9])*[decimal]0.96),
            ($mean[11]*[decimal]0.00365+$activity[2]*[decimal]1.2),0
        )
        $volumeExposed = [decimal[]](
            ($cardMean*([decimal]0.105-[decimal]0.003*$ramp)+$mean[2]*[decimal]0.017+$activity[0]*[decimal]4.6*(1+$attach)),
            ($mean[4]*[decimal]0.020+$mean[5]*([decimal]0.0067+[decimal]0.23*($retailPrice-[decimal]0.0275))+$mean[6]*[decimal]0.00312*(1+[decimal]0.065*$attach)+$mean[10]*[decimal]0.176),
            ($mean[12]*[decimal]0.015+$mean[13]*[decimal]0.012),
            ($activity[3]*[decimal]11.3-$debtInterest)
        )
        $priceFactor = [decimal]1
        if ($p -eq 5) { $priceFactor = ($rows[3].Revenue*[decimal]0.942-(Sum-Amounts $volumeExposed))/(Sum-Amounts $priceExposed) }
        if ($p -eq 6) { $priceFactor = [decimal]0.925 }
        if ($p -eq 7) { $priceFactor = [decimal]0.975 }
        $segments = [decimal[]]::new(4)
        $costs = [decimal[]]::new(4)
        $costGrowth *= [decimal]1.04
        $costDivisor *= [decimal]1.009
        for ($k=0; $k -lt 4; $k++) {
            $segments[$k] = $volumeExposed[$k]+$priceExposed[$k]*$priceFactor
            $volumeCost = $activity[$k]
            if ($k -lt 3) { $volumeCost = [decimal]0.35*$volumeCost+[decimal]0.65*$segments[$k]/$revenueBase[$k] }
            $costs[$k] = ($costGrowth*(1-$variable[$k])+$volumeCost*$variable[$k])*$fixedBase[$k]*(1+$c.Cost*$ramp)/$costDivisor
        }
        if ($id -eq 'D' -and $p -in @(3,4,5,6)) { $costs[1] += [decimal]2.2 }
        if ($id -eq 'B' -and $p -le 5) { $costs[0]+=[decimal]1.25*$ramp; $costs[2]+=[decimal]0.5*$ramp }
        $seasoned = [decimal]0
        if ($p -ge 8) { $seasoned = [decimal]($p-7)/3 }
        $writeOff = $cardMean*([decimal]0.032+[decimal]0.054*$creditStress+[decimal]0.010*$seasoned) +
            $mean[2]*([decimal]0.0016+[decimal]0.012*$creditStress) +
            $mean[4]*([decimal]0.0034+[decimal]0.014*$creditStress+[decimal]0.006*$seasoned) +
            $mean[12]*([decimal]0.0004+[decimal]0.0024*$creditStress)+$mean[14]*[decimal]0.003
        $reserve = $cardEnd*[decimal]0.061+$end[2]*[decimal]0.004+$end[4]*[decimal]0.013+$end[12]*[decimal]0.002+$end[14]*[decimal]0.005+$loanGross*[decimal]0.019*$creditStress
        $preferredIncome = [decimal]1.35
        $rawNextYearRevenue = Sum-Amounts $segments
        if ($p -eq 1) {
            for ($k=0; $k -lt 4; $k++) {
                $segments[$k] = $stub*$q4.Revenue[$k]+$fiscal*$segments[$k]
                $costs[$k] = $stub*$q4.Costs[$k]+$fiscal*$costs[$k]
            }
            $writeOff = $fiscal*$writeOff+$stub*$q4.Loss
            $debtInterest = $fiscal*$debtInterest+[decimal]3.2*$stub
            $preferredIncome = $fiscal*$preferredIncome+$stub*$q4.Hybrid
        }
        $reserveTransfer = [decimal]0
        if ($stage -ge 3 -and $p -eq 2) { $reserveTransfer=$appleCommitmentAllowance }
        $lossProvision = $writeOff+$reserve-$state.Reserve-$reserveTransfer
        $netRevenue = Sum-Amounts $segments
        $opex = Sum-Amounts $costs
        $pretax = $netRevenue-$opex-$lossProvision
        $capexRate = [decimal]0.053+$c.Capex*(1-$fade)+[decimal]0.0015*$stress
        $daRatio = [decimal]0.047
        $wcRatio = [decimal]0.018
        if ($freeze -and $p -gt 6) {
            $reference = $rows[5]
            $pretax = $netRevenue*$reference.Margin
            $opex = $netRevenue-$lossProvision-$pretax
            $capexRate = $reference.Capex/$reference.Revenue
            $daRatio = $reference.DA/$reference.Revenue
            $wcRatio = $reference.WC/$reference.Revenue
        }
        $credit = [decimal]0
        if ($p -le 5) { $credit=[decimal]0.24 }
        $tax = $taxRate*$pretax-$credit
        if ($stage -ge 4) {
            if ($tax -lt 0) {
                $state.UnusedTax += -$tax
                $tax = 0
            } else {
                $used = [math]::Min([decimal]$state.UnusedTax,[decimal]([decimal]0.80*$tax))
                $state.UnusedTax -= $used
                $tax -= $used
            }
        }
        $netCommon = $pretax-$tax-$preferredIncome
        $capex = $netRevenue*$capexRate
        $da = $netRevenue*$daRatio
        if ($p -eq 1) { $da = $rawNextYearRevenue*$fiscal*$daRatio+[decimal]2.5*$stub }
        $fixed = $state.Fixed+$capex-$da
        $wc = $netRevenue*$wcRatio
        $risk = $initialRisk*([decimal]0.65*$loanGross/1605+[decimal]0.25*($end[8]+$end[9])/41+[decimal]0.10*$opex/110)*(1+[decimal]0.035*$stress)+($fixed-$fixedStart)+($wc-[decimal]3.5)
        $targetCET = $risk*([decimal]0.1395*(1-$ramp)+$c.CET*$ramp+[decimal]0.004*$stress)
        $bookBridge *= [decimal]1.01
        $fundedInvestment = ($targetCET+$bookBridge-$initialBook)/(1-$parentShare)
        $targetDebt = $initialParentDebt+$parentShare*$fundedInvestment
        $fundingSupplement = [decimal]0
        if ($noDebt) {
            $endDebt = $state.Debt
        } else {
            $fundingSupplement = [math]::Max([decimal]0,[decimal]($risk*[decimal]0.105-$targetDebt))
            $endDebt = $targetDebt+$fundingSupplement
        }
        $invested = $initialInvested+$fundedInvestment+$fundingSupplement
        $endBook = $invested-$endDebt-$reportedPreferred
        $borrow = $endDebt-$state.Debt
        $otherNet = $invested-$state.Invested-($fixed-$state.Fixed)-($wc-$state.WC)
        # Derive common cash independently from equity conservation, then test the owner cash equation.
        $owner = $netCommon+$state.Book-$endBook
        Assert-Reconciles $owner ($netCommon+$da-$capex-($wc-$state.WC)-$otherNet+$borrow) "Owner cash $id/$p"
        $repo = [decimal]712.392*($end[8]+$end[9])/41
        $opDebt = $nonDebtBase*([decimal]0.62*$repo/[decimal]712.392+[decimal]0.38*$customerDeposits/2803)
        if ($stage -ge 3) {
            $opDebt -= $appleCommitmentAllowance*([decimal]0.62*$repo/[decimal]712.392+[decimal]0.38*$customerDeposits/2803)
            if ($p -eq 1) { $opDebt += $appleCommitmentAllowance }
        }
        $liabilities = $customerDeposits+$repo+$opDebt+$endDebt
        $grossCapitalFunding = $customerDeposits+$repo+$opDebt+$invested
        $netLoans = $loanGross-$reserve
        $nonLoanOther = $opDebt*[decimal]0.4
        $liquid = $grossCapitalFunding-$netLoans-$fixed-$wc-$nonLoanOther
        $assets = $netLoans+$fixed+$wc+$nonLoanOther+$liquid
        Assert-Reconciles $assets ($liabilities+$endBook+$reportedPreferred) "Balance $id/$p"
        if ($liquid -le 0) { throw "Negative liquid assets $id/$p" }
        $discountMultiplier *= 1+$discount
        $cumulativePV += $owner/$discountMultiplier
        $rows.Add([pscustomobject]@{
            Id=$id; Period=$p; EndDate=$to.ToString('yyyy-MM-dd'); CCB=$segments[0]; CIB=$segments[1]; AWM=$segments[2]; Corp=$segments[3]; Revenue=$netRevenue
            Opex=$opex; Provision=$lossProvision; Tax=$tax; PreferredExpense=$preferredIncome; PreTax=$pretax; Margin=$pretax/$netRevenue; CommonIncome=$netCommon
            DA=$da; Capex=$capex; WC=$wc; DeltaWC=$wc-$state.WC; Reinvestment=$otherNet; Borrow=$borrow; Owner=$owner; PV=$owner/$discountMultiplier
            Loans=$netLoans; Deposits=$customerDeposits; OtherLiab=$opDebt; Assets=$assets; Liabilities=$liabilities; Debt=$endDebt; Common=$endBook; RWA=$risk
            CET1=($endBook-$bookBridge)/$risk; Preferred=$reportedPreferred; Fixed=$fixed; FundedAllowance=$reserve; Liquidity=$liquid; ParentInterest=$debtInterest
            Capital=$invested; ChargeOff=$writeOff
        })
        $state.Balances=$end; $state.Book=$endBook; $state.Debt=$endDebt; $state.Invested=$invested; $state.Reserve=$reserve; $state.Fixed=$fixed; $state.WC=$wc
    }
    $terminalBase=$rows[9]
    $termOperating=($terminalBase.PreTax+$terminalBase.ParentInterest)*(1+$g)
    $terminalNopat=$termOperating*(1-$taxRate)
    $terminalNetInvestment=$terminalNopat*$g/$c.Return
    $terminalNetCommon=$terminalNopat-$terminalBase.Debt*([decimal]0.05+$c.Coupon)*(1-$taxRate)-$terminalBase.PreferredExpense
    $terminalBorrow=$parentShare*$terminalNetInvestment
    if ($noDebt) { $terminalBorrow=0 }
    $termCash=$terminalNetCommon+($terminalBorrow-$terminalNetInvestment)
    $termValue=$termCash/($discount-$g)
    $pvt=$termValue/$discountMultiplier
    $perShare=($cumulativePV+$pvt)/$shares
    return [pscustomobject]@{
        Id=$id; Value=[math]::Max([decimal]0,[decimal]$perShare); Raw=$perShare; Explicit=$cumulativePV; PvTerminal=$pvt
        Nopat=$terminalNopat; TermReinv=$terminalNetInvestment; TermBorrow=$terminalBorrow; TermCash=$termCash; TermValue=$termValue; Rows=$rows
    }
}

Assert-Reconciles ([decimal]121/([decimal]1.10*[decimal]1.10)) 100 'Decimal arithmetic'
Assert-Reconciles (Sum-Amounts @($cases.Values | ForEach-Object Probability)) 1 'Probabilities'
"Stub days elapsed $($cutoff.Subtract($quarterStart).Days), remaining $($quarterEnd.Subtract($cutoff).Days); Apple effective P2 days $($cutoff.AddYears(2).Subtract($close).Days) / $($cutoff.AddYears(2).Subtract($cutoff.AddYears(1)).Days)"
$stageValues = @{}
for ($stage=0; $stage -le 4; $stage++) {
    $stageValues[$stage]=@{}
    $weight=[decimal]0
    foreach ($id in $cases.Keys) {
        $trace=Trace-Case $id $r $stage
        $stageValues[$stage][$id]=$trace.Value
        $weight+=$trace.Value*$cases[$id].Probability
        if ($stage -eq 0) {
            Assert-Reconciles ([math]::Round($trace.Value,2)) $published[$id] "Published value $id"
            if ($id -ne 'E') {
                $previous=Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
                foreach ($row in $trace.Rows) {
                    $old=$previous[$row.Period-1]
                    foreach ($pair in @(@('Revenue','Revenue'),@('Assets','Assets'),@('Liabilities','Liabilities'),@('Common','CommonBook'),@('Owner','Owner'),@('PV','PV'),@('CommonIncome','CommonIncome'),@('Borrow','Borrowing'))) {
                        Assert-Reconciles $row.($pair[0]) ([decimal]$old.($pair[1])) "$id $($row.Period) $($pair[0])"
                    }
                }
            }
        }
        'Stage {0} {1}: {2:F8}' -f $stage,$id,$trace.Value
        if ($stage -eq 4 -and $id -ne 'E') {
            $low=(Trace-Case $id ($r-[decimal]0.01) 4).Value
            $high=(Trace-Case $id ($r+[decimal]0.01) 4).Value
            $nd=(Trace-Case $id $r 4 $true).Value
            $fr=(Trace-Case $id $r 4 $false $true).Value
            'Sensitivity {0}: {1:F2} | {2:F2} | {3:F2} | {4:F2}' -f $id,$low,$high,$nd,$fr
            'Terminal {0}: NOPAT {1:F6}, investment {2:F6}, borrowing {3:F6}, cash {4:F6}, value {5:F6}, explicit PV {6:F6}, terminal PV {7:F6}' -f $id,$trace.Nopat,$trace.TermReinv,$trace.TermBorrow,$trace.TermCash,$trace.TermValue,$trace.Explicit,$trace.PvTerminal
            foreach ($row in $trace.Rows) {
                'Schedule {0}{1}: {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F2}' -f $id,$row.Period,$row.Revenue,$row.Provision,$row.Tax,$row.CommonIncome,$row.DA,$row.Capex,$row.DeltaWC,$row.Reinvestment,$row.Borrow,$row.Owner,$row.Assets,$row.Liabilities,$row.Common
            }
            if ($Save) { $trace.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv") }
        }
    }
    'Stage {0} weighted: {1:F8}' -f $stage,$weight
}
$final=@(foreach ($id in $cases.Keys) {
    [pscustomobject][ordered]@{ name=$cases[$id].Name; probability=$cases[$id].Probability; fair_value=[math]::Round([decimal]$stageValues[4][$id],2) }
})
$reposted=Sum-Amounts @($final | ForEach-Object { $_.probability*$_.fair_value })
'Printed-value sum: {0:F8}, weighted fair value {1:F2}' -f $reposted,$reposted
$json=ConvertTo-Json -InputObject $final
$parsed=ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $final.Count) { throw 'JSON array count' }
for ($i=0; $i -lt $final.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON schema mismatch' }
    if ($parsed[$i].name -ne $final[$i].name -or [decimal]$parsed[$i].fair_value -ne $final[$i].fair_value -or [decimal]$parsed[$i].probability -ne $final[$i].probability) { throw 'JSON data mismatch' }
    $probability = [decimal]$parsed[$i].probability
    $step = [decimal]0.05
    if ($probability -lt [decimal]0.10) { $step=[decimal]0.01 }
    if ($probability % $step -ne 0) { throw 'Invalid probability step' }
}
if ([math]::Abs((Sum-Amounts @($parsed | ForEach-Object Probability))-1) -gt [decimal]0.000000001) { throw 'JSON probabilities do not sum to one' }
$json


