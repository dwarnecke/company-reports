$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
# USD millions except fair value. Inputs from the recorded filings and stage assumptions.
[decimal]$requiredReturn = [decimal]'.0493'+[decimal]'.0441'
[decimal]$tax = '.24'
[decimal]$fixedShares = '299.956460'
[decimal]$reportedDebt = 7137
[decimal]$parentCash = 200
[decimal]$restrictedCash = 92
[decimal]$openingOtherFinance = 110
[decimal]$sellerPrincipal = 135
[decimal]$buyout = [decimal]584*[decimal]'.51'*[decimal]'1.20'
[decimal]$secondTranches = [decimal]'113.58805792'+[decimal]'26.44967108'
[decimal]$usefulLeaseAssets = 35
[decimal]$juniorNote = 300
[decimal]$juniorInterest = $juniorNote*[decimal]'.085'
[decimal]$covenant = '3.25'
[decimal]$afterTaxVendorCash = 300*[decimal]'.035'*[decimal]'.25'*[decimal]'.50'
$valDate = [datetime]'2026-11-30'
$end2026 = [datetime]'2026-08-02'
$end2027 = [datetime]'2027-08-01'
$stages = @('Model','R1','R2','R3','R4','R5','C1')
$earningsHistory = @{
    Meals=5928; Snacks=3816; Q1Meals=1665; Q1Snacks=1012; Q2Meals=1650; Q2Snacks=914
    Q1EBIT=383; Q2EBIT=282; Q1CFO=224; Q2CFO=516; Q1Cap=127; Q2Cap=100; AnnualCap=361
    AnnualWorkingCapitalItems=@(21,-89,-3,-90); Q1WorkingCapitalItems=@(-191,-83,-11,145)
    H1WorkingCapitalItems=@(-94,64,-30,137)
}
$driverSource = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$literalStart = $driverSource.IndexOf('[ordered]@{',$driverSource.IndexOf('$cases ='))
$literalEnd = $driverSource.IndexOf('$keys =',$literalStart)
$literalSource = $driverSource.Substring($literalStart,$literalEnd-$literalStart).Trim()
$ast = [System.Management.Automation.Language.Parser]::ParseInput($literalSource,[ref]$null,[ref]$null)
$driverInputs = $ast.EndBlock.Statements[0].PipelineElements[0].Expression.Child.SafeGetValue()
$statedFY27 = @{
    MealsGrowth='-.015'; SnacksGrowth='-.053'; Consolidation=12; MealsGross='.293'; SnacksGross='.255'
    FixedSelling='.094'; Admin='.05575'; RD='.0105'; Transition=70; Cap=300; DA=400
    Q1MealsGrowth='-.028'; Q1SnacksGrowth='-.075'; OpeningEBITMargin='.10'; NextEbitMarginReduction='.007'
}
function Assert-Near([decimal]$actual,[decimal]$expected,[string]$label,[decimal]$tolerance = '.000000001') {
    if ([math]::Abs($actual-$expected) -gt $tolerance) { throw "$label mismatch, got $actual expected $expected" }
}
function Total($values) {
    [decimal]$sum = 0
    foreach ($v in $values) { $sum += [decimal]$v }
    $sum
}
Assert-Near ([decimal]121/([decimal]'1.10'*[decimal]'1.10')) 100 'Decimal discount fixture'
Assert-Near (- (Total $earningsHistory.AnnualWorkingCapitalItems)) 161 'FY2026 working-capital investment'
Assert-Near ($earningsHistory.Meals+$earningsHistory.Snacks) 9744 'FY2026 sales'
function Opening-Book([int]$step) {
    [decimal]$hedge = 0
    if ($step -ge 1) { $hedge = 26 }
    $noncashWC = 578+1612+136-1377-(860-$openingOtherFinance-$sellerPrincipal-106)
    $otherAssets = 5321+4198+541-603-106-4-1393+$hedge
    $minimum = $parentCash+$restrictedCash
    $augustCapital = $minimum+$noncashWC+2868+$otherAssets
    $augustFunding = $reportedDebt+$sellerPrincipal+$openingOtherFinance+$hedge+118+304+2+3850-(394-$minimum)
    Assert-Near $augustCapital $augustFunding 'August capital versus financing'
    [decimal]$days = ($valDate-$end2026).Days
    [decimal]$q1Days = 91
    if ($step -ge 3) { $q1Days = ([datetime]'2026-11-02'-$end2026).Days }
    [decimal]$q2Weight = ($days-$q1Days)/91
    [decimal]$forwardDays = ($valDate.AddYears(1)-$end2027).Days
    [decimal]$p1Fy28Seasonality = ($forwardDays-91)/91
    [decimal]$elapsedFraction = $days/364
    $fy27Meals = $earningsHistory.Meals*(1+[decimal]$statedFY27.MealsGrowth)+$statedFY27.Consolidation
    $fy27Snacks = $earningsHistory.Snacks*(1+[decimal]$statedFY27.SnacksGrowth)
    $mAlready = $earningsHistory.Q1Meals*(1+[decimal]$statedFY27.Q1MealsGrowth)+$earningsHistory.Q2Meals*$q2Weight*$fy27Meals/$earningsHistory.Meals
    $sAlready = $earningsHistory.Q1Snacks*(1+[decimal]$statedFY27.Q1SnacksGrowth)+$earningsHistory.Q2Snacks*$q2Weight*$fy27Snacks/$earningsHistory.Snacks
    $alreadyAdjEbit = ($mAlready+$sAlready)*[decimal]$statedFY27.OpeningEBITMargin
    $oldStubEbit = $earningsHistory.Q1EBIT+$earningsHistory.Q2EBIT*$q2Weight
    $stubCFO = $earningsHistory.Q1CFO+$earningsHistory.Q2CFO*$q2Weight+($alreadyAdjEbit-$oldStubEbit)*(1-$tax)-7-15
    $spentCap = $statedFY27.Cap*($earningsHistory.Q1Cap+$earningsHistory.Q2Cap*$q2Weight)/$earningsHistory.AnnualCap
    $valuationCash = 394+$stubCFO-$spentCap-$usefulLeaseAssets*$elapsedFraction-118-$fixedShares*[decimal]'.25'-3
    $wcQ1 = Total $earningsHistory.Q1WorkingCapitalItems
    $wcH1 = Total $earningsHistory.H1WorkingCapitalItems
    $wcAdjustment = -$wcQ1-($wcH1-$wcQ1)*$q2Weight
    $ppAndE = 2868+$spentCap+($usefulLeaseAssets-360)*$elapsedFraction
    $wc = $noncashWC+$wcAdjustment
    $other = $otherAssets+3-40*$elapsedFraction
    $debt = $reportedDebt+$juniorNote-296
    $accrued = $openingOtherFinance+$hedge
    @{
        Debt=$debt; Accrued=$accrued; Hedge=$hedge; RequiredCash=$minimum; ValuationCash=$valuationCash
        Excess=([math]::Max([decimal]0,($valuationCash-$minimum))); L=($reportedDebt/$augustCapital); IC=$augustCapital
        Plant=$ppAndE; WC=$wc; Other=$other; Elapsed=$elapsedFraction; NextPeriod=($forwardDays/364)
        Season=$p1Fy28Seasonality; ElapsedCap=$spentCap; FY27M=$fy27Meals; FY27S=$fy27Snacks
        PastM=$mAlready; PastS=$sAlready; PastAdjEBIT=$alreadyAdjEbit
    }
}
function Rates-Between($case,[int]$year) {
    $anchors = @($case.Rows | ForEach-Object { ,([decimal[]]$_.Split(',')) })
    for ($i=1; $i -lt $anchors.Count; $i++) {
        if ($year -gt $anchors[$i][0]) { continue }
        $point1 = $anchors[$i-1]
        $point2 = $anchors[$i]
        $elapsedYears = [decimal]$year-$point1[0]
        $wholeYears = $point2[0]-$point1[0]
        $out = [decimal[]]::new($point1.Count)
        for ($j=0; $j -lt $point1.Count; $j++) {
            $out[$j] = $point1[$j]+($point2[$j]-$point1[$j])*$elapsedYears/$wholeYears
        }
        return ,$out
    }
    throw "No rate row for $year"
}
function Get-YearOps($inputCase,$open,[bool]$freeze) {
    [decimal]$sbc = '.00575'
    [decimal]$corporate = '.0017'
    $d = Rates-Between $inputCase 2
    $m28 = $open.FY27M*(1+$d[1]+$d[2])
    $s28 = $open.FY27S*(1+$d[3]+$d[4])
    $sales28 = $m28+$s28
    $fy27Cost = [decimal]$statedFY27.FixedSelling+[decimal]$statedFY27.Admin+[decimal]$statedFY27.RD+$sbc+$corporate
    $fy27Adjusted = $open.FY27M*[decimal]$statedFY27.MealsGross+$open.FY27S*[decimal]$statedFY27.SnacksGross-($open.FY27M+$open.FY27S)*$fy27Cost
    $startM = $m28*($earningsHistory.Q1Meals+$earningsHistory.Q2Meals*$open.Season)/$earningsHistory.Meals
    $startS = $s28*($earningsHistory.Q1Snacks+$earningsHistory.Q2Snacks*$open.Season)/$earningsHistory.Snacks
    $fy28EarlyMargin = ($m28*$d[5]+$s28*$d[6])/$sales28-(Total @($d[7],$d[8],$d[9],$sbc,$corporate))-[decimal]$statedFY27.NextEbitMarginReduction
    $m = $open.FY27M-$open.PastM+$startM
    $s = $open.FY27S-$open.PastS+$startS
    $transition = $statedFY27.Transition*(1-$open.Elapsed)+$d[13]*$open.NextPeriod
    $cap1 = $statedFY27.Cap-$open.ElapsedCap+$usefulLeaseAssets+
        $sales28*$d[10]*($earningsHistory.Q1Cap+$earningsHistory.Q2Cap*$open.Season)/$earningsHistory.AnnualCap
    $ops = @(
        @{Sales=($m+$s); EBIT=($fy27Adjusted-$open.PastAdjEBIT+($startM+$startS)*$fy28EarlyMargin-$transition);
          Transition=$transition; DA=($statedFY27.DA*(1-$open.Elapsed)+$sales28*$d[11]*$open.NextPeriod); CashCap=$cap1
          NonCashWC=(($m+$s)*$d[12]); Other=$d[14]; SBC=(($m+$s)*$sbc)}
    )
    $prefade = Rates-Between $inputCase 5
    for ($year=2; $year -le 10; $year++) {
        $d = Rates-Between $inputCase $year
        $m *= 1+$d[1]+$d[2]
        $s *= 1+$d[3]+$d[4]
        $sales = $m+$s
        $sharesExpense = $sales*$sbc
        $transition = $d[13]
        $ebit = $m*$d[5]+$s*$d[6]-$sales*($d[7]+$d[8]+$d[9]+$corporate)-$sharesExpense-$transition
        $cap = $d[10]*$sales+$usefulLeaseAssets
        $da = $d[11]*$sales
        $wc = $d[12]*$sales
        if ($freeze -and $year -gt 5) {
            $ebit = $ops[4].EBIT*$sales/$ops[4].Sales
            $transition = $ops[4].Transition*$sales/$ops[4].Sales
            $cap = $prefade[10]*$sales+$usefulLeaseAssets
            $da = $prefade[11]*$sales
            $wc = $prefade[12]*$sales
        }
        $ops += @{Sales=$sales; EBIT=$ebit; Transition=$transition; DA=$da; CashCap=$cap; NonCashWC=$wc; Other=$d[14]; SBC=$sharesExpense}
    }
    ,$ops
}
function Lender-EBITDA($row,[int]$step) {
    $sum = $row.EBIT+$row.DA+$row.Transition
    if ($step -ge 4) { $sum += $row.SBC }
    $sum
}
function Rebuild([string]$id,[int]$step,[decimal]$rate,$open,[bool]$noBorrow = $false,[bool]$freeze = $false) {
    if ($id -eq 'E') {
        $gross = $open.ValuationCash+[decimal]'.85'*578+[decimal]'.55'*1612+[decimal]'.25'*136+
            [decimal]'.55'*$open.Plant+[decimal]'.40'*(5321+4198)+[decimal]'.20'*(541-20)
        $claims = $open.Debt+$open.Accrued+$sellerPrincipal+1377+350
        $unfloored = ($gross-$claims)/(1+$rate)/$fixedShares
        return @{Value=([math]::Max([decimal]0,$unfloored)); Raw=$unfloored; Gross=$gross; Claims=$claims}
    }
    $case = $driverInputs[$id]
    $ops = Get-YearOps $case $open $freeze
    $g = [decimal]$case.G
    $Rnew = $rate
    if ($null -ne $case.R -and ($step -lt 5 -or $id -ne 'D')) { $Rnew = [decimal]$case.R }
    $creditConstrained = $step -ge 4 -and $id -in @('C','F')
    $termCoverageNumerator = (Lender-EBITDA $ops[9] $step)*(1+$g)
    $debt = $open.Debt
    $cash = $open.RequiredCash
    $wc = $open.WC
    $plant = $open.Plant
    $other = $open.Other
    $seller = $sellerPrincipal
    [decimal]$nciBook = 304
    $equity = $plant+$other+$wc+$cash-$debt-$seller-$nciBook-2-$open.Accrued
    [decimal]$df = 1
    [decimal]$subtotal = 0
    [decimal]$cashOrdinary = 0
    $beginningSale = $ops[0].Sales
    for ($i=0; $i -lt 10; $i++) {
        $year = $i+1
        $op = $ops[$i]
        $seniorRate = [decimal]$case.Rates[$i]
        $interest = $juniorInterest+($debt-$juniorNote)*$seniorRate
        [decimal]$principal = 0
        [decimal]$accretion = 0
        if ($year -eq 1) {
            $principal = $seller
            $accretion = 140-$seller
            if ($step -ge 2) { $accretion = $secondTranches-$seller }
        }
        [decimal]$minority = 0
        if ($year -le [int]$case.Buy) { $minority = [decimal]$case.Nci }
        if ($id -eq 'F' -and $year -ge 3) { $minority = 0 }
        if ($year -eq 1) { $minority = 17 }
        $profitBeforeTax = $op.EBIT-$interest-$accretion
        $taxable = $profitBeforeTax
        if ($step -lt 2) { $taxable += $accretion }
        $taxDue = [math]::Max([decimal]0,($tax*$taxable))
        if ($year -eq 2) { $taxDue -= [math]::Min([decimal]2,$taxDue) }
        $commonIncome = $profitBeforeTax-$taxDue-$minority
        $required = $restrictedCash+$parentCash*$op.Sales/$beginningSale
        $assetBuild = ($op.NonCashWC-$wc)+($required-$cash)+$op.CashCap-$op.DA+$op.Other
        $financing = $open.L*$assetBuild
        $interestForCovenant = $interest
        if ($step -ge 4) { $interestForCovenant += $accretion }
        $currentSupport = Lender-EBITDA $op $step
        if ($financing -gt 0 -and ($noBorrow -or $currentSupport-$interestForCovenant*$covenant -lt [decimal]'-.0000001')) { $financing = 0 }
        if ($creditConstrained -and ($id -eq 'C' -or $year -ge 3)) {
            $support = $termCoverageNumerator
            $nextSeniorRate = $seniorRate
            if ($year -lt 10) { $support = Lender-EBITDA $ops[$year] $step; $nextSeniorRate = [decimal]$case.Rates[$year] }
            $ceiling = ($support/$covenant-$juniorInterest)/$nextSeniorRate+$juniorNote
            $financing = [math]::Min($financing,($ceiling-$debt))
        }
        [decimal]$settlement = 0
        [decimal]$minorityBookReleased = 0
        if ($year -eq [int]$case.Buy) { $settlement=$buyout; $minorityBookReleased=$nciBook }
        $owner = $commonIncome-$assetBuild-$settlement+$financing-$principal
        $intangibleDecay = 40-[decimal]'1.5'*$i
        $plant += $op.CashCap-$op.DA+$intangibleDecay
        $other += $op.Other-$intangibleDecay
        $wc = $op.NonCashWC
        $cash = $required
        $debt += $financing
        $seller -= $principal
        $nciBook -= $minorityBookReleased
        $equity += $commonIncome-$owner-($settlement-$minorityBookReleased)
        Assert-Near ($plant+$other+$wc+$cash) ($debt+$seller+$equity+$nciBook+2+$open.Accrued) "$id P$year capital balance" '.0000001'
        if ($year -eq 1) {
            $cashOrdinary = $owner
            if ($step -ge 6) { $owner += $afterTaxVendorCash }
        }
        $df *= 1+$rate
        $subtotal += $owner/$df
    }
    $rateOnClosingDebt = [decimal]$case.Rates[9]
    $interest11 = $juniorInterest+($debt-$juniorNote)*$rateOnClosingDebt
    $NOPAT = $ops[9].EBIT*(1+$g)*(1-$tax)
    $investment11 = $NOPAT*$g/$Rnew
    [decimal]$financing11 = 0
    if (!$noBorrow -and $termCoverageNumerator-$covenant*$interest11 -ge [decimal]'-.0000001') {
        $financing11 = $open.L*$investment11
        if ($creditConstrained) {
            $ceiling12 = ($termCoverageNumerator*(1+$g)/$covenant-$juniorInterest)/$rateOnClosingDebt+$juniorNote
            $financing11 = [math]::Min($financing11,([math]::Max([decimal]0,($ceiling12-$debt))))
        }
    }
    $owner11 = $NOPAT-$interest11*(1-$tax)-$investment11+$financing11
    $terminalAt10 = $owner11/($rate-$g)
    $v = ($subtotal+$terminalAt10/$df+$open.Excess)/$fixedShares
    @{Value=([math]::Max([decimal]0,$v)); Raw=$v; P1Sales=$ops[0].Sales; P1EBIT=$ops[0].EBIT; P1Owner=$cashOrdinary
      NOPAT=$NOPAT; R=$Rnew; Invest=$investment11; Debt11=$financing11; P11Owner=$owner11; TV=$terminalAt10
      Factor=$df; PV=$subtotal; PVT=($terminalAt10/$df)}
}
function Read-Previous([string]$filename) {
    Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot ('../'+$filename))
}
$model = Read-Previous '03-model.md'
$refute = Read-Previous '04-refute.md'
$compare = Read-Previous '05-compare.md'
$weigh = Read-Previous '02-weigh.md'
$prob = [ordered]@{}
$names = @{}
foreach ($m in [regex]::Matches($weigh,'(?m)^\|\s+([A-F]) \| ([^|]+?) \| [^|\r\n]+ \| (0\.\d\d) \|')) {
    $prob[$m.Groups[1].Value] = [decimal]$m.Groups[3].Value
    $names[$m.Groups[1].Value] = $m.Groups[2].Value
}
Assert-Near $prob.Count 6 'Weigh outcome count'
Assert-Near (Total $prob.Values) 1 'Probability total'
foreach ($p in $prob.Values) {
    if ($p -lt 0 -or $p -gt 1) { throw "Invalid probability $p" }
    if (($p -ge [decimal]'.10' -and ($p % [decimal]'.05') -ne 0) -or ($p % [decimal]'.01') -ne 0) {
        throw "Probability step violation $p"
    }
}
$weighted = @{}
$values = @{}
for ($step=0; $step -lt $stages.Count; $step++) {
    $mark = $stages[$step]
    $open = Opening-Book $step
    $values[$mark] = @{}
    [decimal]$sum = 0
    foreach ($id in $prob.Keys) {
        $v = Rebuild $id $step $requiredReturn $open
        $values[$mark][$id] = $v.Value
        $sum += $v.Value*$prob[$id]
        if ($step -eq 6 -and $id -ne 'E') {
            Write-Output ('{0} P1 sales/EBIT/underlying owner cash {1:F4}/{2:F4}/{3:F4}, P11 NOPAT/R/investment/borrowing/cash {4:F4}/{5:P2}/{6:F4}/{7:F4}/{8:F4}, TV {9:F4}, PV {10:F4}/{11:F4}, value {12:F9}' -f
                $id,$v.P1Sales,$v.P1EBIT,$v.P1Owner,$v.NOPAT,$v.R,$v.Invest,$v.Debt11,$v.P11Owner,$v.TV,$v.PV,$v.PVT,$v.Value)
        }
        if ($step -eq 6 -and $id -eq 'E') {
            Write-Output ('E proceeds/claims/unfloored {0:F4}/{1:F4}/{2:F9}' -f $v.Gross,$v.Claims,$v.Raw)
        }
    }
    $weighted[$mark] = $sum
    if ($step -gt 0) {
        $source = $refute
        if ($mark -eq 'C1') { $source = $compare }
        $effect = [regex]::Match($source,('(?m)^\| '+$mark+' \|.*\|\s*([+\u2212-])\$(\d+\.\d+)\s*\|'))
        if (!$effect.Success) { throw "Reported finding effect $mark is missing" }
        $previous = $stages[$step-1]
        $signed = [decimal]$effect.Groups[2].Value
        if ($effect.Groups[1].Value -ne '+') { $signed = -$signed }
        $independentDelta = $sum-$weighted[$previous]
        Assert-Near ([math]::Round($independentDelta,6)) $signed "$mark finding effect"
        $logs = [regex]::Matches($source,('(?m)^\| '+$mark+' \| ([A-F]) \| ([0-9.]+) \u2192 ([0-9.]+) \| \$(\d+\.\d+) \u2192 \$(\d+\.\d+) \|'))
        foreach ($id in $prob.Keys) {
            $entries = @($logs | Where-Object { $_.Groups[1].Value -eq $id })
            $changed = [math]::Abs($values[$mark][$id]-$values[$previous][$id]) -gt [decimal]'.000000001'
            Assert-Near $entries.Count ([int]$changed) "$mark $id change-log count"
            if (!$changed) { continue }
            $line = $entries[0]
            Assert-Near ([decimal]$line.Groups[2].Value) $prob[$id] "$mark $id prior probability"
            Assert-Near ([decimal]$line.Groups[3].Value) $prob[$id] "$mark $id resulting probability"
            Assert-Near ([decimal]$line.Groups[4].Value) ([math]::Round($values[$previous][$id],2)) "$mark $id prior value"
            Assert-Near ([decimal]$line.Groups[5].Value) ([math]::Round($values[$mark][$id],2)) "$mark $id resulting value"
        }
        Write-Output ('{0} weighted delta {1:F9}, cumulative {2:F9}, log rows {3}' -f $mark,$independentDelta,$sum,$logs.Count)
    }
}
$tablePattern = '(?m)^\| ([A-F]) \| ([^|\r\n]+?) \| (0\.\d\d) \| \$(\d+\.\d\d) \|\r?$'
[decimal]$weightedPrinted = 0
$rows = @()
foreach ($checkpoint in @('Model','R5','C1')) {
    $report = $model
    if ($checkpoint -eq 'R5') { $report = $refute }
    if ($checkpoint -eq 'C1') { $report = $compare }
    $outcomes = [regex]::Matches($report,$tablePattern)
    Assert-Near $outcomes.Count $prob.Count "$checkpoint table count"
    $seen = @{}
    foreach ($line in $outcomes) {
        $id = $line.Groups[1].Value
        if ($seen.ContainsKey($id)) { throw "$checkpoint repeats $id" }
        $seen[$id] = $true
        $name = $line.Groups[2].Value
        if ($name -cne $names[$id]) { throw "$checkpoint $id name mismatch" }
        $p = [decimal]$line.Groups[3].Value
        $fair = [decimal]$line.Groups[4].Value
        Assert-Near $p $prob[$id] "$checkpoint $id table probability"
        Assert-Near $fair ([math]::Round($values[$checkpoint][$id],2)) "$checkpoint $id table value"
        if ($checkpoint -eq 'C1') {
            $rows += [pscustomobject]@{Name=$name; Probability=$p; Fair=$fair}
            $weightedPrinted += $p*$fair
        }
    }
}
Assert-Near ([math]::Round($weightedPrinted,2)) ([math]::Round($weighted.C1,2)) 'Printed and unrounded fair value'
$finalOpening = Opening-Book 6
$sensitivityLines = [regex]::Matches($compare,'(?m)^\| ([ABCDF]) \| \$(\d+\.\d\d) \| \$(\d+\.\d\d) \| \$(\d+\.\d\d) \| \$(\d+\.\d\d) \|\r?$')
Assert-Near $sensitivityLines.Count 5 'Compare sensitivity row count'
foreach ($line in $sensitivityLines) {
    $id = $line.Groups[1].Value
    $tests = @(
        (Rebuild $id 6 ($requiredReturn-[decimal]'.01') $finalOpening),
        (Rebuild $id 6 ($requiredReturn+[decimal]'.01') $finalOpening),
        (Rebuild $id 6 $requiredReturn $finalOpening $true),
        (Rebuild $id 6 $requiredReturn $finalOpening $false $true)
    )
    for ($i=0; $i -lt 4; $i++) {
        Assert-Near ([math]::Round($tests[$i].Value,2)) ([decimal]$line.Groups[$i+2].Value) "$id sensitivity $i"
    }
}
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$jsonRows = foreach ($line in $rows) {
    $escapedName = ConvertTo-Json -InputObject $line.Name -Compress
    '  {"name": '+$escapedName+', "probability": '+$line.Probability.ToString('0.00',$culture)+
        ', "fair_value": '+$line.Fair.ToString('0.00',$culture)+'}'
}
$json = '['+[Environment]::NewLine+($jsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
if (!$json.StartsWith('[') -or !$json.EndsWith(']')) { throw 'Expected a bare JSON array' }
$decoded = ConvertFrom-Json -InputObject $json
Assert-Near $decoded.Count $rows.Count 'JSON object count'
[decimal]$jsonWeighted = 0
for ($i=0; $i -lt $decoded.Count; $i++) {
    $decodedRow = $decoded[$i]
    if (($decodedRow.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'Unexpected JSON fields' }
    if ($decodedRow.name -cne $rows[$i].Name) { throw 'JSON name mismatch' }
    Assert-Near ([decimal]$decodedRow.probability) $rows[$i].Probability 'JSON probability'
    Assert-Near ([decimal]$decodedRow.fair_value) $rows[$i].Fair 'JSON fair value'
    $jsonWeighted += [decimal]$decodedRow.probability*[decimal]$decodedRow.fair_value
}
Assert-Near $jsonWeighted $weightedPrinted 'JSON independent weighted value'
Write-Output ('P( outcomes ) {0:F9}, L {1}, excess {2:F9}; weighted printed {3:F9}, unrounded {4:F9}, rounded {5:F2}' -f
    (Total $prob.Values),$finalOpening.L,$finalOpening.Excess,$weightedPrinted,$weighted.C1,$weightedPrinted)
Write-Output $json
