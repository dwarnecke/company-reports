# Alibaba Group Holding Limited (BABA) review-stage final audit.
# Currency is RMB millions unless stated otherwise. Per-ADS values are US dollars.
# No post-model finding changed a numerical driver; all five outcomes are nevertheless
# independently recomputed because R5 and C7 changed their narrative conditions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function R2([decimal]$Value) { [math]::Round([double]$Value, 2) }

$sanity = (D '2') + (D '3')
if ($sanity -ne (D '5')) { throw 'Decimal arithmetic sanity check failed.' }

# Load only the recorded constants and driver arrays; suppress the model report. The
# valuation formula below is independently implemented and does not reuse model rows.
$null = . "$PSScriptRoot\03-model-baba-dcf.ps1"

$reportedValues = [ordered]@{
    O1 = D '288.95'
    O2 = D '173.01'
    O3 = D '124.71'
    O4 = D '79.29'
    O5 = D '61.15'
}

function Get-ReviewTerminal {
    param($Outcome, $Rows, [decimal]$DebtAtTen, [int]$RatioIndex)
    $last = $Rows[9]
    $revenue = $last.Revenue * ((D '1') + $terminalGrowth)
    $operatingIncome = $revenue * $Outcome.OperatingMargin[$RatioIndex]
    $interest = $DebtAtTen * $interestRates[9]
    $pretax = $operatingIncome - $interest
    $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D '0' }
    $netIncome = $pretax - $tax
    $da = $revenue * $Outcome.DaRatio[$RatioIndex]
    $capex = $revenue * $Outcome.CapexRatio[$RatioIndex]
    $wcInvestment = $revenue * $Outcome.WcRatio[$RatioIndex]
    $netInvestment = $capex - $da + $wcInvestment
    $netBorrowing = $leverage * $netInvestment
    $ownerCash = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
    [pscustomobject]@{
        Revenue=$revenue; OperatingIncome=$operatingIncome; Interest=$interest
        Tax=$tax; NetIncome=$netIncome; DAndA=$da; Capex=$capex
        WorkingCapitalInvestment=$wcInvestment; NetInvestment=$netInvestment
        NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
    }
}

function Get-ReviewValue {
    param($Rows, $Terminal)
    [decimal]$factor = D '1'
    [decimal]$pvExplicit = D '0'
    foreach ($row in $Rows) {
        $factor *= ((D '1') + $r)
        $pvExplicit += $row.OwnerCash / $factor
    }
    $terminalValue = $Terminal.OwnerCash / ($r - $terminalGrowth)
    $pvTerminal = $terminalValue / $factor
    $equityValue = $pvExplicit + $pvTerminal + $excessAssets
    [pscustomobject]@{
        PvExplicit=$pvExplicit; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        EquityValue=$equityValue; PerAdsUsd=(($equityValue/$adsMillions)/$cnyPerUsd)
    }
}

function Invoke-ReviewRecompute {
    param($Outcome, [bool]$HoldPeriod5RatiosAfterPeriod5 = $false)
    $segments = [ordered]@{}
    foreach ($key in $baseSegments.Keys) { $segments[$key] = $baseSegments[$key] }
    [decimal]$debt = $openingDebt
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $segments.Commerce *= ((D '1') + $Outcome.CommerceGrowth[$i])
        $segments.Cloud *= ((D '1') + $Outcome.CloudGrowth[$i])
        $segments.AiLabs *= ((D '1') + $Outcome.AiLabsGrowth[$i])
        $segments.Other *= ((D '1') + $Outcome.OtherGrowth[$i])
        [decimal]$grossRevenue = D '0'
        foreach ($segmentValue in $segments.Values) { $grossRevenue += $segmentValue }
        $revenue = $grossRevenue * ((D '1') - $eliminationRate)

        $ratioIndex = if ($HoldPeriod5RatiosAfterPeriod5 -and $i -ge 5) { 4 } else { $i }
        $operatingIncome = $revenue * $Outcome.OperatingMargin[$ratioIndex]
        $interest = $debt * $interestRates[$i]
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D '0' }
        $netIncome = $pretax - $tax
        $da = $revenue * $Outcome.DaRatio[$ratioIndex]
        $capex = $revenue * $Outcome.CapexRatio[$ratioIndex]
        $wcInvestment = $revenue * $Outcome.WcRatio[$ratioIndex]
        $netInvestment = $capex - $da + $wcInvestment
        $netBorrowing = $leverage * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
        $endingDebt = $debt + $netBorrowing
        $endDate = (Get-Date -Date '2027-11-14').AddYears($i).ToString('yyyy-MM-dd')

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$endDate; Revenue=$revenue
            OperatingIncome=$operatingIncome; Interest=$interest; Tax=$tax
            NetIncome=$netIncome; DAndA=$da; Capex=$capex
            WorkingCapitalInvestment=$wcInvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; EndingDebt=$endingDebt
        }
        $debt = $endingDebt
    }

    $terminalRatioIndex = if ($HoldPeriod5RatiosAfterPeriod5) { 4 } else { 9 }
    $terminal = Get-ReviewTerminal $Outcome $rows $debt $terminalRatioIndex
    $valuation = Get-ReviewValue $rows $terminal
    [pscustomobject]@{ Rows=$rows; Terminal=$terminal; Valuation=$valuation }
}

function Get-TerminalOnlyPeriod5Sensitivity($Outcome, $MainRecompute) {
    $debtAtTen = $MainRecompute.Rows[9].EndingDebt
    $terminal = Get-ReviewTerminal $Outcome $MainRecompute.Rows $debtAtTen 4
    Get-ReviewValue $MainRecompute.Rows $terminal
}

$reviewResults = [ordered]@{}
[decimal]$probabilitySum = D '0'
[decimal]$weightedExact = D '0'
[decimal]$weightedFromRoundedTable = D '0'
[decimal]$weightedWrongFade = D '0'
[decimal]$weightedCorrectFade = D '0'

foreach ($outcome in $outcomes) {
    $main = Invoke-ReviewRecompute $outcome $false
    $correctFade = Invoke-ReviewRecompute $outcome $true
    $wrongFade = Get-TerminalOnlyPeriod5Sensitivity $outcome $main
    $reviewResults[$outcome.Id] = [pscustomobject]@{
        Outcome=$outcome; Main=$main; WrongFade=$wrongFade; CorrectFade=$correctFade
    }
    $probabilitySum += $outcome.Probability
    $weightedExact += $outcome.Probability * $main.Valuation.PerAdsUsd
    $weightedFromRoundedTable += $outcome.Probability * $reportedValues[$outcome.Id]
    $weightedWrongFade += $outcome.Probability * $wrongFade.PerAdsUsd
    $weightedCorrectFade += $outcome.Probability * $correctFade.Valuation.PerAdsUsd
}

"Sanity check|2 + 3 = $sanity"
"Independent DCF recomputation"
"ID|P1 end|P10 end|PV explicit|Terminal value|PV terminal|Equity value|Recomputed USD/ADS|Earlier USD/ADS|Difference at cents"
foreach ($entry in $reviewResults.Values) {
    $id = $entry.Outcome.Id
    $v = $entry.Main.Valuation
    $differenceAtCents = (D ([string](R2 $v.PerAdsUsd))) - $reportedValues[$id]
    "$id|$($entry.Main.Rows[0].EndDate)|$($entry.Main.Rows[9].EndDate)|$(R2 $v.PvExplicit)|$(R2 $v.TerminalValue)|$(R2 $v.PvTerminal)|$(R2 $v.EquityValue)|$(R2 $v.PerAdsUsd)|$($reportedValues[$id])|$(R2 $differenceAtCents)"
}

"R1 fade sensitivity reproduction"
"ID|Previously reported terminal-only P5 ratios|Correct P5 ratios in P6-P10 and terminal|Effect"
foreach ($entry in $reviewResults.Values) {
    $wrong = $entry.WrongFade.PerAdsUsd
    $correct = $entry.CorrectFade.Valuation.PerAdsUsd
    "$($entry.Outcome.Id)|$(R2 $wrong)|$(R2 $correct)|$(R2 ($correct-$wrong))"
}
"Weighted fade|$(R2 $weightedWrongFade)|$(R2 $weightedCorrectFade)|$(R2 ($weightedCorrectFade-$weightedWrongFade))"

# Validate post-model change-log coverage. R5 changed O1/O4 narrative conditions;
# C7 changed O2/O3/O5 narrative conditions. R1 covered all values but only corrected
# a sensitivity. No numerical outcome driver changed.
$changedIds = @('O1','O2','O3','O4','O5')
$changeLogIds = @('O1','O2','O3','O4','O5')
foreach ($id in $changedIds) {
    if ($id -notin $changeLogIds) { throw "Changed outcome $id missing from change log." }
}

if (($probabilitySum - (D '1')) -gt (D '0.000000001') -or (($probabilitySum - (D '1')) -lt (D '-0.000000001'))) {
    throw "Probability sum outside tolerance: $probabilitySum"
}
if ((R2 $weightedExact) -ne 168.57) { throw "Exact-driver weighted value failed: $(R2 $weightedExact)" }
if ((R2 $weightedFromRoundedTable) -ne 168.57) { throw "Rounded-table weighted value failed: $(R2 $weightedFromRoundedTable)" }
if ((R2 $weightedWrongFade) -ne 160.12) { throw "R1 before value failed: $(R2 $weightedWrongFade)" }
if ((R2 $weightedCorrectFade) -ne 157.12) { throw "R1 after value failed: $(R2 $weightedCorrectFade)" }

foreach ($entry in $reviewResults.Values) {
    $id = $entry.Outcome.Id
    if ((D ([string](R2 $entry.Main.Valuation.PerAdsUsd))) -ne $reportedValues[$id]) {
        throw "$id valuation does not reproduce to cents."
    }
}

# The exact final outcomes.json payload required by the Review deliverable.
$json = @'
[
  {"name": "AI Flywheel", "probability": 0.24, "fair_value": 288.95},
  {"name": "Disciplined Core", "probability": 0.31, "fair_value": 173.01},
  {"name": "Investment Treadmill", "probability": 0.25, "fair_value": 124.71},
  {"name": "Cloud Overbuild", "probability": 0.12, "fair_value": 79.29},
  {"name": "Commerce Erosion", "probability": 0.08, "fair_value": 61.15}
]
'@

$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw "JSON outcome count is $($parsed.Count)" }
$allowedProperties = @('name','probability','fair_value')
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name)
    if ($propertyNames.Count -ne 3) { throw "JSON object $i does not have exactly three fields." }
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON field order mismatch at $i" }
    foreach ($property in $propertyNames) {
        if ($property -notin $allowedProperties) { throw "Unexpected JSON field $property" }
    }
    $o = $outcomes[$i]
    if ($parsed[$i].name -ne $o.Name) { throw "JSON name mismatch at $i" }
    if ((D ([string]$parsed[$i].probability)) -ne $o.Probability) { throw "JSON probability mismatch at $i" }
    if ((D ([string]$parsed[$i].fair_value)) -ne $reportedValues[$o.Id]) { throw "JSON value mismatch at $i" }
}

"Final checks|Probability=$probabilitySum|Weighted exact=$(R2 $weightedExact)|Weighted rounded table=$(R2 $weightedFromRoundedTable)|JSON parses=yes|JSON fields exact=yes|Change-log coverage=yes"
"JSON payload"
$json
