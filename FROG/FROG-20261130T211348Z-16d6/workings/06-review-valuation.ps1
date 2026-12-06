$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Load the filed inputs and forecast drivers only. The audit's forecast and
# valuation functions and outputs are outside the imported section.
$inputPath = Join-Path $PSScriptRoot '04-refute-audit.ps1'
$inputText = Get-Content -LiteralPath $inputPath -Raw -Encoding UTF8
$driverSection = $inputText -split '(?m)^function Total\(', 2
if ($driverSection.Count -ne 2) { throw 'Cannot locate the driver section' }
. ([scriptblock]::Create($driverSection[0]))

$culture = [System.Globalization.CultureInfo]::InvariantCulture
$midpoint = [MidpointRounding]::AwayFromZero
[decimal]$tolerance = '0.000000001'
$comparePath = Join-Path $PSScriptRoot '../05-compare.md'
$refutePath = Join-Path $PSScriptRoot '../04-refute.md'
[decimal]$septProperty = 9.947
[decimal]$septIntangibles = 27.541
[decimal]$septGoodwill = 371.512
[decimal]$septLease = -2.723
[decimal]$publishedR1Impact = -0.02036
[decimal]$publishedR2Impact = 0.46777

function Sum-Decimal([decimal[]]$Numbers) {
    [decimal]$sum = 0
    foreach ($number in $Numbers) { $sum += $number }
    $sum
}

function Present-ValueFactors([decimal]$Rate, [int]$Years) {
    [decimal]$oneYear = 1/(1+$Rate)
    $factors = [decimal[]]::new($Years+1)
    $factors[0] = 1
    for ($year = 1; $year -le $Years; $year++) { $factors[$year] = $factors[$year-1]*$oneYear }
    ,$factors
}

function Round-Share([decimal]$Value) { [decimal]::Round($Value,2,$midpoint) }
function Assert-Near([decimal]$Actual, [decimal]$Expected, [decimal]$Within, [string]$Label) {
    if ([math]::Abs($Actual-$Expected) -gt $Within) { throw "$Label differs: $Actual vs $Expected" }
}

$known = Present-ValueFactors ([decimal]0.10) 2
Assert-Near (121*$known[2]) 100 $tolerance 'Known discount check'

$baseHistory = [ordered]@{}
foreach ($line in $statement.Keys) {
    $values = $statement[$line]
    $baseHistory[$line] = $values[0]+$values[1]-$values[2]
}
$baseHistory.WorkingCapital = (Sum-Decimal $oldBalances)-(Sum-Decimal $annualBalances)-(Sum-Decimal $newBalances)
$fiscal2026 = $statement.Revenue[1]+$q4Sales
$cloud2026 = (Sum-Decimal @(78.9,87.5,101.5))+$q4Cloud
$septNonCash = Sum-Decimal @(136.951,41.803,80.823,-15.478,-98.590,-422.626)
$endNonCash = $fiscal2026 * (Sum-Decimal @(0.220,0.060,0.128,-0.025,-0.150,-0.670))
$operatingCash = $opCashShare*($baseHistory.Revenue+($fiscal2026-$baseHistory.Revenue)*$novCut)
$startWc = $septNonCash + ($endNonCash-$septNonCash)*$novCut + $operatingCash
$startProperty = $septProperty+($q4PhysicalCapex-$q4TangibleDep)*$novCut
$startIntangibles = $septIntangibles-$initialIntAmort[0]*$novCut
$startCapital = Sum-Decimal @($startWc,$startProperty,$startIntangibles,$septGoodwill,$septLease)
$septCapital = $septNonCash+$baseHistory.Revenue*$opCashShare+$septProperty+$septIntangibles+$septGoodwill+$septLease
$debtShare = $fundedDebt/$septCapital
if ($debtShare -ne 0) { throw 'Review uses the recorded zero financing-debt balance' }
$novemberCash = ($q4NoSBC+$q4Interest-$q4PaidTax+$q4TangibleDep-$q4PhysicalCapex+$septNonCash-$endNonCash)*$novCut
$availableAssets = $latestCash+$novemberCash-$operatingCash-$cashRestrictionProxy+$options*$strike
$reviewShares = $basic+$options+[decimal]'8.050150'+[decimal]'0.251452'
$reviewEbitQ4 = $q4NoSBC-$q4SBC-$initialIntAmort[0]
$q4Gross = $q4CoreGross*$q4Sales
$q4ResearchExpense = $q4RD*$q4Sales-$q4RnDGrant
$q4SellingExpense = $q4Selling*$q4Sales
$q4Administration = $q4Gross-$q4ResearchExpense-$q4SellingExpense-($q4NoSBC-$q4SBC)
$preferentialMix = $ordinaryIsrael-($ordinaryIsrael-$preferredIsrael)*$preferredShare
$jurisdictionFloor = [math]::Max($preferentialMix,$topUpIsrael)
$discount = Present-ValueFactors $riskRate 60

function Rate-ForYear($PastRevenues, [bool]$ApplyTax) {
    if (!$ApplyTax) { return $ordinaryIsrael }
    $qualifying = @($PastRevenues | Select-Object -Last 4 | Where-Object { $_ -ge $revenueThreshold }).Count
    if ($qualifying -ge 2) { return $jurisdictionFloor }
    $preferentialMix
}

function Assess-Tax([decimal]$Sales, [decimal]$Ebit, [decimal]$ForeignFloor, [decimal]$IsraelRate,
                    [decimal]$StateLosses, [decimal]$IsraelLosses) {
    $foreignTaxable = [math]::Max($Sales*$ForeignFloor,$Ebit*[decimal]0.70)
    $israelTaxable = [math]::Max([decimal]0,$Ebit-$foreignTaxable)
    $stateUsed = [math]::Min($StateLosses,$foreignTaxable*[decimal]0.25)
    $israelUsed = [math]::Min($IsraelLosses,$israelTaxable)
    [pscustomobject]@{
        Cash = $foreignTaxable*[decimal]0.21+($foreignTaxable-$stateUsed)*[decimal]0.03+($israelTaxable-$israelUsed)*$IsraelRate
        State = $StateLosses-$stateUsed; Israel = $IsraelLosses-$israelUsed
    }
}

function Rebuild-Standalone($Driver, [bool]$ApplyTax) {
    [decimal]$matureTax = $ordinaryIsrael
    if ($ApplyTax) { $matureTax = $jurisdictionFloor }
    [decimal]$newCapitalReturn = $Driver.MoatReturn
    if ($newCapitalReturn -eq 0) { $newCapitalReturn = $riskRate }
    $reinvestmentRatio = $Driver.G/$newCapitalReturn
    $fiscalHistory = [System.Collections.Generic.List[decimal]]::new()
    $fiscalHistory.AddRange([decimal[]]@(349.886,428.488,531.840,$fiscal2026))
    $cloudSales = $cloud2026
    $otherSales = $fiscal2026-$cloud2026
    $wc = $startWc
    $property = $startProperty
    $intangibles = $startIntangibles
    $goodwill = $septGoodwill
    $lease = $septLease
    $bookEquity = $startCapital
    $usLosses = $stateNOL0
    $localLosses = $israelNOL0
    [decimal]$capitalizedDevelopment = 0
    [decimal]$ownerPv = 0
    $history = [System.Collections.Generic.List[object]]::new()
    $legacyAmort = [decimal[]]@(
        ($initialIntAmort[0]/3+$initialIntAmort[1]*11/12),
        (($initialIntAmort[1]+11*$initialIntAmort[2])/12),
        (($initialIntAmort[2]+11*$initialIntAmort[3])/12),
        ($initialIntAmort[3]/12),0,0,0,0,0,0
    )

    for ($n = 0; $n -lt 10; $n++) {
        $year = $n+1
        $cloudSales *= 1+$Driver.CloudExisting[$n]+$Driver.CloudNew[$n]
        $otherSales *= 1+$Driver.SelfExisting[$n]+$Driver.SelfNew[$n]
        $fiscalSales = $cloudSales+$otherSales
        [decimal]$priorQuarterWeight = 0
        [decimal]$forecastWeight = 1
        [decimal]$paymentExpense = 0
        if ($year -eq 1) {
            $priorQuarterWeight = 1/[decimal]3
            $forecastWeight = 1-$dec27Weight
            $paymentExpense = $p1LegacyPaymentExpense
            $cloudSales = $cloudSales*$forecastWeight+$q4Cloud*$priorQuarterWeight
            $otherSales = $otherSales*$forecastWeight+($q4Sales-$q4Cloud)*$priorQuarterWeight
        }
        $sales = $cloudSales+$otherSales
        $carriedSales = $fiscalSales*$forecastWeight
        $additionalIntangibles = $sales*$Driver.Acq[$n]
        $intAmort = $legacyAmort[$n]
        for ($q = [math]::Max(0,$n-5); $q -lt $n; $q++) {
            $intAmort += $history[$q].Acquisition*$acquiredTechShare/[decimal]5
        }
        $intAmort = [math]::Min($intAmort,$intangibles)
        $physicalDep = $carriedSales*$Driver.Dep[$n]+$q4TangibleDep*$priorQuarterWeight
        $depreciationAndAmort = $physicalDep+$intAmort
        $grossProfit = $carriedSales*$Driver.Gross[$n]+$q4Gross*$priorQuarterWeight-$intAmort*$cogsAmortShare
        $research = $carriedSales*($Driver.RD[$n]-$grants[$n])+$q4ResearchExpense*$priorQuarterWeight+$paymentExpense
        $selling = $carriedSales*$Driver.SM[$n]+$q4SellingExpense*$priorQuarterWeight+$intAmort*(1-$cogsAmortShare)
        $administration = $carriedSales*$Driver.GA[$n]+$q4Administration*$priorQuarterWeight
        $ebit = $grossProfit-$research-$selling-$administration
        $intCapitalExpenditure = $carriedSales*$Driver.Capex[$n]+$q4PhysicalCapex*$priorQuarterWeight
        $operatingAssets = $opCashShare+$Driver.AR[$n]+$Driver.OtherA+$Driver.Contract
        $operatingLiabilities = $Driver.AP+$Driver.OtherL+$Driver.Deferred[$n]
        $nextWc = $sales*($operatingAssets-$operatingLiabilities)
        $nextLease = $sales*$foreverRentNetRatio
        $currentRate = Rate-ForYear $fiscalHistory $ApplyTax
        $tax = Assess-Tax $sales $ebit $Driver.ForeignFloor $currentRate $usLosses $localLosses
        $usLosses = $tax.State
        $localLosses = $tax.Israel
        $netIncome = $ebit-$tax.Cash
        $netDeployment = $intCapitalExpenditure-$depreciationAndAmort+($nextWc-$wc)+($nextLease-$lease)+$additionalIntangibles
        [decimal]$growthAsset = 0
        if ($year -gt 7) {
            $steadyProfit = $ebit-(Assess-Tax $sales $ebit $Driver.ForeignFloor $matureTax 0 0).Cash
            $growthAsset = [math]::Max([decimal]0,$steadyProfit*$reinvestmentRatio-$netDeployment)*($year-7)/3
        }
        $ownerCash = $netIncome-$netDeployment-$growthAsset
        $ownerPv += $ownerCash*$discount[$year]
        $property += $intCapitalExpenditure-$physicalDep
        $intangibles += $additionalIntangibles*$acquiredTechShare-$intAmort
        $goodwill += $additionalIntangibles*(1-$acquiredTechShare)
        $capitalizedDevelopment += $growthAsset
        $bookEquity += $netIncome-$ownerCash
        Assert-Near $bookEquity (Sum-Decimal @($nextWc,$property,$intangibles,$goodwill,$capitalizedDevelopment,$nextLease)) $tolerance "$($Driver.Name) P$year balance"
        $wc = $nextWc
        $lease = $nextLease
        $history.Add([pscustomobject]@{
            Revenue=$sales; Fiscal=$fiscalSales; Ebit=$ebit; CashTax=$tax.Cash; OwnerCash=$ownerCash;
            Selling=$selling; Administration=$administration; Acquisition=$additionalIntangibles; Rate=$currentRate
        })
        $fiscalHistory.Add($fiscalSales)
    }

    $end = $history[9]
    [decimal]$sales = $end.Revenue*(1+$Driver.G)
    [decimal]$ebit = $end.Ebit*(1+$Driver.G)
    $nopat11 = $ebit-(Assess-Tax $sales $ebit $Driver.ForeignFloor $matureTax 0 0).Cash
    $terminalInvestment = $nopat11*$reinvestmentRatio
    $continuation = ($nopat11-$terminalInvestment)/($riskRate-$Driver.G)
    [decimal]$taxPv = 0
    for ($year = 11; $year -le 60; $year++) {
        $currentRate = Rate-ForYear $fiscalHistory $ApplyTax
        if ($usLosses -eq 0 -and $localLosses -eq 0 -and $currentRate -eq $matureTax) { break }
        if (2026+$year -gt 2044) { $usLosses = 0 }
        $normalized = Assess-Tax $sales $ebit $Driver.ForeignFloor $matureTax 0 0
        $actual = Assess-Tax $sales $ebit $Driver.ForeignFloor $currentRate $usLosses $localLosses
        $taxPv += ($normalized.Cash-$actual.Cash)*$discount[$year]
        $usLosses = $actual.State
        $localLosses = $actual.Israel
        $fiscalHistory.Add($sales)
        if (!$ApplyTax -and $actual.State -eq 0 -and $actual.Israel -eq 0) { break }
        $sales *= 1+$Driver.G
        $ebit *= 1+$Driver.G
    }
    $value = ($ownerPv+$continuation*$discount[10]+$taxPv+$availableAssets)/$reviewShares
    [pscustomobject]@{
        Value=[math]::Max($value,[decimal]0); Rows=$history; Explicit=$ownerPv; Terminal=$continuation
        TaxPv=$taxPv; Nopat=$nopat11; Investment=$terminalInvestment; ReinvestmentRatio=$reinvestmentRatio
    }
}

function Rebuild-Sale($Anchor, [bool]$ChargeReinvestment) {
    [decimal]$preClose = 0
    [decimal]$buyerBase = $Anchor.Terminal*$discount[10]+$Anchor.TaxPv
    [decimal]$buyerSavings = 0
    [decimal]$buyerInvestment = 0
    [decimal]$afterTaxSaving = 0
    for ($year = 1; $year -le 10; $year++) {
        $row = $Anchor.Rows[$year-1]
        $pv = $discount[$year]
        if ($year -le $closeAt) { $preClose += $row.OwnerCash*$pv; continue }
        $buyerBase += $row.OwnerCash*$pv
        $saving = $row.Selling*$synergySellingRate+$row.Administration*$synergyGnaRate
        $taxWithout = (Assess-Tax $row.Revenue $row.Ebit $outcomes.A.ForeignFloor $row.Rate 0 0).Cash
        $taxWith = (Assess-Tax $row.Revenue ($row.Ebit+$saving) $outcomes.A.ForeignFloor $row.Rate 0 0).Cash
        $afterTaxSaving = $saving+$taxWithout-$taxWith
        if ($year -gt $closeAt+1) { $buyerSavings += $afterTaxSaving*$pv }
        if ($ChargeReinvestment -and $year -gt 7) {
            $buyerInvestment += $afterTaxSaving*$Anchor.ReinvestmentRatio*($year-7)/3*$pv
        }
    }
    $saving11 = $afterTaxSaving*(1+$outcomes.A.G)
    [decimal]$investment11 = 0
    if ($ChargeReinvestment) { $investment11 = $saving11*$Anchor.ReinvestmentRatio }
    $netSavingsPv = $buyerSavings-$buyerInvestment+($saving11-$investment11)/($riskRate-$outcomes.A.G)*$discount[10]
    $purchasePrice = ($buyerBase+$sellerSynergyShare*$netSavingsPv)/$discount[[int]$closeAt]
    $value = ($preClose+$purchasePrice*$discount[[int]$closeAt]+$availableAssets)/$reviewShares
    [pscustomobject]@{
        Value=[math]::Max($value,[decimal]0); Price=$purchasePrice; Savings11=$saving11; Investment11=$investment11;
        InvestmentAtClose=$buyerInvestment/$discount[[int]$closeAt]; PreClose=$preClose
    }
}

$earlier = [ordered]@{}
$reviewed = [ordered]@{}
foreach ($id in @('A','B','C')) {
    $earlier[$id] = Rebuild-Standalone $outcomes[$id] $false
    $reviewed[$id] = Rebuild-Standalone $outcomes[$id] $true
}
$originalSale = Rebuild-Sale $earlier.A $false
$saleAfterR1 = Rebuild-Sale $earlier.A $true
$earlier.D = $originalSale
$reviewed.D = Rebuild-Sale $reviewed.A $true
$distressRaw = ($dRecovery-$seniorClaims)*$discount[[int]$closeAt]/$reviewShares
$reviewed.E = [pscustomobject]@{ Value=[math]::Max($distressRaw,[decimal]0) }
$earlier.E = $reviewed.E

function Read-OutcomeTable([string]$Document) {
    $section = ($Document -split '(?m)^## Outcome table\s*$',2)[1] -split '(?m)^## ',2
    $table = [ordered]@{}
    $pattern = '(?m)^\|\s*(?<id>[A-E])\s*\|\s*(?<name>[^|]+?)\s*\|\s*(?<p>\d\.\d+)\s*\|\s*\$(?<v>\d+\.\d+)\s*\|'
    foreach ($row in [regex]::Matches($section[0],$pattern)) {
        $table.Add($row.Groups['id'].Value,[pscustomobject]@{
            Name=$row.Groups['name'].Value; Probability=[decimal]$row.Groups['p'].Value; Value=[decimal]$row.Groups['v'].Value
        })
    }
    $table
}

$priorReport = Get-Content -LiteralPath $refutePath -Raw -Encoding UTF8
$compareReport = Get-Content -LiteralPath $comparePath -Raw -Encoding UTF8
$refuteTable = Read-OutcomeTable $priorReport
$compareTable = Read-OutcomeTable $compareReport
$previousChanges = @{'R1-D'=@($originalSale.Value,$saleAfterR1.Value)}
foreach ($id in @('A','B','C','D')) {
    $beforeTax = $earlier[$id].Value
    if ($id -eq 'D') { $beforeTax = $saleAfterR1.Value }
    $previousChanges["R2-$id"] = @($beforeTax,$reviewed[$id].Value)
}
$changePattern = '(?m)^\|\s*(R[12])\s*\|\s*([A-D])\s*\|\s*(\d\.\d+)\s*\u2192\s*(\d\.\d+)\s*\|\s*\$(\d+\.\d+)\s*\u2192\s*\$(\d+\.\d+)\s*\|'
foreach ($line in [regex]::Matches($priorReport,$changePattern)) {
    $id = $line.Groups[2].Value
    $entryKey = $line.Groups[1].Value+'-'+$id
    $entry = $previousChanges[$entryKey]
    Assert-Near ([decimal]$line.Groups[3].Value) $weights[$id] $tolerance "$entryKey before weight"
    Assert-Near ([decimal]$line.Groups[4].Value) $weights[$id] $tolerance "$entryKey after weight"
    Assert-Near (Round-Share $entry[0]) ([decimal]$line.Groups[5].Value) 0 "$entryKey before value"
    Assert-Near (Round-Share $entry[1]) ([decimal]$line.Groups[6].Value) 0 "$entryKey after value"
    $previousChanges.Remove($entryKey)
}
if ($previousChanges.Count -ne 0) { throw 'An applied finding is missing from the refute change log' }

$json = [System.Collections.Generic.List[string]]::new()
[decimal]$weightTotal = 0
[decimal]$printedTotal = 0
[decimal]$fullTotal = 0
[decimal]$originalTotal = 0
if ($refuteTable.Count -ne $weights.Count -or $compareTable.Count -ne $weights.Count) { throw 'Incomplete outcome table' }
'ID | model | recomputed refute | published refute | published compare'
foreach ($id in $weights.Keys) {
    $old = $refuteTable[$id]; $current = $compareTable[$id]
    $probability = $weights[$id]
    $stepSize = [decimal]0.05
    if ($probability -lt [decimal]0.10) { $stepSize = [decimal]0.01 }
    if ($probability -le 0 -or $probability % $stepSize -ne 0) { throw "Invalid weight for $id" }
    if ([string]::IsNullOrWhiteSpace($current.Name) -or $current.Name -cne $old.Name) { throw "Outcome name differs for $id" }
    Assert-Near $earlier[$id].Value $published[$id] ([decimal]0.00005) "$id model value"
    Assert-Near $reviewed[$id].Value $old.Value ([decimal]0.00005) "$id refute value"
    $printedValue = Round-Share $reviewed[$id].Value
    Assert-Near $printedValue $current.Value 0 "$id compare value"
    Assert-Near $probability $old.Probability 0 "$id refute weight"
    Assert-Near $probability $current.Probability 0 "$id compare weight"
    $weightTotal += $probability
    $printedTotal += $printedValue*$probability
    $fullTotal += $reviewed[$id].Value*$probability
    $originalTotal += $earlier[$id].Value*$probability
    $nameJson = ConvertTo-Json -InputObject $current.Name -Compress
    $json.Add(('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $nameJson,$probability.ToString('F2',$culture),$printedValue.ToString('F2',$culture)))
    '{0} | {1:F9} | {2:F9} | {3:F4} | {4:F2}' -f $id,$earlier[$id].Value,$reviewed[$id].Value,$old.Value,$current.Value
}
Assert-Near $weightTotal 1 $tolerance 'Probability sum'
Assert-Near (Round-Share $printedTotal) (Round-Share $fullTotal) 0 'Printed and unrounded weighted values'
$totalLine = [regex]::Match($compareReport,'(?m)^\| \*\*Total\*\* \| \*\*Probability-weighted fair value\*\* \| \*\*(?<p>\d\.\d+)\*\* \| \*\*\$(?<v>\d+\.\d{2})\*\* \|')
if (!$totalLine.Success) { throw 'Compare weighted value row is missing' }
Assert-Near ([decimal]$totalLine.Groups['p'].Value) $weightTotal $tolerance 'Compare printed total weight'
Assert-Near ([decimal]$totalLine.Groups['v'].Value) (Round-Share $printedTotal) 0 'Compare printed weighted value'

$rawJson = "[`n"+($json -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $rawJson
if ($parsed.Count -ne $compareTable.Count) { throw 'Incorrect JSON outcome count' }
$i = 0
foreach ($id in $weights.Keys) {
    $row = $parsed[$i]
    $i++
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $row.name -cne $compareTable[$id].Name -or [decimal]$row.probability -ne $compareTable[$id].Probability -or
        [decimal]$row.fair_value -ne $compareTable[$id].Value) { throw "JSON mismatch for $id" }
}

$r1Impact = ($saleAfterR1.Value-$originalSale.Value)*$weights.D
$r2Impact = $fullTotal-$originalTotal-$r1Impact
Assert-Near ([decimal]::Round($r1Impact,5,$midpoint)) $publishedR1Impact 0 'Published R1 effect'
Assert-Near ([decimal]::Round($r2Impact,5,$midpoint)) $publishedR2Impact 0 'Published R2 effect'
'Weighted before {0:F9} | R1 {1:F9} | R2 {2:F9} | updated {3:F9} | from printed {4:F6}' -f $originalTotal,$r1Impact,$r2Impact,$fullTotal,$printedTotal
'TTM revenue {0:F3} | EBIT {1:F3} | net income {2:F3} | D&A {3:F3} | capex {4:F3} | SBC {5:F3} | WC investment {6:F3}' -f $baseHistory.Revenue,$baseHistory.EBIT,$baseHistory.NetIncome,$baseHistory.DepAm,$baseHistory.Capex,$baseHistory.SBC,$baseHistory.WorkingCapital
'r {0:P2} | November excess assets {1:F6} | diluted shares {2:F6} | L {3:F2} | Q4 EBIT {4:F3} | D5 {5:F10} | D10 {6:F10}' -f $riskRate,$availableAssets,$reviewShares,$debtShare,$reviewEbitQ4,$discount[5],$discount[10]
'R2 DTA bound {0:P6} | rate before {1:P2} | rate after {2:P2} | USD threshold {3:F3}' -f ($grossNolDta/$israelNOL0),$preferentialMix,$jurisdictionFloor,$revenueThreshold
foreach ($id in @('A','B','C')) {
    $case = $reviewed[$id]
    '{0} | P1 sales {1:F6} | P1 owner cash {2:F6} | PV explicit {3:F6} | terminal NOPAT {4:F6} | investment {5:F6} | undiscounted TV {6:F6} | PV TV {7:F6} | finite taxes {8:F6}' -f $id,$case.Rows[0].Revenue,$case.Rows[0].OwnerCash,$case.Explicit,$case.Nopat,$case.Investment,$case.Terminal,($case.Terminal*$discount[10]),$case.TaxPv
}
'D consideration before {0:F6} | after R1 {1:F6} | after R2 {2:F6} | PV preclose {3:F6} | combined NOPAT11 {4:F6} | combined investment11 {5:F6} | R1 P8-10 investment PV at close {6:F6} | R1 investment 11 {7:F6}' -f $originalSale.Price,$saleAfterR1.Price,$reviewed.D.Price,$reviewed.D.PreClose,($reviewed.A.Nopat+$reviewed.D.Savings11),($reviewed.A.Investment+$reviewed.D.Investment11),$saleAfterR1.InvestmentAtClose,$saleAfterR1.Investment11
'E unfloored {0:F6}' -f $distressRaw
$rawJson
