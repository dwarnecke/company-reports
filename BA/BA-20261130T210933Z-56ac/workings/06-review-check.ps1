$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture

# Review inputs. Driver arrays and initial conditions are sourced from Model.
# Refute recovery policy splits the elapsed working-capital release equally.
$inventoryShareOfRelease = [decimal]0.50
$distressPeriods = 2
$discountMove = [decimal]0.01
$probabilityStep = [decimal]0.05
$probabilityTolerance = [decimal]0.000000001
$arithmeticTolerance = [decimal]0.00000001
$terminalCheckYears = 500

function Assert-Near {
    param([decimal]$Actual, [decimal]$Expected, [string]$Label,
          [decimal]$Tolerance = $arithmeticTolerance)
    if ([math]::Abs($Actual - $Expected) -gt $Tolerance) {
        throw "$Label did not reconcile. Expected $Expected, got $Actual."
    }
}

$knownFactor = ([decimal]1 + [decimal]0.10) * ([decimal]1 + [decimal]0.10)
Assert-Near ([decimal]::Round([decimal]100/$knownFactor,4)) ([decimal]82.6446) 'Decimal arithmetic control' 0
$modelOutput = . "$PSScriptRoot\03-model-dcf.ps1"

function Read-PreviousOutcomes {
    param([string]$Name)
    $contents = Get-Content -LiteralPath (Join-Path $PSScriptRoot "..\$Name") -Encoding UTF8 -Raw
    $outcomes = [ordered]@{}
    $outcomeTable = ($contents -split '(?m)^## Outcome table\s*$')[1] -split '(?m)^## ', 2
    $pattern = '(?m)^\| ([A-D]) \| ([^|]+?) \| ([0-9.]+) \| \$([0-9.]+) \|'
    foreach ($match in [regex]::Matches($outcomeTable[0],$pattern)) {
        $outcomes[$match.Groups[1].Value] = @{
            Name=$match.Groups[2].Value; Probability=[decimal]$match.Groups[3].Value
            FairValue=[decimal]$match.Groups[4].Value
        }
    }
    if ($outcomes.Count -ne 4) { throw "The outcome table in $Name has $($outcomes.Count) rows." }
    $outcomes
}

function Read-PreviousChanges {
    param([string]$Name,[string]$Finding)
    $contents = Get-Content -LiteralPath (Join-Path $PSScriptRoot "..\$Name") -Encoding UTF8 -Raw
    $changes = [ordered]@{}
    $pattern = '(?m)^\| ' + $Finding + ' \| ([A-D]) \| ([0-9.]+) \u2192 ([0-9.]+) \| \$([0-9.]+) \u2192 \$([0-9.]+)'
    foreach ($match in [regex]::Matches($contents,$pattern)) {
        $changes[$match.Groups[1].Value] = @{
            BeforeP=[decimal]$match.Groups[2].Value; AfterP=[decimal]$match.Groups[3].Value
            BeforeV=[decimal]$match.Groups[4].Value; AfterV=[decimal]$match.Groups[5].Value
        }
    }
    if ($changes.Count -ne 3) { throw "Expected three $Finding entries in $Name." }
    $changes
}

function Assert-Change {
    param($Change,$Before,$After,[string]$Label)
    Assert-Near $Change.BeforeP $Before.Probability "$Label before probability" 0
    Assert-Near $Change.AfterP $After.Probability "$Label after probability" 0
    Assert-Near $Change.BeforeV $Before.FairValue "$Label before value" 0
    Assert-Near $Change.AfterV $After.FairValue "$Label after value" 0
}

function Measure-Valuation {
    param($Driver,[decimal]$Rate,[bool]$NoBorrow,[bool]$Freeze)
    # Re-run the driver-based revenue, cost, cash and balance projections.
    # Reconstruct dated discounting and both terminal calculations below.
    $projection = Get-Projection -Case $Driver -DiscountRate $Rate -NoBorrow $NoBorrow -Freeze $Freeze
    $calendars = @(Get-FiscalPath $Driver)
    $factor = [decimal]1
    $pvExplicit = [decimal]0
    $currentDebt = $sept.Debt
    foreach ($year in $projection.Rows) {
        if ($year.Date -ne $valuationDate.AddYears($year.P).ToString('yyyy-MM-dd')) { throw 'Projection date mismatch.' }
        $previousWeight = [decimal]1 / [decimal]12
        $priorRevenue = $q4ActualModel.Total
        if ($year.P -eq 1) { $previousWeight = [decimal]1 - $stubShare }
        if ($year.P -gt 1) { $priorRevenue = $calendars[$year.P-2].Total }
        $alignedRevenue = $priorRevenue*$previousWeight + $calendars[$year.P-1].Total*[decimal]11/[decimal]12
        Assert-Near $year.Revenue $alignedRevenue 'Valuation-period sales alignment'
        Assert-Near $year.Debt ($currentDebt+$year.Borrow) 'Opening debt roll'
        Assert-Near $year.Interest ($currentDebt*$Driver.dr[$year.P-1]) 'Explicit opening-debt interest'
        if ($NoBorrow) { Assert-Near $year.Borrow 0 'No-borrow sensitivity' 0 }
        if ($Freeze -and $year.P -gt $preFade) {
            $anchor = $projection.Rows[$preFade-1]
            foreach ($item in @('EBIT','Capex','DA','WC')) {
                Assert-Near ($year.$item/$year.Revenue) ($anchor.$item/$anchor.Revenue) "Pre-fade $item ratio"
            }
        }
        $currentDebt = $year.Debt
        $operatingInvestment = $year.Capex-$year.DA+$year.WCInvestment+$year.OtherInvestment
        $ownerCash = $year.NetIncome-$operatingInvestment+$year.Borrow
        $factor *= [decimal]1 + $Rate
        $pvExplicit += $ownerCash/$factor
        Assert-Near $year.OwnerCash $ownerCash 'Explicit annual owner cash'
    }
    Assert-Near $pvExplicit $projection.PVRuns 'Explicit discounted cash flow'

    $terminalScale = [decimal]1 + $Driver.g
    $last = $projection.Rows[-1]
    $nopat = $last.EBIT*$terminalScale*([decimal]1-$taxRate)
    $invest = ($Driver.g/$Driver.R)*$nopat
    $newDebt = [decimal]0
    if (-not $NoBorrow) { $newDebt = $L*$invest }
    $interest = $currentDebt*$Driver.dr[-1]
    $netIncome = $nopat-$interest*([decimal]1-$taxRate)-$nciAnnual*$terminalScale
    $ownerCash11 = $netIncome-$invest+$newDebt
    $terminal = $ownerCash11/($Rate-$Driver.g)
    $value = [math]::Max([decimal]0,($pvExplicit+$terminal/$factor+$excess)/$shares)
    Assert-Near $invest $projection.Invest11 'Terminal reinvestment'
    Assert-Near $ownerCash11 $projection.Cash11 'Terminal period owner cash'
    Assert-Near $value $projection.Floored 'Prescribed terminal formula'

    # Independently reproduce Refute's alternative by explicitly rolling debt
    # and interest for each year. This is a cross-check on the former change.
    $pvRolledDebt = [decimal]0
    $tailFactor = [decimal]1
    $tailGrowth = [decimal]1
    $tailDebt = $currentDebt
    $beforeInterest11 = $nopat-$nciAnnual*$terminalScale-$invest+$newDebt
    for ($j=0; $j -lt $terminalCheckYears; $j++) {
        $tailFactor *= [decimal]1 + $Rate
        $tailCash = $beforeInterest11*$tailGrowth-$tailDebt*$Driver.dr[-1]*([decimal]1-$taxRate)
        $pvRolledDebt += $tailCash/$tailFactor
        $tailDebt += $newDebt*$tailGrowth
        $tailGrowth *= $terminalScale
    }
    [pscustomobject]@{
        PVExplicit=$pvExplicit; NOPAT11=$nopat; Invest11=$invest; Interest11=$interest
        OwnerCash11=$ownerCash11; Terminal=$terminal; PVTerminal=$terminal/$factor
        Value=$value; RefuteValue=[math]::Max([decimal]0,($pvExplicit+$pvRolledDebt/$factor+$excess)/$shares)
    }
}

$pastModel = Read-PreviousOutcomes '03-model.md'
$pastRefute = Read-PreviousOutcomes '04-refute.md'
$pastCompare = Read-PreviousOutcomes '05-compare.md'
$refuteLog = Read-PreviousChanges '04-refute.md' 'R1'
$compareLog = Read-PreviousChanges '05-compare.md' 'C4'
$reviewTable = [ordered]@{}
$finalRaw = [decimal]0
$previousRaw = [decimal]0
foreach ($id in $scenarios.Keys) {
    $drivers = $scenarios[$id]
    $base = Measure-Valuation $drivers $r $false $false
    $low = Measure-Valuation $drivers ($r-$discountMove) $false $false
    $high = Measure-Valuation $drivers ($r+$discountMove) $false $false
    $zero = Measure-Valuation $drivers $r $true $false
    $freeze = Measure-Valuation $drivers $r $false $true
    Assert-Near ([decimal]::Round($base.Value,2)) $pastModel[$id].FairValue "$id model value" 0
    Assert-Near ([decimal]::Round($base.RefuteValue,2)) $pastRefute[$id].FairValue "$id refute value" 0
    Assert-Near $pastRefute[$id].FairValue $pastCompare[$id].FairValue "$id compare value" 0
    Assert-Change $refuteLog[$id] $pastModel[$id] $pastRefute[$id] "$id R1 log"
    Assert-Change $compareLog[$id] $pastRefute[$id] $pastCompare[$id] "$id C4 log"
    $reviewTable[$id] = @{Name=$drivers.label; Probability=$drivers.p; FairValue=[decimal]::Round($base.Value,2)}
    $finalRaw += $drivers.p*$base.Value
    $previousRaw += $drivers.p*$base.RefuteValue
    Write-Output ('{0} refute {1:F8}; review {2:F8}; delta {3:F8}' -f $id,$base.RefuteValue,$base.Value,($base.Value-$base.RefuteValue))
    Write-Output ('{0} P11 NOPAT {1:F6}; net investment {2:F6}; interest {3:F6}; owner cash {4:F6}; terminal {5:F6}; PV terminal {6:F6}; PV explicit {7:F6}' -f $id,$base.NOPAT11,$base.Invest11,$base.Interest11,$base.OwnerCash11,$base.Terminal,$base.PVTerminal,$base.PVExplicit)
    Write-Output ('{0} sensitivities: {1:F6} {2:F6} {3:F6} {4:F6}' -f $id,$low.Value,$high.Value,$zero.Value,$freeze.Value)
}

# Independently account for the financial position effects of the elapsed stub.
$workingCapitalReleased = -$q4.WCInvestment*$stubWCShare
$productiveAdded = ($q4.Capex-$q4.DA)*$stubShare
$otherAdded = $q4.OtherInvestment*$stubShare
$liquidFromFiling = $sept.Cash+$sept.ShortInvest
$stubFromDrivers = $stubShare*($q4ActualModel.Ebit-$sept.Debt*$q4.DebtRate/[decimal]4-$q4.Tax-$nciAnnual/[decimal]4+
                  $q4ActualModel.Total*($sbcRate+$stockMatchRate)+$q4.CashInterestApprox)+$workingCapitalReleased-
                  $productiveAdded-$otherAdded-$preferredAnnual/[decimal]4
Assert-Near $stubFromDrivers $stubCash 'Elapsed cash forecast'
Assert-Near ($liquidFromFiling+$stubFromDrivers-$operatingCash) $excess 'Opening excess assets'
$realizableInventory = ($sept.Inventory-$workingCapitalReleased*$inventoryShareOfRelease)*$distressRecovery.Inventory
$rolledCapital = $liquidFromFiling+$stubFromDrivers + ($sept.Receivables+$sept.Unbilled)*$distressRecovery.Receivables +
                 $realizableInventory + $sept.OtherCurrent*$distressRecovery.OtherCurrent +
                 $sept.HeldAssets*$distressRecovery.HeldAssets +
                 ($sept.PPandE+$sept.AcquiredIntangibles+$productiveAdded)*$distressRecovery.Productive +
                 ($sept.OtherAssets+$otherAdded)*$distressRecovery.OtherAssets
$rolledClaims = $sept.AP+$sept.Accrued+$sept.Advances+$sept.HeldLiabilities+$sept.OtherLiabilities+$sept.Debt+
                $distressFees+$workingCapitalReleased*([decimal]1-$inventoryShareOfRelease)
$recoveryFactor = [decimal]1
for ($year=0; $year -lt $distressPeriods; $year++) { $recoveryFactor *= [decimal]1+$r }
$unfloored = ($rolledCapital-$rolledClaims)/$recoveryFactor/$shares
$floorValue = [math]::Max([decimal]0,$unfloored)
Assert-Near $floorValue $pastRefute.D.FairValue 'D refute value' 0
Assert-Near $floorValue $pastCompare.D.FairValue 'D compare value' 0
$reviewTable.D = @{Name=$pastCompare.D.Name; Probability=$distressProbability; FairValue=[decimal]::Round($floorValue,2)}
$finalRaw += $distressProbability*$floorValue
$previousRaw += $distressProbability*$floorValue
Write-Output ('D recovery {0:F6}; claims {1:F6}; unfloored from {2:F8} to {3:F8}; final {4:F2}' -f $rolledCapital,$rolledClaims,$distressRaw,$unfloored,$floorValue)

$printedWeighted = [decimal]0
$probabilityTotal = [decimal]0
$jsonRows = foreach ($id in $reviewTable.Keys) {
    $outcome = $reviewTable[$id]
    if ([string]::IsNullOrWhiteSpace($id) -or [string]::IsNullOrWhiteSpace($outcome.Name)) { throw 'A final outcome is missing its ID or name.' }
    if ($outcome.Name -ne $pastCompare[$id].Name) { throw "Unexpected name for $id." }
    Assert-Near $outcome.Probability $pastCompare[$id].Probability "$id final probability" 0
    if ($outcome.Probability -le 0 -or $outcome.Probability % $probabilityStep -ne 0) { throw "Invalid probability step for $id." }
    $probabilityTotal += $outcome.Probability
    $printedWeighted += $outcome.Probability*$outcome.FairValue
    $encodedName = ConvertTo-Json -InputObject $outcome.Name -Compress
    $encodedProbability = $outcome.Probability.ToString('F2')
    $encodedValue = $outcome.FairValue.ToString('F2')
    '  {"name": ' + $encodedName + ', "probability": ' + $encodedProbability + ', "fair_value": ' + $encodedValue + '}'
}
Assert-Near $probabilityTotal ([decimal]1) 'Probability total' $probabilityTolerance
Assert-Near ([decimal]::Round($previousRaw-$finalRaw,2)) ([decimal]-3.18) 'Published R1 effect' 0
Assert-Near ([decimal]::Round($printedWeighted,2)) ([decimal]::Round($finalRaw,2)) 'Weighted value from printed cent values' 0
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $reviewTable.Count) { throw 'Unexpected JSON row count.' }
$orderedValues = @($reviewTable.Values)
$parsedWeighted = [decimal]0
for ($i=0; $i -lt $parsed.Count; $i++) {
    $row = $parsed[$i]
    $keys = @($row.PSObject.Properties.Name) -join ','
    if ($keys -cne 'name,probability,fair_value' -or $row.name -ne $orderedValues[$i].Name) { throw 'Unexpected JSON field or outcome name.' }
    Assert-Near ([decimal]$row.probability) $orderedValues[$i].Probability 'JSON probability' 0
    Assert-Near ([decimal]$row.fair_value) $orderedValues[$i].FairValue 'JSON value' 0
    $parsedWeighted += [decimal]$row.probability*[decimal]$row.fair_value
}
Assert-Near $parsedWeighted $printedWeighted 'JSON and printed table weighted value' 0
Write-Output ('Weighted prior {0:F8}; review {1:F8}; V1 change {2:F8}; printed weighted {3:F6}; probability sum {4:F9}' -f $previousRaw,$finalRaw,($finalRaw-$previousRaw),$printedWeighted,$probabilityTotal)
Write-Output $json
