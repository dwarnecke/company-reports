param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'
# Reuse the documented scenario inputs. Do not load the former valuation engine.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$latest = @{
    Q3Sales=[decimal]207.336; Q3Operating=[decimal]59.147; YtdSales=[decimal]608.579;
    OpeningCash=[decimal]231.717 + [decimal]294.010
    FundingDebt=[decimal]380.101 + [decimal]159.328; Equity=[decimal]1297.944
    Physical=[decimal]242.500 + [decimal]21.881 + [decimal]23.003 + [decimal]0.958
    Intangible=[decimal]199.993
    TradeNet=[decimal]0.727 + [decimal]50.062 + [decimal]160.469 + [decimal]162.901 - [decimal]199.176 - [decimal]92.438 - [decimal]129.400 - [decimal]1.994 - [decimal]5.474
    Listed=[decimal]505.4; Private=[decimal]397.2
    UsNotes=[decimal]1.3 + [decimal]0.5; CnyNotes=[decimal]20 + [decimal]6
    Issued=[decimal]9090558139; Trust=[decimal]84278228; Increment=[decimal]114000000
}
$midcycleYears = [decimal]5
$peakQuarterOperatingCapexCny = [decimal]63.6
$stubDays = 15
$quarterDays = 92
$enterpriseSeatsMillions = @(0,13,30,55,78,115,146,168,182,190)
$apiSales = @(0,0.6,1.6,3.3,5.8,10,15,21,25,26.8)
$dgLoss = @([decimal]0.08264,[decimal]0.025,[decimal]0)
$igLoss = @([decimal]0.056,[decimal]0.018,[decimal]0)
$adsLoss = @([decimal]0.1003,[decimal]0.075,[decimal]0.035)
$troughByLine = @{DG=[decimal]0.04; IG=[decimal]0.056; Ads=[decimal]0.067}
$cycleCost = @{DG=[decimal]0.012; IG=[decimal]0.012; Ads=[decimal]0.023}
$verifiedRate = [decimal]0.0490 + [decimal]0.0462
$shareUnits = ($latest.Issued - $latest.Trust + $latest.Increment) / [decimal]1000000000
$debtCapacityShare = $latest.FundingDebt / ($latest.FundingDebt + $latest.Equity)
$netOctProceedsBeforeExpenses = [decimal]1.293617 + [decimal]0.4969 + ([decimal]19.930 + [decimal]5.964) / $fx

function Show([decimal]$x) { $x.ToString('F2', [cultureinfo]::InvariantCulture) }
function Cent([decimal]$x) { [math]::Round($x, 2, [MidpointRounding]::AwayFromZero) }
function Near([decimal]$x,[decimal]$y) { [math]::Abs($x-$y) -le [decimal]0.00000001 }
function AnnualInput($values,[int]$period) {
    if ($period -le 2) { return [decimal]$values[0] / 100 }
    $uk = @(2,5,7,10)
    for ($j=1;$j -le 3;$j++) {
        if ($period -le $uk[$j]) {
            return ([decimal]$values[$j-1] * ($uk[$j]-$period) + [decimal]$values[$j] * ($period-$uk[$j-1])) / (100*($uk[$j]-$uk[$j-1]))
        }
    }
}

if (([decimal]670.61/$fx) -ne 100 -or ((1+[decimal]0.1)*(1+[decimal]0.1)) -ne [decimal]1.21) { throw 'Decimal checks failed' }
[decimal]$yearToDate = 0
foreach ($line in $lines) { $yearToDate += ([decimal]$line.FY26 - [decimal]$line.Q4) }
if (-not (Near $yearToDate $latest.YtdSales)) { throw 'Starting revenue does not reconcile' }

function Value-Case($case,[decimal]$rate,[string]$caseMode,[string]$revision) {
    $grossDebt = $latest.FundingDebt/$fx + $latest.UsNotes + $latest.CnyNotes/$fx
    if ($case.ID -eq 'H') {
        [decimal]$recoveryDebt = $defaultCoverage.GrossDebt
        if ($revision -ne 'Original') { $recoveryDebt = $grossDebt }
        [decimal]$estate = [decimal]105 - $recoveryDebt - [decimal]24 - [decimal]9
        $raw = $estate / ((1+$rate)*(1+$rate)*$shareUnits)
        return [pscustomobject]@{ID='H';Raw=$raw;Value=[math]::Max([decimal]0,$raw);Rows=@();Estate=$estate}
    }
    $isReduced = $case.ID -eq 'G'
    $useGuidance = $revision -eq 'Peak'
    if ($useGuidance) { $preGuidance = Value-Case $case $rate $caseMode 'Final' }
    $availableCash = $latest.OpeningCash/$fx + $octProceeds + $preDateOperations - $preDateDistribution
    $portfolioAfterDiscount = ($latest.Listed*[decimal]0.92 + $latest.Private*[decimal]0.68)/$fx
    $usableAssets = $availableCash - $minimumCash - $unavailableCash + $portfolioAfterDiscount
    if ($isReduced) { $usableAssets *= [decimal]0.60 }
    [decimal]$physical = $latest.Physical/$fx + $preDateFixedNet
    [decimal]$intangibles = $latest.Intangible/$fx + $preDateIntangibleNet
    [decimal]$floating = $latest.TradeNet/$fx - $septCompute + $preDateOrdinaryWCMove
    [decimal]$contractAdvances = $septCompute + $preDateComputeMove
    [decimal]$financing = $grossDebt
    [decimal]$operatingEquity = $physical + $intangibles + $floating + $contractAdvances + $minimumCash - $financing
    [decimal]$growingCapitalReturn = $rate
    if ($case.Moat) { $growingCapitalReturn = [decimal]0.14 }
    [decimal]$weightFinanced = $debtCapacityShare
    if ($caseMode -eq 'NoBorrow' -or ($isReduced -and $revision -in @('Original','Cycle'))) { $weightFinanced = 0 }
    [decimal]$reciprocalDiscountBase = 1+$rate
    [decimal]$cycleDiscount = 1
    [decimal]$totalCashPv = 0
    [decimal]$salePv = 0
    [decimal]$lastSales = 0
    $trend = @{}
    $observed = @{}
    $series = [System.Collections.Generic.List[object]]::new()
    foreach ($p in 1..10) {
        if ($isReduced -and $p -ge 2) { $weightFinanced = 0 }
        [decimal]$blend = ([decimal]$p-1)/9
        [decimal]$fade = [math]::Max(0,$p-5)/[decimal]5
        $shock = ($case.Event -gt 0 -and $p -ge $case.Event)
        $salesByProduct = [ordered]@{}
        [decimal]$sales = 0
        [decimal]$direct = 0
        [decimal]$matureCyclicalCost = 0
        foreach ($line in $lines) {
            $k = $line.ID
            [decimal]$quantity = AnnualInput $line.V $p
            [decimal]$yield = AnnualInput $line.Price $p
            if ($shock -and $case.Growth.ContainsKey($k)) {
                $trendChange = ([decimal]$case.Growth[$k]/100)*(1-[decimal]0.95*$fade)
                if ($k -in @('Ads','FinTech','Merchant','Social')) { $yield += $trendChange }
                else { $quantity += $trendChange }
            }
            [decimal]$expansion = 1+$quantity+$yield+$quantity*$yield
            [decimal]$eventFraction = 1
            if ($p -eq $case.Event -and $case.Level.ContainsKey($k)) { $eventFraction = $case.Level[$k] }
            if ($p -eq 1) {
                $lastCalendarStub = $stubDays/[decimal]$quarterDays * [decimal]$line.Q4
                $trend[$k] = ($lastCalendarStub + ([decimal]$line.FY26-$lastCalendarStub)*$expansion)/$fx
            } else { $trend[$k] = [decimal]$trend[$k] * $expansion * $eventFraction }
            [decimal]$cycleStress = 0
            $distance = $p - [int]$case.Cycle
            if ($distance -ge 0 -and $distance -le 2) {
                switch ($k) {
                    'DG' { $cycleStress = $dgLoss[$distance] }
                    'IG' { $cycleStress = $igLoss[$distance] }
                    'Ads' { $cycleStress = $adsLoss[$distance] }
                    { $_ -in @('FinTech','Social') } { if ($distance -eq 0) { $cycleStress = [decimal]0.022 } }
                }
            }
            [decimal]$productSales = $trend[$k]*(1-$cycleStress)
            if ($distance -eq 0 -and $troughByLine.ContainsKey($k)) {
                $productSales = [math]::Min($productSales, [decimal]$observed[$k] * $eventFraction * (1-$troughByLine[$k]))
            }
            if ($shock -and $case.ID -eq 'B' -and $k -eq 'AI') {
                $productSales += [decimal]$enterpriseSeatsMillions[$p-1]*[decimal]0.144 + [decimal]$apiSales[$p-1]
            }
            $observed[$k]=$productSales
            $salesByProduct[$k]=$productSales
            $sales += $productSales
            [decimal]$directShare = [decimal]$line.StartCost*(1-$blend)+[decimal]$line.EndCost*$blend
            if ($shock -and $case.Costs.ContainsKey($k)) { $directShare += [decimal]$case.Costs[$k] }
            if ($cycleCost.ContainsKey($k)) {
                if ($distance -eq 0) { $directShare += $cycleCost[$k] }
                if ($revision -in @('Cycle','Final','Peak') -and $p -gt 5) {
                    $matureCyclicalCost += $productSales * $cycleCost[$k] * $fade / $midcycleYears
                }
            }
            $direct += $productSales*$directShare
        }
        [decimal]$platformCost = [decimal]0.255-[decimal]0.05*$blend
        if ($shock) {
            $platformCost += [decimal]$case.Central + [decimal]$case.Rent
            if ($case.ID -eq 'B') { $platformCost += [decimal]0.016*(1-[decimal]0.60*$fade) }
            if ($case.ID -eq 'D' -and $p -lt 7) { $platformCost += [decimal]0.011 }
            if ($case.ID -eq 'E' -and $p -lt 6) { $platformCost += [decimal]0.009 }
        }
        [decimal]$opProfit = $sales*(1-$platformCost-[decimal]0.002)-$direct-$matureCyclicalCost
        [decimal]$sale = 0
        if ($p -eq $case.Event -and $case.ID -in @('E','F','G')) {
            $netDispositionStart = $physical+$intangibles+$floating+$contractAdvances
            switch ($case.ID) {
                'E' { $physical -= 2; $intangibles -= 5; $floating += [decimal]0.8; $sale = 13 }
                'F' { $contractAdvances -= [decimal]$case.WriteOff }
                'G' { $physical *= [decimal]0.53; $intangibles *= [decimal]0.63; $floating *= [decimal]0.45; $contractAdvances *= [decimal]0.50 }
            }
            $operatingEquity += $physical+$intangibles+$floating+$contractAdvances-$netDispositionStart
        }
        [decimal]$ordinaryTarget = $sales*([decimal]-0.181+[decimal]0.026*$blend)
        if ($isReduced -and $shock) { $ordinaryTarget += $sales*[decimal]0.055 }
        [decimal]$advanceTarget = [decimal]0.13*$observed.Cloud+[decimal]0.10*$observed.AI
        if ($case.ID -eq 'B' -and $shock) { $advanceTarget = [decimal]0.17*($observed.Cloud+$observed.AI) }
        if ($p -le 4) { $advanceTarget += ($septCompute+$preDateComputeMove)*(5-$p)/5 }
        [decimal]$investmentInWorkingBalance = $ordinaryTarget+$advanceTarget-$floating-$contractAdvances
        [decimal]$hardwareRate = [decimal]0.189-[decimal]0.010*$blend
        [decimal]$hardwareCharge = $physical*$hardwareRate
        [decimal]$rightsCharge = $intangibles*[decimal]0.137
        [decimal]$wear = $hardwareCharge+$rightsCharge
        if ($useGuidance -and $p -gt 1) {
            [decimal]$preGuidancePhysical = $preGuidance.Rows[$p-2].Physical
            if ($p -eq $case.Event -and $case.ID -eq 'E') { $preGuidancePhysical -= 2 }
            if ($p -eq $case.Event -and $isReduced) { $preGuidancePhysical *= [decimal]0.53 }
            $opProfit -= ($physical-$preGuidancePhysical)*$hardwareRate
        }
        [decimal]$contentAndAcquisitions = $sales*([decimal]0.036-[decimal]0.014*$blend)
        [decimal]$capexSurplus = [decimal]0.012
        if ($shock) { $capexSurplus += [decimal]$case.Capex }
        [decimal]$ownedAssetsSpend = ($sales-$observed.Cloud-$observed.AI)*([decimal]0.094-[decimal]0.066*$blend) +
            $observed.Cloud*([decimal]0.72-[decimal]0.51*$blend) + $observed.AI*([decimal]0.51-[decimal]0.33*$blend) +
            $sales*$capexSurplus*(1-[decimal]0.55*$blend)
        if ($p -eq 1) { $ownedAssetsSpend += ($q4Capex-$ownedAssetsSpend/4)*$stubDays/$quarterDays }
        if ($useGuidance) {
            if ($p -eq 1) { $ownedAssetsSpend = 4*$peakQuarterOperatingCapexCny/$fx }
            if ($p -eq 2) { $ownedAssetsSpend += ($peakQuarterOperatingCapexCny/$fx-$ownedAssetsSpend/4)*$stubDays/$quarterDays }
        }
        [decimal]$effectiveTax = [decimal]0.1875
        if ($isReduced -and $shock) { $effectiveTax += [decimal]0.018 }
        [decimal]$afterTaxOperating = $opProfit * (1-$effectiveTax)
        if ($p -gt 6) {
            [decimal]$fadeSpend = ([decimal]$p-6)/4
            $ownedAssetsSpend = $ownedAssetsSpend*(1-$fadeSpend)+($wear+$g/$growingCapitalReturn*$afterTaxOperating-$investmentInWorkingBalance-$contentAndAcquisitions)*$fadeSpend
        }
        if ($caseMode -eq 'Freeze' -and $p -gt 5) {
            $anchor = $series[4]
            $ratio = $sales/$anchor.Sales
            $opProfit = $anchor.EBIT*$ratio
            $ownedAssetsSpend = $anchor.Capex*$ratio
            $wear = $anchor.DA*$ratio
            $hardwareCharge = $wear-$rightsCharge
            $ordinaryTarget = $anchor.Ordinary*$ratio
            $advanceTarget = $anchor.Advances*$ratio
            $investmentInWorkingBalance = $ordinaryTarget+$advanceTarget-$floating-$contractAdvances
            $afterTaxOperating = $opProfit*(1-$effectiveTax)
        }
        [decimal]$financeCost = $financing*[decimal]0.034
        [decimal]$preTaxIncome = $opProfit-$financeCost
        [decimal]$taxCharge = [math]::Max([decimal]0,$preTaxIncome)*$effectiveTax
        if ($p -le 4) { $taxCharge -= [decimal]2.840/$fx/4 }
        [decimal]$income = $preTaxIncome-$taxCharge
        [decimal]$incrementalCapital = $ownedAssetsSpend+$investmentInWorkingBalance+$contentAndAcquisitions-$wear
        [decimal]$fundingFlow = $incrementalCapital*$weightFinanced
        [decimal]$groupEquityCash = $income+$wear-$ownedAssetsSpend-$investmentInWorkingBalance-$contentAndAcquisitions+$fundingFlow
        [decimal]$attributableCash = $groupEquityCash*[decimal]0.977
        $cycleDiscount *= $reciprocalDiscountBase
        $totalCashPv += $attributableCash/$cycleDiscount
        $salePv += $sale/$cycleDiscount
        $physical += $ownedAssetsSpend-$hardwareCharge
        $intangibles += $contentAndAcquisitions-$rightsCharge
        $floating = $ordinaryTarget
        $contractAdvances = $advanceTarget
        $financing += $fundingFlow
        $operatingEquity += $income-$groupEquityCash
        [decimal]$capital = $physical + $intangibles + $floating + $contractAdvances + $minimumCash
        if (-not (Near $capital ($financing+$operatingEquity))) { throw "$($case.ID) P$p operating balance" }
        [decimal]$salesGrowth = 0
        if ($lastSales -gt 0) { $salesGrowth = $sales/$lastSales-1 }
        $lastSales=$sales
        $series.Add([pscustomobject]@{P=$p;Products=$salesByProduct;Sales=$sales;Growth=$salesGrowth;EBIT=$opProfit;Margin=$opProfit/$sales;
          NI=$income*[decimal]0.977;Interest=$financeCost;Tax=$taxCharge;DA=$wear;Capex=$ownedAssetsSpend;WC=$investmentInWorkingBalance;
          Other=$contentAndAcquisitions;NewDebt=$fundingFlow;FCFE=$attributableCash;Physical=$physical;Intangible=$intangibles;Ordinary=$floating;
          Advances=$contractAdvances;Capital=$capital;Debt=$financing;OpEquity=$operatingEquity;Sale=$sale;CyclicalCost=$matureCyclicalCost;Discount=$cycleDiscount})
    }
    $end = $series[9]
    [decimal]$terminalSales = $end.Sales*(1+$g)
    [decimal]$terminalOperating = $end.EBIT*(1+$g)
    [decimal]$terminalNOPAT = $terminalOperating*(1-$effectiveTax)
    [decimal]$terminalReinvest = $terminalNOPAT*$g/$growingCapitalReturn
    if ($caseMode -eq 'Freeze') {
        $terminalReinvest = ($end.Capex-$end.DA+$end.Other)*(1+$g) + ($end.Ordinary+$end.Advances)*$g
    }
    [decimal]$terminalGroupIncome = ($terminalOperating-$financing*[decimal]0.034)*(1-$effectiveTax)
    [decimal]$terminalFunding = $terminalReinvest*$weightFinanced
    [decimal]$terminalCash = ($terminalGroupIncome-$terminalReinvest+$terminalFunding)*[decimal]0.977
    [decimal]$terminalPV = $terminalCash/($rate-$g)/$cycleDiscount
    [decimal]$total = $totalCashPv+$terminalPV+$usableAssets+$salePv
    return [pscustomobject]@{ID=$case.ID;Raw=$total/$shareUnits;Value=[math]::Max([decimal]0,($total/$shareUnits));Rows=$series.ToArray();
       ExplicitPV=$totalCashPv;TerminalPV=$terminalPV;Assets=$usableAssets;SalePV=$salePv;Ri=$growingCapitalReturn;
       TerminalSales=$terminalSales;TerminalEBIT=$terminalOperating;TerminalNOPAT=$terminalNOPAT;TerminalInvestment=$terminalReinvest;
       TerminalBorrow=$terminalFunding;TerminalIncome=$terminalGroupIncome*[decimal]0.977;TerminalFCFE=$terminalCash;FinalWeight=$weightFinanced}
}

$reference = Get-Content -Raw (Join-Path $PSScriptRoot '02-model-results.json') | ConvertFrom-Json
$audit = @()
[decimal]$pTotal=0; [decimal]$oldWeighted=0; [decimal]$cycWeighted=0; [decimal]$financeWeighted=0; [decimal]$newWeighted=0
foreach ($case in $scenarios) {
    $old = Value-Case $case $verifiedRate 'Base' 'Original'
    $cycleCase = Value-Case $case $verifiedRate 'Base' 'Cycle'
    $internal = Value-Case $case $verifiedRate 'Base' 'Final'
    $revised = Value-Case $case $verifiedRate 'Base' 'Peak'
    $referenceCase = $reference | Where-Object ID -eq $case.ID
    if (-not (Near $old.Value ([decimal]$referenceCase.Value))) { throw "$($case.ID) original valuation mismatch $(Show $old.Value) vs $(Show $referenceCase.Value)" }
    foreach ($p in 0..($old.Rows.Count-1)) {
        if ($old.Rows.Count -eq 0) { break }
        $computed = $old.Rows[$p]
        $reported = $referenceCase.Rows[$p]
        $checks = @(@($computed.Sales,$reported.Revenue),@($computed.EBIT,$reported.EBIT),@($computed.NI,$reported.CommonNI),
            @($computed.DA,$reported.DAndA),@($computed.Capex,$reported.Capex),@($computed.WC,$reported.WorkingInvestment),
            @($computed.FCFE,$reported.CashFlow),@($computed.Capital,$reported.Capital),@($computed.Debt,$reported.Debt),@($computed.OpEquity,$reported.OpEquity))
        foreach ($check in $checks) { if (-not (Near ([decimal]$check[0]) ([decimal]$check[1]))) { throw "$($case.ID) P$($p+1) engine reconciliation failed" } }
    }
    if ($old.Rows.Count -gt 0) {
        if (-not (Near $revised.TerminalInvestment ($g/$revised.Ri*$revised.TerminalNOPAT))) { throw 'Terminal investment rule' }
        if ([math]::Abs($revised.Rows[4].Sales/[decimal]$case.Size5-1) -gt [decimal]0.25 -or [math]::Abs($revised.Rows[9].Sales/[decimal]$case.Size10-1) -gt [decimal]0.25) { throw 'Investigate case size' }
    }
    [decimal]$prob = $case.Probability
    if (($prob -ge [decimal]0.10 -and $prob % [decimal]0.05 -ne 0) -or $prob % [decimal]0.01 -ne 0) { throw 'Probability step' }
    $pTotal += $prob
    $oldWeighted += $prob*(Cent $old.Value)
    $cycWeighted += $prob*(Cent $cycleCase.Value)
    $financeWeighted += $prob*(Cent $internal.Value)
    $newWeighted += $prob*(Cent $revised.Value)
    $audit += [pscustomobject]@{ID=$case.ID;Name=$case.Name;Probability=$prob;Reference=(Cent $old.Value);Cycle=(Cent $cycleCase.Value);
      Internal=(Cent $internal.Value);Final=(Cent $revised.Value);Base=$revised;OldBase=$old;Low=(Cent (Value-Case $case ($verifiedRate-[decimal]0.01) 'Base' 'Peak').Value);
      High=(Cent (Value-Case $case ($verifiedRate+[decimal]0.01) 'Base' 'Peak').Value);
      NoBorrow=(Cent (Value-Case $case $verifiedRate 'NoBorrow' 'Peak').Value);
      Freeze=(Cent (Value-Case $case $verifiedRate 'Freeze' 'Peak').Value)}
}
if (-not (Near $pTotal 1)) { throw 'Probabilities do not sum to one' }
"Starting sales $(Show ($yearToDate/$fx)) | P1 sales $(Show $audit[0].Base.Rows[0].Sales) | rates $verifiedRate and $debtCapacityShare | shares $shareUnits"
"October proceeds before offering expenses $netOctProceedsBeforeExpenses | Weighted original $oldWeighted | cycle $cycWeighted | finance $financeWeighted | final $newWeighted"
$audit | Format-Table ID,Reference,Cycle,Internal,Final,Low,High,NoBorrow,Freeze
if ($WriteSchedules) {
    $audit | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-audit.json') -Encoding UTF8
    $linesOut = foreach ($v in $audit) {
        if ($v.Base.Rows.Count -eq 0) { "| H | P2 estate residual | $(Show $v.Base.Estate) |"; continue }
        foreach ($q in $v.Base.Rows) {
            $oldRow = $v.OldBase.Rows[$q.P-1]
            if ((Near $oldRow.FCFE $q.FCFE) -and (Near $oldRow.Debt $q.Debt)) { continue }
            $sh = @($q.Sales,(100*$q.Margin),$q.NI,$q.DA,$q.Capex,$q.WC,$q.Other,$q.NewDebt,$q.FCFE,$q.Capital,$q.Debt,$q.OpEquity)
            '| ' + $v.ID + ' | ' + $q.P + ' | ' + (($sh | ForEach-Object { Show $_ }) -join ' | ') + ' |'
        }
    }
    $header = '| ID | P | Sales | EBIT % | Common NI | D&A | Capex | WC | Other | New debt | FCFE | Capital | Debt | Op equity |'
    @($header) + @($linesOut) | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-revised-schedules.md') -Encoding UTF8
    $printed = @($audit | ForEach-Object { [ordered]@{name=$_.Name;probability=$_.Probability;fair_value=$_.Final} })
    $outputJSON = $printed | ConvertTo-Json -Depth 3
    $decoded = ConvertFrom-Json -InputObject $outputJSON
    if ($decoded.Count -ne $scenarios.Count) { throw 'JSON case count' }
    [decimal]$jsonWeighted = 0
    for ($i=0;$i -lt $decoded.Count;$i++) {
        $o = $decoded[$i]
        if (($o.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $o.name -ne $audit[$i].Name -or [decimal]$o.fair_value -ne $audit[$i].Final -or [decimal]$o.probability -ne $audit[$i].Probability) { throw 'JSON table mismatch' }
        $jsonWeighted += [decimal]$o.probability*[decimal]$o.fair_value
    }
    if ($jsonWeighted -ne $newWeighted) { throw 'Printed weighted value' }
    $outputJSON | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes-check.json') -Encoding UTF8
}
