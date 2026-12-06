# Reuse the stage 03 inputs and independently rederive the forecasts below.
# Review inputs from the filed history and applied refute findings, in USD billions.
$reviewTTM = @{
    FY26Revenue=713.163d; FY26NineRevenue=522.507d; FY27NineRevenue=554.523d
    FY26Ebit=29.825d; FY26NineEbit=21.117d; FY27NineEbit=24.646d
    FY26Common=21.893d; FY26NineCommon=17.656d; FY27NineCommon=16.641d
}
[decimal]$reviewBasicShares = 7.918469898d
[decimal]$reviewAwards = .021d
[decimal]$reviewLegacyClaim = .700d
$reviewTerminalReturns = @{ B=.13d; C=.13d }
$reviewKnots = 2,4,7,10
$reviewArrow = [string][char]0x2192

. (Join-Path $PSScriptRoot '03-model-dcf.ps1') | Out-Null
$reviewArchive = Split-Path -Parent $PSScriptRoot
$reviewPriorText = Get-Content -LiteralPath (Join-Path $reviewArchive '04-refute.md') -Raw -Encoding UTF8
$reviewCompareText = Get-Content -LiteralPath (Join-Path $reviewArchive '05-compare.md') -Raw -Encoding UTF8

function Get-Accumulation {
    param([decimal]$Discount,[int]$Years)
    [decimal]$factor = 1d
    for ($i=0; $i -lt $Years; $i++) { $factor *= 1d+$Discount }
    $factor
}

if (121d/(Get-Accumulation .10d 2) -ne 100d) { throw 'Known decimal calculation failed.' }

[decimal]$reviewShares = $reviewBasicShares+$reviewAwards
[decimal]$reviewDiscount = $treasury+$equityRiskPremium
[decimal]$reviewRevenue = $reviewTTM.FY26Revenue-$reviewTTM.FY26NineRevenue+$reviewTTM.FY27NineRevenue
[decimal]$reviewEbit = $reviewTTM.FY26Ebit-$reviewTTM.FY26NineEbit+$reviewTTM.FY27NineEbit
[decimal]$reviewCommon = $reviewTTM.FY26Common-$reviewTTM.FY26NineCommon+$reviewTTM.FY27NineCommon
[decimal]$reviewCash = $opening.TrappedCash+$opening.MinimumDomesticCash
[decimal]$reviewExcess = $opening.Cash+$opening.Investments-$reviewCash
[decimal]$reviewDebt = $opening.ShortDebt+$opening.CurrentDebt+$opening.LongDebt+$opening.FinanceLease
[decimal]$reviewNWC = $opening.Receivables+$opening.Inventory+$opening.Prepaid-$opening.Payables-$opening.Accruals
[decimal]$reviewFixed = $opening.Fixed+$opening.FinanceROU
[decimal]$reviewOtherAssets = $opening.Goodwill+$opening.OtherAssets-$opening.Investments
[decimal]$reviewOperatingClaims = $opening.OperatingLease+$opening.OtherLiabilities-$opening.FinancingHedges+$opening.TaxPayable
[decimal]$reviewCapital = $reviewNWC+$reviewCash+$reviewFixed+$opening.OperatingROU+$reviewOtherAssets-$reviewOperatingClaims
[decimal]$reviewNovember = $novemberShareOfQ4
[decimal]$reviewHolidayRemainder = 1d-$reviewNovember
[decimal[]]$reviewHolidayBySegment = foreach ($j in 0..3) {
    ($fy26Revenue[$j]-$nineMonthsFy26Revenue[$j])*(1d+$fourthQuarterFy27Growth[$j]/100d)
}
[decimal]$reviewQ4Revenue = 0d
[decimal]$reviewQ4Sales = 0d
foreach ($j in 0..3) {
    $reviewQ4Revenue += $reviewHolidayBySegment[$j]
    $reviewQ4Sales += $fourthQuarterFy26Sales[$j]*(1d+$fourthQuarterFy27Growth[$j]/100d)
}
[decimal]$reviewQ4Ebit = ($reviewTTM.FY26Ebit-$reviewTTM.FY26NineEbit)*(1d+$fourthQuarterEbitGrowth)
[decimal]$reviewQ4Capex = ($nineMonthsFy27Sales+$reviewQ4Sales)*$fullYearCapexRatioToNetSales-$nineMonthsFy27Capex

function Get-ReviewRatio {
    param([int]$Year,[decimal[]]$Values)
    for ($j=1; $j -lt $reviewKnots.Count; $j++) {
        $last = $reviewKnots[$j]
        if ($Year -le $last) {
            $first = $reviewKnots[$j-1]
            return ($Values[$j-1]*($last-$Year)+$Values[$j]*($Year-$first))/($last-$first)
        }
    }
    throw "No ratio provided for P$Year."
}

function Invoke-ReviewCase {
    param($Case,[decimal]$TerminalReturn,[decimal]$Claim,[decimal]$Discount=$reviewDiscount,
          [switch]$NoBorrow,[switch]$HoldRatios)
    [decimal]$shareOfInvestment = $reviewDebt/($reviewCapital+$Claim)
    if ($NoBorrow) { $shareOfInvestment = 0d }
    [decimal]$nextFiscalStub = 0d
    [decimal[]]$segment = foreach ($j in 0..3) {
        [decimal]$stub = ($nineMonthsFy27Revenue[$j]+$reviewNovember*$reviewHolidayBySegment[$j])*
            (1d+$Case.StubGrowth[$j]/100d)
        $nextFiscalStub += $stub
        $stub+$reviewHolidayRemainder*$reviewHolidayBySegment[$j]
    }
    [decimal]$principal = $reviewDebt
    [decimal]$priorCash = $reviewCash
    [decimal]$priorNWC = $reviewNWC
    [decimal]$fixed = $reviewFixed
    [decimal]$otherAssets = $reviewOtherAssets
    [decimal]$bookEquity = $opening.CommonEquity+$opening.DividendPayable-$reviewExcess+$Claim
    [decimal]$pv = 0d
    [decimal]$earlyCapex = 0d
    foreach ($year in 1..10) {
        if ($year -gt 1) {
            foreach ($j in 0..2) {
                [decimal]$growth = (Get-ReviewRatio $year $priceMix[$j]) +
                    (Get-ReviewRatio $year $trafficUnitsAndAncillary[$j]) + (Get-ReviewRatio $year $Case.Delta[$j])
                $segment[$j] *= (1d+$growth/100d)
            }
        }
        [decimal]$sales = $segment[0]+$segment[1]+$segment[2]+$segment[3]
        if ($year -eq 1) {
            [decimal]$ebit = $reviewQ4Ebit*$reviewHolidayRemainder+$nextFiscalStub*($Case.StubGross-$Case.StubSGA)/100d
            [decimal]$capex = $reviewQ4Capex*$reviewHolidayRemainder+$nextFiscalStub*$Case.StubCapex/100d
            [decimal]$depreciation = $fourthQuarterDAndA*$reviewHolidayRemainder+$nextFiscalStub*$Case.StubDA/100d
            [decimal]$wcRate = $Case.NWC[0]/100d
            [decimal]$otherRate = $Case.Other[0]/100d
            [decimal]$tax = $firstYearTax
            [decimal]$coupon = $firstYearDebtRate
            $p1Sales = $sales
            $p1Ebit = $ebit
        } else {
            $ratioYear = $year
            if ($HoldRatios -and $year -gt $preFadeYear) { $ratioYear = $preFadeYear }
            [decimal]$gross = Get-ReviewRatio $ratioYear $Case.Gross
            [decimal]$sga = Get-ReviewRatio $ratioYear $Case.SGA
            $ebit = $sales*($gross-$sga)/100d
            $capex = $sales*(Get-ReviewRatio $ratioYear $Case.Capex)/100d
            $depreciation = $sales*(Get-ReviewRatio $ratioYear $Case.DA)/100d
            $wcRate = (Get-ReviewRatio $ratioYear $Case.NWC[1..4])/100d
            $otherRate = (Get-ReviewRatio $year $Case.Other[1..4])/100d
            $tax = $Case.Tax/100d
            $coupon = $Case.DebtRate/100d
        }
        [decimal]$newCash = $opening.TrappedCash+$opening.MinimumDomesticCash*$sales/$reviewRevenue
        [decimal]$nwc = $sales*$wcRate
        [decimal]$otherInvestment = $sales*$otherRate
        [decimal]$retainedCapital = ($capex-$depreciation)+($nwc-$priorNWC)+($newCash-$priorCash)+$otherInvestment
        [decimal]$minorityIncome = $segment[1]*$minorityIncomePerInternationalSalesDollar
        [decimal]$commonIncome = ($ebit-$principal*$coupon)*(1d-$tax)-$minorityIncome
        [decimal]$netBorrowing = $shareOfInvestment*$retainedCapital
        [decimal]$cashToOwners = $commonIncome-$retainedCapital+$netBorrowing

        $principal += $netBorrowing
        $fixed += $capex-$depreciation
        $otherAssets += $otherInvestment
        $bookEquity += $commonIncome-$cashToOwners
        $priorCash = $newCash
        $priorNWC = $nwc
        $pv += $cashToOwners/(Get-Accumulation $Discount $year)
        if ($year -eq 1) { $p1Cash = $cashToOwners }
        if ($year -le 4) { $earlyCapex += $capex }

        [decimal]$leaseAssets = $opening.OperatingROU*$sales/$reviewRevenue
        [decimal]$netOperatingAssets = $nwc+$newCash+$fixed+$otherAssets+$leaseAssets
        [decimal]$claims = $reviewOperatingClaims-$Claim+($leaseAssets-$opening.OperatingROU)+
            $principal+$opening.FinancingHedges+$opening.MinorityEquity+$bookEquity
        if ([math]::Abs($netOperatingAssets-$claims) -gt .000000001d) { throw "Balance failed in P$year." }
    }

    [decimal]$nextNOPAT = $ebit*(1d-$tax)*(1d+$Case.G)
    [decimal]$nextIncome = $nextNOPAT-$principal*$coupon*(1d-$tax)-$minorityIncome*(1d+$Case.G)
    [decimal]$nextInvestment = ($Case.G/$TerminalReturn)*$nextNOPAT
    [decimal]$terminal = ($nextIncome-$nextInvestment*(1d-$shareOfInvestment))/($Discount-$Case.G)
    [decimal]$terminalPV = $terminal/(Get-Accumulation $Discount 10)
    [decimal]$value = [math]::Max(($pv+$terminalPV+$reviewExcess-$Claim)/$reviewShares,0d)
    [pscustomobject]@{ Value=$value; PV=$pv; Terminal=$terminal; TerminalPV=$terminalPV; Reinvestment=$nextInvestment
        P1Revenue=$p1Sales; P1Ebit=$p1Ebit; P1Cash=$p1Cash; EarlyCapex=$earlyCapex; Corporate=$segment[3] }
}

function Assert-ArchiveLine {
    param([string]$Document,[string]$Line)
    if (-not $Document.Contains($Line)) { throw "Archived comparison is missing: $Line" }
}

function Get-RoundedValue {
    param([decimal]$Value)
    [math]::Round($Value,2,[MidpointRounding]::AwayFromZero)
}

'Known decimal test: 121 / 1.10 / 1.10 = 100.'
'TTM revenue {0:F3}, EBIT {1:F3}, common income {2:F3}; Q4 revenue {3:F6}, EBIT {4:F6}, capex {5:F6}.' -f
    $reviewRevenue,$reviewEbit,$reviewCommon,$reviewQ4Revenue,$reviewQ4Ebit,$reviewQ4Capex
'Debt {0:F3}; capital before/after {1:F3}/{2:F3}; excess after {3:F3}; L after {4:P8}; P10 factor {5:F9}.' -f
    $reviewDebt,$reviewCapital,($reviewCapital+$reviewLegacyClaim),($reviewExcess-$reviewLegacyClaim),
    ($reviewDebt/($reviewCapital+$reviewLegacyClaim)),(1d/(Get-Accumulation $reviewDiscount 10))

[decimal]$reviewProbabilityTotal = $recovery.Probability
[decimal]$reviewWeighted = 0d
[decimal]$reviewPrintedWeighted = 0d
[decimal]$reviewLegacyImpact = 0d
$reviewRows = foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    [decimal]$revisedReturn = $case.R
    if ($reviewTerminalReturns.ContainsKey($id)) { $revisedReturn = $reviewTerminalReturns[$id] }
    $original = Invoke-ReviewCase $case $case.R 0d
    $moatOnly = Invoke-ReviewCase $case $revisedReturn 0d
    $final = Invoke-ReviewCase $case $revisedReturn $reviewLegacyClaim
    $low = Invoke-ReviewCase $case $revisedReturn $reviewLegacyClaim ($reviewDiscount-.01d)
    $high = Invoke-ReviewCase $case $revisedReturn $reviewLegacyClaim ($reviewDiscount+.01d)
    $flatDebt = Invoke-ReviewCase $case $revisedReturn $reviewLegacyClaim -NoBorrow
    $fixedRatios = Invoke-ReviewCase $case $revisedReturn $reviewLegacyClaim -HoldRatios

    $rowText = '| {0} | {1} | {2:F2} | ${3:F2} |' -f $id,$case.Name,$case.Probability,$final.Value
    Assert-ArchiveLine $reviewPriorText $rowText
    Assert-ArchiveLine $reviewCompareText $rowText
    $sensitivityText = '| {0} | ${1:F2} | ${2:F2} | ${3:F2} | ${4:F2} |' -f
        $id,$low.Value,$high.Value,$flatDebt.Value,$fixedRatios.Value
    Assert-ArchiveLine $reviewPriorText $sensitivityText
    Assert-ArchiveLine $reviewCompareText $sensitivityText
    $logText = '| R4 | {0} | {1:F2} {4} {1:F2} | ${2:F2} {4} ${3:F2} |' -f $id,$case.Probability,$moatOnly.Value,$final.Value,$reviewArrow
    Assert-ArchiveLine $reviewPriorText $logText
    if ($reviewTerminalReturns.ContainsKey($id)) {
        $finding = @{ B='R2'; C='R3' }[$id]
        $stepText = '| {0} | {1} | {2:F2} {5} {2:F2} | ${3:F2} {5} ${4:F2} |' -f
            $finding,$id,$case.Probability,$original.Value,$moatOnly.Value,$reviewArrow
        Assert-ArchiveLine $reviewPriorText $stepText
    }
    if ($final.Corporate -ne .08200d) { throw 'R1 corporate revenue does not reconcile.' }

    $reviewProbabilityTotal += $case.Probability
    $reviewWeighted += $case.Probability*$final.Value
    $reviewPrintedWeighted += $case.Probability*(Get-RoundedValue $final.Value)
    $reviewLegacyImpact += $case.Probability*($final.Value-$moatOnly.Value)

    [pscustomobject]@{ ID=$id; Name=$case.Name; Probability=$case.Probability; FairValue=(Get-RoundedValue $final.Value)
        RawValue=$final.Value; MoatImpact=$case.Probability*($moatOnly.Value-$original.Value)
        P1Revenue=$final.P1Revenue; P1Ebit=$final.P1Ebit; P1Cash=$final.P1Cash; Reinvestment=$final.Reinvestment
        ExplicitPV=$final.PV; Terminal=$final.Terminal; TerminalPV=$final.TerminalPV; EarlyCapex=$final.EarlyCapex }
}

[decimal]$recoveryAssets = $opening.Cash-$opening.TrappedCash+$opening.Receivables*$recovery.Receivables+
    $opening.Inventory*$recovery.Inventory+$reviewFixed*$recovery.Fixed+$opening.Investments*$recovery.Investments
[decimal]$recoveryClaims = $reviewDebt+$opening.FinancingHedges+$opening.Payables+$opening.Accruals+$opening.TaxPayable+
    $opening.OperatingLease*$recovery.LeaseClaims+($opening.OtherLiabilities-$opening.FinancingHedges)*$recovery.OtherClaims+$recovery.Costs
[decimal]$failureRaw = ($recoveryAssets-$recoveryClaims)/(Get-Accumulation $reviewDiscount $recovery.Year)/$reviewShares
[decimal]$failureValue = [math]::Max($failureRaw,0d)
$reviewRows += [pscustomobject]@{ ID='F'; Name='Financial Restructuring'; Probability=$recovery.Probability
    FairValue=(Get-RoundedValue $failureValue); RawValue=$failureRaw }
$reviewWeighted += $recovery.Probability*$failureValue
$reviewPrintedWeighted += $recovery.Probability*(Get-RoundedValue $failureValue)
Assert-ArchiveLine $reviewPriorText '| F | Financial Restructuring | 0.01 | $0.00 |'
Assert-ArchiveLine $reviewCompareText '| F | Financial Restructuring | 0.01 | $0.00 |'
foreach ($row in $reviewRows[0..4]) {
    '{0}: P1 revenue/EBIT/owner cash {1:F6}/{2:F6}/{3:F6}; P11 reinvestment {4:F6}; explicit PV {5:F6}; terminal {6:F6}; terminal PV {7:F6}; value {8:F9}; P1-P4 capex {9:F6}.' -f
        $row.ID,$row.P1Revenue,$row.P1Ebit,$row.P1Cash,$row.Reinvestment,$row.ExplicitPV,$row.Terminal,$row.TerminalPV,$row.RawValue,$row.EarlyCapex
}

foreach ($finding in 'C1','C2') {
    $subset = $reviewRows[0..4]
    $scope = 'A'+[char]0x2013+'E'
    if ($finding -eq 'C2') { $subset = $reviewRows[0,3]; $scope = 'A, D' }
    $p = ($subset | ForEach-Object { '{0:F2}' -f $_.Probability }) -join ' / '
    $v = ($subset | ForEach-Object { '${0:F2}' -f $_.FairValue }) -join ' / '
    Assert-ArchiveLine $reviewCompareText ('| {0} | {1} | {2} {4} same | {3} {4} same |' -f $finding,$scope,$p,$v,$reviewArrow)
}

if ([math]::Abs($reviewProbabilityTotal-1d) -gt .000000001d) { throw 'Probabilities do not sum to one.' }
if ((Get-RoundedValue $reviewWeighted) -ne (Get-RoundedValue $reviewPrintedWeighted)) { throw 'Printed table and unrounded values disagree.' }
$reviewIds = [System.Collections.Generic.HashSet[string]]::new()
foreach ($row in $reviewRows) {
    $step = .01d
    if ($row.Probability -ge .10d) { $step = .05d }
    if ($row.Probability -le 0d -or $row.Probability % $step -ne 0d -or $row.FairValue -lt 0d -or
        -not $reviewIds.Add($row.ID) -or [string]::IsNullOrWhiteSpace($row.Name)) { throw 'Invalid outcome row.' }
}

$reviewJsonLines = for ($j=0; $j -lt $reviewRows.Count; $j++) {
    $row = $reviewRows[$j]
    $fields = '"name": "{0}", "probability": {1:F2}, "fair_value": {2:F2}' -f $row.Name,$row.Probability,$row.FairValue
    '  {'+$fields+'}'
}
$reviewJson = "[`n"+($reviewJsonLines -join ",`n")+"`n]"
$reviewParsed = ConvertFrom-Json -InputObject $reviewJson
if ($reviewParsed.Count -ne $reviewRows.Count -or $reviewParsed -isnot [array] -or
    -not $reviewJson.StartsWith('[') -or -not $reviewJson.EndsWith(']')) { throw 'JSON must contain only the outcome array.' }
[decimal]$reviewJsonWeighted = 0d
for ($j=0; $j -lt $reviewRows.Count; $j++) {
    $row = $reviewRows[$j]
    $parsed = $reviewParsed[$j]
    if (($parsed.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $parsed.name -cne $row.Name -or [decimal]$parsed.probability -ne $row.Probability -or
        [decimal]$parsed.fair_value -ne $row.FairValue) { throw 'JSON does not match the printed table.' }
    $reviewJsonWeighted += [decimal]$parsed.probability*[decimal]$parsed.fair_value
}
if ($reviewJsonWeighted -ne $reviewPrintedWeighted) { throw 'JSON arithmetic disagrees with the table.' }

'R2 and R3 weighted effects {0:F9}, {1:F9}; R4 {2:F9}.' -f $reviewRows[1].MoatImpact,$reviewRows[2].MoatImpact,$reviewLegacyImpact
'F: assets {0:F6}, claims {1:F6}, raw value {2:F6}; recovery {3:F2}.' -f $recoveryAssets,$recoveryClaims,$failureRaw,$failureValue
'Probabilities {0:F9}; raw weighted value {1:F9}; printed and JSON weighted value {2:F9}.' -f
    $reviewProbabilityTotal,$reviewWeighted,$reviewPrintedWeighted
$reviewJson
