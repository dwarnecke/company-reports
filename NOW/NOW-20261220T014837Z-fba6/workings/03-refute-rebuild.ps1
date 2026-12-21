param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-19'
$rate = [decimal]0.0498 + [decimal]0.0462
$shares = 1.045986
$oldCents = [ordered]@{A=96.68;B=181.94;C=23.74;D=86.99;E=90.85;F=0.00}
# Read the one parameter assignment only. No prior model functions or schedules execute.
$tokens = $null
$errors = $null
$tree = [System.Management.Automation.Language.Parser]::ParseFile(
    (Join-Path $PSScriptRoot '02-model-dcf.ps1'), [ref]$tokens, [ref]$errors)
if ($errors.Count) { throw 'Prior input syntax failed.' }
$driverAst = $tree.Find({param($n) $n -is [System.Management.Automation.Language.AssignmentStatementAst] -and $n.Left.Extent.Text -eq '$scenarios'}, $false)
$discountRate = [double]$rate
. ([scriptblock]::Create($driverAst.Extent.Text))
$originalIds = @('A','B','C','D','E')
$scenarios.G = @{
    Name='Embedded Workflow Utility'; Prob=.05; Years=10; G=.030; Moat=$true; R=.125; P5=28; P10=37
    Knots=@(1,3,5,8,10); Ret=@(.980,.980,.979,.979,.978); New=@(.086,.068,.056,.046,.041)
    Volume=@(.095,.073,.052,.039,.028); Price=@(.024,.012,-.012,.007,.013)
    AiAttach=@(.20,.21,.22,.23,.25); AiYield=@(.62,.61,.60,.62,.65); TaskPrice=@(.67,.60,.55,.52,.50)
    SecGrowth=@(.40,.25,.18,.10,.053); Services=@(.027,.025,.023,.021,.020)
    Delivery=@(.179,.184,.184,.180,.178); Sales=@(.269,.259,.249,.241,.239)
    RD=@(.154,.154,.151,.147,.146); GA=@(.059,.057,.054,.051,.050); SBC=@(.145,.126,.111,.104,.101)
    Capex=@(.033,.033,.032,.031,.031); Bill=@(.560,.552,.545,.540,.540)
}
$revisedProbability = [ordered]@{A=[decimal]0.45;B=[decimal]0.20;C=[decimal]0.15;D=[decimal]0.10;E=[decimal]0.04;F=[decimal]0.01;G=[decimal]0.05}
$fundingQuotes = @(
    @{Face=2.100; Coupon=.0405; Year=2027},@{Face=.750;Coupon=.0425;Year=2028},
    @{Face=1.500;Coupon=.0140;Year=2030},@{Face=.600;Coupon=.047;Year=2031},
    @{Face=.650;Coupon=.0505;Year=2033},@{Face=1.250;Coupon=.054;Year=2036},
    @{Face=.750;Coupon=.063;Year=2056}
)
$debtFace = ($fundingQuotes.Face | Measure-Object -Sum).Sum
$refinanceCost = .055
$annualFundingCost = .002
$filedAssets = 31.830
$filedLiabilities = 18.734
$filedDebtBook = 5.438 + 2.086
$openingLiquidSept = 2.393 + 2.214 + 2.354
$privateBook = 2.050
$reserve = .800
$fundedCapitalSept = $filedAssets - $openingLiquidSept - $privateBook + $reserve - ($filedLiabilities - $filedDebtBook)
$fundingShare = $debtFace / $fundedCapitalSept
$quarterDays = ([datetime]'2027-01-01' - [datetime]'2026-10-01').Days
$stubDays = ([datetime]'2026-12-31' - $valuationDate).Days
$preFraction = ($quarterDays - $stubDays) / $quarterDays
$latestQuarterRevenue = 4.106
$quarterGuideSubscription = 4.250
$quarterService = .125
$quarterSales = $quarterGuideSubscription + $quarterService
$s0 = @((11.536 + $quarterGuideSubscription - .80 - .55), .80, .55, (.327 + $quarterService))
$fiscal26 = ($s0 | Measure-Object -Sum).Sum
$quarterCashSpend = .03 * $fiscal26 - .346
$cashCollectedPreDate = (.37 * $fiscal26 - 3.096) * .65
$cashGain = $cashCollectedPreDate - $quarterCashSpend * $preFraction - .150 + .050
$excessAssets = $openingLiquidSept + $cashGain - $reserve + .70 * $privateBook
$wcSept = .800+2.222+1.764+1.042-.231-1.760-7.733
$q4BeforeWorkingCapital = (.26*$quarterSales+.197+.162-.085-.081)*$preFraction
$startingWc = $wcSept + $q4BeforeWorkingCapital - $cashCollectedPreDate
$startPpe = 2.145 + ($quarterCashSpend - .162) * $preFraction
$startExistingIntangibles = 3.594 - .197 * $preFraction
$startLongOther = .779-.891 + .457-.595 + .804
$amortFiscal = @(.197,.783,.730,.702,.649,.400,.110,.023)
$eFederal = @(.025,.062,.070,.062,.050,.040,.033,.028,.024,.024)
$eRemedy = @(.32,.14,.04)
$availableDeferredTax = @(.18,.15,.10,.07)
$marketGAAP = @{
    Revenue=@(16.225,19.248,22.747); Income=@(1.488,2.197,3.274)
    Q4Revenue=@(4.371,5.134,(22.747-5.257-5.500-5.702)); Q4Income=@(.4273,.6359,(3.274-.6889-.6973-.8575))
}

function Expand-Rates($case,[int]$p) {
    $left = 0
    for ($i=0; $i -lt $case.Knots.Count; $i++) {
        if ($case.Knots[$i] -gt $p) { break }
        $left=$i
    }
    $right=[math]::Min($left+1,$case.Knots.Count-1)
    $t=0.0
    if ($right -gt $left) { $t=($p-$case.Knots[$left])/($case.Knots[$right]-$case.Knots[$left]) }
    $result=@{}
    foreach ($key in @('Ret','New','Volume','Price','AiAttach','AiYield','TaskPrice','SecGrowth','Services','Delivery','Sales','RD','GA','SBC','Capex','Bill','Churn')) {
        if ($case.ContainsKey($key)) {
            $result[$key]=(1-$t)*$case[$key][$left]+$t*$case[$key][$right]
        }
    }
    if (!$result.ContainsKey('Churn')) { $result.Churn=.023 }
    return $result
}

function Measure-Coupon([double]$principal,[int]$endYear) {
    $portfolioCoupon=0.0
    foreach ($bond in $fundingQuotes) {
        if ($bond.Year -lt $endYear) { $portfolioCoupon += $bond.Face*$refinanceCost }
        else { $portfolioCoupon += $bond.Face*$bond.Coupon }
    }
    $oldFaceFraction=[math]::Min(1.0,$principal/$debtFace)
    $incrementalFace=[math]::Max(0.0,$principal-$debtFace)
    return $portfolioCoupon*$oldFaceFraction + $incrementalFace*$refinanceCost + $principal*$annualFundingCost
}

function Measure-Outcome([string]$id,[double]$disc,[double]$l,[switch]$RollTerminalDebt,$holdPeak) {
    $case=$scenarios[$id]
    $core=$s0[0]; $sec=$s0[2]; $accounts=9400.0
    $priorFiscal=$s0
    $prevRevenue=$fiscal26
    $previousWC=$startingWc
    $previousOther=$startLongOther
    $ppe=$startPpe
    $oldIA=$startExistingIntangibles
    $newIA=0.0
    $dta=.804
    $goodwill=10.012
    $debt=$debtFace
    $equity=$previousWC+$previousOther+$ppe+$oldIA+$goodwill-$debt
    $rows=for($p=1;$p -le $case.Years;$p++) {
        $year=2026+$p
        $d=Expand-Rates $case $p
        $expansion=$d.Ret*(1+$d.Volume)*(1+$d.Price)+.55*$d.New
        $core*=$expansion
        $accounts*=1+$d.New-$d.Churn
        $sec*=1+$d.SecGrowth
        $disposal=($id -eq 'D' -and $p -eq 4)
        if ($disposal) { $sec*=.30 }
        $volumes=@($core,($accounts*$d.AiAttach*$d.AiYield/1000),$sec)
        $fedLoss=0.0
        if ($id -eq 'E') { $fedLoss=$eFederal[$p-1] }
        $fiscalSales=@(
            ($volumes[0]*(1-$fedLoss)),($volumes[1]*(1-$fedLoss)),($volumes[2]*(1-$fedLoss)),
            (($volumes | Measure-Object -Sum).Sum*(1-$fedLoss)*$d.Services/(1-$d.Services))
        )
        $priorWt=.27*$stubDays/$quarterDays
        $currWt=1-$priorWt
        if($p -eq 1) { $priorWt=$quarterSales*$stubDays/$quarterDays/$fiscal26 }
        $periodSales=for($i=0;$i -lt 4;$i++) { $priorFiscal[$i]*$priorWt+$fiscalSales[$i]*$currWt }
        $priorFiscal=$fiscalSales
        $sales=($periodSales | Measure-Object -Sum).Sum
        $servicing=$periodSales[0]*$d.Delivery + $periodSales[1]*(.20+.12/$d.TaskPrice) + .235*$periodSales[2] +
            $periodSales[3]*(1.08+[math]::Max(0.0,.11-.024*$p))
        $capex=$sales*$d.Capex
        $replacement=.003*$sales
        $deprecation=.23*($ppe+$capex/2)
        $recentAmort=.20*($newIA+$replacement/2)
        $amortNow=0.0
        if ($p -lt $amortFiscal.Count) { $amortNow=$amortFiscal[$p]*(365-$stubDays)/365 }
        if ($p -le $amortFiscal.Count) {
            $prevAmortFraction=$stubDays/365
            if($p -eq 1) { $prevAmortFraction=1-$preFraction }
            $amortNow+=$amortFiscal[$p-1]*$prevAmortFraction
        }
        if($id -eq 'D' -and $p -gt 4) { $amortNow*=.53 }
        $amortNow=[math]::Min($amortNow,$oldIA)
        $wc=$sales*($reserve/$fiscal26+.158+.117+.064-.017-.114+.37*$fedLoss) -
            ($periodSales[0]*$d.Bill + $periodSales[1]*.29 + $periodSales[2]*.48)
        $payout=0.0
        $bookLoss=0.0
        $eventExpense=0.0
        $eventNonDeduction=0.0
        if($id -eq 'C' -and $p -ge 2 -and $p -le 5) { $eventExpense=.13 }
        if($id -eq 'D' -and $p -ge 2 -and $p -le 4) { $eventExpense=.16 }
        if($id -eq 'E' -and $p -le 3) {
            $eventExpense=$eRemedy[$p-1]
            $eventNonDeduction=.5*$eventExpense
        }
        if($null -ne $holdPeak -and $p -ge $holdPeak.P) {
            $factor=$sales/$holdPeak.Revenue
            $capex=$holdPeak.Capex*$factor
            $deprecation=$holdPeak.Physical*$factor
            $amortNow=$holdPeak.Legacy*$factor
            $recentAmort=$holdPeak.NewAmort*$factor
            $wc=$holdPeak.WC*$factor
        }
        $oldIA-=$amortNow
        if($disposal) {
            $retired=[math]::Min($oldIA,.72)
            $oldIA-=$retired
            $goodwill-=4.60
            $payout=2.20
            $bookLoss=4.60+$retired-$payout
        }
        $da=$deprecation+$amortNow+$recentAmort
        $opex=$sales*($d.Sales+$d.RD+$d.GA+$d.SBC+.004+[math]::Max(0.0,.008-.002*$p))+$eventExpense
        $operatingProfit=$sales-$servicing-$opex-$da
        if($null -ne $holdPeak -and $p -ge $holdPeak.P) { $operatingProfit=$holdPeak.Margin*$sales }
        $interest=Measure-Coupon $debt $year
        $taxRate=.25
        if($p -ge 4) { $taxRate=.26 }
        $tax=[math]::Max(0.0,($operatingProfit-$interest+$eventNonDeduction)*$taxRate)
        $credit=0.0
        if($p -le $availableDeferredTax.Count) { $credit=[math]::Min($tax,$availableDeferredTax[$p-1]) }
        $dta-=$credit
        $netOther=$dta+$sales*(.048-.055+.028-.035)
        $common=$operatingProfit-$interest-$tax
        $changeWc=$wc-$previousWC
        $otherInvestment=$replacement+$netOther-$previousOther-$payout
        $netInvest=$capex-$da+$changeWc+$otherInvestment
        $draw=[math]::Max(-$debt,$l*$netInvest)
        $flow=$common-$netInvest+$draw
        $debt+=$draw
        $equity+=$common-$bookLoss-$flow
        $ppe+=$capex-$deprecation
        $newIA+=$replacement-$recentAmort
        $capital=$wc+$ppe+$newIA+$oldIA+$goodwill+$netOther
        if([math]::Abs($capital-$debt-$equity) -gt 1e-8) { throw "Balance failure $id $p" }
        [pscustomobject]@{
            P=$p; Revenue=$sales; Growth=($sales/$prevRevenue-1); Core=$periodSales[0]; AI=$periodSales[1]; Security=$periodSales[2]; Services=$periodSales[3]
            Delivery=$servicing; SM=($sales*$d.Sales); RD=($sales*$d.RD); GA=($sales*$d.GA); SBC=($sales*$d.SBC)
            Physical=$deprecation;Legacy=$amortNow;NewAmort=$recentAmort; DA=$da; EventAndDeal=($eventExpense+$sales*(.004+[math]::Max(0.0,.008-.002*$p)))
            EBIT=$operatingProfit; Margin=($operatingProfit/$sales); Int=$interest; Tax=$tax; CashTax=($tax-$credit); NI=$common; Capex=$capex; WC=$wc; DWC=$changeWc
            Other=$otherInvestment; Investment=$netInvest; Borrow=$draw; FCF=$flow; PV=($flow/[math]::Pow(1+$disc,$p)); IC=$capital; Debt=$debt; Equity=$equity
        }
        $previousWC=$wc
        $previousOther=$netOther
        $prevRevenue=$sales
    }
    $end=$rows[-1]
    $g=$case.G
    $rNew=$case.R
    if(!$case.Moat) { $rNew=$disc }
    $afterTax=1-.26
    $nextNopat=$end.EBIT*(1+$g)*$afterTax
    $nextInterest=Measure-Coupon $end.Debt (2027+$end.P)
    $nextInvestment=$nextNopat*$g/$rNew
    $nextLoan=$l*$nextInvestment
    $yearOneFlow=$nextNopat-$nextInterest*$afterTax-$nextInvestment+$nextLoan
    $explicitPV=($rows.PV | Measure-Object -Sum).Sum
    $grossTV=$yearOneFlow/($disc-$g)
    # Separate original opening-debt interest from incremental terminal coupons.
    # Opening face stays refinanced; new debt from terminal year 1 earns interest
    # beginning in terminal year 2. Geometric series values both streams exactly.
    $actualTerminal=$grossTV
    if($RollTerminalDebt) {
        $actualTerminal=($nextNopat-$nextInvestment+$nextLoan)/($disc-$g) -
            $nextInterest*$afterTax/$disc -
            $nextLoan*($refinanceCost+$annualFundingCost)*$afterTax/($disc*($disc-$g))
    }
    $df=[math]::Pow(1+$disc,$end.P)
    $value=($explicitPV+$actualTerminal/$df+$excessAssets)/$shares
    $peak=$rows | Sort-Object -Property @{Expression='Margin';Descending=$true},'P' | Select-Object -First 1
    [pscustomobject]@{Id=$id; Rows=$rows; Peak=$peak; ExplicitPV=$explicitPV; FirstNopat=$nextNopat; FirstInterest=$nextInterest; FirstInvestment=$nextInvestment;
        FirstLoan=$nextLoan; FirstOwnerCF=$yearOneFlow; GordonPV=($grossTV/$df); TerminalPV=($actualTerminal/$df); Value=([math]::Max(0.0,$value)); Unfloored=$value; R=$rNew}
}

function Measure-Distress([double]$disc) {
    $asset=$((6.5*.10*(1-.26)-.10)/$disc)
    $estate=$asset+1.10-.45-.75-$debtFace
    [pscustomobject]@{Enterprise=$asset; Equity=$estate; Raw=($estate/[math]::Pow(1+$disc,3)/$shares); Value=([math]::Max(0.0,$estate/[math]::Pow(1+$disc,3)/$shares))}
}

$replicated=[ordered]@{}
foreach($id in $originalIds) {
    $replicated[$id]=Measure-Outcome $id $rate $fundingShare
    if ([math]::Round($replicated[$id].Value,2) -ne $oldCents[$id]) { throw "Replication discrepancy for $id" }
}
$distressBase=Measure-Distress $rate
$revised=[ordered]@{}
foreach($id in ($originalIds+'G')) {
    $main=Measure-Outcome $id $rate $fundingShare -RollTerminalDebt
    $low=Measure-Outcome $id ($rate-.01) $fundingShare -RollTerminalDebt
    $high=Measure-Outcome $id ($rate+.01) $fundingShare -RollTerminalDebt
    $noDebt=Measure-Outcome $id $rate 0 -RollTerminalDebt
    $peak=Measure-Outcome $id $rate $fundingShare -RollTerminalDebt -holdPeak $main.Peak
    $revised[$id]=[pscustomobject]@{Base=$main; Low=$low.Value; High=$high.Value; NoDebt=$noDebt.Value; Peak=$peak.Value}
}

function Show-Two([double]$n) { $n.ToString('F2',[cultureinfo]::InvariantCulture) }
function Round-Decimal([double]$n) { [math]::Round([decimal]$n,2,[MidpointRounding]::AwayFromZero) }
$probSum=[decimal]0
$reportValue=[decimal]0
$table=foreach($id in $revisedProbability.Keys) {
    $prob=$revisedProbability[$id]
    $probSum+=$prob
    $px=[decimal]0
    $nm='Creditor Restructuring'
    if($id -ne 'F') {
        $px=Round-Decimal $revised[$id].Base.Value
        $nm=$scenarios[$id].Name
    }
    $reportValue+=$prob*$px
    [pscustomobject]@{Id=$id;Name=$nm;Probability=$prob;Value=$px}
}
if($probSum -ne 1) { throw "Probabilities sum to $probSum instead of one. $($revisedProbability.Values -join ' ')" }
$weightedFair=Round-Decimal $reportValue
$weightedFundingEffect=[decimal]0
foreach($id in $originalIds) { $weightedFundingEffect += [decimal]$scenarios[$id].Prob*((Round-Decimal $revised[$id].Base.Value)-[decimal]$oldCents[$id]) }
$weightShift=$revisedProbability.G*((Round-Decimal $revised.G.Base.Value)-(Round-Decimal $revised.B.Base.Value))

$diagnostic=foreach($p in 1,2) {
    $trail=$stubDays/$quarterDays
    $mSales=$marketGAAP.Revenue[$p]+$trail*($marketGAAP.Q4Revenue[$p-1]-$marketGAAP.Q4Revenue[$p])
    $mNI=$marketGAAP.Income[$p]+$trail*($marketGAAP.Q4Income[$p-1]-$marketGAAP.Q4Income[$p])
    $sumRev=0.0; $sumIncome=0.0
    foreach($id in $revised.Keys) {
        $sumRev+=$revised[$id].Base.Rows[$p-1].Revenue*[double]$revisedProbability[$id]
        $sumIncome+=$revised[$id].Base.Rows[$p-1].NI*[double]$revisedProbability[$id]
    }
    $a=$revised.A.Base.Rows[$p-1]
    foreach($x in @(@('GAAP consensus',$mSales,$mNI),@('Weighted model',$sumRev,$sumIncome),@('A. Workflow Compounding',$a.Revenue,$a.NI))) {
        [pscustomobject]@{Period=$p;Series=$x[0];Revenue=$x[1];NI=$x[2];EPS=($x[2]/$shares)}
    }
}

if($WriteTables) {
    $lines=[System.Collections.Generic.List[string]]::new()
    $lines.Add('### Independent reconstruction and corrected terminal schedules')
    $lines.Add('')
    $lines.Add('| ID | Rebuilt original | P1 sales | P5 sales | P10 sales | Explicit PV | P1 terminal NOPAT | Interest | Net investment | New debt | First owner CF | Gordon PV | Corrected terminal PV | Value |')
    $lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach($id in $revised.Keys) {
        $b=$revised[$id].Base
        $old='—'
        if($replicated.Contains($id)) { $old=Show-Two $replicated[$id].Value }
        $values=@($b.Rows[0].Revenue,$b.Rows[4].Revenue,$b.Rows[9].Revenue,$b.ExplicitPV,$b.FirstNopat,$b.FirstInterest,$b.FirstInvestment,$b.FirstLoan,$b.FirstOwnerCF,$b.GordonPV,$b.TerminalPV,$b.Value)
        $lines.Add('| '+$id+' | '+$old+' | '+(($values|ForEach-Object { Show-Two $_ }) -join ' | ')+' |')
    }
    $lines.Add('')
    $lines.Add('### G. Embedded Workflow Utility')
    $lines.Add('')
    $lines.Add('| Period | Core | AI | Security | Services | Sales | Delivery | S&M | R&D | G&A | SBC | D&A | Event/deal | EBIT | Interest | Book tax | Common NI |')
    $lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach($row in $revised.G.Base.Rows) {
        $values=@($row.Core,$row.AI,$row.Security,$row.Services,$row.Revenue,$row.Delivery,$row.SM,$row.RD,$row.GA,$row.SBC,$row.DA,$row.EventAndDeal,$row.EBIT,$row.Int,$row.Tax,$row.NI)
        $lines.Add('| '+$row.P+' | '+(($values|ForEach-Object { Show-Two $_ }) -join ' | ')+' |')
    }
    $lines.Add('')
    $lines.Add('| Period | Capex | Change WC | Other | Net investment | Net debt issued | Owner CF | PV | Op. net capital | Debt | Equity |')
    $lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach($row in $revised.G.Base.Rows) {
        $values=@($row.Capex,$row.DWC,$row.Other,$row.Investment,$row.Borrow,$row.FCF,$row.PV,$row.IC,$row.Debt,$row.Equity)
        $lines.Add('| '+$row.P+' | '+(($values|ForEach-Object { Show-Two $_ }) -join ' | ')+' |')
    }
    $lines.Add('')
    $lines.Add('### Consensus diagnostic')
    $lines.Add('')
    $lines.Add('| Period | Series | Revenue | Net income | EPS |')
    $lines.Add('|---|---|---:|---:|---:|')
    foreach($row in $diagnostic) {
        $lines.Add('| '+$row.Period+' | '+$row.Series+' | '+((@($row.Revenue,$row.NI,$row.EPS)|ForEach-Object { Show-Two $_ }) -join ' | ')+' |')
    }
    $lines.Add('')
    $lines.Add('### Sensitivities')
    $lines.Add('')
    $lines.Add('| ID | -100 bp | +100 bp | No borrowing | Peak ratios |')
    $lines.Add('|---|---:|---:|---:|---:|')
    foreach($id in $revised.Keys) {
        $x=$revised[$id]
        $lines.Add('| '+$id+' | '+((@($x.Low,$x.High,$x.NoDebt,$x.Peak)|ForEach-Object { Show-Two $_ }) -join ' | ')+' |')
    }
    $lines.Add('')
    $lines.Add('### Outcome table')
    $lines.Add('')
    $lines.Add('| ID | Name | Probability | Value |')
    $lines.Add('|---|---|---:|---:|')
    foreach($row in $table) { $lines.Add("| $($row.Id) | $($row.Name) | $(Show-Two $row.Probability) | $(Show-Two $row.Value) |") }
    $lines.Add('')
    $lines.Add("Weighted fair value: $(Show-Two $weightedFair)")
    $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
    $jsonLines = foreach($row in $table) {
        '  {"name": "'+$row.Name+'", "probability": '+(Show-Two $row.Probability)+', "fair_value": '+(Show-Two $row.Value)+'}'
    }
    $json="[`n"+($jsonLines -join ",`n")+"`n]"
    $parsed=ConvertFrom-Json -InputObject $json
    $verify=[decimal]0
    foreach($row in $parsed) { $verify+=[decimal]$row.probability*[decimal]$row.fair_value }
    if ((Round-Decimal $verify) -ne $weightedFair) { throw 'JSON-weighted result mismatch' }
    $json | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
}

[pscustomobject]@{FundingShare=$fundingShare;ExcessAssets=$excessAssets;OpeningCapital=$fundedCapitalSept;F_Raw=$distressBase.Raw;Initial=$oldCents;FundingEffect=$weightedFundingEffect;WeightEffect=$weightShift;WeightedExact=$reportValue;WeightedReported=$weightedFair} | Format-List
$table | Format-Table -AutoSize
$diagnostic | Format-Table -AutoSize
