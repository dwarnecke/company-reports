$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2.0

# Import only the model's assumptions and driver literals, never a valuation function.
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$publishedInputs = Get-Content -LiteralPath $modelPath -Raw
$definitionEnd = $publishedInputs.IndexOf('$testFactor =')
if ($definitionEnd -lt 0) { throw 'Model input boundary missing.' }
. ([scriptblock]::Create($publishedInputs.Substring(0,$definitionEnd)))

# FY2025, nine months 2026, and nine months 2025, respectively. USD millions.
$filingData = [ordered]@{
    Sales = @(4371,2625,3635); Ebit = @(-287,-490,-137); NetIncome = @(-1300,-553,-204)
    DandA = @(44,24,33); CashCapex = @(12,13,9); CapitalizedSbc = @(4,6,3); ExpensedSbc = @(159,347,54)
}
$expectedNames = [ordered]@{A='Disciplined Resale'; B='Underwriting Advantage'; C='Fee Pivot';
    D='Financial Restructuring'; E='Solvent Runoff'}
$comparisonValues = [ordered]@{A=[decimal]0; B=[decimal]3.0788; C=[decimal]0; D=[decimal]0; E=[decimal]0.1994}
$expectedWeighted = @(0.522626,0.490094,0.471784,0.471784)
$expectedRefuteEffects = @(-0.032532,-0.018310,0)
$refuteSensitivityRaw = @{
    A=@(-0.0476,-0.1810,-0.2210,0.3083)
    B=@(3.7610,2.5691,2.8237,4.0819)
    C=@(-0.6783,-0.7139,-0.7250,-0.8876)
}
$terminalYears = 620

function Confirm-Near([decimal]$actual,[decimal]$expected,[decimal]$tolerance,[string]$check) {
    if ([math]::Abs($actual-$expected) -gt $tolerance) { throw "$check expected $expected, calculated $actual" }
}

function Read-MdAmounts([string[]]$lines,[string]$id) {
    $pattern = '^\| '+$id+' \| ([^|]+) \| (0\.\d+) \| \$(\d+\.\d+) \|$'
    $hits = @($lines | Select-String -Pattern $pattern)
    if ($hits.Count -ne 1) { throw "Could not identify outcome row $id." }
    return @($hits[0].Matches[0].Groups[1].Value,[decimal]$hits[0].Matches[0].Groups[2].Value,
        [decimal]$hits[0].Matches[0].Groups[3].Value)
}

$unitFactor = ([decimal]1.10)*([decimal]1.10)
Confirm-Near (121/$unitFactor) 100 0 'Known two-year discount calculation'
$ttm = [ordered]@{}
foreach ($metric in $filingData.Keys) {
    $filed = $filingData[$metric]
    $ttm[$metric] = [decimal]$filed[0]+$filed[1]-$filed[2]
}
$capitalizedRatio = $ttm.CapitalizedSbc/$ttm.CashCapex
$ttm | Out-String

$elapsedQuarterFraction = [decimal]2/3
$openingCorporate = $corporateFace
$houseDecemberMargin = $q4.HomeRevenue*$q4.HomeGrossMargin+$q4.FeeRevenue*$q4.FeeGrossMargin
$q4CoreOperating = $houseDecemberMargin-$q4.Sales-$q4.Technology-$q4.Overhead
$q4ReportedEbit = $q4CoreOperating-$q4.DandA-$q4.Sbc
$q4OpeningInterest = ($warehouseAtSeptember*$q4.PropertyRate+$openingCorporate*$q4.CorporateRate)/4
$q4CashAvailable = $q4CoreOperating-$q4OpeningInterest+$q4.InterestIncome-$annualMinTax/4
$q4CashInvested = ($q4.Capex+$q4.HomeInventory+$q4.RestrictedCash+$q4.OtherWC-$q4.Warehouse)-
    ($homesAtSeptember+$restricted+$netOtherAtSeptember-$warehouseAtSeptember)
$valuationCash = $startingCash+($q4CashAvailable-$q4CashInvested)*$elapsedQuarterFraction
$openingWarehouse = $warehouseAtSeptember+(($q4.Warehouse-$warehouseAtSeptember)*$elapsedQuarterFraction)
$valuationHomes = $homesAtSeptember+(($q4.HomeInventory-$homesAtSeptember)*$elapsedQuarterFraction)
$valuationRestricted = $restricted+(($q4.RestrictedCash-$restricted)*$elapsedQuarterFraction)
$startWorking = $valuationHomes-$openingWarehouse+$valuationRestricted+$minimumCash+
    $netOtherAtSeptember+(($q4.OtherWC-$netOtherAtSeptember)*$elapsedQuarterFraction)
$startFixed = $productAssetsAtSeptember+$goodwillAndNetLease+($q4.Capex-$q4.DandA)*$elapsedQuarterFraction
$initialExcess = $valuationCash-$minimumCash+$privateInvestments*$investmentRecovery
$netCapital = $minimumCash+$homesAtSeptember-$warehouseAtSeptember+$restricted+
    $netOtherAtSeptember+$productAssetsAtSeptember+$goodwillAndNetLease
$financeShare = $corporateBook/$netCapital
$startDate = [datetime]'2026-11-30'

function Get-RecomputedValue([string]$id,[int]$refuteStep,[decimal]$discount,[bool]$noBorrow,[bool]$holdRatios) {
    $working = $startWorking
    $fixed = $startFixed
    $companyDebt = $openingCorporate
    $warehouseDebt = $openingWarehouse
    $ownerCapital = $working+$fixed-$companyDebt-$parentInterestPayable
    $oldFederalLoss = $legacyNolOpening
    $newFederalLoss = [decimal]0
    $factor = [decimal]1
    $pvForecast = [decimal]0
    $netFlowOne = [decimal]0
    for ($year=1; $year -le 10; $year++) {
        $fields = $assumptions[$id][$year-1]
        $d = @{}
        for ($k=0; $k -lt $columns.Count; $k++) { $d[$columns[$k]] = [decimal]$fields[$k] }
        $resales = $d.HomeSales*$d.HomePrice
        $fees = $d.FeeEvents*$d.FeeUnit
        $sales = $resales+$fees
        $gross = $resales*$d.HomeGM+$fees*$d.FeeGM
        $ebit = $gross-$resales*$d.SalesRate-$fees*$d.FeeSalesRate-$d.Tech-$d.Admin-$d.Sbc-$d.DA
        $da = $d.DA
        $capex = $d.Capex
        if ($year -eq 1) {
            $sales = ($q4.HomeRevenue+$q4.FeeRevenue)/[decimal]3+$sales*11/12
            $ebit = $q4ReportedEbit/3+$ebit*11/12
            $da = $q4.DandA/[decimal]3+$da*11/12
            $capex = $q4.Capex/[decimal]3+$capex*11/12
        }
        if ($refuteStep -ge 2) { $capex *= 1+$capitalizedRatio }
        $inventory = $resales*(1-$d.HomeGM)*$d.Days/365
        $warehouseClose = [math]::Min([decimal]$warehouseLimit,$inventory*$d.Advance)
        $workingBeforeCash = $inventory-$warehouseClose+$warehouseClose*$restrictedRatio+
            $resales*$d.OtherHomeRate+$fees*$d.OtherFeeRate
        if ($year -eq $fadeReference) {
            $prefade = @{ Ebit=$ebit/$sales; DA=$da/$sales; Capex=$capex/$sales
                Working=$workingBeforeCash/$sales; Warehouse=$warehouseClose/$sales }
        }
        if ($holdRatios -and $year -gt $fadeReference) {
            $ebit = $prefade.Ebit*$sales
            $da = $prefade.DA*$sales
            $capex = $prefade.Capex*$sales
            $workingBeforeCash = $prefade.Working*$sales
            $warehouseClose = [math]::Min([decimal]$warehouseLimit,$prefade.Warehouse*$sales)
        }
        $newWorking = $workingBeforeCash+$d.MinCash
        $newFixed = $fixed+$capex+$d.OtherReinvestment-$da
        $netUse = $newWorking+$newFixed-$working-$fixed
        $pretax = $ebit-$warehouseDebt*$d.PropertyRate-$companyDebt*$d.CorporateRate
        $taxBill = $annualMinTax
        if ($pretax -gt 0) {
            $stateBill = $pretax*$stateTax
            $federalIncome = $pretax-$stateBill
            $deductionLimit = $federalIncome*$maxNolFraction
            $deductOld = [math]::Min($oldFederalLoss,[math]::Min($legacyAnnualLimit,$deductionLimit))
            $deductNew = [math]::Min($newFederalLoss,$deductionLimit-$deductOld)
            $taxBill = [math]::Max($annualMinTax,$stateBill+($federalIncome-$deductOld-$deductNew)*$federalTax)
            $oldFederalLoss -= $deductOld
            $newFederalLoss -= $deductNew
        } else { $newFederalLoss += (-$pretax)*$newNolFraction }
        $income = $pretax-$taxBill
        $permittedBalance = if ($noBorrow) { $companyDebt } else { $openingCorporate }
        $debtClose = [math]::Max([decimal]0,[math]::Min($permittedBalance,$companyDebt+$financeShare*$netUse))
        $financingCash = $debtClose-$companyDebt
        if ($year -eq 1) { $financingCash -= $parentInterestPayable }
        $toOwner = $income-$netUse+$financingCash
        if ($year -eq 1) { $netFlowOne = $toOwner }
        $factor *= 1+$discount
        $pvForecast += $toOwner/$factor
        $ownerCapital += ($income-$toOwner)
        Confirm-Near ($newWorking+$newFixed-$debtClose-$ownerCapital) 0 0.000000001 "$id, year $year, balance"
        $working = $newWorking
        $fixed = $newFixed
        $companyDebt = $debtClose
        $warehouseDebt = $warehouseClose
    }

    # Present value from explicitly rolling terminal debt and tax, rather than using Refute's adjustment formula.
    $beforeCorporate = $ebit*(1+$g)-$warehouseDebt*$d.PropertyRate
    $terminalNopat = $beforeCorporate*(1-$taxRate)
    $incrementalReturn = if ($id -eq 'B') { $moatReturn } else { $discount }
    $terminalInvestment = $g*$terminalNopat/$incrementalReturn
    $terminalDebtChange = $financeShare*$terminalInvestment
    if ($noBorrow) { $terminalDebtChange = [math]::Min($terminalDebtChange,[decimal]0) }
    $normalizedTaxIncome = $beforeCorporate-$companyDebt*$d.CorporateRate
    $terminalFlow = $normalizedTaxIncome*(1-$taxRate)-$terminalInvestment+$terminalDebtChange
    $terminalGordon = $terminalFlow/($discount-$g)
    $terminalFactor = [decimal]1
    $termInvestment = $terminalInvestment
    $termBorrowing = $terminalDebtChange
    $rollDebt = $companyDebt
    $termPV = [decimal]0
    $taxPv = [decimal]0
    for ($j=1; $j -le $terminalYears; $j++) {
        $terminalFactor *= 1+$discount
        $taxable = $beforeCorporate-$rollDebt*$d.CorporateRate
        $termPV += ($taxable*(1-$taxRate)-$termInvestment+$termBorrowing)/$terminalFactor
        if ($refuteStep -ge 3 -and $newFederalLoss -gt 0 -and $taxable -gt 0) {
            $stateBill = $taxable*$stateTax
            $fedBase = $taxable-$stateBill
            $deduction = [math]::Min($newFederalLoss,$fedBase*$maxNolFraction)
            $taxWithout = $stateBill+$fedBase*$federalTax
            $taxWith = [math]::Max($annualMinTax,$stateBill+($fedBase-$deduction)*$federalTax)
            $taxPv += ($taxWithout-$taxWith)/$terminalFactor/$factor
            $newFederalLoss -= $deduction
        }
        $rollDebt += $termBorrowing
        $beforeCorporate *= 1+$g
        $termInvestment *= 1+$g
        $termBorrowing *= 1+$g
    }
    if ($refuteStep -ge 3 -and $newFederalLoss -gt 0) { throw "$id post-forecast loss pool check failed." }
    $terminal = if ($refuteStep -eq 0) { $terminalGordon } else { $termPV }
    $raw = ($initialExcess+$pvForecast+$terminal/$factor+$taxPv)/$shares
    return [pscustomobject]@{Raw=$raw; Value=[math]::Max([decimal]0,$raw); P1Flow=$netFlowOne;
        PvForecast=$pvForecast; Terminal=$terminal; TaxPv=$taxPv; P11Nopat=$terminalNopat;
        P11Investment=$terminalInvestment; P11Draw=$terminalDebtChange; P11Cash=$terminalFlow;
        TenFactor=$factor; InterestEffect=($termPV-$terminalGordon); P10Capital=($working+$fixed) }
}

function Get-RecomputedExit([string]$id) {
    $d = $recovery[$id]
    $vehicle = ($valuationHomes-$nonVIEInventory)*$d.HomeRealization+$valuationRestricted-$nonVIERestricted+
        $vieOtherAssets*$d.OtherRealization-$openingWarehouse-$warehouseFaceDifference-$vieAccruedClaims-$d.VIEExitCost
    $common = $valuationCash+[math]::Max([decimal]0,$vehicle)+$nonVIEInventory*$d.HomeRealization+
        $nonVIERestricted+$privateInvestments*$d.PrivateRealization+$d.ParentOtherAssetSales-
        $openingCorporate-$parentOtherClaims-$d.ParentExitCost
    $factor = [decimal]1
    for ($year=1; $year -le $d.Years; $year++) { $factor *= 1+$r }
    $raw = $common/$factor/$shares
    return [pscustomobject]@{ Raw=$raw; Value=[math]::Max([decimal]0,$raw); Nominal=$common }
}

$refute = Get-Content -LiteralPath (Join-Path $PSScriptRoot '../04-refute.md') -Encoding UTF8
$compare = Get-Content -LiteralPath (Join-Path $PSScriptRoot '../05-compare.md') -Encoding UTF8
$final = @{}
$allSteps = @{}
$priorValue = [decimal]0
foreach ($step in 0..3) {
    $stepTotal = [decimal]0
    $allSteps[$step] = @{}
    foreach ($id in $expectedNames.Keys) {
        $result = if ($id -in 'A','B','C') { Get-RecomputedValue $id $step $r $false $false } else { Get-RecomputedExit $id }
        $allSteps[$step][$id] = $result
        $stepTotal += $probability[$id]*$result.Value
        'Step {0} {1} raw {2:0.00000000}, floored {3:0.00000000}' -f $step,$id,$result.Raw,$result.Value
        if ($id -in 'A','B','C') {
            '  P1 OFCF {0:0.000000}; PV forecast {1:0.000000}; PV terminal {2:0.000000}; adjusted terminal at P10 {3:0.000000}; tax PV {4:0.000000}; P11 NOPAT/investment/draw/OFCF {5:0.000000}/{6:0.000000}/{7:0.000000}/{8:0.000000}; P10 net operating capital {9:0.000000}' -f
                $result.P1Flow,$result.PvForecast,($result.Terminal/$result.TenFactor),$result.Terminal,$result.TaxPv,
                $result.P11Nopat,$result.P11Investment,$result.P11Draw,$result.P11Cash,$result.P10Capital
            '  Corporate interest correction at P10 {0:0.000000}; P10 discount divisor {1:0.000000000000}' -f $result.InterestEffect,$result.TenFactor
        } else { '  Nominal common recovery {0:0.000000}' -f $result.Nominal }
        if ($step -eq 3) { $final[$id] = $result }
    }
    'Step {0} weighted {1:0.00000000}, effect {2:0.00000000}' -f $step,$stepTotal,($stepTotal-$priorValue)
    Confirm-Near ([math]::Round($stepTotal,6)) ([decimal]$expectedWeighted[$step]) 0 'Refute step value'
    if ($step -gt 0) {
        Confirm-Near ([math]::Round(($stepTotal-$priorValue),6)) ([decimal]$expectedRefuteEffects[$step-1]) 0 'Applied finding effect'
    }
    $priorValue = $stepTotal
}

$validatedLogRows = 0
foreach ($step in 1..3) {
    foreach ($id in $expectedNames.Keys) {
        $before = $allSteps[$step-1][$id]
        $after = $allSteps[$step][$id]
        $prefix = "| R$step | $id | "
        $found = @($refute | Where-Object { $_.StartsWith($prefix) })
        if ([math]::Abs($before.Raw-$after.Raw) -lt [decimal]0.000000001) {
            if ($found.Count -ne 0) { throw "Unexpected logged change at R$step/$id." }
            continue
        }
        $arrow = [char]0x2192
        $minus = [char]0x2212
        $p = '{0:0.00}' -f $probability[$id]
        $valuePair = '${0:0.00} {2} ${1:0.00}' -f $before.Value,$after.Value,$arrow
        if ($before.Raw -lt 0 -or $after.Raw -lt 0) {
            $valuePair += ', unfloored {3}${0:0.00} {2} {3}${1:0.00}' -f (-$before.Raw),(-$after.Raw),$arrow,$minus
        }
        $wanted = "${prefix}$p $arrow $p | $valuePair |"
        if ($found.Count -ne 1 -or $found[0] -cne $wanted) { throw "Change log mismatch at R$step/$id. Expected $wanted" }
        $validatedLogRows++
    }
}
'Checked {0} applied Refute log rows.' -f $validatedLogRows
if (($compare -join "`n") -notmatch '(?m)^\| No adopted discrepancies \|') { throw 'Check Compare changes before publishing.' }

foreach ($id in 'A','B','C') {
    $sensitivity = @(
        (Get-RecomputedValue $id 3 ($r-[decimal]0.01) $false $false),
        (Get-RecomputedValue $id 3 ($r+[decimal]0.01) $false $false),
        (Get-RecomputedValue $id 3 $r $true $false),
        (Get-RecomputedValue $id 3 $r $false $true)
    )
    for ($k=0; $k -lt $sensitivity.Count; $k++) {
        Confirm-Near ([math]::Round($sensitivity[$k].Raw,4)) ([decimal]$refuteSensitivityRaw[$id][$k]) 0 "$id sensitivity $k"
    }
    'Checked all four Refute sensitivities for {0}.' -f $id
}

$modelProbSum = [decimal]0
$printedTotal = [decimal]0
$jsonRows = foreach ($id in $expectedNames.Keys) {
    $p = $probability[$id]
    $step = if ($p -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($p -le 0 -or $p % $step -ne 0 -or $expectedNames[$id].Length -eq 0) { throw 'Outcome probability or name failed.' }
    foreach ($tableSource in @($refute,$compare)) {
        $tableRow = Read-MdAmounts $tableSource $id
        if ($tableRow[0] -cne $expectedNames[$id] -or $tableRow[1] -ne $p -or $tableRow[2] -ne $comparisonValues[$id]) {
            throw "Table comparison failed for $id."
        }
    }
    Confirm-Near ([math]::Round($final[$id].Value,4)) $comparisonValues[$id] 0 "Outcome $id"
    $modelProbSum += $p
    $printed = [math]::Round($final[$id].Value,2,[MidpointRounding]::AwayFromZero)
    $printedTotal += $p*$printed
    '  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $expectedNames[$id],$p,$printed
}
Confirm-Near $modelProbSum 1 0.000000001 'Probability total'
Confirm-Near ([math]::Round($printedTotal,2)) ([math]::Round($priorValue,2)) 0 'Published cent value'
$json = "[`n$($jsonRows -join ",`n")`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $expectedNames.Count) { throw 'JSON row count failed.' }
$row = 0
foreach ($id in $expectedNames.Keys) {
    $object = $parsed[$row++]
    if (($object.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $object.name -cne $expectedNames[$id] -or $object.probability -is [string] -or $object.fair_value -is [string] -or
        [decimal]$object.probability -ne $probability[$id] -or
        [decimal]$object.fair_value -ne [math]::Round($final[$id].Value,2,[MidpointRounding]::AwayFromZero)) {
        throw "JSON content failed for $id."
    }
}
'Opening cash {0:0.000000}; excess assets {1:0.000000}; r {2:0.00%}; capitalized SBC fraction {3:0.00%}; L {4:0.000000%}' -f
    $valuationCash,$initialExcess,$r,$capitalizedRatio,$financeShare
'Dates: opening {0:yyyy-MM-dd}, period 1 {1:yyyy-MM-dd}, period 10 {2:yyyy-MM-dd}' -f $startDate,$startDate.AddYears(1),$startDate.AddYears(10)
'Printed weight sum {0:0.00}; weighted value from printed rows {1:0.0000} -> {2:0.00}' -f $modelProbSum,$printedTotal,([math]::Round($printedTotal,2))
$json
