$ErrorActionPreference = 'Stop'

# Source inputs for the applied Refute findings and final reconciliation.
# Clorox September 2026 10-Q, reconciliation of earnings before taxes to adjusted EBIT.
[decimal]$septemberPretaxEarnings = 207
[decimal]$septemberInterestExpense = 52
[decimal]$septemberInterestIncome = 1
[decimal]$septemberAcquisitionCosts = 26
[decimal]$filedAdjustedEbit = 284
[decimal]$septemberSales = 1905
[decimal]$priorSeptemberSales = 1429
[decimal]$annualSales = 6720
[decimal]$septemberCommonIncome = 170
[decimal]$priorSeptemberCommonIncome = 80
[decimal]$annualCommonIncome = 587
[decimal]$fiscalTax = .23
[decimal]$fiscalInterest = 208
[decimal]$fiscalNoncontrollingIncome = 15
[decimal]$probabilityTolerance = .000000001

# Outcome D recovery inputs as published by Model, in USD millions.
[decimal]$distressEbitda = 700
[decimal]$distressExitMultiple = 6.5
[decimal]$distressExtraSeniorClaims = 100
[decimal]$distressCosts = 180
[decimal]$distressNoncontrollingClaims = 160
[int]$distressYear = 2

$candidateJson = @'
[
  {"name": "Institutional Platform", "probability": 0.25, "fair_value": 102.69},
  {"name": "Retail Recovery", "probability": 0.45, "fair_value": 87.07},
  {"name": "Shelf Erosion", "probability": 0.25, "fair_value": 49.60},
  {"name": "Creditor Restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@

# Reuse the independently transcribed period and segment drivers. Suppress routine output.
$null = . (Join-Path $PSScriptRoot '04-refute-independent.ps1')
$runFolder = Split-Path $PSScriptRoot -Parent
$invariant = [Globalization.CultureInfo]::InvariantCulture

function Get-PeriodFactor([decimal]$DiscountRate, [int]$Period) {
    [decimal]$factor = 1
    for ($n = 0; $n -lt $Period; $n++) { $factor /= 1+$DiscountRate }
    $factor
}

Assert-Close ((Get-PeriodFactor .1 2)*121-100) 'two-year discount example'

function Get-OutcomeTable([string]$FileName) {
    $sourcePath = Join-Path $runFolder $FileName
    $pattern = '^\|\s*([A-D])\s*\|\s*([^|]+?)\s*\|\s*(0\.\d{2})\s*\|\s*\$(\d+\.\d{2})\s*\|$'
    foreach ($line in Get-Content -LiteralPath $sourcePath -Encoding UTF8) {
        if ($line -match $pattern) {
            [pscustomobject]@{
                ID=$Matches[1]; Name=$Matches[2]; Probability=[decimal]::Parse($Matches[3],$invariant)
                PerShare=[decimal]::Parse($Matches[4],$invariant)
            }
        }
    }
}

function Test-RecordedChangeLog([string]$FileName) {
    $contents = Get-Content -LiteralPath (Join-Path $runFolder $FileName) -Encoding UTF8 -Raw
    $sections = $contents -split '(?m)^##+ Change [Ll]og\s*$'
    if ($sections.Count -ne 2 -or $sections[1] -match '(?m)^\|\s*[RC]\d+\s*\|') {
        throw "$FileName change log does not match the zero valuation changes."
    }
}

$modelTable = @(Get-OutcomeTable '03-model.md')
$refuteTable = @(Get-OutcomeTable '04-refute.md')
$finalTable = @(Get-OutcomeTable '05-compare.md')
$jsonRows = ConvertFrom-Json -InputObject $candidateJson
$outcomeIDs = @('A','B','C','D')
$weighDocument = Get-Content -LiteralPath (Join-Path $runFolder '02-weigh.md') -Encoding UTF8 -Raw
$weighRows = [regex]::Matches($weighDocument,'(?m)^\|\s*([A-D])\s*\|\s*([^|]+?)\s*\|[^|]+\|\s*(0\.\d{2})\s*\|')
if ($modelTable.Count -ne 4 -or $refuteTable.Count -ne 4 -or $finalTable.Count -ne 4 -or
    $jsonRows.Count -ne 4 -or $weighRows.Count -ne 4 -or -not $candidateJson.StartsWith('[')) {
    throw "Expected four outcomes in each source: Model $($modelTable.Count), Refute $($refuteTable.Count), Compare $($finalTable.Count), JSON $($jsonRows.Count), Weigh $($weighRows.Count)."
}

[decimal]$adjustedEbit = $septemberPretaxEarnings+$septemberInterestExpense-$septemberInterestIncome+$septemberAcquisitionCosts
Assert-Close ($adjustedEbit-$filedAdjustedEbit) 'filed adjusted EBIT'
[decimal]$reconstructedEbit = $septemberSales*([decimal]40.9-14.4-9.974-1.522)/100
[decimal]$ltmSales = $annualSales+$septemberSales-$priorSeptemberSales
[decimal]$ltmCommonIncome = $annualCommonIncome+$septemberCommonIncome-$priorSeptemberCommonIncome
Assert-Close ($ltmSales-$ltm.Sales) 'filed LTM sales roll'
Assert-Close ($ltmCommonIncome-$ltm.Parent) 'filed LTM common income roll'
'R1 September adjusted EBIT: reconstructed {0:F4}, filed {1:F4}' -f $reconstructedEbit,$adjustedEbit
'Baseline check: LTM sales {0:F2}, LTM common net income {1:F2}' -f $ltmSales,$ltmCommonIncome

$reviewedValues = @{}
foreach ($id in $inputs.Keys) {
    $drivers = $inputs[$id]
    $rebuilt = Audit-PresentValue $drivers $rate
    [decimal]$explicitPv = 0
    foreach ($periodRow in $rebuilt.Schedule) {
        [decimal]$ownerCash = $periodRow.NI+$periodRow.DA-$periodRow.Capex-$periodRow.WC-$periodRow.Other+$periodRow.NetBorrow
        [decimal]$periodFactor = Get-PeriodFactor $rate $periodRow.P
        Assert-Close ($ownerCash-$periodRow.FCFE) "$id cash roll period $($periodRow.P)"
        Assert-Close ($periodFactor-$periodRow.DF) "$id discount factor period $($periodRow.P)"
        $explicitPv += $ownerCash*$periodFactor
    }

    $periodTen = $rebuilt.Schedule[-1]
    [decimal]$growth = $drivers.g
    [decimal]$returnOnNewCapital = $rate
    if ($null -ne $drivers.R) { $returnOnNewCapital = $drivers.R }
    [decimal]$nopat11 = $periodTen.EBIT*(1+$growth)*(1-$tax)
    [decimal]$investment11 = $growth/$returnOnNewCapital*$nopat11
    [decimal]$netIncome11 = $nopat11-$periodTen.Debt*$periodTen.Rate*(1-$tax)-$periodTen.NCI*(1+$growth)
    [decimal]$cash11 = $netIncome11-$investment11+$borrowShare*$investment11
    [decimal]$terminalPv = $cash11/($rate-$growth)*(Get-PeriodFactor $rate 10)
    [decimal]$value = [math]::Max([decimal]0,($explicitPv+$terminalPv+$excess)/$shareCount)
    Assert-Close ($investment11-$rebuilt.Investment11) "$id terminal investment"
    Assert-Close ($explicitPv-$rebuilt.ExplicitPv) "$id explicit PV"
    Assert-Close ($terminalPv-$rebuilt.TerminalPv) "$id terminal PV"
    Assert-Close ($value-$rebuilt.Floor) "$id value per share"
    $reviewedValues[$id] = $value

    $q3 = @(Fiscal-Sales $baseQ3 $drivers.Q3 $drivers.Q3[1])
    $q4 = @(Fiscal-Sales $baseQ4 $drivers.Q4 $drivers.Q4[1])
    [decimal]$futureFiscalEbit = $q2Operating+(Sum-Decimal $q3)*(Margin-Rate $drivers.Q3Cost)+(Sum-Decimal $q4)*(Margin-Rate $drivers.Q4Cost)
    [decimal]$oldFiscalEps = (($futureFiscalEbit+$reconstructedEbit-$fiscalInterest)*(1-$fiscalTax)-$fiscalNoncontrollingIncome)/$shareCount
    [decimal]$fixedFiscalEps = (($futureFiscalEbit+$adjustedEbit-$fiscalInterest)*(1-$fiscalTax)-$fiscalNoncontrollingIncome)/$shareCount
    Assert-Close ($fixedFiscalEps-$rebuilt.FY27AuditedEps) "$id R1 FY2027 EPS check"
    '{0}: FY27 EPS check {1:F6} -> {2:F6}; P1 sales {3:F4}; explicit PV {4:F4}; terminal PV {5:F4}; per share {6:F8}' -f $id,$oldFiscalEps,$fixedFiscalEps,$rebuilt.Schedule[0].Sales,$explicitPv,$terminalPv,$value
}

[decimal]$recoveryResidual = $distressEbitda*$distressExitMultiple-$openingDebt-$distressExtraSeniorClaims-$distressCosts-$distressNoncontrollingClaims+$excess
[decimal]$recoveryPerShare = $recoveryResidual*(Get-PeriodFactor $rate $distressYear)/$shareCount
$reviewedValues['D'] = [math]::Max([decimal]0,$recoveryPerShare)
Assert-Close ($recoveryPerShare-$dRaw) 'D independent recovery valuation'
'D: end-of-period-2 common residual {0:F4}; unclipped PV per share {1:F8}; recovery {2:F2}' -f $recoveryResidual,$recoveryPerShare,$reviewedValues.D

[decimal]$probabilityTotal = 0
[decimal]$printedTotal = 0
[decimal]$unroundedTotal = 0
for ($rowNo = 0; $rowNo -lt $finalTable.Count; $rowNo++) {
    $tableRow = $finalTable[$rowNo]
    $weighRow = $weighRows[$rowNo]
    $jsonRow = $jsonRows[$rowNo]
    $id = $tableRow.ID
    if ($id -cne $outcomeIDs[$rowNo] -or $id -cne $weighRow.Groups[1].Value -or
        $tableRow.Name -cne $weighRow.Groups[2].Value -or
        $tableRow.Probability -ne [decimal]::Parse($weighRow.Groups[3].Value,$invariant)) {
        throw "$id is inconsistent with its Weigh row."
    }
    foreach ($prior in @($modelTable[$rowNo],$refuteTable[$rowNo])) {
        if ($tableRow.ID -cne $prior.ID -or $tableRow.Name -cne $prior.Name -or
            $tableRow.Probability -ne $prior.Probability -or $tableRow.PerShare -ne $prior.PerShare) {
            throw "$id is inconsistent across valuation tables."
        }
    }
    if (($tableRow.Probability % [decimal]0.05) -ne 0 -or
        [math]::Round($reviewedValues[$id],2) -ne $tableRow.PerShare) {
        throw "$id probability step or printed valuation check failed."
    }
    if (($jsonRow.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $jsonRow.name -cne $tableRow.Name -or $jsonRow.probability -is [string] -or $jsonRow.fair_value -is [string] -or
        [decimal]$jsonRow.probability -ne $tableRow.Probability -or [decimal]$jsonRow.fair_value -ne $tableRow.PerShare) {
        throw "$id JSON shape or table match failed."
    }
    $probabilityTotal += $tableRow.Probability
    $printedTotal += $tableRow.Probability*$tableRow.PerShare
    $unroundedTotal += $tableRow.Probability*$reviewedValues[$id]
}

Test-RecordedChangeLog '04-refute.md'
Test-RecordedChangeLog '05-compare.md'
if ([math]::Abs($probabilityTotal-1) -gt $probabilityTolerance -or
    [math]::Round($printedTotal,2) -ne [decimal]77.25 -or
    [math]::Round($printedTotal,2) -ne [math]::Round($unroundedTotal,2)) {
    throw 'Probability total or rounded weighted value does not match.'
}

'Probability total {0:F10}; printed table weighted value {1:F4}; unrounded weighted value {2:F8}; reported value {3:F2}' -f $probabilityTotal,$printedTotal,$unroundedTotal,[math]::Round($printedTotal,2)
'Change logs and JSON schema match the stage outcome tables.'
$candidateJson
