$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD billions and Class B-equivalent shares in billions.
# Recorded primary sources are the Berkshire 2025 10-K and September 2026 10-Q,
# the November 19 8-K and prospectus, the BOJ, Treasury, and NYU Stern.
[datetime]$valuation = '2026-11-30'
[decimal]$discountRate = [decimal]0.0493 + [decimal]0.0441
[decimal]$shares = ([decimal]1403805594 + [decimal]480476 * 1500) / 1000000000
[decimal]$debtAtSeptember = [decimal]45.767 + [decimal]85.016
[decimal]$reportedAssets = 1303.907
[decimal]$reportedLiabilities = 540.279
[decimal]$cutoffOperatingFunds = 30
[decimal]$outsideBook = [decimal]136.739 - $cutoffOperatingFunds + [decimal]2.305 + [decimal]8.831
[decimal]$outsideNet = [decimal]136.739 - $cutoffOperatingFunds + [decimal]2.305 + [decimal]7.398 - [decimal]0.700
[decimal]$fundedShare = $debtAtSeptember / ($reportedAssets - $outsideBook - $reportedLiabilities + $debtAtSeptember)
[decimal]$insurerCash = [decimal]230.941 - [decimal]15.400 - [decimal]0.330
[decimal]$insurerBonds = 16.933
[decimal]$newRepurchases = 2.000
[decimal]$shareSettlement = [decimal]14.409 - [decimal]13.757
[decimal]$quarterCapex = [decimal]4.70 + [decimal]2.20
[decimal]$quarterDA = 3.75
[decimal]$quarterWC = 0.70
[decimal]$quarterOther = 0.15
[decimal]$quarterPortfolio = 3.50
[decimal]$annualTax = 0.235
[decimal]$sbcShare = 0.0005
[decimal]$baseInterest = 0.041
[decimal]$steadyInterest = 0.048
[decimal]$operatingExpense = 1.55
[decimal]$intercompanySales = 1.35
[decimal]$affiliateEarnings = 0.950
[decimal]$affiliateGrowth = 0.03
[decimal]$affiliateReceipts = ([decimal]0.201 + [decimal]0.050 + [decimal]0.183 + [decimal]0.072) * 2/3
[decimal]$shareOfMinorities = 0.350
[decimal]$pensionCash = 0.095
[decimal]$saleNetCash = 1.700
[decimal]$saleBookAssets = 1.894
[decimal]$saleDebtAssumed = 0.247
[decimal]$lossOfSalesFirst = 0.250
[decimal]$lossOfSalesSecond = 0.300
[decimal]$marginOnSoldSales = 0.20
[decimal]$floatRate = 1.75
[decimal]$capitalRate = 0.30
[decimal]$cashYieldStart = 0.043
[decimal]$cashYieldEnd = 0.035
[decimal]$bondYield = 0.034
[decimal]$dividendRevenue = 4.40
[decimal]$growthInDiv = 0.035
[decimal]$taxBenefitOfDiv = 0.42
[decimal]$decemberPart = 1/[decimal]3
[decimal]$nextFiscalPart = 11/[decimal]12
[decimal]$priorStubPart = 2/[decimal]3
[decimal]$yenAtCutoff = ([decimal]159.62 + [decimal]159.63)/2
[decimal]$issueNetBeforeExpense = 182.005
[decimal]$issueExpense = 0.002750
[decimal]$novRedemption = 73.400
[decimal]$janRedemption = 23.000
[decimal]$janCoupon = 0.00203
[datetime]$janDue = '2027-01-25'
$issued = @(
    @{ Amount=[decimal]92; Rate=[decimal]0.02624; End=[datetime]'2029-11-29' }
    @{ Amount=[decimal]57.3; Rate=[decimal]0.03007; End=[datetime]'2031-12-08' }
    @{ Amount=[decimal]16.1; Rate=[decimal]0.03313; End=[datetime]'2033-11-29' }
    @{ Amount=[decimal]2.7; Rate=[decimal]0.03661; End=[datetime]'2036-12-08' }
    @{ Amount=[decimal]14.2; Rate=[decimal]0.04571; End=[datetime]'2056-11-29' }
)
# Note 24 and the segment MD&A in the September Form 10-Q.
$reportedYtd = [ordered]@{
    GEICO=33882; Primary=13886; Reinsurance=19147; BNSF=19512; BHE=21166
    Manufacturing=67241; ServiceRetail=34852; McLane=36381; Pilot=42322
}
$insuranceUnits = @('GEICO','Primary','Reinsurance')
$regionalDrivers = @{
    GEICO=@('GeicoVolume','GeicoPrice','GeicoMargin'); Primary=@('PrimaryVolume','','')
    Reinsurance=@('ReVolume','','ReMargin'); BNSF=@('RailVolume','RailPrice','RailMargin')
    BHE=@('BheVolume','','BheMargin'); Manufacturing=@('MfgVolume','','MfgMargin')
}

# Import the prior stage's literal driver arrays only. No prior DCF functions,
# cash-flow schedules, or outputs are used to construct the independent replay.
$model = Join-Path $PSScriptRoot '03-model-valuation.ps1'
$astTokens = $null
$parseErrors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile($model,[ref]$astTokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Unable to parse the stated model inputs.' }
foreach ($name in @('segmentInputs','cases','aboveBase','energyCredits','legacyTaxUse','restrictedLegacyTaxUse')) {
    $literal = @($ast.FindAll({
        param($node)
        $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $node.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
        $node.Left.VariablePath.UserPath -ceq $name
    },$false))
    if ($literal.Count -ne 1 -or $literal[0].Right.Find({
        param($node)
        $node -is [System.Management.Automation.Language.CommandAst]
    },$true)) { throw "Invalid literal input $name." }
    . ([scriptblock]::Create($literal[0].Extent.Text))
}

function Factor([decimal]$rate,[int]$periods) {
    [decimal]$result = 1
    for ($n=1; $n -le $periods; $n++) { $result *= 1+$rate }
    $result
}
function Check([decimal]$actual,[decimal]$target,[string]$label) {
    if ([math]::Abs($actual-$target) -gt [decimal]0.000001) { throw "$label differs: $actual vs $target" }
}
function RoundMoney([decimal]$x) { [decimal]::Round($x,2,[MidpointRounding]::AwayFromZero) }
function Anchor([decimal]$first,[decimal]$third,[decimal]$last,[int]$year) {
    if ($year -lt 3) { return $first+($third-$first)*($year-1)/2 }
    $third+($last-$third)*($year-3)/7
}
function Delta($scenario,[string]$driver,[int]$t) {
    if ($driver -and $scenario.ContainsKey($driver)) { return $scenario[$driver][$t-1] }
    [decimal]0
}
Check ([decimal]121/(Factor ([decimal]0.10) 2)) 100 'Known decimal check'
Write-Output 'Known decimal check passed. 121 discounted for two years at 10% = 100.'

$year26Sales = @{}
[decimal]$quarterSales = $quarterPortfolio - $intercompanySales/4
[decimal]$quarterEbit = $quarterPortfolio - $operatingExpense/4
foreach ($name in $reportedYtd.Keys) {
    $line = $segmentInputs[$name]
    Check ($line[0]*1000) $reportedYtd[$name] "$name nine-month reported sales"
    $year26Sales[$name] = $reportedYtd[$name]/[decimal]1000+$line[2]
    $quarterSales += $line[2]
    $quarterEbit += $line[2]*$line[3]
}
[decimal]$totalIssue = 0
[decimal]$yearCoupon = 0
foreach ($tranche in $issued) {
    $totalIssue += $tranche.Amount
    $yearCoupon += $tranche.Amount*$tranche.Rate
}
$addedDebt = ($totalIssue-$novRedemption)/$yenAtCutoff
$janReserve = $janRedemption/$yenAtCutoff
$cashFromNotes = ($issueNetBeforeExpense-$novRedemption-$janRedemption)/$yenAtCutoff-$issueExpense
$accrualForNotes = ($yearCoupon/$yenAtCutoff)*11/360
$retained = $affiliateEarnings-$affiliateReceipts

# Build sales, segment operating income and physical investment independently
# of the cash, borrowing and discount schedules.
function OperatingDrivers([string]$id,[bool]$decemberFix) {
    $scenario = @{}
    if ($aboveBase.ContainsKey($id)) { $scenario = $aboveBase[$id] }
    $lastSales = $year26Sales.Clone()
    [decimal]$fullDealRevenue = 0
    [decimal]$pastDealRevenue = 0
    for ($t=1; $t -le 10; $t++) {
        [decimal]$sales = 0
        [decimal]$profit = 0
        [decimal]$premiums = 0
        [decimal]$physical = 0
        [decimal]$da = 0
        [decimal]$wc = 0
        if ($decemberFix -and $t -eq 1) {
            $physical = $quarterCapex*$decemberPart
            $da = $quarterDA*$decemberPart
            $wc = $quarterWC*$decemberPart
        }
        foreach ($name in $reportedYtd.Keys) {
            $line = $segmentInputs[$name]
            $field = @('','','')
            if ($regionalDrivers.ContainsKey($name)) { $field = $regionalDrivers[$name] }
            $volume = (Anchor $line[4] $line[6] $line[8] $t)+(Delta $scenario $field[0] $t)
            $price = (Anchor $line[5] $line[7] $line[9] $t)+(Delta $scenario $field[1] $t)
            $margin = (Anchor $line[10] $line[11] $line[12] $t)+(Delta $scenario $field[2] $t)
            $depreciationRate = $line[13]+($line[14]-$line[13])*($t-1)/9
            $spendingRate = Anchor $line[15] $line[16] $line[17] $t
            $topline = $lastSales[$name]*(1+$volume)*(1+$price)
            $segmentEbit = $topline*$margin
            if ($t -eq 1) {
                if ($name -eq 'BHE') { $topline -= $lossOfSalesFirst/$nextFiscalPart }
                $fiscal27 = $topline
                $topline = $line[2]*$decemberPart+$fiscal27*$nextFiscalPart
                $segmentEbit = $line[2]*$line[3]*$decemberPart+$fiscal27*$nextFiscalPart*$margin
                if ($decemberFix) {
                    $physical += $fiscal27*$spendingRate*$nextFiscalPart
                    $da += $fiscal27*$depreciationRate*$nextFiscalPart
                    $wc += ($fiscal27-$lastSales[$name])*$nextFiscalPart*$line[18]
                } else {
                    $estimatedQ4 = $line[2]*$spendingRate
                    if ($name -eq 'BNSF') { $estimatedQ4 = [decimal]1.15 }
                    if ($name -eq 'BHE') { $estimatedQ4 = [decimal]3.55 }
                    $physical += $estimatedQ4*$decemberPart+$fiscal27*$spendingRate*$nextFiscalPart
                    $da += $topline*$depreciationRate
                    $wc += ($topline-$lastSales[$name])*$line[18]
                }
            } else {
                if ($t -eq 2 -and $name -eq 'BHE') {
                    $topline -= $lossOfSalesSecond
                    $segmentEbit -= $lossOfSalesSecond*$marginOnSoldSales
                }
                $physical += $topline*$spendingRate
                $da += $topline*$depreciationRate
                $wc += ($topline-$lastSales[$name])*$line[18]
            }
            $sales += $topline
            $profit += $segmentEbit
            if ($name -in $insuranceUnits) { $premiums += $topline }
            $lastSales[$name] = $topline
        }
        $projectSpending = (Delta $scenario 'Capex' $t)+(Delta $scenario 'SystemsCapex' $t)
        $physical += $projectSpending
        [decimal]$customerFunding = 0
        if ($id -eq 'C') { $customerFunding = $projectSpending*$scenario.Advances; $wc -= $customerFunding }
        $deal = Delta $scenario 'DealCash' $t
        if ($id -eq 'B') {
            $fullDealRevenue *= 1+$scenario.SalesOrganic
            $increment = $deal*$scenario.SalesPerDealDollar
            $takeoverSales = $fullDealRevenue+$increment/2
            $sales += $takeoverSales
            $profit += $takeoverSales*$scenario.Margin
            $physical += $takeoverSales*$scenario.CapexRatio
            $da += $takeoverSales*$scenario.Da
            $wc += ($takeoverSales-$pastDealRevenue)*$scenario.Wc
            $fullDealRevenue += $increment
            $pastDealRevenue = $takeoverSales
        }
        [pscustomobject]@{
            Year=$t; Sales=$sales; Profit=$profit; Insurance=$premiums
            Capex=$physical; DA=$da; WC=$wc; Advance=$customerFunding; Deal=$deal
        }
    }
}

function CashAndValue([string]$id,[int]$through,[decimal]$rate,[string]$test) {
    if ($id -eq 'I') {
        [decimal]$liquidRecovery = [decimal]394.517*[decimal]0.98 + [decimal]356.165*[decimal]0.48 +
            [decimal]121.866*[decimal]0.50 + [decimal]246.343*[decimal]0.48 + [decimal]67.343*[decimal]0.45
        [decimal]$seniorClaims = $reportedLiabilities-[decimal]92.322+65+25+250
        if ($through -ge 4) {
            $liquidRecovery += $cashFromNotes*[decimal]0.98
            $seniorClaims += $addedDebt-$janReserve
        }
        $raw = ($liquidRecovery-$seniorClaims)/(Factor $rate 3)/$shares
        return [pscustomobject]@{ Raw=$raw; Value=[math]::Max([decimal]0,$raw) }
    }
    $case = $cases[$id]
    $scenario = @{}
    if ($aboveBase.ContainsKey($id)) { $scenario = $aboveBase[$id] }
    $operating = @(OperatingDrivers $id ($through -ge 1))
    [decimal]$retainAffiliate = 0
    if ($through -ge 3) { $retainAffiliate = $retained }
    $stubEbit = $quarterEbit
    if ($through -ge 2) { $stubEbit -= $quarterSales*$sbcShare }
    $stubNet = ($stubEbit-$debtAtSeptember*$baseInterest/4)*(1-$annualTax)+[decimal]0.55+
        [decimal]0.12+($affiliateEarnings-$shareOfMinorities)/4
    $stubInvest = ($quarterCapex-$quarterDA+$quarterWC+$quarterOther+$retainAffiliate/4)*$priorStubPart
    $cashExcess = $outsideNet+$priorStubPart*$stubNet-$stubInvest-$newRepurchases-$shareSettlement
    $operatingAsset = $reportedAssets-$outsideBook+$stubInvest
    $operatingLiability = $reportedLiabilities-$debtAtSeptember-$shareSettlement
    $debt = $debtAtSeptember
    $equity = $operatingAsset-$operatingLiability-$debt
    if ($through -ge 4) {
        $debt += $addedDebt
        $operatingAsset += $janReserve
        $equity += $janReserve-$addedDebt
        $cashExcess += $cashFromNotes-$accrualForNotes*(1-$annualTax)
    }
    $cashBackingInsurance = $insurerCash
    $oldPremiums = $year26Sales.GEICO+$year26Sales.Primary+$year26Sales.Reinsurance
    $funding = $fundedShare
    if ($test -eq 'NoDebt') { $funding = [decimal]0 }
    [decimal]$explicit = 0
    [decimal]$gFactor = 1
    [decimal]$affiliateFactor = 1
    [decimal]$divFactor = 1
    $preFade = $null
    $schedule = [System.Collections.Generic.List[object]]::new()
    foreach ($year in $operating) {
        $t = $year.Year
        $opening = $valuation.AddYears($t-1)
        $end = $valuation.AddYears($t)
        $da = $year.DA
        $capex = $year.Capex
        $wc = $year.WC
        $premiumChange = $year.Insurance-$oldPremiums
        $oldPremiums = $year.Insurance
        $newInsurerCapital = [math]::Max([decimal]0,$premiumChange)*$capitalRate
        $customerAndFloat = $year.Advance+$premiumChange*$floatRate
        $cashYield = $cashYieldStart+($cashYieldEnd-$cashYieldStart)*($t-1)/9
        $div = $dividendRevenue*$divFactor*(1-(Delta $scenario 'DividendLoss' $t))
        $earnedOnPortfolio = ($cashBackingInsurance+$cutoffOperatingFunds)*$cashYield+$insurerBonds*$bondYield+$div
        $cashBackingInsurance += $premiumChange*$floatRate+$newInsurerCapital
        $sales = $year.Sales+$earnedOnPortfolio-$intercompanySales*$gFactor
        $extraLoss = Delta $scenario 'ExtraordinaryClaims' $t
        $ebit = $year.Profit+$earnedOnPortfolio-$operatingExpense*$gFactor-$sales*$sbcShare-$extraLoss
        if ($t -eq 3) { $preFade = @((($ebit+$extraLoss)/$sales),($capex/$sales),($da/$sales),($wc/$sales)) }
        if ($test -eq 'Pinned' -and $t -gt 3) {
            $ebit = $preFade[0]*$sales-$extraLoss
            $capex = $preFade[1]*$sales
            $da = $preFade[2]*$sales
            $wc = $preFade[3]*$sales
        }
        $credit = $energyCredits[$t-1]+(Delta $scenario 'Credit' $t)-(Delta $scenario 'CreditReduction' $t)
        $credit += $taxBenefitOfDiv*$div/$dividendRevenue
        $usedTaxAsset = $legacyTaxUse[$t-1]
        if ($id -eq 'G') { $usedTaxAsset = $restrictedLegacyTaxUse[$t-1] }
        $pension = $pensionCash*$gFactor
        $other = $year.Deal+$newInsurerCapital+$retainAffiliate*$affiliateFactor+
            (Delta $scenario 'Capital' $t)+$pension-$usedTaxAsset
        [decimal]$saleGain = 0
        [decimal]$assumedLiability = 0
        if ($t -eq 1) {
            $other -= $saleNetCash
            $assumedLiability = $saleDebtAssumed
            $saleGain = $saleNetCash-$saleBookAssets+$assumedLiability
        }
        $poolCoupon = $baseInterest+($steadyInterest-$baseInterest)*($t-1)/10
        if ($id -eq 'G' -and $t -gt 1) { $poolCoupon += $scenario.AdditionalSpread }
        $interest = $debt*$poolCoupon
        [decimal]$releasedReserve = 0
        if ($through -ge 4) {
            $daysThisYear = ($end-$opening).Days
            foreach ($instrument in $issued) {
                if ($instrument.End -le $opening) { continue }
                $eligibleDays = [math]::Min(($instrument.End-$opening).Days,$daysThisYear)
                $interest += ($instrument.Amount/$yenAtCutoff)*($instrument.Rate-$poolCoupon)*
                    ([decimal]$eligibleDays/$daysThisYear)
            }
            if ($t -eq 1) {
                $interest -= $janReserve*$poolCoupon
                $interest += $janReserve*$janCoupon*([decimal]($janDue-$opening).Days/$daysThisYear)
                $releasedReserve = $janReserve
            }
        }
        $taxes = ($ebit-$interest)*$annualTax-$credit
        $affiliate = $affiliateEarnings*$affiliateFactor
        $minority = $shareOfMinorities*$gFactor
        $commonNet = $ebit-$interest-$taxes+$affiliate-$minority
        $nopat = $ebit*(1-$annualTax)+$affiliate+$credit
        $bottomUp = $capex-$da+$wc+$other
        [decimal]$topUp = 0
        if ($t -gt 6) { $topUp = [math]::Max([decimal]0,$case.G*$nopat/$case.Return-$bottomUp)*($t-6)/4 }
        if ($test -eq 'Pinned') {
            $other += $topUp
        } else {
            $capex += $topUp/2
            $other += $topUp/2
        }
        $grossInvestment = $capex-$da+$wc+$other
        $borrowing = $grossInvestment*$funding
        $ownerCash = $commonNet+$da-$capex-$wc-$other+$borrowing
        $equityMark = Delta $scenario 'EquityShock' $t
        $externalFunding = $customerAndFloat-$pension-$assumedLiability
        $operatingAsset += $grossInvestment+$externalFunding+$saleGain-$equityMark-$releasedReserve
        $operatingLiability += $externalFunding-$equityMark*[decimal]0.21
        $equity += $commonNet-$ownerCash+$saleGain-$equityMark*[decimal]0.79
        $debt += $borrowing-$releasedReserve
        Check ($operatingAsset-$operatingLiability-$equity-$debt) 0 "$id period $t balance"
        $pvcf = $ownerCash/(Factor $rate $t)
        $explicit += $pvcf
        $schedule.Add([pscustomobject]@{
            ID=$id; Period=$t; Date=$end.ToString('yyyy-MM-dd')
            Revenue=$sales; EBIT=$ebit; NetCommon=$commonNet; Interest=$interest; Taxes=$taxes; DA=$da; Capex=$capex
            WC=$wc; Other=$other; OCF=$ownerCash; NOPAT=$nopat; NetInvestment=$grossInvestment
            NewDebt=$borrowing; OperatingAssets=$operatingAsset; OperatingLiabilities=$operatingLiability
            Equity=$equity; Debt=$debt; PeriodPV=$pvcf
        })
        $gFactor *= 1+$case.G
        $affiliateFactor *= 1+$affiliateGrowth
        $divFactor *= 1+$growthInDiv
    }
    $nopat11 = $schedule[9].NOPAT*(1+$case.G)
    $terminalCoupon = $steadyInterest
    if ($id -eq 'G') { $terminalCoupon += $scenario.AdditionalSpread }
    $termNet = $nopat11-$debt*$terminalCoupon*(1-$annualTax)-$shareOfMinorities*$gFactor
    $termInvest = $case.G/$case.Return*$nopat11
    Check ($termInvest/(1+$case.G)) $schedule[9].NetInvestment "$id terminal transition"
    $termCash = $termNet-$termInvest+$funding*$termInvest
    $pvTerminal = $termCash/($rate-$case.G)/(Factor $rate 10)
    $raw = ($explicit+$pvTerminal+$cashExcess)/$shares
    [pscustomobject]@{
        Value=[math]::Max([decimal]0,$raw); Raw=$raw; PV=$explicit; TerminalPV=$pvTerminal
        TerminalNOPAT=$nopat11; TerminalInvestment=$termInvest; TerminalNet=$termNet; TerminalCash=$termCash
        Excess=$cashExcess; Annual=$schedule; StubNI=$stubNet; StubInvestment=$stubInvest
    }
}

$run = @{}
$finalSchedule = @{}
foreach ($id in $cases.Keys) {
    $run[$id] = @(0..4 | ForEach-Object { CashAndValue $id $_ $discountRate 'Base' })
    $finalSchedule[$id] = $run[$id][4]
}
# All earlier outputs are opened for comparison only, after the replay.
$previous = @(Import-Csv (Join-Path $PSScriptRoot '04-refute-values.csv'))
$priorAnnual = @(Import-Csv (Join-Path $PSScriptRoot '04-refute-annual.csv'))
$priorChanges = @(Import-Csv (Join-Path $PSScriptRoot '04-refute-changes.csv'))
$refuteDoc = Get-Content -Encoding UTF8 -Raw (Join-Path (Split-Path $PSScriptRoot) '04-refute.md')
$compareDoc = Get-Content -Encoding UTF8 -Raw (Join-Path (Split-Path $PSScriptRoot) '05-compare.md')
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$usd = [char]36
if (-not $compareDoc.Contains('| No adopted discrepancies |')) { throw 'Compare change log needs review.' }
$fields = 'Revenue','EBIT','NetCommon','Interest','Taxes','DA','Capex','WC','Other','OCF','NOPAT',
    'NetInvestment','NewDebt','OperatingAssets','OperatingLiabilities','Equity','Debt','PeriodPV'
foreach ($p in $priorAnnual) {
    $independent = $finalSchedule[$p.ID].Annual[[int]$p.Period-1]
    if ($independent.Date -ne $p.Date) { throw "$($p.ID) payment date differs." }
    foreach ($field in $fields) { Check $independent.$field $p.$field "$($p.ID) $($p.Period) $field" }
}
$loggedChanges = [System.Collections.Generic.HashSet[string]]::new()
foreach ($change in $priorChanges) {
    $n = [int]$change.Finding.Substring(1)
    $id = $change.ID
    Check $run[$id][$n-1].Value $change.Before "$id $($change.Finding) before"
    Check $run[$id][$n].Value $change.After "$id $($change.Finding) after"
    Check $cases[$id].Prob $change.Probability "$id $($change.Finding) probability"
    $logged = '| {0} | {1} | {2} {5} {2} | {6}{3} {5} {6}{4} |' -f
        $change.Finding,$id,$cases[$id].Prob.ToString('F2',$culture),
        (RoundMoney $run[$id][$n-1].Value).ToString('F2',$culture),
        (RoundMoney $run[$id][$n].Value).ToString('F2',$culture),[char]0x2192,$usd
    if (-not $refuteDoc.Contains($logged)) { throw "Missing or inconsistent narrative change $id $($change.Finding): $logged" }
    if (-not $loggedChanges.Add("$id/$n")) { throw "Duplicate change in $id, revision $n." }
}
foreach ($id in $cases.Keys) {
    foreach ($n in 1..4) {
        if (($run[$id][$n].Value -ne $run[$id][$n-1].Value) -ne $loggedChanges.Contains("$id/$n")) {
            throw "Missing change or redundant change entry for $id, revision $n."
        }
    }
}
[decimal]$probabilitySum = 0
[decimal]$exactWeighted = 0
[decimal]$printedWeighted = 0
$objects = [System.Collections.Generic.List[object]]::new()
$jsonLines = [System.Collections.Generic.List[string]]::new()
$names = [System.Collections.Generic.HashSet[string]]::new()
$ids = [System.Collections.Generic.HashSet[string]]::new()
foreach ($row in $previous) {
    $id = $row.ID
    $actual = $finalSchedule[$id]
    Check $run[$id][0].Value $row.Recomputed "$id pre-refute"
    Check $actual.Value $row.Value "$id final scenario"
    Check $actual.Raw $row.Raw "$id unfloored equity"
    if ($id -ne 'I') {
        foreach ($field in @('PV','TerminalPV','TerminalNOPAT','TerminalInvestment','TerminalNet','TerminalCash','Excess')) {
            Check $actual.$field $row.$field "$id $field"
        }
    }
    Check (CashAndValue $id 4 ($discountRate-[decimal]0.01) 'Base').Value $row.Minus "$id rate down"
    Check (CashAndValue $id 4 ($discountRate+[decimal]0.01) 'Base').Value $row.Plus "$id rate up"
    Check (CashAndValue $id 4 $discountRate 'NoDebt').Value $row.NoDebt "$id no new borrowing"
    Check (CashAndValue $id 4 $discountRate 'Pinned').Value $row.Pinned "$id pre-fade ratios"
    if (-not $id -or -not $row.Name -or -not $names.Add($row.Name) -or -not $ids.Add($id)) {
        throw 'Outcome must have a unique ID and name.'
    }
    if ($row.Name -cne $cases[$id].Name) { throw "Outcome name changed for $id." }
    [decimal]$probability = $cases[$id].Prob
    Check $probability $row.Probability "$id probability"
    [decimal]$step = 0.01
    if ($probability -ge [decimal]0.10) { $step = [decimal]0.05 }
    if ($probability -le 0 -or ($probability % $step) -ne 0) { throw "Invalid probability for $id." }
    $probabilitySum += $probability
    $money = RoundMoney $actual.Value
    $exactWeighted += $probability*$actual.Value
    $printedWeighted += $probability*$money
    $probabilityText = $probability.ToString('F2',$culture)
    $valueText = $money.ToString('F2',$culture)
    $line = '| {0} | {1} | {2} | {4}{3} |' -f $id,$row.Name,$probabilityText,$valueText,$usd
    if (-not $compareDoc.Contains($line) -or -not $refuteDoc.Contains($line)) { throw "Printed outcome differs: $line" }
    $objects.Add([pscustomobject]@{ ID=$id; Name=$row.Name; Probability=$probability; Value=$money })
    $jsonName = ConvertTo-Json -InputObject ([string]$row.Name) -Compress
    $jsonLines.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $jsonName,$probabilityText,$valueText))
    Write-Output ('{0} replay {1:F8}; refute {2:F8}; compare {3:F2}' -f $id,$actual.Value,[decimal]$row.Value,$money)
}
if ([math]::Abs($probabilitySum-1) -gt [decimal]0.000000001 -or $objects.Count -ne 9) {
    throw 'Final outcome coverage or sum failed.'
}
foreach ($group in ($priorChanges | Group-Object Finding)) {
    [decimal]$effect = 0
    foreach ($row in $group.Group) {
        $n = [int]$row.Finding.Substring(1)
        $effect += $cases[$row.ID].Prob*($run[$row.ID][$n].Value-$run[$row.ID][$n-1].Value)
    }
    Write-Output ('{0} weighted effect {1:+0.0000;-0.0000;0.0000}' -f $group.Name,$effect)
}
Write-Output ('Verified {0} year-line values, all {1} refute changes and all {2} sensitivity values.' -f
    ($priorAnnual.Count*$fields.Count),$loggedChanges.Count,($objects.Count*4))
Write-Output ('R3 cash distributions {0:F9}, retained {1:F9}. R4 issue {2}, added debt {3:F9}, reserve {4:F9}, net cash {5:F9}.' -f
    $affiliateReceipts,$retained,$totalIssue,$addedDebt,$janReserve,$cashFromNotes)
Write-Output ('Opening excess {0:F9}, R2 adjusted stub net {1:F9}, final stub investment {2:F9}; I unfloored {3:F9}.' -f
    $finalSchedule.A.Excess,$run.A[2].StubNI,$finalSchedule.A.StubInvestment,$finalSchedule.I.Raw)
$oldTotal = [regex]::Match($compareDoc,'\| \*\*Total\*\* \| \*\*Probability-weighted value\*\* \| \*\*1\.00\*\* \| \*\*\$(\d+\.\d{2})\*\* \|')
if (-not $oldTotal.Success) { throw 'Missing published total.' }
$previousCent = [decimal]$oldTotal.Groups[1].Value
Check (RoundMoney $exactWeighted) $previousCent 'Published total from unrounded inputs'
Write-Output ('Printed inputs total {0:F9}; old unrounded total {1:F9}; reported cent fix {2:+0.00;-0.00;0.00}.' -f
    $printedWeighted,$exactWeighted,((RoundMoney $printedWeighted)-$previousCent))

$json = "[`n"+($jsonLines -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $objects.Count) { throw 'JSON outcome count failed.' }
[decimal]$jsonTotal = 0
for ($i=0; $i -lt $parsed.Count; $i++) {
    $object = $parsed[$i]
    if (($object.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $object.name -cne $objects[$i].Name -or [decimal]$object.probability -ne $objects[$i].Probability -or
        [decimal]$object.fair_value -ne $objects[$i].Value) { throw "JSON outcome mismatch at $i." }
    $jsonTotal += [decimal]$object.probability*[decimal]$object.fair_value
}
if ((RoundMoney $jsonTotal) -ne (RoundMoney $printedWeighted)) { throw 'JSON total differs.' }
Write-Output $json
