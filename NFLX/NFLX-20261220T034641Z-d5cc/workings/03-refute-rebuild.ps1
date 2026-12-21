param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'

# Read only literal outcome driver knots from the earlier model. Build all schedules and PVs below.
$modelFile = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$parseTokens = $null
$parseErrors = $null
$modelAst = [System.Management.Automation.Language.Parser]::ParseFile($modelFile,[ref]$parseTokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'The earlier model could not be parsed.' }
$scenarioNode = $modelAst.Find({
    param($node)
    $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $node.Left.Extent.Text -eq '$scenarios'
},$false)
if (-not $scenarioNode) { throw 'Literal scenario inputs missing.' }
. ([scriptblock]::Create($scenarioNode.Extent.Text))

# Published period-2 values are comparisons only. September filing inputs are USD billions.
$published = [ordered]@{A=59.24;B=76.26;C=70.30;D=40.47;E=29.06;F=0.00}
$probability = [ordered]@{ A=[decimal]0.45;B=[decimal]0.20;C=[decimal]0.10;D=[decimal]0.15;E=[decimal]0.09;F=[decimal]0.01 }
$r = 0.0498 + 0.0462
$shareOriginal = 4.106325903 + 0.060664000
$elapsed = 80
$ytdDays = 273
$stub = 12/92
$shareReduction = (4.222162150 - 4.106325903) * $elapsed / $ytdDays
$shareCorrected = $shareOriginal - $shareReduction
$q3GrossCash = 8.194275 + 0.028678
$cashReserve = 2.4
$septBookDebt = 15.132394
$septBookEquity = 29.286253
$novMaturity = 1.0
$debtAtStart = 15.337 - $novMaturity
$borrowFraction = $septBookDebt/($septBookEquity+$septBookDebt-($q3GrossCash-$cashReserve))
$q4Property = 0.50
$elapsedCash = (12.0-(10.196296-.693540)+$q4Property)*($elapsed/92)-$q4Property
$elapsedNetEquityCash = (-10.781716+.183964-.041026)*$elapsed/$ytdDays
$surplusCash = $q3GrossCash+$elapsedCash+$elapsedNetEquityCash-$novMaturity-$cashReserve
$q3Revenue = @(5.628215,4.106572,1.602603,1.536786)
$ytdRevenue = @(16.305180,12.138506,4.683951,4.556234)
$baseAccounts = @(94,117,59,67)
$adAllocation = @(.60,.25,.07,.08)
$adDiscount = @(.55,.60,.68,.65)
$fyGuide = ($ytdRevenue | Measure-Object -Sum).Sum+13.442
$quarterWeight = 13.442/$fyGuide
$startingSubs = $fyGuide-2.7-.15
$openingContent = 34.605477+(4.2177-4.685337)*$elapsed/92
$openingPPE = 2.560619+(.32-.113795)*$elapsed/92+.50
$openingAR = 2.060374+.18*$elapsed/92
$contentPayable0 = 5.608103
$openingOtherNet = 2.4+$openingAR+2.939010+6.324464+1.969057-(.860098+2.865534+1.779633+.897702+2.252237)
$openingBook = $openingContent+$openingPPE-$contentPayable0+$openingOtherNet-$debtAtStart
$tax = @(.180,.181,.183,.185,.188,.190,.192,.194,.195,.195)
$credit = @(.10,.08,.06,.04,.02,0,0,0,0,0)
$coupon = @(.054,.056,.059,.060,.060,.060,.060,.060,.060,.060)
$endBlend = @(0,0,0,0,0,0,.10,.35,.70,1.00)
$timeline = @(1,3,5,8,9,10)
$costTimeline = @(1,3,5,8,10)
$distressAssetBase = @(12.508405,10.369622,10.905673,.821777,2.060374,$openingPPE)
$distressAssetRate = @(.20,.65,.25,0,.75,.55)
$distressClaimTotal = $debtAtStart+3.0+1.5+6.0+2.0
$distressRecoverable = 1.5
for ($i=0; $i -lt $distressAssetBase.Count; $i++) { $distressRecoverable += $distressAssetBase[$i]*$distressAssetRate[$i] }
$distressRaw = $distressRecoverable - $distressClaimTotal

# Dec. 17 FIFA/Netflix announcements. USD billions. Commercial terms are not public.
# Rep Ryan's Dec. 17 release cites press reporting around $4bn. Use $1.875bn per event as a scenario estimate.
# Incremental ad sales are modeled estimates, anchored to FOX and NBCU 2026 event disclosures.
$rightsFee = 1.875
$eventProduction = .150
$eventAdRevenue = @{A=.90;B=1.20;C=.95;D=.70;E=.55}
$eventIncrementalAccountsM = @{A=4;B=6;C=5;D=2.5;E=2}
$eventMonths = @{A=4;B=5;C=5;D=3;E=2}
$eventMonthlyNetPrice = 12
$payBefore = .50
$eventReceivableRatio = .10

function At-Year([int]$year,[array]$knots,[array]$matrix,[int]$column) {
    $upper = 0
    while ($knots[$upper] -lt $year) { $upper++ }
    if ($upper -eq 0 -or $knots[$upper] -eq $year) { return [double]$matrix[$upper][$column] }
    $below = $upper-1
    $w = ($year-$knots[$below])/($knots[$upper]-$knots[$below])
    return ((1-$w)*[double]$matrix[$below][$column]+$w*[double]$matrix[$upper][$column])
}

function Build-Calendar($case) {
    $q3Total = ($q3Revenue | Measure-Object -Sum).Sum
    $adShare0 = 110/337
    $basePrice = @(for ($region=0;$region -lt 4;$region++) {
        $regionalRevenue = $ytdRevenue[$region]+13.442*$q3Revenue[$region]/$q3Total
        ($regionalRevenue-2.85*$adAllocation[$region])*1000/(12*$baseAccounts[$region]*(1-$adShare0*(1-$adDiscount[$region])))
    })
    for ($year=1;$year -le 10;$year++) {
        $adInputs = @(for ($j=0;$j -lt 5;$j++) { At-Year $year $timeline $case.Ad $j })
        $headcount = 0
        $retailSubscription = 0.0
        for ($region=0;$region -lt 4;$region++) {
            $count = At-Year $year $timeline $case.Accounts $region
            $price = $basePrice[$region]*(At-Year $year $timeline $case.Price $region)
            $headcount += $count
            $retailSubscription += $count*$price*12/1000*(1-$adInputs[0]*(1-$adDiscount[$region]))
        }
        $adSales = $headcount*12
        foreach ($driver in $adInputs) { $adSales *= $driver }
        $adSales /= 1e6
        $partnerSales = 0
        $partnerRights = 0
        $retail = $retailSubscription
        if ($case.ContainsKey('Partners')) {
            $partnerGrid = @(foreach ($value in $case.Partners) { ,@($value) })
            $fraction = At-Year $year $timeline $partnerGrid 0
            $partnerSales = $retailSubscription*$fraction*$case.PartnerPrice
            $partnerRights = $partnerSales*$case.PartnerRightsCost
            $retail = $retailSubscription*(1-$fraction)+$partnerSales
        }
        $rev = $retail+$adSales+.15*[math]::Pow(1.025,$year)
        $cost = @(for ($j=0;$j -lt 9;$j++) { $rev*(At-Year $year $costTimeline $case.Costs $j) })
        $paidContent = $cost[0]*(At-Year $year $costTimeline $case.Costs 8)
        # Revenue, subscriptions, ads, partner attribution, content charge, other COGS, S&M, tech, G&A, SBC, other DA, capex, content cash
        ,@($rev,$retail,$adSales,$partnerSales,$cost[0],($cost[1]+$partnerRights),$cost[2],$cost[3],$cost[4],$cost[5],$cost[6],$cost[7],$paidContent)
    }
}

function Build-Operating([array]$calendar,$case) {
    $oldCostOther = 13.442*(1-.260)-4.685337-1.02-1.15-.70
    $oldQuarter = @(13.442,12.507,.89,0,4.685337,$oldCostOther,1.02,1.15,.70,.14,.113795,.32,4.2177)
    $lastOther = $openingOtherNet
    $creditSpent = 0.0
    for ($i=0;$i -lt 10;$i++) {
        $flow = @(for ($j=0;$j -lt $oldQuarter.Count;$j++) {
            $q4Last = if ($i -eq 0) { $oldQuarter[$j] } else { $calendar[$i-1][$j]*$quarterWeight }
            (1-$stub*$quarterWeight)*$calendar[$i][$j]+$stub*$q4Last
        })
        $rev,$subs,$ads,$partner,$amort,$cogs,$sales,$tech,$admin,$sbc,$dep,$capex,$contentCash = $flow
        $ebit = $rev-$amort-$cogs-$sales-$tech-$admin
        $scale = $rev/$fyGuide
        $creditSpent += $credit[$i]
        $cashOp = $cashReserve*$scale
        $ar = $openingAR*$scale+.10*($ads-2.7*$scale+$partner)
        $otherAssets = 2.939010*(.55+.45*$scale)+6.324464-$creditSpent+.06*($rev-$fyGuide)
        $otherLiabs = .860098*$scale+2.865534*(.5+.5*$scale)+1.779633*$subs/$startingSubs+.897702
        $leaseAdd = .025*($rev-$fyGuide)
        $assets = $cashOp+$ar+$otherAssets+1.969057+$leaseAdd
        $liabs = $otherLiabs+2.252237+$leaseAdd
        $wc = $assets-$liabs-$lastOther
        $lastOther = $assets-$liabs
        $payoutBasis = $capex-$dep+$wc+$contentCash-$amort
        $contentCash += $endBlend[$i]*($case.G/$r*$ebit*(1-$tax[$i])-$payoutBasis)
        [pscustomobject]@{
            P=$i+1; Revenue=$rev; Ads=$ads; Subscriptions=$subs; ContentDA=$amort
            OtherCOGS=$cogs; Sales=$sales; Tech=$tech; Admin=$admin; SBC=$sbc; EBIT=$ebit
            DA=$dep; Capex=$capex; ContentCash=$contentCash; WC=$wc
            BaseWCAssets=$assets; BaseWCLiabs=$liabs; ContentLiability=$contentPayable0*$amort/17.45
        }
    }
}

function Price-Outcome([array]$operations,$case,[string]$id,[double]$discount,[double]$funding,[double]$shareCount,
    [switch]$WithContract,[switch]$AtPeak) {
    $priorEventAR = 0
    $workingRows = @(foreach ($base in $operations) {
        $bonusAds = 0; $bonusSubs = 0; $eventAmort = 0; $extraCost = 0; $eventCash = 0
        if ($WithContract -and $base.P -in 3,7) { $eventCash = $rightsFee*$payBefore }
        if ($WithContract -and $base.P -in 4,8) {
            $bonusAds = $eventAdRevenue[$id]
            $bonusSubs = $eventIncrementalAccountsM[$id]*$eventMonths[$id]*$eventMonthlyNetPrice/1000
            $eventAmort = $rightsFee
            $eventCash = $rightsFee*(1-$payBefore)
            $extraCost = $eventProduction
        }
        $eventAR = $eventReceivableRatio*$bonusAds
        $rev = $base.Revenue+$bonusAds+$bonusSubs
        $ebit = $base.EBIT+$bonusAds+$bonusSubs-$eventAmort-$extraCost
        [pscustomobject]@{
            P=$base.P; Revenue=$rev; Subscriptions=$base.Subscriptions+$bonusSubs; Ads=$base.Ads+$bonusAds
            Margin=$ebit/$rev; EBIT=$ebit; WC=$base.WC+$eventAR-$priorEventAR
            ContentAmort=$base.ContentDA+$eventAmort; ContentCash=$base.ContentCash+$eventCash
            OtherCOGS=$base.OtherCOGS+$extraCost; Sales=$base.Sales; Tech=$base.Tech; Admin=$base.Admin; SBC=$base.SBC
            Capex=$base.Capex; DA=$base.DA; Liab=$base.BaseWCLiabs+$base.ContentLiability; ContentLiability=$base.ContentLiability
        }
        $priorEventAR = $eventAR
    })
    $firstPeak = $workingRows | Sort-Object -Property @{Expression='Margin';Descending=$true},P | Select-Object -First 1
    $debt = $debtAtStart
    $content = $openingContent
    $ppe = $openingPPE
    $book = $openingBook
    $other = $openingOtherNet
    $priorContentPayable = $contentPayable0
    $discountFactor = 1.0
    $explicitPV = 0.0
    $valued = @(foreach ($row in $workingRows) {
        $p = $row.P-1
        $use = if ($AtPeak -and $row.P -ge $firstPeak.P) { $firstPeak } else { $row }
        $ratio = $row.Revenue/$use.Revenue
        $pretax = $use.EBIT*$ratio-$coupon[$p]*$debt
        $afterTax = $pretax*(1-$tax[$p])
        $spend = ($use.Capex-$use.DA+$use.ContentCash-$use.ContentAmort+$use.WC)*$ratio
        $raise = $funding*$spend
        $toOwners = $afterTax-$spend+$raise
        $book += $afterTax-$toOwners
        $interest = $coupon[$p]*$debt
        $debt += $raise
        $ppe += ($use.Capex-$use.DA)*$ratio
        $content += ($use.ContentCash-$use.ContentAmort)*$ratio+$row.ContentLiability-$priorContentPayable
        $priorContentPayable = $row.ContentLiability
        $other += $ratio*$use.WC
        $balances = $row.Liab+$other-$row.ContentLiability+$content+$ppe
        $residual = $balances-$row.Liab-$debt-$book
        if ([math]::Abs($residual) -gt 1e-8) { throw "$id P$($row.P) balance residual $residual." }
        $discountFactor /= 1+$discount
        $explicitPV += $toOwners*$discountFactor
        [pscustomobject][ordered]@{
            ID=$id; P=$row.P; Revenue=$row.Revenue; Ads=$row.Ads; Subscriptions=$row.Subscriptions
            ContentAmort=$use.ContentAmort*$ratio; OtherCOGS=$use.OtherCOGS*$ratio
            Sales=$use.Sales*$ratio; Tech=$use.Tech*$ratio; Admin=$use.Admin*$ratio; SBC=$use.SBC*$ratio
            EBIT=$use.EBIT*$ratio; Margin=$use.Margin; Interest=$interest
            Tax=$pretax-$afterTax; NetIncome=$afterTax; Capex=$use.Capex*$ratio; DA=$use.DA*$ratio
            ContentCash=$use.ContentCash*$ratio; WC=$use.WC*$ratio; Investment=$spend
            NetBorrow=$raise; OwnerCF=$toOwners; OpAssets=$balances; OpLiab=$row.Liab; Debt=$debt; Equity=$book
        }
    })
    $final = $valued[-1]
    $steadyEbit = $final.EBIT*(1+$case.G)
    $steadyNopat = $steadyEbit*(1-$tax[-1])
    $steadyIncome = ($steadyEbit-$coupon[-1]*$debt)*(1-$tax[-1])
    $steadySpend = $case.G*$steadyNopat/$discount
    $steadyBorrow = $funding*$steadySpend
    $steadyCash = $steadyIncome-$steadySpend+$steadyBorrow
    $terminalPV = $steadyCash*$discountFactor/($discount-$case.G)
    # Diagnostic only. The Gordon formula grows the initial interest line with all cash flow.
    # The explicit debt recurrence instead has net borrowing proportional to NOPAT.
    $terminalDebtDiagnostic = ($steadyBorrow-$case.G*$debt)*$coupon[-1]*(1-$tax[-1])*
        $discountFactor/($discount*($discount-$case.G)*$shareCount)
    [pscustomobject]@{
        PerShare=($explicitPV+$terminalPV+$surplusCash)/$shareCount
        Rows=$valued; PV=$explicitPV; TerminalPV=$terminalPV; Peak=$firstPeak.P
        TerminalOwnerCF=$steadyCash; TerminalDebtDiagnostic=$terminalDebtDiagnostic
    }
}

function Posted-Cents([double]$value) {
    [decimal]::Round([decimal]$value,2,[MidpointRounding]::AwayFromZero)
}
function Weighted-At-Cents([array]$rows,[string]$column) {
    $total = [decimal]0
    foreach ($line in $rows) { $total += [decimal]$line.Probability * [decimal]$line.$column }
    return $total
}

$results = @()
$forecasts = @()
$currentWeightedExact = 0.0
$beforeExact = 0.0
$sharesOnlyExact = 0.0
$sizes = @{A=@(75,98);B=@(90,132);C=@(86,120);D=@(61,68);E=@(54,51)}
foreach ($id in $scenarios.Keys) {
    $case = $scenarios[$id]
    $cal = @(Build-Calendar $case)
    $business = @(Build-Operating $cal $case)
    $base = Price-Outcome $business $case $id $r $borrowFraction $shareOriginal
    $withShares = Price-Outcome $business $case $id $r $borrowFraction $shareCorrected
    $final = Price-Outcome $business $case $id $r $borrowFraction $shareCorrected -WithContract
    $low = Price-Outcome $business $case $id ($r - .01) $borrowFraction $shareCorrected -WithContract
    $high = Price-Outcome $business $case $id ($r + .01) $borrowFraction $shareCorrected -WithContract
    $noBorrow = Price-Outcome $business $case $id $r 0 $shareCorrected -WithContract
    $peak = Price-Outcome $business $case $id $r $borrowFraction $shareCorrected -WithContract -AtPeak
    if ((Posted-Cents $base.PerShare) -ne [decimal]$published[$id]) { throw "Failed to reproduce $id, got $($base.PerShare)." }
    if ($low.PerShare -le $final.PerShare -or $high.PerShare -ge $final.PerShare) { throw "Bad rate test for $id." }
    $p5Gap = $final.Rows[4].Revenue/$sizes[$id][0]-1
    $p10Gap = $final.Rows[9].Revenue/$sizes[$id][1]-1
    if ([math]::Abs($p5Gap) -gt .25 -or [math]::Abs($p10Gap) -gt .25) { throw "Size mismatch for $id." }
    $forecasts += $final.Rows
    $results += [pscustomobject][ordered]@{
        ID=$id; Name=$case.Name; Probability=$probability[$id]; Modeled=[decimal]$published[$id]
        Recomputed=Posted-Cents $base.PerShare; SharesOnly=Posted-Cents $withShares.PerShare; FairValue=Posted-Cents $final.PerShare
        RateMinus=Posted-Cents $low.PerShare; RatePlus=Posted-Cents $high.PerShare
        NoNewBorrow=Posted-Cents $noBorrow.PerShare; PeakValue=Posted-Cents $peak.PerShare; Peak=$peak.Peak
        PVExplicit=$final.PV; PVTerminal=$final.TerminalPV; TerminalOwnerCF=$final.TerminalOwnerCF
        TerminalDebtDiagnostic=$final.TerminalDebtDiagnostic
        P1Revenue=$final.Rows[0].Revenue; P1NetIncome=$final.Rows[0].NetIncome
        P2Revenue=$final.Rows[1].Revenue; P2NetIncome=$final.Rows[1].NetIncome
        P5Gap=$p5Gap; P10Gap=$p10Gap
    }
    $beforeExact += [double]$probability[$id]*$base.PerShare
    $sharesOnlyExact += [double]$probability[$id]*$withShares.PerShare
    $currentWeightedExact += [double]$probability[$id]*$final.PerShare
}
$distressFloor = Posted-Cents ([math]::Max(0,$distressRaw))
$results += [pscustomobject][ordered]@{
    ID='F'; Name='Liquidity Failure'; Probability=$probability.F; Modeled=$published.F
    Recomputed=$distressFloor; SharesOnly=$distressFloor; FairValue=$distressFloor
    RateMinus=$distressFloor; RatePlus=$distressFloor; NoNewBorrow=Posted-Cents ([math]::Max(0,$distressRaw+3))
    PeakValue=$distressFloor; Peak=$null; PVExplicit=$null; PVTerminal=$null; TerminalOwnerCF=$null; TerminalDebtDiagnostic=$null
    P1Revenue=$null; P1NetIncome=$null; P2Revenue=$null; P2NetIncome=$null; P5Gap=$null; P10Gap=$null
}
$pTotal = [decimal]0
foreach ($line in $results) { $pTotal += [decimal]$line.Probability }
if ($pTotal -ne 1) { throw "Probability sum is $pTotal." }
$printedBefore = Weighted-At-Cents $results 'Modeled'
$printedShares = Weighted-At-Cents $results 'SharesOnly'
$printedAfter = Weighted-At-Cents $results 'FairValue'
$jsonLines = @('[')
for ($i=0;$i -lt $results.Count;$i++) {
    $line = $results[$i]
    $suffix = if ($i -lt $results.Count-1) { ',' } else { '' }
    $properties = '"name": "{0}", "probability": {1:F2}, "fair_value": {2:F2}' -f (
        $line.Name,$line.Probability,$line.FairValue)
    $jsonLines += '  {' + $properties + '}' + $suffix
}
$jsonLines += ']'
$jsonText = $jsonLines -join "`n"
$parsed = $jsonText | ConvertFrom-Json
$jsonTotal = [decimal]0
for ($i=0;$i -lt $results.Count;$i++) {
    $line = $results[$i]
    if ($parsed[$i].name -ne $line.Name -or [decimal]$parsed[$i].probability -ne $line.Probability -or [decimal]$parsed[$i].fair_value -ne $line.FairValue) { throw 'JSON disagrees with outcome table.' }
    $jsonTotal += [decimal]$parsed[$i].probability*[decimal]$parsed[$i].fair_value
}
if ($jsonTotal -ne $printedAfter) { throw 'Weighted table and JSON mismatch.' }

'Denominator {0:N9} -> {1:N9} bn. Reduction {2:N6}m. Excess {3:F6} bn, g conventions unchanged.' -f (
    $shareOriginal,$shareCorrected,($shareReduction*1000),$surplusCash)
'Printed weighted old {0:F4}, share-only {1:F4}, corrected {2:F4}; full-precision old {3:F5}, share-only {4:F5}, corrected {5:F5}' -f (
    $printedBefore,$printedShares,$printedAfter,$beforeExact,$sharesOnlyExact,$currentWeightedExact)
'Printed-step effects share {0:+0.0000;-0.0000}, rights {1:+0.0000;-0.0000}; F unfloored {2:F6} bn' -f (
    ($printedShares-$printedBefore),($printedAfter-$printedShares),$distressRaw)
$results | Format-Table ID,Modeled,Recomputed,SharesOnly,FairValue,RateMinus,RatePlus,NoNewBorrow,PeakValue,Peak,P5Gap,P10Gap,TerminalDebtDiagnostic -AutoSize |
    Out-String -Width 260
for ($period=1;$period -le 2;$period++) {
    $keyRev = "P${period}Revenue"
    $keyNI = "P${period}NetIncome"
    $weightedRev = 0; $weightedNI = 0; $conditionalWeight = 0
    foreach ($line in $results | Where-Object { $_.ID -ne 'F' }) {
        $weightedRev += $line.$keyRev*[double]$line.Probability
        $weightedNI += $line.$keyNI*[double]$line.Probability
        $conditionalWeight += [double]$line.Probability
    }
    'P{0} going-concern weighted (normalize 0.99) revenue {1:F5}, NI {2:F5}, EPS {3:F5}; A {4:F5}, {5:F5}, {6:F5}' -f (
        $period,($weightedRev/$conditionalWeight),($weightedNI/$conditionalWeight),($weightedNI/$conditionalWeight/$shareCorrected),
        $results[0].$keyRev,$results[0].$keyNI,($results[0].$keyNI/$shareCorrected))
}
if ($WriteTables) {
    $results | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $forecasts | Export-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Value $jsonText -Encoding UTF8
    $out = [System.Collections.Generic.List[string]]::new()
    $out.Add('| ID/P | Revenue / EBIT / NI | Content amort. / cash spend | WC / net investment | Net borrowing / owner cash | Assets / op. liabilities / debt / equity |')
    $out.Add('|---|---:|---:|---:|---:|---:|')
    foreach ($row in $forecasts) {
        $out.Add(('| {0}{1} | {2:F2} / {3:F2} / {4:F2} | {5:F2} / {6:F2} | {7:F2} / {8:F2} | {9:F2} / {10:F2} | {11:F2} / {12:F2} / {13:F2} / {14:F2} |' -f (
            $row.ID,$row.P,$row.Revenue,$row.EBIT,$row.NetIncome,$row.ContentAmort,$row.ContentCash,$row.WC,
            $row.Investment,$row.NetBorrow,$row.OwnerCF,$row.OpAssets,$row.OpLiab,$row.Debt,$row.Equity)))
    }
    Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Value $out -Encoding UTF8
}
