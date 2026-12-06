# SAP review-stage final independent recomputation
# Valuation date: 2026-11-09. Amounts are EUR millions except EUR/ADS.
# This is a third calculation engine: it loads only the disclosed outcome driver
# arrays from the model-stage file and rebuilds revenue, income, owner cash,
# financing, balances, discounting, terminal value, partition tests and JSON.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]1 + [decimal]2 * [decimal]3
if ($known -ne [decimal]7) { throw 'Decimal arithmetic test failed' }

function RVDec([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function RVFmt([decimal]$x,[int]$n=6) { $x.ToString("N$n") }

. .\03-model-dcf.ps1 > $null

$rvShares = RVDec '1157'
$rvOpeningDebt = RVDec '8550'
$rvOpeningEquity = RVDec '46461'
$rvExcessLiquidity = RVDec '6763'
$rvEquitySecurities = RVDec '6574'
$rvExcessAssets = $rvExcessLiquidity+$rvEquitySecurities
$rvOriginalCapital = RVDec '44248'
$rvCorrectCapital = $rvOpeningEquity+$rvOpeningDebt-$rvExcessLiquidity-$rvEquitySecurities
$rvOriginalL = $rvOpeningDebt/$rvOriginalCapital
$rvCorrectL = $rvOpeningDebt/$rvCorrectCapital
$rvOriginalR = (RVDec '0.0486')+(RVDec '0.0420')
$rvCorrectR = (RVDec '0.0486')+(RVDec '0.0441')
$rvReviewR = (RVDec '0.0488')+(RVDec '0.0441')
$rvNci = RVDec '0.01'
$rvInterest = @((RVDec '0.0323'),(RVDec '0.0350'),(RVDec '0.0400'),(RVDec '0.0450'),(RVDec '0.0450'),(RVDec '0.0450'),(RVDec '0.0450'),(RVDec '0.0450'),(RVDec '0.0450'),(RVDec '0.0450'))

function RVPV($rows,[decimal]$rate,[decimal]$terminalCash,[decimal]$g,[bool]$hasTerminal) {
    [decimal]$factor=1; [decimal]$explicit=0
    foreach($row in $rows){
        $factor *= ([decimal]1+$rate)
        $explicit += [decimal]$row.OwnerCash/$factor
    }
    [decimal]$terminalValue=0; [decimal]$pvTerminal=0
    if($hasTerminal){
        $terminalValue=$terminalCash/($rate-$g)
        $pvTerminal=$terminalValue/$factor
    }
    [pscustomobject]@{Explicit=$explicit;TerminalValue=$terminalValue;PvTerminal=$pvTerminal;Total=$explicit+$pvTerminal}
}

function RVOutcome($cfg,[decimal]$rate,[decimal]$leverage,[decimal]$openingCapital) {
    [decimal]$cloud=24521; [decimal]$software=10745; [decimal]$services=4121
    [decimal]$priorRevenue=$cloud+$software+$services
    [decimal]$priorRecurring=$cloud+$software
    [decimal]$debt=$rvOpeningDebt; [decimal]$capital=$openingCapital
    $rows=@(); [int]$erosion=0; [int]$cost=0; [int]$ai=0; [decimal]$maxBalanceError=0

    for($i=0;$i -lt 10;$i++){
        $p=$i+1
        if($cfg.DefaultPeriod -gt 0 -and $p -gt $cfg.DefaultPeriod){
            $rows += [pscustomobject]@{Period=$p;EndDate=([datetime]'2026-11-09').AddYears($p).ToString('yyyy-MM-dd');Revenue=[decimal]0;RecurringGrowth=[decimal]-1;EBIT=[decimal]0;NetIncome=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;Other=[decimal]0;NetInvestment=[decimal]0;NetBorrowing=[decimal]0;OwnerCash=[decimal]0;OwnerCashMargin=[decimal]0;Debt=$debt;Capital=$capital;OwnerCapital=$capital-$debt;Distress=1;Erosion=0;Cost=0;AI=0}
            continue
        }

        $cloud *= ([decimal]1+[decimal]$cfg.CloudGrowth[$i])
        $software *= ([decimal]1+[decimal]$cfg.SoftwareGrowth[$i])
        $services *= ([decimal]1+[decimal]$cfg.ServicesGrowth[$i])
        $revenue=$cloud+$software+$services
        $recurring=$cloud+$software
        $recurringGrowth=$recurring/$priorRecurring-[decimal]1
        $ebit=$revenue*[decimal]$cfg.OperatingMargin[$i]
        $interestExpense=$debt*$rvInterest[$i]
        $pbt=$ebit-$interestExpense
        $tax=if($pbt -gt 0){$pbt*[decimal]$cfg.TaxRate[$i]}else{[decimal]0}
        $netIncome=($pbt-$tax)*([decimal]1-$rvNci)
        $da=$revenue*[decimal]$cfg.DaRatio[$i]
        $capex=$revenue*[decimal]$cfg.CapexRatio[$i]
        $wc=($revenue-$priorRevenue)*[decimal]$cfg.WcOnGrowth[$i]
        $other=$revenue*[decimal]$cfg.OtherReinvestRatio[$i]
        $netInvestment=$capex-$da+$wc+$other
        $netBorrowing=if($cfg.Id -eq 'O5' -and $p -eq $cfg.DefaultPeriod){[decimal]0}else{$leverage*$netInvestment}
        $ownerCash=$netIncome+$da-$capex-$wc-$other+$netBorrowing
        $ownerCashMargin=if($revenue -ne 0){$ownerCash/$revenue}else{[decimal]0}
        $endDebt=$debt+$netBorrowing
        $endCapital=$capital+$netInvestment
        $ownerCapital=$endCapital-$endDebt
        $balanceError=$endCapital-($ownerCapital+$endDebt); if($balanceError -lt 0){$balanceError=-$balanceError}; if($balanceError -gt $maxBalanceError){$maxBalanceError=$balanceError}

        if($i -ge 1){
            $prior=$rows[$rows.Count-1]
            if([int]$cfg.ExternalInterface[$i] -eq 1 -and [int]$cfg.ExternalInterface[$i-1] -eq 1 -and $recurringGrowth -le 0 -and $prior.RecurringGrowth -le 0){$erosion=1}
            if($p -ge 4 -and [int]$cfg.CostCause[$i] -eq 1 -and [int]$cfg.CostCause[$i-1] -eq 1 -and $ownerCashMargin -le (RVDec '0.16') -and $prior.OwnerCashMargin -le (RVDec '0.16')){$cost=1}
            if([decimal]$cfg.PaidAiShare[$i] -ge (RVDec '0.10') -and [decimal]$cfg.PaidAiShare[$i-1] -ge (RVDec '0.10') -and [int]$cfg.RetentionProof[$i] -eq 1 -and [int]$cfg.RetentionProof[$i-1] -eq 1 -and $ownerCashMargin -ge (RVDec '0.21') -and $prior.OwnerCashMargin -ge (RVDec '0.21')){$ai=1}
        }
        $distress=if($cfg.DefaultPeriod -gt 0 -and $p -ge $cfg.DefaultPeriod){1}else{0}
        $rows += [pscustomobject]@{Period=$p;EndDate=([datetime]'2026-11-09').AddYears($p).ToString('yyyy-MM-dd');Revenue=$revenue;RecurringGrowth=$recurringGrowth;EBIT=$ebit;NetIncome=$netIncome;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;OwnerCashMargin=$ownerCashMargin;Debt=$endDebt;Capital=$endCapital;OwnerCapital=$ownerCapital;Distress=$distress;Erosion=$erosion;Cost=$cost;AI=$ai}
        $debt=$endDebt; $capital=$endCapital; $priorRevenue=$revenue; $priorRecurring=$recurring
    }

    if($cfg.DefaultPeriod -gt 0){
        $pv=RVPV $rows $rate 0 0 $false
        $equity=if($pv.Total -gt 0){$pv.Total}else{[decimal]0}
        return [pscustomobject]@{Id=$cfg.Id;Name=$cfg.Name;Probability=[decimal]$cfg.Probability;Rows=$rows;Terminal=$null;PV=$pv;PerShare=$equity/$rvShares;Assignment='O5';BalanceError=$maxBalanceError}
    }

    $last=$rows[9]; $g=[decimal]$cfg.TerminalGrowth
    $terminalRevenue=$last.Revenue*([decimal]1+$g)
    $terminalEbit=$terminalRevenue*[decimal]$cfg.OperatingMargin[9]
    $terminalPbt=$terminalEbit-$last.Debt*$rvInterest[9]
    $terminalTax=if($terminalPbt -gt 0){$terminalPbt*[decimal]$cfg.TaxRate[9]}else{[decimal]0}
    $terminalNi=($terminalPbt-$terminalTax)*([decimal]1-$rvNci)
    $terminalDa=$terminalRevenue*[decimal]$cfg.DaRatio[9]
    $terminalCapex=$terminalRevenue*[decimal]$cfg.CapexRatio[9]
    $terminalWc=($terminalRevenue-$last.Revenue)*[decimal]$cfg.WcOnGrowth[9]
    $terminalOther=$terminalRevenue*[decimal]$cfg.OtherReinvestRatio[9]
    $terminalNetInvestment=$terminalCapex-$terminalDa+$terminalWc+$terminalOther
    $terminalBorrowing=$leverage*$terminalNetInvestment
    $terminalOwnerCash=$terminalNi+$terminalDa-$terminalCapex-$terminalWc-$terminalOther+$terminalBorrowing
    $terminalNopat=$terminalEbit*([decimal]1-[decimal]$cfg.TaxRate[9])
    $terminalReinvestmentRate=$terminalNetInvestment/$terminalNopat
    $terminalIncrementalReturn=if($terminalReinvestmentRate -ne 0){$g/$terminalReinvestmentRate}else{[decimal]0}
    $terminalBalanceRoic=$terminalNopat/$last.Capital
    $pv=RVPV $rows $rate $terminalOwnerCash $g $true
    $equity=$pv.Total+$rvExcessAssets
    $assignment=if($rows[-1].Erosion -eq 1){'O4'}elseif($rows[-1].Cost -eq 1){'O3'}elseif($rows[-1].AI -eq 1){'O1'}else{'O2'}
    [pscustomobject]@{Id=$cfg.Id;Name=$cfg.Name;Probability=[decimal]$cfg.Probability;Rows=$rows;Terminal=[pscustomobject]@{Revenue=$terminalRevenue;OwnerCash=$terminalOwnerCash;NetInvestment=$terminalNetInvestment;BalanceRoic=$terminalBalanceRoic;IncrementalReturn=$terminalIncrementalReturn};PV=$pv;PerShare=$equity/$rvShares;Assignment=$assignment;BalanceError=$maxBalanceError}
}

function RVRun([decimal]$rate,[decimal]$leverage,[decimal]$openingCapital){
    $set=@(); foreach($cfg in $configs){$set += RVOutcome $cfg $rate $leverage $openingCapital}; return $set
}
function RVWeighted($set){[decimal]$v=0; foreach($x in $set){$v += [decimal]$x.Probability*[decimal]$x.PerShare}; return $v}

$rvModel=@(RVRun $rvOriginalR $rvOriginalL $rvOriginalCapital)
$rvR1=@(RVRun $rvCorrectR $rvOriginalL $rvOriginalCapital)
$rvPostRefute=@(RVRun $rvCorrectR $rvCorrectL $rvCorrectCapital)
$rvFinal=@(RVRun $rvReviewR $rvCorrectL $rvCorrectCapital)
$rvModelWeighted=RVWeighted $rvModel
$rvR1Weighted=RVWeighted $rvR1
$rvPostRefuteWeighted=RVWeighted $rvPostRefute
$rvFinalWeighted=RVWeighted $rvFinal

$expected=@{
    O1=@((RVDec '209.157841'),(RVDec '201.896934'),(RVDec '202.131881'),(RVDec '201.465351'))
    O2=@((RVDec '155.144650'),(RVDec '150.410264'),(RVDec '150.568152'),(RVDec '150.132236'))
    O3=@((RVDec '95.313318'),(RVDec '92.750548'),(RVDec '92.994033'),(RVDec '92.757189'))
    O4=@((RVDec '54.721012'),(RVDec '53.876299'),(RVDec '53.878780'),(RVDec '53.800264'))
    O5=@((RVDec '1.293571'),(RVDec '1.298430'),(RVDec '1.316507'),(RVDec '1.316964'))
}
$tol=RVDec '0.000001'
foreach($cfg in $configs){
    $m=@($rvModel|Where-Object Id -eq $cfg.Id)[0]; $s1=@($rvR1|Where-Object Id -eq $cfg.Id)[0]; $pr=@($rvPostRefute|Where-Object Id -eq $cfg.Id)[0]; $f=@($rvFinal|Where-Object Id -eq $cfg.Id)[0]
    $actual=@([decimal]$m.PerShare,[decimal]$s1.PerShare,[decimal]$pr.PerShare,[decimal]$f.PerShare)
    for($i=0;$i -lt 4;$i++){ $diff=$actual[$i]-[decimal]$expected[$cfg.Id][$i]; if($diff -lt 0){$diff=-$diff}; if($diff -gt $tol){throw "Value mismatch $($cfg.Id) state ${i}: $diff"} }
    if($f.Assignment -ne $cfg.Id){throw "Partition assignment mismatch for $($cfg.Id): $($f.Assignment)"}
    if($f.BalanceError -ne 0){throw "Balance error for $($cfg.Id): $($f.BalanceError)"}
}

$probabilitySum=[decimal]0; foreach($cfg in $configs){$probabilitySum += [decimal]$cfg.Probability}
if([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 1e-9){throw "Probability sum $probabilitySum"}

# The final runner JSON is embedded here and parsed independently.
$jsonText=@'
[
  {"id":"O1","name":"AI Data Flywheel","description":"Paid AI agents and Business Data Cloud become independent purchase drivers while retention and internal efficiencies support strong owner-cash conversion.","probability":0.24,"fair_value":201.47},
  {"id":"O2","name":"Suite Migration Harvest","description":"Switching costs and maintenance deadlines drive cloud migration while AI remains mainly bundled and cloud subscriptions replace declining support.","probability":0.47,"fair_value":150.13},
  {"id":"O3","name":"Costly Cloud Conversion","description":"Cloud demand persists, but infrastructure, AI compute, incentives, adoption support and acquisitions keep normalized owner-cash conversion structurally weak.","probability":0.17,"fair_value":92.76},
  {"id":"O4","name":"Agent Interface Erosion","description":"External agents and specialist applications control material workflows, causing renewal and module losses while SAP retains only part of its record-system economics.","probability":0.11,"fair_value":53.80},
  {"id":"O5","name":"Terminal Distress","description":"A catastrophic operating, cyber, legal or governance failure causes default, court-led restructuring or liquidation with no common recovery.","probability":0.01,"fair_value":1.32}
]
'@
$json=$jsonText | ConvertFrom-Json
if($json.Count -ne $configs.Count){throw 'JSON outcome count mismatch'}
$ids=@($json|ForEach-Object{$_.id}); if((@($ids|Select-Object -Unique)).Count -ne $ids.Count){throw 'JSON IDs are not unique'}
[decimal]$jsonProbability=0; [decimal]$jsonWeighted=0
foreach($cfg in $configs){
    $j=@($json|Where-Object id -eq $cfg.Id)[0]; if($null -eq $j){throw "Missing JSON $($cfg.Id)"}
    if($j.name -ne $cfg.Name){throw "JSON name mismatch $($cfg.Id)"}
    if($j.probability -is [string] -or $j.fair_value -is [string]){throw "JSON numeric field encoded as string $($cfg.Id)"}
    $f=@($rvFinal|Where-Object Id -eq $cfg.Id)[0]
    $rounded=[decimal]::Round([decimal]$f.PerShare,2)
    if([decimal]$j.probability -ne [decimal]$cfg.Probability){throw "JSON probability mismatch $($cfg.Id)"}
    if([decimal]$j.fair_value -ne $rounded){throw "JSON value mismatch $($cfg.Id)"}
    $jsonProbability += [decimal]$j.probability; $jsonWeighted += [decimal]$j.probability*[decimal]$j.fair_value
}
if([math]::Abs([double]($jsonProbability-[decimal]1)) -gt 1e-9){throw 'JSON probability total failed'}
if([decimal]::Round($jsonWeighted,2) -ne [decimal]::Round($rvFinalWeighted,2)){throw 'JSON weighted value failed'}

Write-Output "KNOWN | $known"
Write-Output ("RATE | {0}+{1}={2}" -f (RVFmt (RVDec '0.0488') 4),(RVFmt (RVDec '0.0441') 4),(RVFmt $rvReviewR 4))
Write-Output ("CAPITAL | {0}+{1}-{2}-{3}={4} | L {5}" -f $rvOpeningEquity,$rvOpeningDebt,$rvExcessLiquidity,$rvEquitySecurities,$rvCorrectCapital,(RVFmt $rvCorrectL 10))
Write-Output ("PROBABILITY | {0}" -f (RVFmt $probabilitySum 10))
foreach($cfg in $configs){
    $m=@($rvModel|Where-Object Id -eq $cfg.Id)[0]; $s1=@($rvR1|Where-Object Id -eq $cfg.Id)[0]; $pr=@($rvPostRefute|Where-Object Id -eq $cfg.Id)[0]; $f=@($rvFinal|Where-Object Id -eq $cfg.Id)[0]
    $terminal=if($null -eq $f.Terminal){'n/a'}else{"TV="+(RVFmt $f.PV.TerminalValue)+" PVTV="+(RVFmt $f.PV.PvTerminal)+" ROIC="+(RVFmt $f.Terminal.BalanceRoic 8)}
    Write-Output ("{0} | model {1} | R1 {2} | post-refute {3} | final {4} | R1 effect {5} | R2 effect {6} | review rate effect {7} | explicit {8} | {9} | assignment {10} | dates {11}..{12}" -f $cfg.Id,(RVFmt $m.PerShare),(RVFmt $s1.PerShare),(RVFmt $pr.PerShare),(RVFmt $f.PerShare),(RVFmt ($s1.PerShare-$m.PerShare)),(RVFmt ($pr.PerShare-$s1.PerShare)),(RVFmt ($f.PerShare-$pr.PerShare)),(RVFmt $f.PV.Explicit),$terminal,$f.Assignment,$f.Rows[0].EndDate,$f.Rows[9].EndDate)
}
Write-Output ("WEIGHTED | model {0} | R1 {1} | post-refute {2} | final {3} | R1 effect {4} | R2 effect {5} | review rate effect {6}" -f (RVFmt $rvModelWeighted),(RVFmt $rvR1Weighted),(RVFmt $rvPostRefuteWeighted),(RVFmt $rvFinalWeighted),(RVFmt ($rvR1Weighted-$rvModelWeighted)),(RVFmt ($rvPostRefuteWeighted-$rvR1Weighted)),(RVFmt ($rvFinalWeighted-$rvPostRefuteWeighted)))
Write-Output ("JSON | count {0} | unique IDs {1} | probability {2} | weighted from rounded values {3} | rounded fair value {4}" -f $json.Count,(@($ids|Select-Object -Unique)).Count,(RVFmt $jsonProbability 10),(RVFmt $jsonWeighted 6),([decimal]::Round($jsonWeighted,2).ToString('N2')))
