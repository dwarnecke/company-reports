$ErrorActionPreference = 'Stop'

# Import the recorded driver declarations alone, without using the Refute DCF.
$sourceText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '04-refute-recompute.ps1') -Encoding UTF8 -Raw
$sourceEnd = $sourceText.IndexOf('# SEC consolidated operations and cash flows')
if ($sourceEnd -lt 0) { throw 'Driver declarations were not found.' }
. ([scriptblock]::Create($sourceText.Substring(0,$sourceEnd)))

$expected = [ordered]@{
    A = [decimal[]]@(6.907619164272661, 6.911132746042395, 6.911132746042388)
    B = [decimal[]]@(8.107989692326123, 8.133495902546728, 7.936738633960265)
    C = [decimal[]]@(4.245075909077385, 4.251875869174572, 4.251801892739678)
    D = [decimal[]]@(1.009683524612914, 1.009965035111382, 1.009965035111382)
    E = [decimal[]]@(0,0,0)
}
$names = [ordered]@{
    A='CASGEVY Franchise'; B='Two Franchises'; C='Pipeline Replacement'
    D='Commercial Displacement'; E='Distressed Recapitalization'
}
$tolerance = [decimal]0.000000001
$invariant = [Globalization.CultureInfo]::InvariantCulture

function Assert-Near([decimal]$Actual, [decimal]$Target, [string]$Check) {
    if ([Math]::Abs($Actual-$Target) -gt $tolerance) { throw "$Check expected $Target, got $Actual." }
}
function Get-Divisor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    for ($y=1; $y -le $Period; $y++) { $factor *= 1+$Rate }
    return $factor
}
function Round-Cents([decimal]$Value) { return [Math]::Round($Value,2,[MidpointRounding]::AwayFromZero) }
function Parse-Decimal([string]$Number) { return [decimal]::Parse($Number,$invariant) }

Assert-Near (121 / (Get-Divisor ([decimal]0.10) 2)) 100 'Known discount'
Assert-Near $discountRate ([decimal]0.0934) 'Discount rate'
Assert-Near $shares ([decimal]98.836904) 'Diluted shares'
$earlySwiss = $swissBalances[0] / 4
$remainingSwiss = [decimal[]]@($earlySwiss,$earlySwiss,$earlySwiss,
    ($swissBalances[1]-$swissBalances[0]),($swissBalances[2]-$swissBalances[1]),($swissBalances[3]-$swissBalances[2]))
$threshold = $swissThresholdEur * $usdPerEur
$topupRate = ($minimumSwissRate-$swissTax) * (1-$swissExcludedShare)
Assert-Near $threshold ([decimal]817.05) 'Swiss scope threshold'

$q4Sales = $q4.Units*$q4.Price
$q4Program = $partnerShare*($q4Sales*(1-$q4.VertexVariable)-$q4.VertexFixed-$q4.VertexDevelopment)-$q4.OwnCasgevy
$q4Profit = $q4Program+$q4.Grant-$q4.Development-$q4.Overhead
$q4Cash = $q4Profit-$q4.CashTax+$q4.DandA-$q4.Capex-$q4.WcUse-$q4.LeaseNetInvestment+$q4.Sbc+$q4.InvestmentIncome
$cashAtCutoff = $cashAndListed + $q4Cash*2/3 - $q4.SiriusPaid + $privateInvestments*$privateRecovery - $trappedCash
$excess = $cashAtCutoff-$minimumCash-$noteAccruedSeptember-$faceDebt*$noteCoupon/6
$latestOperatingCapital = $bookEquity+$bookDebt+$noteAccruedSeptember-$cashAndListed-$privateInvestments+$minimumCash
$debtShare = $bookDebt/$latestOperatingCapital
$cutoffWc = $opCurrentAssetsSeptember-$opCurrentLiabilitiesSeptember+$q4.WcUse*2/3+$q4.SiriusPaid
$cutoffGap = $leaseLiabilitySeptember-$leaseAssetSeptember-$q4.LeaseNetInvestment*2/3
Assert-Near $excess ([decimal]2115.0842) 'Opening excess'
Assert-Near $latestOperatingCapital ([decimal]27.433) 'Opening operating capital'

function Get-ReviewTax([decimal]$Profit,[decimal]$Mix,[int]$Period,[hashtable]$Ledger) {
    $positive = [Math]::Max($Profit,[decimal]0)
    $us = $usBaseTaxableIncome+$positive*$Mix
    $local = $Profit-$us
    $usTax = $us*($federalTax+$stateTax)
    if ($null -eq $Ledger) { return $usTax+[Math]::Max($local,[decimal]0)*$swissTax }
    if ($local -lt 0) {
        $Ledger.Loss[$Period+$swissLossYears] -= $local
    } else {
        for ($expiry=$Period; $expiry -lt $Ledger.Loss.Count -and $local -gt 0; $expiry++) {
            $used = [Math]::Min($local,$Ledger.Loss[$expiry])
            $local -= $used
            $Ledger.Loss[$expiry] -= $used
        }
    }
    $Ledger.Loss[$Period] = 0
    $available = $positive*$Mix*$federalTax*$incrementalFederalCreditUse
    for ($j=0; $j -lt $Ledger.Credit.Count; $j++) {
        if ($valuationDate.AddYears($Period).Year -ge $Ledger.Expiry[$j]) { $Ledger.Credit[$j]=0 }
        $used = [Math]::Min($available,$Ledger.Credit[$j])
        $Ledger.Credit[$j] -= $used
        $usTax -= $used
        $available -= $used
    }
    return $usTax+[Math]::Max($local,[decimal]0)*$swissTax
}

function Measure-ReviewCase([string]$Id,[int]$Stage) {
    $case = $cases[$Id]
    $f = $case.Franchise
    $ledger = @{Loss=[decimal[]]::new(33); Credit=[decimal[]]@($orphanCredit,$researchCredit);
        Expiry=@($orphanFirstExpiry,$researchFirstExpiry)}
    if ($Stage -eq 0) { $ledger.Expiry[1]=$orphanFirstExpiry }
    for ($p=4; $p -le 9; $p++) {
        $ledger.Loss[$p] = $filedSwissNol/$filedNolVintages
        if ($Stage -ge 2) { $ledger.Loss[$p] = $remainingSwiss[$p-4] }
    }
    $ledger.Loss[10]=$estimated2026SwissNol
    $debt = $faceDebt
    $beginWc = $cutoffWc+$minimumCash
    $leaseGap = $cutoffGap
    $vertexBalance = $vertexDeferredCosts
    [decimal]$pv = 0
    [decimal]$divisor = 1
    $reported = [decimal[]]::new(11)
    $flows = [decimal[]]::new(11)
    for ($p=1; $p -le 10; $p++) {
        $i=$p-1
        $sales=$f.Units[$i]*$f.Price[$i]
        $program=$partnerShare*($sales*(1-$f.Variable[$i])-$f.Fixed[$i]-$f.VertexDevelopment[$i])-$f.OwnCasgevy[$i]
        $other=$case.OtherRevenue[$i]
        $corporate=$other-$case.Development[$i]-$case.Overhead[$i]
        $netCapex=$case.Capex[$i]-$case.DandA[$i]
        if ($p -eq 1) {
            $sales=($sales*11+$q4Sales*4)/12
            $program=($program*11+$q4Program*4)/12
            $other=($other*11+$q4.Grant*4)/12
            $corporate=($corporate*11+($q4.Grant-$q4.Development-$q4.Overhead)*4)/12
            $netCapex=($netCapex*11+($q4.Capex-$q4.DandA)*4)/12
        }
        [decimal]$franchise=0
        [decimal]$cost=0
        [decimal]$milestone=0
        if ($Id -eq 'B') {
            $franchise=$ctxUnits[$i]*$ctxPrice[$i]
            $cost=$franchise*$ctxCostShare+$ctxFixed[$i]
        }
        if ($Id -eq 'C') {
            $retention=$zugoUsMix*$zugoUsProfitShare*$zugoUsProgramMargin+(1-$zugoUsMix)*$zugoExUsRoyalty
            $franchise=$zugoUnits[$i]*$zugoPrice[$i]*$retention
            $milestone=$partnerCashMilestones[$i]
        }
        $reported[$p]=$other+$franchise+$milestone
        $economicRevenue=$partnerShare*$sales+$other+$franchise
        $ebit=$program+$corporate+$franchise-$cost+$milestone
        $coupon=$noteCoupon
        if ($p -ge 5) { $coupon=$case.Refi }
        if ($p -eq 5) { $coupon+=($noteCoupon-$case.Refi)/4 }
        $pretax=$ebit-$debt*$coupon
        $endWc=$economicRevenue*$case.WC-$case.Legacy[$i]+$case.Cash[$i]
        $refund=[Math]::Min($vertexBalance,[Math]::Max([decimal]0,[Math]::Min($program,$modeledAnnualRecoveryCap)))
        $vertexBalance-=$refund
        $investment=$netCapex+($endWc-$beginWc)+($leaseGap-$case.LeaseGap[$i])+$case.Acquired[$i]+$refund
        $newDebt=[Math]::Min($case.Draw[$i],[Math]::Max([decimal]0,$debtShare*$investment))-
            [Math]::Min($case.Repay[$i],$debt)
        $flows[$p]=$pretax-(Get-ReviewTax $pretax $case.US $p $ledger)-$investment+$newDebt
        $debt+=$newDebt
        $beginWc=$endWc
        $leaseGap=$case.LeaseGap[$i]
        $divisor*=1+$discountRate
        $pv+=$flows[$p]/$divisor
    }
    Assert-Near $debt 0 "$Id terminal opening debt"
    $g=$case.G
    $termProfit=$ebit*(1+$g)
    $p11Nopat=$termProfit-(Get-ReviewTax $termProfit $case.US 11 $null)
    $p11Investment=$p11Nopat*$g/$discountRate
    $steady=($p11Nopat-$p11Investment)/($discountRate-$g)
    [decimal]$attributes=0
    [decimal]$offsets=0
    $profitLater=$ebit
    $programLater=$program
    [decimal]$terminalFactor=1
    for ($p=11; $p -le 40; $p++) {
        $profitLater*=1+$g
        $programLater*=1+$g
        $terminalFactor*=1+$discountRate
        if ($p -le (10+$remainingTaxYears)) {
            $attributes+=((Get-ReviewTax $profitLater $case.US $p $null)-(Get-ReviewTax $profitLater $case.US $p $ledger))/$terminalFactor
        }
        $paid=[Math]::Min($vertexBalance,[Math]::Max([decimal]0,[Math]::Min($programLater,$modeledAnnualRecoveryCap)))
        $vertexBalance-=$paid
        $offsets+=$paid/$terminalFactor
    }
    $scope=0
    [decimal]$topupPv=0
    if ($Stage -ge 3 -and $g -gt 0 -and $ebit -gt 0) {
        $scopeRevenue=$reported[10]
        $scopeProfit=$ebit
        $history=[Collections.Generic.Queue[bool]]::new()
        for ($p=7; $p -le 10; $p++) { $history.Enqueue($reported[$p] -ge $threshold) }
        for ($p=11; $p -le 600; $p++) {
            $scopeRevenue*=1+$g
            $scopeProfit*=1+$g
            if (@($history | Where-Object { $_ }).Count -ge 2) { $scope=$p; break }
            $null=$history.Dequeue()
            $history.Enqueue($scopeRevenue -ge $threshold)
        }
        if ($scope -gt 0) {
            $annualGrowth=$scopeProfit*(1-$case.US)/($discountRate-$g)
            $annualFlat=$usBaseTaxableIncome/$discountRate
            $topupPv=($annualGrowth-$annualFlat)*$topupRate*(1-$g/$discountRate)/
                (Get-Divisor $discountRate ($scope-11))
        }
    }
    $terminalPv=($steady+$attributes-$offsets-$topupPv)/$divisor
    $raw=($pv+$terminalPv+$excess)/$shares
    [pscustomobject]@{
        Share=[Math]::Max([decimal]0,$raw); PV=$pv; TerminalPV=$terminalPv; P1=$flows[1]
        Investment11=$p11Investment; Scope=$scope; Topup10=$topupPv
    }
}

$refuteDoc=Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Encoding UTF8 -Raw
$compareDoc=Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\05-compare.md') -Encoding UTF8 -Raw
$weighDoc=Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\02-weigh.md') -Encoding UTF8 -Raw
function Assert-PriorChange([string]$Doc,[string]$Finding,[string]$Id,[decimal]$Probability,[decimal]$Before,[decimal]$After) {
    $pattern='(?m)^\|\s*{0}\s*\|\s*{1}(?:,[^|]*)?\s*\|\s*(\d+\.\d+)\s*\u2192\s*(\d+\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\u2192\s*\$(\d+\.\d+)\s*\|'
    $match=[regex]::Match($Doc,($pattern -f $Finding,$Id))
    if (!$match.Success) { throw "Missing $Finding change log for $Id." }
    Assert-Near (Parse-Decimal $match.Groups[1].Value) $Probability "$Finding $Id probability before"
    Assert-Near (Parse-Decimal $match.Groups[2].Value) $Probability "$Finding $Id probability after"
    Assert-Near (Parse-Decimal $match.Groups[3].Value) (Round-Cents $Before) "$Finding $Id value before"
    Assert-Near (Parse-Decimal $match.Groups[4].Value) (Round-Cents $After) "$Finding $Id value after"
}

$weighted=[decimal[]]::new(4)
[decimal]$printedTotal=0
[decimal]$probabilityTotal=0
[decimal]$burn=0
foreach ($amount in $distressBurn) { $burn+=$amount }
$est=$cashAtCutoff+$distressRights+$distressNetPhysicalProceeds-$burn
$claims=$faceDebt+$distressAccruedInterest+$distressLeaseAndExit+$distressOtherClaims
$distressRaw=($est-$claims)/(Get-Divisor $discountRate $distressYear)/$shares
$finalRows=@(
    foreach ($id in $names.Keys) {
        $prob=$distressProbability
        $value=[Math]::Max([decimal]0,$distressRaw)
        if ($id -ne 'E') {
            $prob=$cases[$id].Probability
            $runs=@(0..3 | ForEach-Object { Measure-ReviewCase $id $_ })
            $value=$runs[3].Share
            Assert-Near $runs[0].Share $expected[$id][0] "$id Model"
            Assert-Near $runs[1].Share $expected[$id][1] "$id R1"
            Assert-Near $runs[2].Share $runs[1].Share "$id R2"
            Assert-Near $value $expected[$id][2] "$id Refute and Compare"
            Assert-PriorChange $refuteDoc 'R1' $id $prob $runs[0].Share $runs[1].Share
            if ($id -ne 'D') { Assert-PriorChange $refuteDoc 'R3' $id $prob $runs[2].Share $value }
            Assert-PriorChange $compareDoc 'C7' $id $prob $value $value
            if ($id -eq 'B' -and $runs[3].Scope -ne 17) { throw 'B is expected to enter Swiss scope in P17.' }
            for ($k=0; $k -le 3; $k++) { $weighted[$k]+=$prob*$runs[$k].Share }
            Write-Host "$id P1 owner cash $($runs[3].P1), explicit PV $($runs[3].PV), PV of terminal $($runs[3].TerminalPV), P11 investment $($runs[3].Investment11)"
        } else {
            Assert-Near $value $expected.E[2] 'E recovery floor'
        }
        if ($prob -le 0 -or ($prob % [decimal]0.05) -ne 0) { throw "Invalid Weigh step for $id." }
        $weighPattern='(?m)^\|\s*{0}\s*\|\s*{1}\s*\|[^\r\n]*\|\s*{2:F2}\s*\|' -f $id,$names[$id],$prob
        if ($weighDoc -notmatch $weighPattern) { throw "Weigh probability mismatch for $id." }
        $rounded=Round-Cents $value
        $priorPattern='(?m)^\|\s*{0}\s*\|\s*{1}\s*\|\s*{2:F2}\s*\|\s*\${3:F2}\s*\|' -f $id,$names[$id],$prob,$rounded
        foreach ($priorDoc in @($refuteDoc,$compareDoc)) {
            if ($priorDoc -notmatch $priorPattern) { throw "Prior outcome table mismatch for $id." }
        }
        $probabilityTotal+=$prob
        $printedTotal+=$prob*$rounded
        [pscustomobject]@{Id=$id; name=$names[$id]; probability=$prob; fair_value=$rounded; audited=$value}
    }
)
Assert-Near $probabilityTotal 1 'Probability sum'
Assert-Near ($weighted[1]-$weighted[0]) ([decimal]0.007257048386351) 'R1 weighted change'
Assert-Near ($weighted[2]-$weighted[1]) 0 'R2 weighted change'
Assert-Near ($weighted[3]-$weighted[2]) ([decimal]-0.039358851360785) 'R3 weighted change'
Assert-Near (Round-Cents $printedTotal) (Round-Cents $weighted[3]) 'Weighted value at displayed precision'

$finalRows | Format-Table -AutoSize
"R1, R2 and R3 effects: $($weighted[1]-$weighted[0]), $($weighted[2]-$weighted[1]), $($weighted[3]-$weighted[2])"
"Weighted from full precision: $($weighted[3]); weighted from printed rows: $printedTotal"
"E unfloored: $distressRaw"
$lines=@(
    foreach ($row in $finalRows) {
        $jsonName=ConvertTo-Json $row.name -Compress
        $probText=$row.probability.ToString('0.00',$invariant)
        $valueText=$row.fair_value.ToString('0.00',$invariant)
        '  {"name": ' + $jsonName + ', "probability": ' + $probText + ', "fair_value": ' + $valueText + '}'
    }
)
$newLine=[Environment]::NewLine
$json='['+$newLine+($lines -join (','+$newLine))+$newLine+']'
$decoded=ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne $finalRows.Count) { throw 'JSON row count differs from the table.' }
for ($i=0; $i -lt $decoded.Count; $i++) {
    $row=$decoded[$i]
    $table=$finalRows[$i]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $row.name -cne $table.name -or $row.probability -is [string] -or $row.fair_value -is [string]) {
        throw "Bad JSON structure for row $i."
    }
    Assert-Near ([decimal]$row.probability) $table.probability "JSON probability $i"
    Assert-Near ([decimal]$row.fair_value) $table.fair_value "JSON value $i"
}
'JSON round-trip passed.'
$json
