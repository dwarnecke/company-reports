param([switch]$Save)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# MarketScreener, Projected Income Statement, annual and quarterly, retrieved 2026-12-04.
# Billions of USD. 2028 Q4 is an inferred residual because the site ends its quarters at Q3.
$Fiscal = @{
    Revenue27=[decimal]'181.717'; Revenue28=[decimal]'336.371'
    NI27=[decimal]'56.860'; NI28=[decimal]'124.467'
}
$Q4 = @{
    Revenue26=[decimal]'22.748'; Revenue27=[decimal]'58.189'
    NI26=[decimal]'5.087'; NI27=[decimal]'23.405'
    Revenue28=$Fiscal.Revenue28-([decimal]'55.367'+[decimal]'70.609'+[decimal]'84.980')
    NI28=$Fiscal.NI28-([decimal]'22.961'+[decimal]'31.474'+[decimal]'43.304')
}
$FY27QuarterSumNI = [decimal]'10.935' + [decimal]'13.935' + [decimal]'17.606' + $Q4.NI27
$ShareCase = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$EndOfQ4 = [datetime]'2026-12-31'
$QuarterStart = [datetime]'2026-09-30'
$Days = [decimal]($EndOfQ4-$ValuationDate).Days / [decimal]($EndOfQ4-$QuarterStart).Days

function S([decimal]$amount,[int]$places=2) {
    ([decimal]::Round($amount,$places,[MidpointRounding]::AwayFromZero)).ToString("F$places",[cultureinfo]'en-US')
}
function Weighted([string]$field) {
    $sum = [decimal]0
    foreach ($row in $ShareCase) { $sum += [decimal]$row.Probability*[decimal]$row.$field }
    $sum
}
function Weight-Printed([string]$field) {
    $sum = [decimal]0
    foreach ($row in $ShareCase) { $sum += [decimal]$row.Probability*[decimal](S ([decimal]$row.$field)) }
    $sum
}
function Table-Line($values) { '| '+($values -join ' | ')+' |' }

$a = $ShareCase[0]
$consensus = for ($p=1; $p -le 2; $p++) {
    $fiscalYear = 26+$p
    $priorYear = $fiscalYear-1
    $outsideRevenue = $Fiscal["Revenue$fiscalYear"]+$Days*($Q4["Revenue$priorYear"]-$Q4["Revenue$fiscalYear"])
    $outsideNI = $Fiscal["NI$fiscalYear"]+$Days*($Q4["NI$priorYear"]-$Q4["NI$fiscalYear"])
    $aRev = [decimal]$a."P${p}Sales"; $aNI = [decimal]$a."P${p}NI"
    $scale = ($outsideRevenue-$aRev)*$aNI/$aRev
    $gap = $outsideNI-$aNI
    $taxBasisModelOnly = [decimal]$a."P${p}AccrualProxy" - $aNI
    [pscustomobject]@{Period=$p; OutsideRevenue=$outsideRevenue; OutsideNI=$outsideNI; OutsideEPS=$outsideNI/$ShareCount
        WeightedRevenue=(Weighted "P${p}Sales"); WeightedNI=(Weighted "P${p}NI"); WeightedEPS=(Weighted "P${p}NI")/$ShareCount
        ARevenue=$aRev; ANI=$aNI; AEPS=$aNI/$ShareCount
        Gap=$gap; Scale=$scale; Unallocated=$gap-$scale; ModelOnlyTaxBasis=$taxBasisModelOnly}
}
$fullP2Revenue = $Fiscal.Revenue28+$Days*($Q4.Revenue27-$Fiscal.Revenue28/4)
$fullP2NI = $Fiscal.NI28+$Days*($Q4.NI27-$Fiscal.NI28/4)
"Rebased FY28 Q4 implied sales=$($Q4.Revenue28) NI=$($Q4.NI28); FY27 published quarterly NI=$FY27QuarterSumNI, annual=$($Fiscal.NI27)"
"Alternate P2 with an even FY28 Q4, sales=$(S $fullP2Revenue), NI=$(S $fullP2NI)"
$consensus | Format-List

$probabilitySum=[decimal]0
$jsonRows=foreach ($row in $ShareCase) {
    $probability=[decimal]$row.Probability
    $probabilitySum += $probability
    if ($probability -ge [decimal]'.10' -and $probability % [decimal]'.05' -ne 0) { throw 'Invalid probability step' }
    if ($probability % [decimal]'.01' -ne 0 -or -not $row.ID -or -not $row.Name) { throw 'Invalid outcome record' }
    $name = ConvertTo-Json -InputObject $row.Name -Compress
    "  {`"name`": $name, `"probability`": $(S $probability), `"fair_value`": $(S ([decimal]$row.Fair))}"
}
$json = "[`n"+($jsonRows -join ",`n")+"`n]"
if ($probabilitySum -ne [decimal]1) { throw 'Probability check failed' }
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $ShareCase.Count) { throw 'JSON count check failed' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $row=$ShareCase[$i]; $obj=$parsed[$i]
    if (($obj.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON keys check failed' }
    if ($obj.name -ne $row.Name -or [decimal]$obj.probability -ne [decimal]$row.Probability -or
        [decimal]$obj.fair_value -ne [decimal](S ([decimal]$row.Fair))) { throw 'JSON content check failed' }
}
$phaseTotals = foreach ($key in 'Old','Spectrum','Moat','Grain','Fair') {
    [pscustomobject]@{Phase=$key; Full=(Weighted $key); Printed=(Weight-Printed $key)}
}
$phaseTotals | Format-List
"Printed fair value=$(S (Weight-Printed Fair))"

$tables=[Collections.Generic.List[string]]::new()
$tables.Add('| Period | A | B | C | D | E | F | G |')
$tables.Add('|---:|---:|---:|---:|---:|---:|---:|---:|')
$schedules = @{}
foreach ($row in $ShareCase) {
    if ($row.ID -eq 'H') { continue }
    $schedules[$row.ID] = Import-Csv (Join-Path $PSScriptRoot "03-refute-$($row.ID)-schedule.csv")
}
for ($index=0; $index -lt 20; $index++) {
    $items=foreach ($row in $ShareCase) {
        if ($row.ID -eq 'H') { continue }
        if ($index -ge $schedules[$row.ID].Count) { '-'; continue }
        $entry=$schedules[$row.ID][$index]
        "$(S ([decimal]$entry.NI) 1) / $(S ([decimal]$entry.Owner) 1) / $(S ([decimal]$entry.Debt) 1)"
    }
    $tables.Add((Table-Line (@($index+1)+$items)))
}
$tables.Add('')
$tables.Add('| ID | P1 other | P1 borrowing | Terminal NOPAT | Terminal NI | Terminal reinvestment | Terminal borrowing | Terminal OCF | PV explicit | PV terminal | Assigned excess assets |')
$tables.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $ShareCase) {
    if ($row.ID -eq 'H') { continue }
    $columns=foreach ($key in 'P1Other','P1Borrow','TerminalNOPAT','TerminalNI','TerminalInvestment','TerminalBorrow','TerminalOwner','PVOwner','PVTerminal','Assets') { S ([decimal]$row.$key) }
    $tables.Add((Table-Line (@($row.ID)+$columns)))
}
$tables.Add('')
$tables.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |')
$tables.Add('|---|---:|---:|---:|---:|')
foreach ($row in $ShareCase) {
    if ($row.ID -eq 'H') { continue }
    $columns=foreach ($field in 'Down','Up','NoBorrow','NoFade') { S ([decimal]$row.$field) }
    $tables.Add((Table-Line (@($row.ID)+$columns)))
}
$tables.Add('')
$tables.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$tables.Add('|---|---|---:|---:|')
$steps=@(
    @{Name='F1'; Before='Old'; After='Spectrum'; IDs='A','B','C','D','E','F','G'}
    @{Name='F2'; Before='Spectrum'; After='Moat'; IDs='A','G'}
    @{Name='F7'; Before='Moat'; After='Grain'; IDs='A','B','C','D','E','F','G'}
    @{Name='F8'; Before='Grain'; After='Fair'; IDs='A','B','C','D','E','F','G'}
)
foreach ($step in $steps) {
    foreach ($row in $ShareCase) {
        if ($row.ID -notin $step.IDs) { continue }
        $before=S ([decimal]$row.($step.Before)); $after=S ([decimal]$row.($step.After))
        $prob=S ([decimal]$row.Probability)
        $tables.Add((Table-Line @($step.Name,$row.ID,"$prob -> $prob","$before -> $after")))
    }
}
$tables.Add('')
$tables.Add($json)
if ($Save) {
    $tables | Set-Content (Join-Path $PSScriptRoot '03-refute-tables.md') -Encoding UTF8
    $consensus | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
}
