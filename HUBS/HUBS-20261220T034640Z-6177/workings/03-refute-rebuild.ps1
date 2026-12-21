$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# USD millions, millions of shares, and thousands of customer accounts.
# Raw inputs independently tied to HubSpot Q3 10-Q, EX-99.1, Q3 call and 2025 10-K.
$valuation = [datetime]'2026-12-19'
$rf = 0.0498
$erp = 0.0462
$r = $rf + $erp
$g = 0.0275
$s = 48.836461 + (49.535 - 49.472) + 2.525
$q4Sales = 946.0
$fy26 = 2740.301 + $q4Sales
$tail = ([datetime]'2026-12-31' - $valuation).Days / 92
$calendarTrim = $tail * 0.26
$portfolio = 0.60 * (107.349 + 27.688 + 13.374) - 5.3
$marketableCash = 1121.342 + 175.414 + 13.747 - 55.8 + (720 - 509.557) * (1 - $tail) - 30 - 4
$balance0 = [ordered]@{
    Receivables = 365.538 + 50
    Commissions = 257.771 + 233.744 + 16
    Other = 158.889 + 195.463 - 148.411 + 9
    LeaseAsset = 178.819 - 3
    Reserve = $fy26 * .05
    Deferred = 1034.580 + 5.480 + 105
    Trade = 40.934 + 124.559 + 124.637 + 192.763 + 105.888 + 16
    LeaseObligation = 36.537 + 187.499 - 4
    Restructure = 40
    Equipment = 160.115 + 4
    Development = 244.390 + 13
    Intangible = 47.288 + 2
    Goodwill = 327.944
    NetDeployment = 0.0
}
$excess = $marketableCash + $portfolio - $balance0.Reserve
$priorOpeningLogos = 317.0
$septemberPaidLogos = 311.704
$correctedQ4NetAdds = 4.5 # thousands; CFO indicated a result below the 5,000 level
$correctedOpeningLogos = $septemberPaidLogos + $correctedQ4NetAdds

# Read original scenario inputs only. The old model functions and its forecast outputs are never executed
# or consulted to build these forecasts. The published schedules are read only after all values are built.
$oldScript = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile($oldScript,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count -gt 0) { throw 'The original scenario inputs could not be parsed.' }
$inputNodes = $ast.FindAll({
    param($node)
    $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
    $node.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
    $node.Left.VariablePath.UserPath -in @('cases','default')
},$false)
foreach ($node in $inputNodes) {
    . ([scriptblock]::Create($node.Extent.Text))
}

# New case first observed in HubSpot Q3 10-Q and its December headless release.
# Rates between anchors are interpolated independently through years 1, 3, 5, 8, and 10.
$new = @{
    Name='Interface Displacement'; Probability=.05d; Endpoint=@(6000,8300); R=.135
    Logos=@(9.7,10,9.8,8.8,7.5,6.2,5.3,4.6,3.9,3.2)
    Seat=@(2,1,-2.5,-2,0,1,1.4,1.45,1.35,1.05)
    Agent=@(250,290,310,330,350,390,450,510,570,600)
    Churn=@(12,11.5,11.3,11,11); Service=.97
    Core=@(15.7,16.5,15.8,14.8,14.7); AgentCost=41; ServicesCost=@(88,88,87,86,86)
    RD=@(23.3,23.1,21.7,20.1,20); SM=@(41.5,42.0,40.1,38.6,38.8); GA=@(9.1,8.8,8.5,8.1,8)
    SBC=@(13.3,12.5,11.2,10.0,9.8)
    PPE=@(1.8,1.7,1.55,1.4,1.35); Dev=@(3.85,3.65,3.3,2.8,2.75); EquityDev=@(1.35,1.2,1,.85,.8)
    Acq=@(.85,.80,.7,.6,.55); Bought=.14
    Def=@(30.8,30.2,29.6,29.4,29.4); Comm=@(13.8,13.5,13.0,12.4,12.3); AR=@(11.2,11.2,11,10.9,10.9)
    Charges=@{}
}

function Ramp($path, [int]$i, [int]$horizon) {
    $marks = @(1,3,5,($horizon-2),$horizon)
    $j = 1
    while ($i -gt $marks[$j] -and $j -lt 4) { $j++ }
    $elapsed = ($i - $marks[$j-1]) / ($marks[$j] - $marks[$j-1])
    return ($path[$j-1] * (1 - $elapsed) + $path[$j] * $elapsed) * .01
}

function CashTax([double]$profit,[double]$sales,$state,[int]$year) {
    # Vector indices: federal loss, state loss, federal credit, state credit.
    $domestic = .65 * $profit
    if ($domestic -lt 0) {
        $state[0] += -$domestic
        $state[1] += -$domestic
        $domestic = 0.0
    }
    $fedUse = [math]::Min($state[0],.80*$domestic)
    $stateUse = [math]::Min($state[1],.70*$domestic)
    $state[0] -= $fedUse
    $state[1] -= $stateUse
    $stateDue = .045 * ($domestic-$stateUse)
    $creditS = [math]::Min($state[3],.50*$stateDue)
    $stateDue -= $creditS
    $state[3] = .90 * ($state[3] - $creditS)
    $fedDue = .21 * [math]::Max(0.0,$domestic-$fedUse-$stateDue)
    $creditF = [math]::Min($state[2],.70*$fedDue)
    $fedDue -= $creditF
    $state[2] -= $creditF
    if ($year -ge 2034) { $state[2] *= .88 }
    return ($fedDue + $stateDue + [math]::Max(.0035*$sales,.07*$profit))
}

function Fiscal($case, [double]$openingLogos) {
    $fy = [System.Collections.Generic.List[object]]::new()
    # Same Q4 GAAP guidance reconciliation, with no cash payment double counted.
    $fy.Add(@(919.0,9.0,18.0,147.0,3.5,15.0,224.0,396.0,90.471,131.990))
    $logos = $openingLogos
    $unit = 12.10
    $n = $case.Logos.Count
    for ($i=1; $i -le $n; $i++) {
        $prior = $logos
        $logos = $prior + $prior*$case.Logos[$i-1]/100
        $unit += $unit*$case.Seat[$i-1]/100
        $average = .5 * ($prior+$logos)
        $grossAdds = $logos-$prior + $prior*(Ramp $case.Churn $i $n)
        $sub = $unit*$average
        $ai = .0004*$case.Agent[$i-1]*$average
        $svc = $case.Service * (.165*$average + .32*$grossAdds)
        $sales = $sub + $ai + $svc
        $fy.Add(@($sub,$ai,$svc,($sub*(Ramp $case.Core $i $n)),($ai*$case.AgentCost/100),($svc*(Ramp $case.ServicesCost $i $n)),
            ($sales*(Ramp $case.RD $i $n)),($sales*(Ramp $case.SM $i $n)),($sales*(Ramp $case.GA $i $n)),($sales*(Ramp $case.SBC $i $n)),$logos,$unit))
    }
    return ,$fy
}

function Accounts($ledger) {
    $currentAndLease = $ledger.Receivables+$ledger.Commissions+$ledger.Other+$ledger.LeaseAsset+$ledger.Reserve
    $liabilities = $ledger.Deferred+$ledger.Trade+$ledger.LeaseObligation+$ledger.Restructure
    $noncurrent = $ledger.Equipment+$ledger.Development+$ledger.Intangible+$ledger.Goodwill+$ledger.NetDeployment
    return [pscustomobject]@{ Working=$currentAndLease-$liabilities; Assets=$currentAndLease+$noncurrent; Liabilities=$liabilities; Equity=$currentAndLease+$noncurrent-$liabilities }
}

function Forecast($case, $peak, [double]$openingLogos) {
    $fy = Fiscal $case $openingLogos
    $n = $fy.Count-1
    $ledger = $balance0
    $prior = Accounts $ledger
    $priorRevenue = $fy26
    $taxPool = [double[]]@(925,740,170,55)
    $result = [System.Collections.Generic.List[object]]::new()
    for ($i=1; $i -le $n; $i++) {
        $preRatio = if ($i -eq 1) { $tail } else { $calendarTrim }
        $cf = for ($j=0; $j -lt 10; $j++) {
            $fy[$i][$j] + ($fy[$i-1][$j]*$preRatio) - ($fy[$i][$j]*$calendarTrim)
        }
        $sales = $cf[0]+$cf[1]+$cf[2]
        $cogs = $cf[3]+$cf[4]+$cf[5]
        $event = [double]$case.Charges[$i]
        $pretaxOperating = $sales - $cogs - $cf[6]-$cf[7]-$cf[8]-$event
        $ppe = $sales*(Ramp $case.PPE $i $n)
        $cashDev = $sales*(Ramp $case.Dev $i $n)
        $stockDev = $sales*(Ramp $case.EquityDev $i $n)
        $purchase = $sales*(Ramp $case.Acq $i $n)
        $purchasedIntangible = $sales*$case.Bought/100
        $finite = .35*$purchase + $purchasedIntangible
        $depPpe = .24*$ledger.Equipment + .12*$ppe
        $depDev = .43*$ledger.Development + .215*($cashDev+$stockDev)
        $depAcq = .25*$ledger.Intangible + .125*$finite
        $operating = [ordered]@{
            Receivables = $sales*(Ramp $case.AR $i $n)
            Commissions = $sales*(Ramp $case.Comm $i $n)
            Other = .057*$sales
            LeaseAsset = $sales*[math]::Max(.025,.048-.0022*($i-1))
            Reserve = .05*$sales
            Deferred = $sales*(Ramp $case.Def $i $n)
            Trade = $sales*[math]::Max(.145,.161-.0015*($i-1))
            LeaseObligation = $sales*[math]::Max(.030,.060-.0028*($i-1))
            Restructure = 0
        }
        if ($null -ne $peak -and $i -gt $peak.Period) {
            $scale=$sales/$peak.Sales
            $pretaxOperating=$peak.EBIT*$scale
            $ppe=$peak.Capex*$scale
            $cashDev=$peak.CashDev*$scale
            $stockDev=$peak.StockDev*$scale
            $depPpe=$peak.DepPpe*$scale
            $depDev=$peak.DepDev*$scale
            $depAcq=$peak.DepAcq*$scale
            foreach ($account in @($operating.Keys)) { $operating[$account]=$peak.Ledger[$account]*$scale }
        }
        $da=$depPpe+$depDev+$depAcq
        $operating.Equipment=$ledger.Equipment+$ppe-$depPpe
        $operating.Development=$ledger.Development+$cashDev+$stockDev-$depDev
        $operating.Intangible=$ledger.Intangible+$finite-$depAcq
        $operating.Goodwill=$ledger.Goodwill+.65*$purchase
        $operating.NetDeployment=$ledger.NetDeployment
        $before=Accounts $operating
        $ordinaryChange=$before.Equity-$prior.Equity
        $matureRate=if ($case.R -eq 0) { $r } else { $case.R }
        $phase=[math]::Max(0.0,($i-$n+5)/5)
        $fullTax=CashTax $pretaxOperating $sales ([double[]]@(0,0,0,0)) 0
        $provision=$phase*[math]::Max(0.0,(($pretaxOperating-$fullTax)*$g/$matureRate)-$ordinaryChange)
        $operating.NetDeployment += $provision
        $ending=Accounts $operating
        $investment=$ending.Equity-$prior.Equity
        $wc=$ending.Working-$prior.Working
        $otherReinvestment=$cashDev+$stockDev+$purchase+$purchasedIntangible+$provision
        if ([math]::Abs($investment-($ppe-$da+$wc+$otherReinvestment)) -gt .000001) { throw 'Independent balance/reinvestment reconciliation failed.' }
        $fee=.9
        $tax=CashTax ($pretaxOperating-$fee) $sales $taxPool ($valuation.Year+$i)
        $income=$pretaxOperating-$fee-$tax
        $result.Add([pscustomobject]@{
            Period=$i; Date=$valuation.AddYears($i); Logo=$fy[$i][10]; Sales=$sales; Growth=$sales/$priorRevenue-1; Core=$cf[0]; AI=$cf[1]; Service=$cf[2]
            COGS=$cogs; RD=$cf[6]; SM=$cf[7]; GA=$cf[8]; SBC=$cf[9]; Special=$event; EBIT=$pretaxOperating; Margin=$pretaxOperating/$sales
            Tax=$tax; NI=$income; Capex=$ppe; DA=$da; WC=$wc; OtherInvestment=$otherReinvestment; Investment=$investment; CF=$income-$investment
            Assets=$ending.Assets; Liabs=$ending.Liabilities; Equity=$ending.Equity; Ledger=$operating
            CashDev=$cashDev; StockDev=$stockDev; DepPpe=$depPpe; DepDev=$depDev; DepAcq=$depAcq; TaxPool=[double[]]($taxPool.Clone())
        })
        $priorRevenue=$sales
        $ledger=$operating
        $prior=$ending
    }
    return $result.ToArray()
}

function EquityValue($rows,$case,[double]$discount) {
    $n=$rows.Count
    $end=$rows[$n-1]
    $terminalSales=$end.Sales*(1+$g)
    $terminalOperating=$end.EBIT*(1+$g)
    $tPretax=($end.EBIT-.9)*(1+$g)
    $nopat=$terminalOperating-(CashTax $terminalOperating $terminalSales ([double[]]@(0,0,0,0)) 0)
    $termIncome=$tPretax-(CashTax $tPretax $terminalSales ([double[]]@(0,0,0,0)) 0)
    $Rterm=if($case.R -eq 0){$discount}else{$case.R}
    $termInvestment=$g*$nopat/$Rterm
    $termCF=$termIncome-$termInvestment
    $explicit=0.0
    $factor=1.0
    foreach ($year in $rows) { $factor /= (1+$discount); $explicit += $year.CF*$factor }
    $terminalValue=$termCF/($discount-$g)
    $terminalPV=$terminalValue*$factor
    $finite=0.0
    $res=[double[]]($end.TaxPool.Clone())
    $growth=1.0
    for ($j=1;$j -le 40;$j++) {
        if (($res | Measure-Object -Sum).Sum -lt .0001) { break }
        $factor /= 1+$discount
        $calendar=$valuation.Year+$n+$j
        $unshielded=CashTax ($tPretax*$growth) ($terminalSales*$growth) ([double[]]@(0,0,0,0)) $calendar
        $actual=CashTax ($tPretax*$growth) ($terminalSales*$growth) $res $calendar
        $finite += ($unshielded-$actual)*$factor
        $growth*=1+$g
    }
    return [pscustomobject]@{
        PerShare=($explicit+$terminalPV+$finite+$excess)/$s; ExplicitPV=$explicit; TerminalPV=$terminalPV; ShieldPV=$finite
        TerminalSales=$terminalSales; NOPAT=$nopat; TerminalNI=$termIncome; Investment=$termInvestment; TerminalCF=$termCF; TerminalValue=$terminalValue
    }
}

$computed = [ordered]@{}
foreach ($id in @($cases.Keys) + @('I')) {
    $case = if ($id -eq 'I') { $new } else { $cases[$id] }
    $oldAudit = if ($id -ne 'I') { (EquityValue (Forecast $case $null $priorOpeningLogos) $case $r).PerShare }
    $projection = Forecast $case $null $correctedOpeningLogos
    $peak = $projection | Sort-Object @{Expression='Margin';Descending=$true},Period | Select-Object -First 1
    $peakProjection = Forecast $case $peak $correctedOpeningLogos
    $computed[$id]=[pscustomobject]@{
        ID=$id; Name=$case.Name; OriginalProbability=$(if($id -eq 'I'){0}else{$case.Probability})
        Probability=$(if($id -eq 'A'){.30}elseif($id -eq 'I'){.05}else{$case.Probability})
        Rows=$projection; Value=(EquityValue $projection $case $r); OriginalRebuilt=$oldAudit
        Low=(EquityValue $projection $case ($r-.01)).PerShare; High=(EquityValue $projection $case ($r+.01)).PerShare
        Peak=(EquityValue $peakProjection $case $r).PerShare; PeakYear=$peak.Period; ResearchSize=$case.Endpoint
    }
}
$distressedAssets = $default.Cash+$default.ReceivablesFace*$default.ReceivablesRecovery+$default.IPAndCustomerBook+$default.EquipmentAndOther
$priorityClaims = $default.SecuredDebt+$default.CustomerClaims+$default.LegalAndEmployee+$default.TradeAndLease+$default.AdministrationAndTax
$residual = ($distressedAssets-$priorityClaims)/[math]::Pow(1+$r,$default.Year)/$s
$computed['H']=[pscustomobject]@{
    ID='H'; Name='Creditor Restructuring'; OriginalProbability=.01; Probability=.01; Rows=@()
    Value=[pscustomobject]@{PerShare=[math]::Max(0.0,$residual)}; OriginalRebuilt=[math]::Max(0.0,$residual); Low=0; High=0; Peak=0; PeakYear=0
}

# Only now use the published schedules and values to compare the independently built values.
$published = @{}
Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-valuations.csv') | ForEach-Object { $published[$_.ID]=$_.Value }
$published['H'] = 0.0
$resultOrder=@('A','B','C','D','E','F','G','H','I')
$report = foreach ($id in $resultOrder) {
    $case=$computed[$id]
    $work=$case.Rows
    $pv=$case.Value
    $old=if($id -eq 'I'){$null}else{[math]::Round([double]$published[$id],2)}
    $oldAudit=if($id -eq 'I'){$null}else{[math]::Round($case.OriginalRebuilt,2)}
    $newValue=[math]::Round($pv.PerShare,2)
    if ($id -ne 'I' -and [math]::Abs($oldAudit-$old) -gt .005) { throw "Original model did not reproduce in $id, independent $oldAudit vs model $old." }
    [pscustomobject]@{
        ID=$id; Name=$case.Name; BeforeP=$case.OriginalProbability; AfterP=$case.Probability; Model=$old; OriginalRebuilt=$oldAudit; Rebuilt=$newValue
        R1=$(if($work.Count){$work[0].Sales}); NI1=$(if($work.Count){$work[0].NI})
        R2=$(if($work.Count){$work[1].Sales}); NI2=$(if($work.Count){$work[1].NI})
        P5=$(if($work.Count){$work[4].Sales}); P10=$(if($work.Count){$work[9].Sales})
        P5Gap=$(if($work.Count){$work[4].Sales/$case.ResearchSize[0]-1}); P10Gap=$(if($work.Count){$work[9].Sales/$case.ResearchSize[1]-1})
        Low=[math]::Round($case.Low,2); High=[math]::Round($case.High,2); NoBorrow=$newValue; Peak=[math]::Round($case.Peak,2); PeakYear=$case.PeakYear
        PVForecast=$pv.ExplicitPV; PVTerminal=$pv.TerminalPV; PVShield=$pv.ShieldPV
        NOPAT=$pv.NOPAT; TerminalNI=$pv.TerminalNI; TerminalInvestment=$pv.Investment; TerminalCF=$pv.TerminalCF; TerminalValue=$pv.TerminalValue
    }
}
$report | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')

$iRows=$computed['I'].Rows
foreach ($id in @($cases.Keys) + @('I')) {
    $rows=$computed[$id].Rows
    $rows | Select-Object * -ExcludeProperty Ledger,TaxPool | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")
    $schedule = @('| P | Logos k | Revenue core/AI/service | Cost COGS/R&D/S&M/G&A | SBC/event | EBIT/margin | Tax/NI | Investment PPE/D&A/WC/other/net | Owner CF | Assets/liab/equity |',
        '|---:|---:|---|---|---|---|---|---|---:|---|')
    foreach ($year in $rows) {
        $schedule += '| {0} | {1:0} | {2:0}/{3:0}/{4:0} | {5:0}/{6:0}/{7:0}/{8:0} | {9:0}/{10:0} | {11:0}/{12:P1} | {13:0}/{14:0} | {15:0}/{16:0}/{17:0}/{18:0}/{19:0} | {20:0} | {21:0}/{22:0}/{23:0} |' -f $year.Period,$year.Logo,$year.Core,$year.AI,$year.Service,$year.COGS,$year.RD,$year.SM,$year.GA,$year.SBC,$year.Special,$year.EBIT,$year.Margin,$year.Tax,$year.NI,$year.Capex,$year.DA,$year.WC,$year.OtherInvestment,$year.Investment,$year.CF,$year.Assets,$year.Liabs,$year.Equity
    }
    $schedule | Set-Content -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.md") -Encoding UTF8
}

$before = 0d; $after = 0d; $afterCount = 0d; $totalP = 0d; $wRev1=0; $wRev2=0; $wNI1=0; $wNI2=0
foreach ($line in $report) {
    $before += [decimal]$line.BeforeP * [decimal]$line.Model
    $afterCount += [decimal]$line.BeforeP * [decimal]$line.Rebuilt
    $after += [decimal]$line.AfterP * [decimal]$line.Rebuilt
    $totalP += [decimal]$line.AfterP
    $wRev1 += $line.AfterP * $line.R1; $wRev2 += $line.AfterP * $line.R2
    $wNI1 += $line.AfterP * $line.NI1; $wNI2 += $line.AfterP * $line.NI2
}
if ($totalP -ne 1d) { throw "Printed probabilities sum to $totalP." }
$jsonLines = @('[')
for ($j=0;$j -lt $report.Count;$j++) {
    $line=$report[$j]
    $comma=if($j -lt ($report.Count-1)){','}else{''}
    $jsonLines += '  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}{3}' -f $line.Name,$line.AfterP,$line.Rebuilt,$comma
}
$jsonLines+=']'
$jsonLines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
$readBack=Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') | ConvertFrom-Json
$jsonPV=0d
foreach($line in $readBack){$jsonPV += [decimal]$line.probability*[decimal]$line.fair_value}
if($jsonPV -ne $after){throw 'JSON and valuation table differ.'}
$report | Format-Table ID,BeforeP,AfterP,Model,OriginalRebuilt,Rebuilt,P5Gap,P10Gap,Low,High,Peak,PeakYear -AutoSize
[pscustomobject]@{
    PrintedBefore=[math]::Round($before,2); PrintedAfter=[math]::Round($after,2); ExactPrintedChange=$after-$before
    Q4AddsEffect=$afterCount-$before; InterfaceEffect=$after-$afterCount; P0Logos=$correctedOpeningLogos
    Probabilities=$totalP; RoutedLossUnfloored=$residual; MatchedExcess=$excess
    WeightedRev1=$wRev1; WeightedNI1=$wNI1; WeightedEPS1=$wNI1/$s
    WeightedRev2=$wRev2; WeightedNI2=$wNI2; WeightedEPS2=$wNI2/$s
    A1Sales=$computed['A'].Rows[0].Sales; A1NI=$computed['A'].Rows[0].NI; A1EPS=$computed['A'].Rows[0].NI/$s
    A2Sales=$computed['A'].Rows[1].Sales; A2NI=$computed['A'].Rows[1].NI; A2EPS=$computed['A'].Rows[1].NI/$s
    IEndGrowth=$iRows[-1].Growth; IEndMargin=$iRows[-1].Margin
    ITerminalSales=$computed['I'].Value.TerminalSales; INOPAT=$computed['I'].Value.NOPAT; ITerminalNI=$computed['I'].Value.TerminalNI
    ITerminalInvestment=$computed['I'].Value.Investment; ITerminalCF=$computed['I'].Value.TerminalCF
    ITerminalValue=$computed['I'].Value.TerminalValue; IExplicitPV=$computed['I'].Value.ExplicitPV; ITerminalPV=$computed['I'].Value.TerminalPV; ITaxTail=$computed['I'].Value.ShieldPV
} | Format-List
