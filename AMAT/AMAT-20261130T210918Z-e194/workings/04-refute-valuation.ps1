$ErrorActionPreference = 'Stop'

# Rebuilt from the model report's stated judgments and cited filings.
# Values in USD millions. Rates written as percent and converted to decimals.
$rf = 0.0493d
$erp = 0.0441d
$r = $rf + $erp
$shares = 798d
$cutoff = [datetime]'2026-11-30'
$fiscalYearEnd = [datetime]'2026-10-25'
$fy27Q1End = [datetime]'2027-01-31'
$fy27End = [datetime]'2027-10-31'
$fy28Q1End = [datetime]'2028-01-30'
$close = @{
    Revenue=34446d; Gross=17219d; RD=4184d; Sell=954d; GA=733d; Restructure=8d; Legal=253d
    AnnualNI=10088d; DA=571d; Capex=2672d; SBC=719d; Acq=258d; CFO=8868d; BroadWC=1936d
    Cash=7239d; STInv=2100d; LTInv=4756d; Required=1500d; AR=8998d; Stock=6889d
    AP=6696d; Advances=3585d; PPE=5854d; Goodwill=3875d; Technology=339d; CurrentOther=1913d
    NoncurrentOther=3437d; TaxesPayable=1080d; OtherLiab=1401d; DebtShort=1299d; DebtLong=5233d; BookEquity=26106d
}
$baselineSegments = @(26142d,6901d,1403d)
$actualQ4 = @(7996d,1896d,517d)
$dividend = 793d * 0.53d
$guide = @(8700d,2000d,400d)
$guideGross = @(0.557d,0.353d,0.195d)
$guideCosts = @(1232d,258d,230d)
$guideTax = 0.13d
$guideCapex = 800d
$guideDA = 160d
$guideAcq = 65d
$guideMoves = @(600d,350d,210d,150d,120d) # AR, inventory, AP, advances, operating cash
$stubCostOfDebt = 0.045d
$commercialPaper = 100d
$originalNotes = @(
    @{ Face=1200d; Coupon=0.033d; Maturity=[datetime]'2027-04-01' }
    @{ Face=700d; Coupon=0.048d; Maturity=[datetime]'2029-06-15' }
    @{ Face=750d; Coupon=0.0175d; Maturity=[datetime]'2030-06-01' }
    @{ Face=550d; Coupon=0.04d; Maturity=[datetime]'2031-01-15' }
    @{ Face=500d; Coupon=0.051d; Maturity=[datetime]'2035-10-01' }
    @{ Face=450d; Coupon=0.046d; Maturity=[datetime]'2036-01-15' }
    # These three notes remain outstanding throughout the explicit forecast.
    @{ Face=600d; Coupon=0.0585d; Maturity=[datetime]'2041-01-01' }
    @{ Face=1000d; Coupon=0.0435d; Maturity=[datetime]'2047-01-01' }
    @{ Face=750d; Coupon=0.0275d; Maturity=[datetime]'2050-01-01' }
)
$refund = @(0d,1000d,200d,0d,0d,0d,0d,0d,0d,0d)
$weights = [ordered]@{A=0.55d;B=0.20d;C=0.15d;D=0.09d;E=0.01d}
$original = @{A=267.77d;B=444.70d;C=156.76d;D=183.09d;E=0d}

# One row per year with percent growth in systems placements, systems price/mix,
# eligible service fleet, service yield per tool, and Other revenues.
$drivers = @{
 A = '10.5,2.8,8.9,3.5,4;7.3,2.2,7.1,3.5,3;5.5,1.8,6.1,3,2.5;3.2,1.5,5.3,2.6,2;2.7,1.3,4.4,2.2,2;2.2,1.2,3.9,1.8,2;1.9,1.1,3.2,1.6,2;1.6,1,2.6,1.4,2;1.5,.9,2,1.2,2'
 B = '15,4.5,10.5,5.5,5;13,4,10.8,5.3,4;9.5,3.5,9.7,5,3.5;7.8,3,8.7,4.5,3;5.8,2.5,7.1,3.8,3;4.7,2,5.9,3,2.5;3.4,1.8,4.7,2.4,2.5;2.6,1.5,3.6,1.9,2.5;2.2,1.3,2.7,1.5,2.5'
 C = '3.2,.5,6.5,2.4,1;.5,-1,4.7,1.8,.5;-2,-1.2,3,1.1,0;-1.2,-.6,1.6,.8,0;.4,0,1,.6,1;1.2,.4,.8,.7,1.5;1.4,.6,.9,.8,1.8;1.2,.7,1,.9,1.8;1,.8,1,1,1.8'
 D = '-1.2,.2,1,1.6,-5;3.2,.8,3.2,1.8,1;6,1.4,4.5,2.1,2;5.1,1.4,4.6,2.2,2;3.4,1.1,3.6,1.9,1.8;2.7,1,2.8,1.5,1.8;1.9,.8,2.3,1.2,1.8;1.5,.7,1.7,1,1.8;1.2,.7,1.4,.9,1.8'
}
$quarters = @{
 A = '9050,1930,350;9250,2020,350;9400,2100,400;9550,2150,400'
 B = '9250,1980,350;9700,2100,350;10000,2200,400;10350,2260,400'
 C = '8700,1930,350;8580,1970,350;8520,2000,400;8480,2020,400'
 D = '8000,1830,340;7750,1860,340;7900,1900,370;8000,1940,380'
}
# Anchor rows P1 / P3 / P10: segment gross margins, operating expenses (RD, sell, GA),
# AR, inventories, AP, customer advances, depreciation, income tax rate. P1 op costs
# apply after the Q1 guidance period.
$anchors = @{
 A = '55.7,35.5,19,10.7,2.4,2.15,23.1,17.5,17.5,7.7,1.6,13.5;56.6,37.1,20,10.6,2.25,1.95,22.5,17.2,17.5,7.6,1.75,14.8;54.5,36,19,10.9,2.5,2.05,21.2,16.2,17.5,7.4,1.8,16.5'
 B = '56.3,35.7,19,10.7,2.4,2.15,23.5,17.8,17.5,7.8,1.65,13.2;59.1,39,20.5,10.5,2.2,1.85,23.1,17.6,17.7,8,1.9,14.5;58.2,40,20,11.3,2.25,1.95,21.3,16.6,17.5,7.8,2,16'
 C = '55,35.2,19,11.1,2.45,2.15,23.6,18.1,17.3,7.5,1.65,14.2;52.1,34.5,17.8,11.9,2.7,2.4,23.8,18.9,17,7,1.85,15.2;49.3,33.9,18,12,2.75,2.35,21.7,16.8,17.4,7.1,1.8,17'
 D = '54.5,34.7,18,11.1,2.5,2.3,25.2,19.9,17.3,7.4,1.65,15;51.9,33.9,17,11.6,2.7,2.45,24.1,19.8,16.7,6.7,1.95,16.8;53.3,34.8,18,11.2,2.6,2.4,21.9,17.4,17.4,7.1,1.85,18.5'
}
# Capex P1, capex P3, acquisitions, opening debt interest, g, current terminal R.
$caseConstants = @{
 A=@(0.076d,0.082d,0.003d,0.045d,0.0225d,$r); B=@(0.085d,0.09d,0.0055d,0.045d,0.03d,0.18d)
 C=@(0.071d,0.064d,0.0024d,0.0485d,0.018d,$r); D=@(0.068d,0.062d,0.002d,0.0515d,0.018d,$r)
}

function Sum-Decimal($numbers) {
    $sum=0d
    foreach ($value in $numbers) { $sum += [decimal]$value }
    return $sum
}
function Assert-Difference([decimal]$delta, [string]$description) {
    if ($delta -gt 0.000001d -or $delta -lt -0.000001d) {
        throw ('{0}: unexplained difference {1}' -f $description,$delta)
    }
}
function Read-Numbers([string]$line, [decimal]$scale) {
    return @($line.Split(',') | ForEach-Object { [decimal]::Parse($_,[cultureinfo]::InvariantCulture)*$scale })
}
function Write-Calc([string]$tag,$values) {
    $fields = foreach($value in $values) {
        if($value -is [decimal]) {'{0:F6}' -f $value} else {$value}
    }
    Write-Output ($tag+'|'+($fields -join '|'))
}
function Blend([decimal]$first,[decimal]$middle,[decimal]$end,[int]$n) {
    if ($n -le 2) {
        $weight = ([decimal]$n-1d)*0.55d
        return (1d-$weight)*$first+$weight*$middle
    }
    return ((10d-$n)*$middle+([decimal]$n-3d)*$end)/7d
}
function Floor-Equity([decimal]$value) {
    if ($value -lt 0d) {return 0d}
    return $value
}
function Factor([decimal]$rate,[int]$n) {
    $accumulator=1d
    for($k=1;$k -le $n;$k++){ $accumulator += $accumulator*$rate }
    return $accumulator
}

Assert-Difference (121d/(Factor 0.1d 2)-100d) 'known decimal discount'
Assert-Difference ((Sum-Decimal $weights.Values)-1d) 'probability sum'
Assert-Difference ((Sum-Decimal $baselineSegments)-$close.Revenue) 'trailing segment revenue'
$gaapEBIT = $close.Gross-$close.RD-$close.Sell-$close.GA-$close.Legal-$close.Restructure
$normalEBIT = $gaapEBIT+$close.Legal+$close.Restructure
$debt = $close.DebtShort+$close.DebtLong
$fixed = $close.PPE+$close.Goodwill+$close.Technology
$otherAssets = $close.CurrentOther+$close.NoncurrentOther
$otherOpLiab = $close.TaxesPayable+$close.OtherLiab
$operatingAP = $close.AP-$dividend
$minCashPct = $close.Required/$close.Revenue
$fy26WC = $close.AR+$close.Stock-$operatingAP-$close.Advances
$capital = $close.Required+$fixed+$otherAssets+$fy26WC-$otherOpLiab
$L = $debt/$capital
$cashEquiv = $close.Cash+$close.STInv+$close.LTInv
$reportedExcess = $cashEquiv-$close.Required-$dividend
Assert-Difference ($capital+$reportedExcess-$close.BookEquity-$debt) 'October capital'
$elapsed = [decimal]($cutoff-$fiscalYearEnd).Days
$q1Days = [decimal]($fy27Q1End-$fiscalYearEnd).Days
$tailDays = [decimal]($cutoff.AddYears(1)-$fy27End).Days
$nextDays = [decimal]($fy28Q1End-$fy27End).Days
$past = $elapsed/$q1Days
$remaining = 1d-$past
$tail = $tailDays/$nextDays
$guideGP = $guide[0]*$guideGross[0]+$guide[1]*$guideGross[1]+$guide[2]*$guideGross[2]
$guideEBIT = $guideGP-(Sum-Decimal $guideCosts)
$stubNetIncome = ($guideEBIT*$past - $debt*$stubCostOfDebt*$elapsed/365d)*(1d-$guideTax)
$openingAR = $close.AR+$guideMoves[0]*$past
$openingStock = $close.Stock+$guideMoves[1]*$past
$openingAP = $operatingAP+$guideMoves[2]*$past
$openingAdvances = $close.Advances+$guideMoves[3]*$past
$openingWC = $openingAR+$openingStock-$openingAP-$openingAdvances
$openingCash = $close.Required+$guideMoves[4]*$past
$openingFixed = $fixed+($guideCapex-$guideDA+$guideAcq)*$past
$openingCapital = $openingCash+$openingFixed+$otherAssets+$openingWC-$otherOpLiab
$stubOwner = $stubNetIncome-($openingCapital-$capital)
$excess = $reportedExcess+$stubOwner

$openingFace=$commercialPaper+(Sum-Decimal ($originalNotes | ForEach-Object {$_.Face}))
$carryingToFace=$openingFace-$debt
function Get-ContractInterest([decimal]$openingDebt,[decimal]$refinance,[datetime]$start,[datetime]$end,[bool]$partialYear) {
    $days=[decimal]($end-$start).Days
    $yearDays=$days
    if($partialYear){$yearDays=365d}
    $interest=($openingDebt+$carryingToFace)*$refinance*$days/$yearDays
    foreach($note in $originalNotes) {
        if($note.Maturity -le $start){continue}
        $lastFixedDay=$end
        if($note.Maturity -lt $end){$lastFixedDay=$note.Maturity}
        $length=[decimal]($lastFixedDay-$start).Days
        $interest+=$note.Face*($note.Coupon-$refinance)*$length/$yearDays
    }
    return $interest
}
$contractStubInterest=Get-ContractInterest $debt $stubCostOfDebt $fiscalYearEnd $cutoff $true
$oldStubInterest=$debt*$stubCostOfDebt*$elapsed/365d
$stubIncrement=($oldStubInterest-$contractStubInterest)*(1d-$guideTax)
$correctedExcess=$excess+$stubIncrement

function Audit-Outcome([string]$id,[decimal]$yield,[bool]$noNewDebt,[bool]$freeze,[bool]$useCoupons=$false) {
    $param = $caseConstants[$id]
    $g = $param[4]
    $requiredR = $param[5]
    if ($requiredR -eq $r) {$requiredR = $yield}
    $firstAnchor,$peakAnchor,$matureAnchor = $anchors[$id].Split(';') | ForEach-Object { ,(Read-Numbers $_ 0.01d) }
    $q2,$q3,$q4,$following = $quarters[$id].Split(';') | ForEach-Object { ,(Read-Numbers $_ 1d) }
    $yearSales = @{}
    $withinP1 = @(for($j=0;$j -lt 3;$j++){ $q2[$j]+$q3[$j]+$q4[$j]+$following[$j]*$tail })
    $yearSales[1] = @(for($j=0;$j -lt 3;$j++){ $withinP1[$j]+$guide[$j]*$remaining })
    $growthLines=$drivers[$id].Split(';')
    for($p=2;$p -le 10;$p++){
        $a,$b,$c,$d,$e=Read-Numbers $growthLines[$p-2] 0.01d
        $previous = $yearSales[$p-1]
        $yearSales[$p]=@(($previous[0]*(1d+$a)*(1d+$b)),($previous[1]*(1d+$c)*(1d+$d)),($previous[2]*(1d+$e)))
    }
    $endSales=Sum-Decimal $yearSales[10]
    $endGross = 0d
    for($j=0;$j -lt 3;$j++){ $endGross += $yearSales[10][$j]*$matureAnchor[$j] }
    $endMargin=$endGross/$endSales-$matureAnchor[3]-$matureAnchor[4]-$matureAnchor[5]
    $endWcPct=$matureAnchor[6]+$matureAnchor[7]-$matureAnchor[8]-$matureAnchor[9]
    $endCapexPct=$matureAnchor[10]+$g/$param[5]*$endMargin*(1d-$matureAnchor[11])-$param[2]-($endWcPct+$minCashPct)*$g/(1d+$g)
    $pv = 0d
    $discount = 1d
    $working = $openingWC
    $cash = $openingCash
    $factory = $openingFixed
    $oldDebt = $debt
    $oldEquity = $openingCapital-$debt
    $netOther = $otherAssets-$otherOpLiab
    $ledger = @{}
    $usedDebtPct = $L
    if($noNewDebt){$usedDebtPct=0d}
    for($p=1;$p -le 10;$p++){
        $sales=Sum-Decimal $yearSales[$p]
        $profileYear=$p
        if($freeze -and $p -gt 3){$profileYear=3}
        $profile=@(for($j=0;$j -lt 12;$j++){
            Blend $firstAnchor[$j] $peakAnchor[$j] $matureAnchor[$j] $profileYear
        })
        $costRate = $profile[3]+$profile[4]+$profile[5]
        $capexRate = Blend $param[0] $param[1] $endCapexPct $profileYear
        $depRate = $profile[10]
        $capex=$sales*$capexRate
        $DA=$sales*$depRate
        $acq=$sales*$param[2]
        $gross=0d
        for($j=0;$j -lt 3;$j++){ $gross += $yearSales[$p][$j]*$profile[$j] }
        $operating=$gross-$sales*$costRate
        if($p -eq 1){
            $postSales=Sum-Decimal $withinP1
            $gross=$guideGP*$remaining
            for($j=0;$j -lt 3;$j++){ $gross += $withinP1[$j]*$firstAnchor[$j] }
            $operating=$gross-(Sum-Decimal $guideCosts)*$remaining-$postSales*$costRate
            $capex=$guideCapex*$remaining+$postSales*$capexRate
            $DA=$guideDA*$remaining+$postSales*$depRate
            $acq=$guideAcq*$remaining+$postSales*$param[2]
        }
        if($freeze -and $p -gt 3){
            $operating=$sales*$ledger[3].EBIT/$ledger[3].Revenue
        }
        $interest=$oldDebt*$param[3]
        if($useCoupons){ $interest=Get-ContractInterest $oldDebt $param[3] ($cutoff.AddYears($p-1)) ($cutoff.AddYears($p)) $false }
        $taxRate=Blend $firstAnchor[11] $peakAnchor[11] $matureAnchor[11] $p
        $earned=($operating-$interest)*(1d-$taxRate)
        $individual = @(for($j=6;$j -le 9;$j++){$sales*$profile[$j]})
        $wc=$individual[0]+$individual[1]-$individual[2]-$individual[3]
        $minCash=$sales*$minCashPct
        $investment=$capex-$DA+($wc-$working)+($minCash-$cash)+$acq-$refund[$p-1]
        $newDebt=$investment*$usedDebtPct
        $owner=$earned-$investment+$newDebt
        # Rebuild operating assets and liabilities from the asset rolls and operating balances.
        $factory+=$capex-$DA+$acq
        $netOther-=$refund[$p-1]
        $opCapital=$factory+$netOther+$minCash+$wc
        $debtClose=$oldDebt+$newDebt
        $equityClose=$oldEquity+$earned-$owner
        Assert-Difference ($opCapital-$debtClose-$equityClose) "$id $p balance sheet"
        $discount += $discount*$yield
        $flowPV=$owner/$discount
        $pv += $flowPV
        $ledger[$p]=@{Revenue=$sales;Gross=$gross;EBIT=$operating;Interest=$interest;TaxRate=$taxRate;NI=$earned
            Capex=$capex;DA=$DA;WC=$wc;Inv=$investment;Borrowing=$newDebt;Owner=$owner;PV=$flowPV;Debt=$debtClose
            IC=$opCapital;Equity=$equityClose;Factory=$factory;WCChange=$wc-$working;OtherInv=$acq+$minCash-$cash-$refund[$p-1];Cash=$minCash;AR=$individual[0];Stock=$individual[1];AP=$individual[2];CL=$individual[3];OA=$netOther+$otherOpLiab;OL=$otherOpLiab}
        $cash=$minCash
        $working=$wc
        $oldDebt=$debtClose
        $oldEquity=$equityClose
    }

    $last=$ledger[10]
    $EBIT11=$last.EBIT*(1d+$g)
    $tax11=$last.TaxRate
    $NOPAT11=$EBIT11*(1d-$tax11)
    $terminalInv=$g/$requiredR*$NOPAT11
    $terminalDebt=$last.Debt
    if($useCoupons){$terminalDebt+=$carryingToFace}
    $ni11=($EBIT11-$terminalDebt*$param[3])*(1d-$tax11)
    $fc11=$ni11-$terminalInv+$terminalInv*$usedDebtPct
    $terminalPV=($fc11/($yield-$g))/$discount
    $checkTerm=($last.Capex-$last.DA+$last.Revenue*$param[2])*(1d+$g)+($last.WC+$cash)*$g
    if($yield -eq $r -and -not $freeze){ Assert-Difference ($checkTerm-$terminalInv) "$id terminal ratio reproduction" }
    $closingDelta = ($last.Revenue/$ledger[9].Revenue-1d)-$g
    if($closingDelta -lt -0.02d -or $closingDelta -gt 0.02d){throw "$id explicit growth did not converge"}
    $valuationExcess=$excess
    if($useCoupons){$valuationExcess=$correctedExcess}
    return @{
        Ledger=$ledger; PV=$pv; TerminalPV=$terminalPV; V=($pv+$terminalPV+$valuationExcess)/$shares; NI11=$ni11
        NOPAT11=$NOPAT11; Invest11=$terminalInv; FC11=$fc11; R=$requiredR; G=$g; FreezeTermGap=$checkTerm-$terminalInv
    }
}
function Audit-Distress([decimal]$rate) {
    $realization=1500d+0.55d*$openingAR+0.25d*$openingStock+0.35d*$close.PPE+0.18d*$otherAssets
    $claims=6600d+$close.AP+0.75d*$close.Advances+$otherOpLiab+650d
    return ($realization-$claims)/(Factor $rate 2)/$shares
}

function Assert-ReportedPrecision([decimal]$actual,[decimal]$displayed,[string]$description) {
    $delta=$actual-$displayed
    if($delta -lt -0.005001d -or $delta -gt 0.005001d){throw ('Displayed schedule mismatch for {0}: {1}' -f $description,$delta)}
}
$crossCheckFile=Join-Path $PSScriptRoot '03-model-schedules.txt'
$displayedRows=@{}
if(Test-Path -LiteralPath $crossCheckFile){
    $priorId=''
    foreach($line in Get-Content -LiteralPath $crossCheckFile){
        $columns=$line.Split('|')
        if($columns[0] -eq 'CASE'){$priorId=$columns[1];continue}
        if($columns[0] -in @('OP','CF','BS')){
            $key=$priorId+'|'+$columns[0]+'|'+$columns[1]
            $displayedRows[$key]=$columns
        }
    }
}
$historyIncremental=($normalEBIT-8511d)/($close.Revenue-28368d)
Write-Calc 'HISTORYDIAG' @($historyIncremental,(2039d/$gaapEBIT),($close.SBC/$close.Revenue))
$annualChecks=0
# Even if every newly capitalized dollar were depreciable over 30 years, the
# depreciation comparison depends on commissioning and non-depreciable assets.
# Compare the model's blended D&A / average net PP&E and goodwill, and separately
# the maximum fraction of mature cash capex plausibly kept outside a 30-year run.
Write-Calc 'BASELINE' @(($close.Revenue),($gaapEBIT),($normalEBIT),($close.AnnualNI),($close.DA),($close.Capex),($close.SBC),($close.Acq),($close.BroadWC),($close.CFO),((Sum-Decimal $actualQ4)))
Write-Calc 'OPEN' @($r,$L,$capital,$reportedExcess,$elapsed,$q1Days,$tailDays,$nextDays,$guideGP,$guideEBIT,$stubNetIncome,$stubOwner,$excess,$openingCapital)
Write-Calc 'GUIDE' @(((Sum-Decimal $guide)),($guideGP/(Sum-Decimal $guide)),($guideEBIT/(Sum-Decimal $guide)),(($guideEBIT-$debt*$stubCostOfDebt*$q1Days/365d)*(1d-$guideTax)) )
Write-Calc 'COUPONS' @($openingFace,$carryingToFace,$oldStubInterest,$contractStubInterest,$stubIncrement,$correctedExcess)
$weightsOnMoatSector=(0.18d-$r)/(0.4488d-$r)
$weightsOnMoat2500=(0.18d-$r)/(0.25d-$r)
Write-Calc 'MOAT' @($weightsOnMoatSector,$weightsOnMoat2500,($baselineSegments[0]/$close.Revenue))
$weighted=0d
$correctedWeighted=0d
foreach($id in $weights.Keys){
    if($id -eq 'E'){
        $raw=Audit-Distress $r
        Write-Calc 'DISTRESS' @($raw,(Audit-Distress ($r-0.01d)),(Audit-Distress ($r+0.01d)))
        continue
    }
    $base = Audit-Outcome $id $r $false $false
    $lower = Audit-Outcome $id ($r-0.01d) $false $false
    $upper = Audit-Outcome $id ($r+0.01d) $false $false
    $unlevered = Audit-Outcome $id $r $true $false
    $hold = Audit-Outcome $id $r $false $true
    $correct = Audit-Outcome $id $r $false $false $true
    $correctLower = Audit-Outcome $id ($r-0.01d) $false $false $true
    $correctUpper = Audit-Outcome $id ($r+0.01d) $false $false $true
    $correctNoDebt = Audit-Outcome $id $r $true $false $true
    $correctHold = Audit-Outcome $id $r $false $true $true
    $correctedWeighted += $correct.V*$weights[$id]
    Write-Calc 'CORRECT' @($id,$correct.V,$correctLower.V,$correctUpper.V,$correctNoDebt.V,$correctHold.V,($correct.V-$base.V))
    Write-Calc 'INTEREST' @($id,$base.Ledger[1].Interest,$correct.Ledger[1].Interest,$base.Ledger[10].Interest,$correct.Ledger[10].Interest,$correct.PV,$correct.TerminalPV,$correct.Ledger[1].Owner,$correct.Ledger[10].Owner)
    $value=Floor-Equity $base.V
    $weighted += $value*$weights[$id]
    Assert-Difference ([decimal]::Round($value,2)-$original[$id]) "$id stated base rounding"
    $p1=$base.Ledger[1]
    $p3=$base.Ledger[3]
    $p10=$base.Ledger[10]
    Write-Calc 'VALUE' @($id,$weights[$id],$value,$lower.V,$upper.V,$unlevered.V,$hold.V)
    Write-Calc 'TERMINAL' @($id,$base.PV,$base.TerminalPV,$base.R,$base.G,$base.NOPAT11,$base.NI11,$base.Invest11,$base.FC11,$hold.FreezeTermGap)
    Write-Calc 'PERIODS' @($id,$p1.Revenue,$p1.EBIT,$p1.Owner,$p1.IC,$p3.Revenue,$p3.EBIT,$p10.Revenue,$p10.EBIT,$p10.Owner,$p10.IC, (($p3.EBIT-$p1.EBIT)/($p3.Revenue-$p1.Revenue)), (($p10.EBIT-$p3.EBIT)/($p10.Revenue-$p3.Revenue)), ($p10.DA/(($p10.Factory+$base.Ledger[9].Factory)/2d)), ($p10.Capex/$p10.Revenue))
    foreach($p in 1..10){
        $row=$base.Ledger[$p]
        if($displayedRows.Count -gt 0){
            $op=$displayedRows["$id|OP|$p"]
            $cf=$displayedRows["$id|CF|$p"]
            $bs=$displayedRows["$id|BS|$p"]
            $balanced = @($row.Cash,$row.AR,$row.Stock,$row.Factory,$row.OA,$row.AP,$row.CL,$row.OL,$row.Debt,$row.Equity,$row.IC)
            for($j=0;$j -lt $balanced.Count;$j++){Assert-ReportedPrecision $balanced[$j] ([decimal]$bs[$j+2]) "$id P$p BS $j"}
            $cashflows = @($row.DA,$row.Capex,$row.WCChange,$row.OtherInv,$row.Inv,$row.Borrowing,$row.Owner,$row.PV)
            for($j=0;$j -lt $cashflows.Count;$j++){Assert-ReportedPrecision $cashflows[$j] ([decimal]$cf[$j+2]) "$id P$p cash flows $j"}
            Assert-ReportedPrecision $row.Revenue ([decimal]$op[6]) "$id P$p sales"
            Assert-ReportedPrecision $row.Gross ([decimal]$op[8]) "$id P$p gross profit"
            Assert-ReportedPrecision $row.EBIT ([decimal]$op[12]) "$id P$p operating income"
            Assert-ReportedPrecision $row.Interest ([decimal]$op[14]) "$id P$p interest"
            Assert-ReportedPrecision $row.NI ([decimal]$op[16]) "$id P$p net income"
            $annualChecks++
        }
        Write-Calc 'YEAR' @($id,$p,$row.Revenue,$row.EBIT,$row.NI,$row.DA,$row.Capex,$row.Inv,$row.Borrowing,$row.Owner,$row.PV,$row.IC,$row.Debt,$row.Equity)
        $revised=$correct.Ledger[$p]
        Write-Calc 'REVISEDYEAR' @($id,$p,$revised.Interest,$revised.NI,$revised.Owner,$revised.PV)
    }
}
$weighted += (Floor-Equity (Audit-Distress $r))*$weights.E
Write-Calc 'WEIGHTED' @($weighted,$correctedWeighted,($correctedWeighted-$weighted))
Write-Calc 'CHECKED' @($annualChecks)

