[CmdletBinding()]
param([switch] $Export)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$WorkingFolder = $PSScriptRoot
$Date = [datetime]'2026-12-04'
$Shares = [decimal]4.898519048
$Reported9MRevenue = [decimal]16.301539
$Reported9MCommon = [decimal]3.023091

# MarketScreener, Financial Calendar, annual panel, snapshot retrieved Dec 4.
$CalendarRevenue = [decimal[]]@(22.439, 27.417, 32.460)
$CalendarIncome = [decimal[]]@(4.173, 5.072, 6.605)
# The separate Projected Income Statement has a different FY27 income snapshot.
$FinanceIncome = [decimal[]]@(4.173, 5.102, 6.605)
# BTG Pactual, Nov 16, p. 4, New vs. Old Estimates.
$BtgIncome = [decimal[]]@(4.2348, 4.9015, 6.5150)
$ValueChanges = @(
    @{Finding = 'F1'; PriorMetric = 'Original'; CurrentMetric = 'P1Fix'},
    @{Finding = 'F2'; PriorMetric = 'P1Fix'; CurrentMetric = 'DtaFix'},
    @{Finding = 'F4'; PriorMetric = 'DtaFix'; CurrentMetric = 'Final'}
)

$Days2026 = ([datetime]'2026-12-31' - $Date).Days
$Days2027 = ([datetime]'2027-12-31' - $Date.AddYears(1)).Days
$Days2028 = ([datetime]'2028-12-31' - $Date.AddYears(2)).Days
$Q4Days = ([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$P1StubWeight = [decimal]$Days2026 / $Q4Days
$P1CalendarWeight = [decimal](365 - $Days2027) / 365
$P2StubWeight = [decimal]$Days2027 / 365
$P2CalendarWeight = [decimal](366 - $Days2028) / 366

function ConvertTo-Anniversary([decimal[]] $FiscalYears, [decimal] $NineMonths) {
    $P1StubWeight * ($FiscalYears[0] - $NineMonths) + $P1CalendarWeight * $FiscalYears[1]
    $P2StubWeight * $FiscalYears[1] + $P2CalendarWeight * $FiscalYears[2]
}

function Set-Cent([decimal] $Number) {
    [decimal]::Round($Number, 2, [MidpointRounding]::AwayFromZero)
}

if ((Set-Cent ([decimal]1.235)) -ne [decimal]1.24 -or $Q4Days -ne 92 -or $Days2026 -ne 27) {
    throw 'Known cent rounding or stub-day check failed.'
}
$ConsensusRevenue = @(ConvertTo-Anniversary $CalendarRevenue $Reported9MRevenue)
$ConsensusIncome = @(ConvertTo-Anniversary $CalendarIncome $Reported9MCommon)
$AlternateIncome = @(ConvertTo-Anniversary $FinanceIncome $Reported9MCommon)
$BtgAnniversary = @(ConvertTo-Anniversary $BtgIncome $Reported9MCommon)
$Runs = @(Import-Csv -LiteralPath (Join-Path $WorkingFolder '03-refute-audit.csv'))
$MostLikely = $Runs | Sort-Object { [decimal]$_.Probability } -Descending | Select-Object -First 1
$Diagnostics = for ($Index = 0; $Index -lt 2; $Index++) {
    $Period = $Index + 1
    $RevenueField = "P${Period}Rev"
    $IncomeField = "P${Period}NI"
    $WeightedRevenue = [decimal]0
    $WeightedIncome = [decimal]0
    foreach ($Run in $Runs) {
        $WeightedRevenue += [decimal]$Run.$RevenueField * [decimal]$Run.Probability
        $WeightedIncome += [decimal]$Run.$IncomeField * [decimal]$Run.Probability
    }
    $CaseRevenue = [decimal]$MostLikely.$RevenueField
    $CaseIncome = [decimal]$MostLikely.$IncomeField
    $NetMargin = $CaseIncome / $CaseRevenue
    $IncomeGap = $ConsensusIncome[$Index] - $CaseIncome
    $Scale = ($ConsensusRevenue[$Index] - $CaseRevenue) * $NetMargin
    [pscustomobject]@{
        Period = $Period
        ConsensusRevenue = $ConsensusRevenue[$Index]
        ConsensusIncome = $ConsensusIncome[$Index]
        ConsensusEPS = $ConsensusIncome[$Index] / $Shares
        WeightedRevenue = $WeightedRevenue
        WeightedIncome = $WeightedIncome
        WeightedEPS = $WeightedIncome / $Shares
        RRevenue = $CaseRevenue
        RIncome = $CaseIncome
        REPS = $CaseIncome / $Shares
        RNetMargin = $NetMargin
        IncomeGap = $IncomeGap
        Scale = $Scale
        UnallocatedBasisAndMargin = $IncomeGap - $Scale
        AlternateVendorIncome = $AlternateIncome[$Index]
        BtgIncome = $BtgAnniversary[$Index]
    }
}

$FinalOutcomes = @($Runs | ForEach-Object {
    [pscustomobject][ordered]@{
        name = $_.Name
        probability = [decimal]$_.Probability
        fair_value = Set-Cent ([decimal]$_.Final)
    }
})
$ProbabilityTotal = [decimal]0
$WeightedFromPrinted = [decimal]0
for ($Index = 0; $Index -lt $FinalOutcomes.Count; $Index++) {
    $Outcome = $FinalOutcomes[$Index]
    if ([string]::IsNullOrWhiteSpace($Runs[$Index].ID) -or [string]::IsNullOrWhiteSpace($Outcome.name)) {
        throw 'Every outcome requires an ID and a name.'
    }
    $Step = if ($Outcome.probability -lt [decimal]0.10) { [decimal]0.01 } else { [decimal]0.05 }
    if ($Outcome.probability -lt 0 -or $Outcome.probability % $Step -ne 0 -or $Outcome.fair_value -lt 0) {
        throw "Invalid probability or fair value for $($Outcome.name)."
    }
    $ProbabilityTotal += $Outcome.probability
    $WeightedFromPrinted += $Outcome.probability * $Outcome.fair_value
}
if ([math]::Abs($ProbabilityTotal - [decimal]1) -gt [decimal]0.000000001) {
    throw 'Probability total is not one.'
}

$Invariant = [System.Globalization.CultureInfo]::InvariantCulture
$Entries = foreach ($Outcome in $FinalOutcomes) {
    $Name = ConvertTo-Json -InputObject $Outcome.name -Compress
    $Probability = $Outcome.probability.ToString('0.00', $Invariant)
    $Value = $Outcome.fair_value.ToString('0.00', $Invariant)
    '  {"name": ' + $Name + ', "probability": ' + $Probability + ', "fair_value": ' + $Value + '}'
}
$Json = "[`n" + ($Entries -join ",`n") + "`n]"
$Parsed = ConvertFrom-Json -InputObject $Json
if ($Parsed.Count -ne $FinalOutcomes.Count) { throw 'The JSON outcome count differs.' }
for ($Index = 0; $Index -lt $Parsed.Count; $Index++) {
    $Entry = $Parsed[$Index]
    $Outcome = $FinalOutcomes[$Index]
    if (($Entry.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $Entry.name -cne $Outcome.name -or [decimal]$Entry.probability -ne $Outcome.probability -or
        [decimal]$Entry.fair_value -ne $Outcome.fair_value) {
        throw "The JSON record differs for $($Outcome.name)."
    }
}

$ChangeRows = @('| Finding | ID | Probability before -> after | Value before -> after |', '|---|---|---|---|')
foreach ($Run in $Runs) {
    if ($Run.ID -eq 'D') { continue }
    $LastValue = [decimal]$Run.Original
    foreach ($Change in $ValueChanges) {
        $Before = [decimal]$Run.($Change.PriorMetric)
        $After = [decimal]$Run.($Change.CurrentMetric)
        if ($Before -ne $LastValue) { throw "Broken change sequence for $($Run.ID)." }
        if ($After -ne $Before) {
            $Probability = ([decimal]$Run.Probability).ToString('0.00', $Invariant)
            $ChangeRows += '| {0} | {1} | {2} -> {2} | ${3:0.00} -> ${4:0.00} |' -f $Change.Finding, $Run.ID, $Probability,
                (Set-Cent $Before), (Set-Cent $After)
        }
        $LastValue = $After
    }
    if ($LastValue -ne [decimal]$Run.Final) { throw "The change sequence differs from the final value for $($Run.ID)." }
}

if ($Export) {
    $Diagnostics | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $WorkingFolder '03-refute-consensus.csv')
    $Json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $WorkingFolder '03-refute-verified-outcomes.json')
    $ChangeRows | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $WorkingFolder '03-refute-change-log.md')
}
$Diagnostics | Format-List
'Probabilities {0:0.000000000}; weighted from printed {1:0.0000}; fair value {2:0.00}' -f $ProbabilityTotal, $WeightedFromPrinted, (Set-Cent $WeightedFromPrinted)
$Json
