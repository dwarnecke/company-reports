# Review of VEEV. USD millions, millions of shares, USD per share and decimal rates.
$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-11-30'
$treasuryYield = [decimal]0.0493
$equityRiskPremium = [decimal]0.0441
$protectedReturn = [decimal]0.18
$outstandingShares = [decimal]161.908850
$incrementalDilution = [decimal]2.713
$financingDebt = [decimal]0
$failureRecovery = [decimal]0
# Filed figures and disclosed guidance. Product order is Commercial subscription,
# Development subscription, Commercial services and Development services.
$h1Product = [decimal[]]@(685.255,811.684,117.315,196.657)
$q2Product = [decimal[]]@(347.389,419.375,59.742,101.457)
$annualRevenueGuide = [decimal[]]@(3682,3687)
$annualSubscriptionGuide = [decimal[]]@(1405,1675)
$q3Revenue = [decimal]935
$q3Subscription = [decimal]782
$originalQ4Subscription = [decimal]795
$fy26 = @{Sales=[decimal]3195.311; EBIT=[decimal]916.369; SBC=[decimal]472.703; DA=[decimal]37.972; CFO=[decimal]1415.225; Capex=[decimal]29.131; AdjustedCFO=[decimal]1389.952}
$h1 = @{Sales=[decimal]1810.911; EBIT=[decimal]548.130; SBC=[decimal]256.062; DA=[decimal]22.458; Capex=[decimal]9.773; AdjustedCFO=[decimal]1366.649}
$priorH1 = @{Sales=[decimal]1548.124; EBIT=[decimal]429.640; SBC=[decimal]234.176; DA=[decimal]19.948; Capex=[decimal]12.213}
$priorQ3Revenue = [decimal]811.236
$priorNineMonthsRevenue = [decimal]2359.360
$priorQ3CFO = [decimal]192.787
$priorNineMonthsCFO = [decimal]1308.378
$priorQ3AdjustedCFO = [decimal]185.095
$priorNineMonthsAdjustedCFO = [decimal]1285.076
$priorNineMonthsCapex = [decimal]22.102
$cfoGuidance = [decimal]1600
$julyCash = [decimal]1812.012
$julySecurities = [decimal]5430.935
$julyEquity = [decimal]7431.449
$foreignCashReserve = [decimal]102
$h1ShareRepurchases = [decimal]472.673
$h1SharesWithheld = [decimal]66.304
$h1EquityProceeds = [decimal]17.143
# October and January net operating working capital before minimum cash.
$octNetWorking = ([decimal]314.227 + [decimal]57.549 + [decimal]102.777) -
    ([decimal]32.671 + [decimal]41.485 + [decimal]31.707) - [decimal]822.466
$janNetWorking = ([decimal]1259.737 + [decimal]50.609 + [decimal]126.470) -
    ([decimal]37.644 + [decimal]45.857 + [decimal]45.885) - [decimal]1488.819
$cashTaxCredits = [decimal[]]@(12,10,8,6,4,0,0,0,0,0)
$taxRates = [decimal[]]@(0.24,0.24,0.2425,0.245,0.245,0.245,0.245,0.245,0.245,0.245)

function Discount-Divisor([decimal] $Rate, [int] $Years) {
    $divisor = [decimal]1
    for ($year = 1; $year -le $Years; $year++) { $divisor *= 1 + $Rate }
    return $divisor
}

function Write-ReviewRow([object[]] $Fields) {
    ($Fields | ForEach-Object { if ($_ -is [decimal]) { '{0:0.000000}' -f $_ } else { $_ } }) -join '|'
}

if ((Discount-Divisor ([decimal]0.10) 2) -ne [decimal]1.21 -or ([decimal]121 / (Discount-Divisor ([decimal]0.10) 2)) -ne 100) {
    throw 'Known-input decimal discount check failed.'
}

# Load only scenario driver declarations. Valuation code and results are excluded.
$driverScript = Get-Content -LiteralPath (Join-Path $PSScriptRoot '04-refute-dcf.ps1') -Raw
$driverDeclarations = $driverScript -split '(?m)^\$ErrorActionPreference\s*=', 2
if ($driverDeclarations.Count -ne 2) { throw 'Scenario declarations could not be located.' }
. ([scriptblock]::Create($driverDeclarations[0]))

$rate = $treasuryYield + $equityRiskPremium
$shares = $outstandingShares + $incrementalDilution
$annualRevenue = ($annualRevenueGuide[0] + $annualRevenueGuide[1]) / 2
$ttm = @{}
foreach ($key in @('Sales','EBIT','SBC','DA')) { $ttm[$key] = $fy26[$key] + $h1[$key] - $priorH1[$key] }
$minimumCash = ($ttm.Sales - $ttm.EBIT - $ttm.SBC - $ttm.DA) / 12
$financialAssets = $julyCash + $julySecurities
$investedCapital = $julyEquity + $financingDebt - $financialAssets + $minimumCash
$debtShare = $financingDebt / $investedCapital
$cashRevenueRatio = $minimumCash / $annualRevenue
$openingWorking = $minimumCash + ($octNetWorking * 2 + $janNetWorking) * $annualRevenue / (3 * $fy26.Sales)
$q4Revenue = $annualRevenue - $h1.Sales - $q3Revenue
$q3RevenueRatio = $q3Revenue / $priorQ3Revenue
$q4RevenueRatio = $q4Revenue / ($fy26.Sales - $priorNineMonthsRevenue)
$originalStubCFO = $priorQ3CFO * $q3RevenueRatio + ($fy26.CFO - $priorNineMonthsCFO) * $q4RevenueRatio / 3
$stubCapex = ($priorNineMonthsCapex - $priorH1.Capex) * $q3RevenueRatio + ($fy26.Capex - $priorNineMonthsCapex) * $q4RevenueRatio / 3
$stubEquityUse = ($h1ShareRepurchases + $h1SharesWithheld - $h1EquityProceeds) * 4 / 6
$h2CFORemaining = $cfoGuidance - $h1.AdjustedCFO
$q3SeasonalCFO = $priorQ3AdjustedCFO * $q3RevenueRatio
$q4SeasonalCFO = ($fy26.AdjustedCFO - $priorNineMonthsAdjustedCFO) * $q4RevenueRatio
$stubShare = ($q3SeasonalCFO + $q4SeasonalCFO / 3) / ($q3SeasonalCFO + $q4SeasonalCFO)
$correctedStubCFO = $h2CFORemaining * $stubShare
$startingExcess = $financialAssets - $minimumCash - $foreignCashReserve - $stubCapex - $stubEquityUse
$startingExcessOriginal = $startingExcess + $originalStubCFO
$startingExcessCorrected = $startingExcess + $correctedStubCFO

function Get-FiscalStub([bool] $UseGuidedMix) {
    $commercialSubMix = $q2Product[0] / ($q2Product[0] + $q2Product[1])
    $commercialServiceMix = $q2Product[2] / ($q2Product[2] + $q2Product[3])
    $q3CommercialSub = $q3Subscription * $commercialSubMix
    $q3CommercialService = ($q3Revenue - $q3Subscription) * $commercialServiceMix
    $q3 = @($q3CommercialSub,($q3Subscription-$q3CommercialSub),$q3CommercialService,($q3Revenue-$q3Subscription-$q3CommercialService))
    if ($UseGuidedMix) {
        $q4Sub = $annualSubscriptionGuide[0] + $annualSubscriptionGuide[1] - $h1Product[0] - $h1Product[1] - $q3Subscription
        $q4CommercialSub = $annualSubscriptionGuide[0] - $h1Product[0] - $q3CommercialSub
    } else {
        $q4Sub = $originalQ4Subscription
        $q4CommercialSub = $q4Sub * $commercialSubMix
    }
    $q4CommercialService = ($q4Revenue - $q4Sub) * $commercialServiceMix
    $q4 = @($q4CommercialSub,($q4Sub-$q4CommercialSub),$q4CommercialService,($q4Revenue-$q4Sub-$q4CommercialService))
    $fiscal = [decimal[]]@(for ($i = 0; $i -lt 4; $i++) { $h1Product[$i] + $q3[$i] + $q4[$i] })
    if ([math]::Abs($fiscal[0] + $fiscal[1] + $fiscal[2] + $fiscal[3] - $annualRevenue) -gt [decimal]0.000000001) {
        throw 'Fiscal stub failed to reconcile to annual revenue.'
    }
    return @{Q4=$q4; Fiscal=$fiscal}
}

function Rate-At([object[]] $Knots, [int] $Period) {
    $right = 1
    while ($Period -gt $years[$right]) { $right++ }
    $left = $right - 1
    $elapsed = [decimal]($Period - $years[$left]) / ($years[$right] - $years[$left])
    return ([decimal]$Knots[$left] + ([decimal]$Knots[$right] - [decimal]$Knots[$left]) * $elapsed) / 100
}

function Rebuild-CashFlows([hashtable] $Case, [hashtable] $Stub, [decimal] $Excess) {
    $revenueDrivers = @('CS','DS','CV','DV')
    $capitalReturn = if ($Case.Moat) { $protectedReturn } else { $rate }
    $product = [decimal[]]$Stub.Fiscal.Clone()
    $openingWC = $openingWorking
    $presentValue = [decimal]0
    $df = [decimal]1
    $rows = @(for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        $periodEnd = $valuationDate.AddYears($period)
        $df *= 1 + $rate
        for ($segment = 0; $segment -lt 4; $segment++) {
            $product[$segment] *= 1 + [decimal]$Case.Growth[$revenueDrivers[$segment]][$i] / 100
            if ($period -eq 1) { $product[$segment] = (5 * $product[$segment] + 4 * $Stub.Q4[$segment]) / 6 }
        }
        $subscriptions = $product[0] + $product[1]
        $services = $product[2] + $product[3]
        $newRevenue = if ($Case.ContainsKey('Units')) { [decimal]$Case.Units[$i] * $Case.UnitFee } else { [decimal]0 }
        $sales = $subscriptions + $services + $newRevenue
        $ebit = $subscriptions * (Rate-At $Case.SG $period) + $services * (Rate-At $Case.VG $period) + $newRevenue * (Rate-At $Case.NG $period)
        foreach ($cost in @('RD','SM','GA')) { $ebit -= $sales * (Rate-At $Case[$cost] $period) }
        $nopat = $ebit * (1 - $taxRates[$i])
        $wcRate = $cashRevenueRatio + (Rate-At $Case.CA $period) - (Rate-At $Case.CL $period)
        $closingWC = $wcRate * $sales
        $wcUse = $closingWC - $openingWC
        $netFixedUse = $sales * ((Rate-At $Case.CX $period) - (Rate-At $Case.DA $period))
        $otherUse = $sales * (Rate-At $Case.OR $period)
        if ($period -gt 5) {
            $wcBenchmark = if ($period -eq 10) { $wcUse } else { $closingWC * $Case.G / (1 + $Case.G) }
            $capitalGap = $nopat * $Case.G / $capitalReturn - $netFixedUse - $otherUse - $wcBenchmark
            $otherUse += [math]::Max([decimal]0,$capitalGap) * ($period - 5) / 5
        }
        $investment = $netFixedUse + $wcUse + $otherUse
        $owner = $nopat + $cashTaxCredits[$i] - (1 - $debtShare) * $investment
        $presentValue += $owner / $df
        $openingWC = $closingWC
        [pscustomobject]@{ End=$periodEnd; Sales=$sales; EBIT=$ebit; NOPAT=$nopat; Owner=$owner; PV=($owner/$df) }
    })
    $terminalNOPAT = $rows[-1].NOPAT * (1 + $Case.G)
    $terminalInvestment = $terminalNOPAT * $Case.G / $capitalReturn
    $terminalCash = $terminalNOPAT - (1 - $debtShare) * $terminalInvestment
    $terminalValue = $terminalCash / ($rate - $Case.G)
    $price = [math]::Max([decimal]0,($presentValue + $terminalValue / $df + $Excess) / $shares)
    return @{ Price=$price; Rows=$rows; PV1to10=$presentValue; TerminalInvestment=$terminalInvestment;
        TerminalCash=$terminalCash; TerminalValue=$terminalValue; PVTerminal=($terminalValue/$df) }
}

$originalStub = Get-FiscalStub $false
$correctedStub = Get-FiscalStub $true
Write-ReviewRow @('Constants',$valuationDate.ToString('yyyy-MM-dd'),$rate,$shares,$investedCapital,$debtShare,$minimumCash,(Discount-Divisor $rate 10))
Write-ReviewRow @('R1',($originalStub.Fiscal[2]+$originalStub.Fiscal[3]),($correctedStub.Fiscal[2]+$correctedStub.Fiscal[3]),$q4Revenue,
    ($correctedStub.Q4[0]+$correctedStub.Q4[1]),($correctedStub.Q4[2]+$correctedStub.Q4[3]))
Write-ReviewRow @('R2',$h2CFORemaining,$q3SeasonalCFO,$q4SeasonalCFO,$stubShare,$originalStubCFO,$correctedStubCFO,$startingExcessOriginal,$startingExcessCorrected)
$values = @{}
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $published = Rebuild-CashFlows $case $originalStub $startingExcessOriginal
    $r1 = Rebuild-CashFlows $case $correctedStub $startingExcessOriginal
    $r2 = Rebuild-CashFlows $case $correctedStub $startingExcessCorrected
    $values[$id] = @{Published=$published.Price; R1=$r1.Price; R2=$r2.Price}
    Write-ReviewRow @('Valuation',$id,$published.Price,$r1.Price,$r2.Price,$r2.PV1to10,$r2.TerminalInvestment,$r2.TerminalCash,$r2.TerminalValue,$r2.PVTerminal)
    foreach ($row in $r2.Rows) { Write-ReviewRow @('Annual',$id,$row.End.ToString('yyyy-MM-dd'),$row.Sales,$row.EBIT,$row.Owner,$row.PV) }
}
$values.F = @{Published=$failureRecovery; R1=$failureRecovery; R2=$failureRecovery}

function Get-TableRows([string[]] $Lines) {
    $rows = [ordered]@{}
    foreach ($line in $Lines) {
        if ($line -match '^\|\s*(?<Id>[A-F])\s*\|\s*(?<Name>[^|]+?)\s*\|\s*(?<P>\d\.\d+)\s*\|\s*\$(?<Price>\d+\.\d{2})\s*\|') {
            $id = $Matches.Id
            if ($rows.Contains($id)) { throw "Duplicate outcome table ID $id." }
            $rows.Add($id,@{Id=$id; Name=$Matches.Name; P=[decimal]$Matches.P; Price=[decimal]$Matches.Price})
        }
    }
    return $rows
}

$refuteText = Get-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md')
$compareText = Get-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '..\05-compare.md')
$refuteTable = Get-TableRows $refuteText
$compareTable = Get-TableRows $compareText
$weighTable = @{}
foreach ($line in (& (Join-Path $PSScriptRoot '02-weigh-probabilities.ps1'))) {
    if ($line -match '^(?<Id>[A-F]) (?<Name>.*?)\s+(?<P>\d\.\d+)$') {
        $weighTable[$Matches.Id] = @{Name=$Matches.Name; P=[decimal]$Matches.P}
    }
}
if ($compareTable.Count -ne 6 -or $refuteTable.Count -ne 6 -or $weighTable.Count -ne 6) {
    throw 'An outcome table is missing one or more outcomes.'
}

$stageMap = @{R1=@('Published','R1'); R2=@('R1','R2'); C7=@('R2','R2')}
$changesSeen = @{}
$changePattern = '^\|\s*(?<Finding>R1|R2|C7)\s*\|\s*(?<Id>[A-F])\s*\|\s*(?<PBefore>\d\.\d+)\s+[^\d|]+\s+(?<PAfter>\d\.\d+)\s*\|\s*\$(?<VBefore>\d+\.\d{2})\s+[^\d|]+\s+\$(?<VAfter>\d+\.\d{2})\s*\|'
foreach ($line in ($refuteText + $compareText)) {
    if ($line -match $changePattern) {
        $id = $Matches.Id
        $finding = $Matches.Finding
        $stages = $stageMap[$finding]
        $changeKey = "$finding-$id"
        if ($changesSeen.ContainsKey($changeKey) -or
            [decimal]$Matches.PBefore -ne $weighTable[$id].P -or [decimal]$Matches.PAfter -ne $weighTable[$id].P -or
            [decimal]$Matches.VBefore -ne [math]::Round($values[$id][$stages[0]],2) -or
            [decimal]$Matches.VAfter -ne [math]::Round($values[$id][$stages[1]],2)) {
            throw "Change log mismatch for $changeKey."
        }
        $changesSeen[$changeKey] = $true
    }
}

$probabilitySum = [decimal]0
$weightedPublished = [decimal]0
$weightedAfterR1 = [decimal]0
$weightedAfterR2 = [decimal]0
$weightedPrinted = [decimal]0
$jsonRows = @(foreach ($row in $compareTable.Values) {
    $id = $row.Id
    $p = $row.P
    if ($p -le 0 -or $p -ge 1 -or $p % [decimal]0.01 -ne 0 -or ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0)) {
        throw "Invalid probability increment for $id."
    }
    if ($row.Name -cne $refuteTable[$id].Name -or $row.Name -cne $weighTable[$id].Name -or
        $p -ne $refuteTable[$id].P -or $p -ne $weighTable[$id].P -or
        $row.Price -ne $refuteTable[$id].Price -or $row.Price -ne [math]::Round($values[$id].R2,2)) {
        throw "Final table mismatch for $id."
    }
    if ($id -ne 'F' -and (-not $changesSeen.ContainsKey("R1-$id") -or -not $changesSeen.ContainsKey("R2-$id"))) {
        throw "Missing Refute change for $id."
    }
    $probabilitySum += $p
    $weightedPublished += $p * $values[$id].Published
    $weightedAfterR1 += $p * $values[$id].R1
    $weightedAfterR2 += $p * $values[$id].R2
    $weightedPrinted += $p * $row.Price
    $jsonName = ConvertTo-Json -InputObject $row.Name -Compress
    $invariant = [cultureinfo]::InvariantCulture
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $jsonName,$p.ToString('0.00',$invariant),$row.Price.ToString('0.00',$invariant)
})
if ($changesSeen.Count -ne 11 -or -not $changesSeen.ContainsKey('C7-A') -or
    [math]::Abs($probabilitySum - 1) -gt [decimal]0.000000001 -or
    [math]::Round($weightedPrinted,2) -ne [math]::Round($weightedAfterR2,2)) {
    throw 'The change log, probabilities, or displayed weighted value did not reconcile.'
}
Write-ReviewRow @('Weighted effects','R1',($weightedAfterR1-$weightedPublished),'R2',($weightedAfterR2-$weightedAfterR1),'R3',[decimal]0,'C7',[decimal]0)
Write-ReviewRow @('Reconciliation',$probabilitySum,$weightedPublished,$weightedAfterR1,$weightedAfterR2,$weightedPrinted,$changesSeen.Count)

$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
$jsonTable = @($compareTable.Values)
if ($parsed.Count -ne $jsonTable.Count) { throw 'JSON array has the wrong number of outcomes.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $item = $parsed[$i]
    $row = $jsonTable[$i]
    if (($item.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $item.name -cne $row.Name -or [decimal]$item.probability -ne $row.P -or [decimal]$item.fair_value -ne $row.Price) {
        throw "JSON differs from table on row $($i + 1)."
    }
}
Write-Output $json
