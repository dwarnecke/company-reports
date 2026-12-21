$ErrorActionPreference = 'Stop'
$Inputs = Import-Csv (Join-Path $PSScriptRoot '03-refute-workings.csv')
$Schedule = Import-Csv (Join-Path $PSScriptRoot '03-refute-revised-schedules.csv')
$Consensus = Import-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$Json = Get-Content -Raw (Join-Path $PSScriptRoot '03-refute-outcomes.json') | ConvertFrom-Json
$Lines = [System.Collections.Generic.List[string]]::new()
$Culture = [Globalization.CultureInfo]::InvariantCulture
function Display([double]$Value,[string]$Format='N1') { $Value.ToString($Format,$Culture) }

if ($Json.Count -ne $Inputs.Count) { throw 'Outcome count mismatch' }
$TotalProbability=[decimal]0
$Weighted=[decimal]0
$RoicStress=0.0
for ($i=0; $i -lt $Inputs.Count; $i++) {
    $Actual=$Inputs[$i]
    $Entry=$Json[$i]
    $FairValue=[math]::Round([decimal]$Actual.Corrected,2)
    if ($Entry.name -ne $Actual.Name -or [decimal]$Entry.probability -ne [decimal]$Actual.Probability -or [decimal]$Entry.fair_value -ne $FairValue) { throw 'JSON and workings do not match' }
    $TotalProbability+=[decimal]$Entry.probability
    $Weighted+=[decimal]$Entry.probability*$FairValue
    if ($Actual.ID -ne 'F') { $RoicStress+=[double]$Actual.Probability*[double]$Actual.ReturnAtDiscount }
}
if ($TotalProbability -ne 1) { throw 'Probabilities must sum to one' }

foreach ($Case in $Inputs) {
    if ($Case.ID -eq 'F') { continue }
    $Years=@($Schedule | Where-Object ID -eq $Case.ID)
    if ($Years.Count -ne 10) { throw 'Annual schedule is incomplete' }
    $Lines.Add('### '+$Case.ID+' '+$Case.Name)
    $Lines.Add('')
    $Lines.Add('| Period | Interest | Cash tax | Net income | Net borrowing | Owner cash flow | Closing debt | Operating equity | PV of owner cash |')
    $Lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($Year in $Years) {
        $Cells = @($Year.P)
        foreach ($Key in @('Interest','Tax','NetIncome','Borrowing','Owner','Debt','Equity','PV')) { $Cells += Display $Year.$Key }
        $Lines.Add('| '+($Cells -join ' | ')+' |')
    }
    $Lines.Add('')
}
$Lines.Add('| ID | P11 EBIT | NOPAT | Interest | Tax | Net income | Net investment | Net borrowing | Owner cash flow | PV explicit | PV terminal |')
$Lines.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($Case in $Inputs | Where-Object ID -ne F) {
    $Cells=@($Case.ID)
    foreach ($Key in @('TerminalEBIT','TerminalNOPAT','TerminalInterest','TerminalTax','TerminalNetIncome','TerminalInvestment','TerminalBorrowing','TerminalCF','ExplicitPV','TerminalPV')) { $Cells += Display $Case.$Key }
    $Lines.Add('| '+($Cells -join ' | ')+' |')
}
$Lines.Add('')
$Lines.Add('| Period | Series | Revenue | Net income | EPS |')
$Lines.Add('|---|---|---:|---:|---:|')
foreach ($Row in $Consensus) { $Lines.Add('| '+(@($Row.Period,$Row.Series,(Display $Row.Revenue),(Display $Row.Income),(Display $Row.EPS 'N2')) -join ' | ')+' |') }
$Lines.Add('')
$Lines.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |')
$Lines.Add('|---|---:|---:|---:|---:|')
foreach ($Case in $Inputs) { $Lines.Add('| '+(@($Case.ID,(Display $Case.Minus100 'N2'),(Display $Case.Plus100 'N2'),(Display $Case.NoDebt 'N2'),(Display $Case.Peak 'N2')) -join ' | ')+' |') }
$Lines.Add('')
$Lines.Add('| Finding | ID | Probability before -> after | Value before -> after |')
$Lines.Add('|---|---|---:|---:|')
$Steps=@('Rebuilt','F1','F2','F3','F4','Corrected')
for ($i=1; $i -lt $Steps.Count; $i++) {
    foreach ($Case in $Inputs | Where-Object ID -ne F) {
        $Probability=(Display $Case.Probability '0.00')+' -> '+(Display $Case.Probability '0.00')
        $Value=(Display $Case.($Steps[$i-1]) '0.00000')+' -> '+(Display $Case.($Steps[$i]) '0.00000')
        $Lines.Add('| '+(@(('F'+$i),$Case.ID,$Probability,$Value) -join ' | ')+' |')
    }
}
$Lines.Add('')
$Lines.Add(('Weighted value from displayed rows {0:F4}, to the cent {0:F2}. Probabilities sum to {1:F2}.' -f $Weighted,$TotalProbability))
$Lines.Add('')
$Lines.Add('| ID | Name | Probability | Per-share value |')
$Lines.Add('|---|---|---:|---:|')
for ($i=0; $i -lt $Json.Count; $i++) {
    $Entry=$Json[$i]
    $Lines.Add('| '+(@($Inputs[$i].ID,$Entry.name,(Display $Entry.probability '0.00'),(Display $Entry.fair_value '0.00')) -join ' | ')+' |')
}
$Lines | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-tables.md')
$Lines
'Weighted terminal return stress with R = r in every going concern: {0:F4}' -f $RoicStress
