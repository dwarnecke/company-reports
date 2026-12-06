$ErrorActionPreference = 'Stop'

# META Stage 06 (Review). Rebuilds the Refute changes from the Stage 03
# driver engine, checks the terminal-return reporting correction, and
# validates the final outcome table and bare-array JSON.
# Monetary amounts are USD millions except per-share values.

function RDec([string]$x) {
    [decimal]::Parse($x, [Globalization.NumberStyles]::Number, [Globalization.CultureInfo]::InvariantCulture)
}
function R2([decimal]$x) { '{0:F2}' -f $x }
function RPct([decimal]$x) { '{0:F2}%' -f ($x * (RDec '100')) }

$known = (RDec '100') / (RDec '4')
if ($known -ne (RDec '25')) { throw 'Known-answer decimal test failed.' }

# Execute the original ten-period driver model; suppress its report but retain
# its functions, scenario inputs, and exact decimal outputs for this audit.
$null = . .\03-model-dcf.ps1

# Re-enter the receipt-before-use amounts supported by the three prospectuses.
$reportedExcess = RDec '42449'
$preferredReceipt = RDec '14300'
$usdOpeningCash = RDec '11222'
$usdAsAdjustedCash = RDec '26160'
$usdReceipt = $usdAsAdjustedCash - $usdOpeningCash
$eurOpeningCash = RDec '11222'
$eurAsAdjustedCash = RDec '21256'
$eurReceipt = $eurAsAdjustedCash - $eurOpeningCash
$addedFinancingCash = $preferredReceipt + $usdReceipt + $eurReceipt
$correctedExcess = $reportedExcess + $addedFinancingCash

if ($usdReceipt -ne (RDec '14938')) { throw 'USD-note receipt check failed.' }
if ($eurReceipt -ne (RDec '10034')) { throw 'Euro-note receipt check failed.' }
if ($addedFinancingCash -ne (RDec '39272')) { throw 'Financing-receipt sum failed.' }
if ($correctedExcess -ne (RDec '81721')) { throw 'Corrected excess-assets check failed.' }

$reported = @{
    O1 = RDec '663.54'
    O2 = RDec '434.18'
    O3 = RDec '154.40'
    O4 = RDec '17.56'
    O5 = RDec '0.00'
}

$audit = @()
foreach ($s in $scenarios) {
    $base = Run-Scenario $s $r $false $false
    if ($s.Id -eq 'O5') {
        # The accepted restructuring mechanism specifies no pre-event common
        # distribution and zero common recovery. Negative pre-event owner cash
        # is still an owner contribution and the common-equity floor applies.
        $ruptureUnfloored = $base.PVFlows + (RDec '0')
        $correctedEquity = if ($ruptureUnfloored -gt (RDec '0')) { $ruptureUnfloored } else { RDec '0' }
        $correctedPerShare = $correctedEquity / $shares
    } else {
        $correctedEquity = $base.EquityValue + $addedFinancingCash
        $correctedPerShare = $correctedEquity / $shares
    }
    $audit += [pscustomobject]@{
        Id = $s.Id
        Name = $s.Name
        Probability = $s.Probability
        PVForecast = $base.PVFlows
        PVTerminal = $base.PVTerminal
        PVForward = $base.PVForward
        OriginalExcess = $reportedExcess
        AddedCash = if ($s.Id -eq 'O5') { RDec '0' } else { $addedFinancingCash }
        CorrectedExcess = if ($s.Id -eq 'O5') { RDec '0' } else { $correctedExcess }
        Equity = $correctedEquity
        ExactPerShare = $correctedPerShare
        RoundedPerShare = [decimal]::Round($correctedPerShare, 2, [MidpointRounding]::AwayFromZero)
        ReportedPerShare = $reported[$s.Id]
        ModelResult = $base
        Scenario = $s
    }
}

foreach ($x in $audit) {
    if ($x.RoundedPerShare -ne $x.ReportedPerShare) {
        throw ("Reported value mismatch for {0}: recomputed {1}, reported {2}" -f $x.Id, (R2 $x.RoundedPerShare), (R2 $x.ReportedPerShare))
    }
}

$probabilitySum = RDec '0'
$weightedExact = RDec '0'
$weightedFromTable = RDec '0'
foreach ($x in $audit) {
    $probabilitySum += $x.Probability
    $weightedExact += $x.Probability * $x.ExactPerShare
    $weightedFromTable += $x.Probability * $x.RoundedPerShare
}
if ([math]::Abs([double]($probabilitySum - (RDec '1'))) -gt 0.000000001) {
    throw "Probability sum outside tolerance: $probabilitySum"
}
if ([decimal]::Round($weightedExact, 2, [MidpointRounding]::AwayFromZero) -ne (RDec '345.41')) {
    throw "Exact weighted-value mismatch: $weightedExact"
}
if ([decimal]::Round($weightedFromTable, 2, [MidpointRounding]::AwayFromZero) -ne (RDec '345.41')) {
    throw "Table weighted-value mismatch: $weightedFromTable"
}

# Recompute R3 on the required NOPAT / total-investment basis.
$terminalChecks = @()
$reportedTerminal = @{
    O1 = [pscustomobject]@{Reinv=RDec '0.2065'; GOver=RDec '0.1453'; Ronic=RDec '0.1410'}
    O2 = [pscustomobject]@{Reinv=RDec '0.4136'; GOver=RDec '0.0725'; Ronic=RDec '0.0821'}
    O3 = [pscustomobject]@{Reinv=RDec '0.7498'; GOver=RDec '0.0333'; Ronic=RDec '0.0325'}
    O4 = [pscustomobject]@{Reinv=RDec '1.1596'; GOver=RDec '0.0086'; Ronic=RDec '0.0085'}
}
foreach ($x in $audit | Where-Object { $_.Id -ne 'O5' }) {
    $last = $x.ModelResult.Rows[-1]
    $terminal = $x.ModelResult.Terminal
    $taxRate = $x.Scenario.TermTax
    $lastNopat = $last.EBIT * ((RDec '1') - $taxRate)
    $terminalNopat = $terminal.EBIT * ((RDec '1') - $taxRate)
    $reinvestmentRate = $terminal.NetInvestment / $terminalNopat
    $growthOverReinvestment = $x.Scenario.G / $reinvestmentRate
    $incrementalRonic = ($terminalNopat - $lastNopat) / $terminal.NetInvestment
    $terminalChecks += [pscustomobject]@{
        Id=$x.Id
        LastNopat=$lastNopat
        TerminalNopat=$terminalNopat
        NetInvestment=$terminal.NetInvestment
        Growth=$x.Scenario.G
        ReinvestmentRate=$reinvestmentRate
        GrowthOverReinvestment=$growthOverReinvestment
        IncrementalRonic=$incrementalRonic
    }
    $expected = $reportedTerminal[$x.Id]
    foreach ($pair in @(
        [pscustomobject]@{Actual=$reinvestmentRate;Expected=$expected.Reinv;Label='reinvestment'},
        [pscustomobject]@{Actual=$growthOverReinvestment;Expected=$expected.GOver;Label='g/reinvestment'},
        [pscustomobject]@{Actual=$incrementalRonic;Expected=$expected.Ronic;Label='RONIC'}
    )) {
        if ([decimal]::Round($pair.Actual, 4, [MidpointRounding]::AwayFromZero) -ne $pair.Expected) {
            throw ("R3 mismatch for {0} {1}: {2}" -f $x.Id, $pair.Label, $pair.Actual)
        }
    }
}

# The final JSON is deliberately constructed with only the three allowed keys.
$jsonText = @'
[
  {"name": "AI Platform", "probability": 0.18, "fair_value": 663.54},
  {"name": "Ad Flywheel", "probability": 0.42, "fair_value": 434.18},
  {"name": "Compute Treadmill", "probability": 0.27, "fair_value": 154.40},
  {"name": "Platform Contraction", "probability": 0.11, "fair_value": 17.56},
  {"name": "Funding Rupture", "probability": 0.02, "fair_value": 0.00}
]
'@
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne $audit.Count) { throw 'JSON outcome count mismatch.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $keys = @($parsed[$i].PSObject.Properties.Name | Sort-Object)
    $expectedKeys = @('fair_value','name','probability')
    if (($keys -join '|') -ne ($expectedKeys -join '|')) { throw "JSON keys mismatch at index $i." }
    if ($parsed[$i].name -ne $audit[$i].Name) { throw "JSON name mismatch at index $i." }
    if ([decimal]$parsed[$i].probability -ne $audit[$i].Probability) { throw "JSON probability mismatch at index $i." }
    if ([decimal]$parsed[$i].fair_value -ne $audit[$i].RoundedPerShare) { throw "JSON value mismatch at index $i." }
}

Write-Output "Known-answer: 100 / 4 = $known"
Write-Output ("Financing cash: preferred {0} + USD ({1} - {2}) {3} + euro ({4} - {5}) {6} = {7}; corrected excess assets {8}" -f $preferredReceipt,$usdAsAdjustedCash,$usdOpeningCash,$usdReceipt,$eurAsAdjustedCash,$eurOpeningCash,$eurReceipt,$addedFinancingCash,$correctedExcess)
Write-Output 'Changed valuation schedules: ID | PV forecast | PV terminal | PV forward | original excess | added financing cash | corrected excess | corrected equity | exact/share | reported/share'
foreach ($x in $audit | Where-Object { $_.Id -ne 'O5' }) {
    Write-Output ("{0} | {1:F6} | {2:F6} | {3:F6} | {4:F6} | {5:F6} | {6:F6} | {7:F6} | {8:F9} | {9:F2}" -f $x.Id,$x.PVForecast,$x.PVTerminal,$x.PVForward,$x.OriginalExcess,$x.AddedCash,$x.CorrectedExcess,$x.Equity,$x.ExactPerShare,$x.ReportedPerShare)
}
$rupture = $audit | Where-Object { $_.Id -eq 'O5' }
Write-Output ("O5 mechanism check: discounted pre-event owner cash {0:F6} + common recovery 0 = unfloored {0:F6}; common-equity floor = {1:F2}/share; no pre-event excess-asset or forward distribution" -f $rupture.PVForecast,$rupture.ExactPerShare)
Write-Output 'Terminal checks: ID | P10 NOPAT | P11 NOPAT | P11 net investment | g | NOPAT reinvestment | g/reinvestment | incremental NOPAT RONIC'
foreach ($x in $terminalChecks) {
    Write-Output ("{0} | {1:F6} | {2:F6} | {3:F6} | {4} | {5} | {6} | {7}" -f $x.Id,$x.LastNopat,$x.TerminalNopat,$x.NetInvestment,(RPct $x.Growth),(RPct $x.ReinvestmentRate),(RPct $x.GrowthOverReinvestment),(RPct $x.IncrementalRonic))
}
Write-Output ("Probability sum {0:F12}; weighted exact {1:F9}; weighted from displayed table {2:F9}; both round to 345.41" -f $probabilitySum,$weightedExact,$weightedFromTable)
Write-Output 'Final table check: ID | Name | Probability | exact/share | rounded/share | reported/share'
foreach ($x in $audit) {
    Write-Output ("{0} | {1} | {2:F2} | {3:F9} | {4:F2} | {5:F2}" -f $x.Id,$x.Name,$x.Probability,$x.ExactPerShare,$x.RoundedPerShare,$x.ReportedPerShare)
}
Write-Output 'JSON parse/schema/value check: PASS'
Write-Output $jsonText
