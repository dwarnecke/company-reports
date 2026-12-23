# Display and consistency checks for forecasts written by 02-model-dcf.ps1.
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$Culture = [cultureinfo]::InvariantCulture
$Annual = Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
$Terminal = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$Outcomes = Import-Csv (Join-Path $PSScriptRoot '02-model-outcomes.csv')
$Sensitivity = Import-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$Fields = @('CPU AI Network','Client Gaming Embedded','Revenue','COGS Research Sales SBC','CapacityLoss AcquiredAmort','EBIT','Interest Tax Income','Capex DA DeltaWC OtherInvestment','NetInvestment Borrow OwnerCF','NetWorking PPE Intangibles','Capital Debt OperatingEquity')
$Headings = @('CPU / AI / Net','Client / Game / Emb','Rev','COGS / R&D / SG&A / SBC','Loss / Amort','EBIT','Int / Tax / NI','Capex / D&A / dWC / Other','Inv / Borrow / OCF','WC / PPE / Intang','IC / Debt / Eq')

function Format-Data($value,[string]$format) { ([double]$value).ToString($format,$Culture) }

$Lines = [Collections.Generic.List[string]]::new()
foreach ($case in $ScenarioInputs) {
    $periods = @($Annual | Where-Object ID -eq $case.ID)
    if ($periods.Count -ne 10) { throw "$($case.ID) incomplete." }
    $trough = $periods[$case.Cycle-1]
    $prior = $periods[$case.Cycle-2]
    if (([double]$prior.Margin-[double]$trough.Margin -lt .036d) -or [double]$trough.Growth -gt -.08d) { throw "$($case.ID) misses cycle stress." }
    $Lines.Add("### $($case.ID) $($case.Name)")
    $Lines.Add('')
    $Lines.Add('| P | '+($Headings -join ' | ')+' |')
    $Lines.Add('|---:|' + ((1..$Headings.Count | ForEach-Object {'---:'}) -join '|')+'|')
    foreach ($row in $periods) {
        if ([math]::Abs(([double]$row.Capital-[double]$row.Debt-[double]$row.OperatingEquity)) -gt 1e-7) { throw 'Unbalanced schedule.' }
        if ([math]::Abs(([double]$row.Income-[double]$row.NetInvestment+[double]$row.Borrow-[double]$row.OwnerCF)) -gt 1e-7) { throw 'Owner cash flow mismatch.' }
        $cells = foreach ($field in $Fields) {
            ($field.Split(' ') | ForEach-Object { Format-Data $row.$_ '0.0' }) -join '/'
        }
        $Lines.Add('| '+$row.Period+' | '+($cells -join ' | ')+' |')
    }
    $Lines.Add('')
}
$Lines | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-compact.md')
$Lines

'| ID | T rev | EBIT | NOPAT | Interest | NI | Net inv | Ordinary | Borrow | OCF | TV | Explicit PV | TV PV | Ownership | Equity |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($row in $Terminal) {
    $metrics = 'Revenue','EBIT','NOPAT','Interest','Income','NetInvestment','OrdinaryInvestment','Borrow','OCF','TerminalValue','ExplicitPV','TerminalPV','Stake','Equity'
    $cells = foreach ($metric in $metrics) {
        $format = if ($metric -eq 'Stake') {'P1'} else {'N2'}
        Format-Data $row.$metric $format
    }
    '| '+$row.ID+' | '+($cells -join ' | ')+' |'
}

foreach ($row in $Outcomes) {
    $s = $Sensitivity | Where-Object ID -eq $row.ID
    '{0} outcomes and sensitivities {1} / {2} / {3} / {4} / {5}' -f $row.ID,(Format-Data $row.Value 'N2'),(Format-Data $s.Minus100 'N2'),(Format-Data $s.Plus100 'N2'),(Format-Data $s.NoBorrow 'N2'),(Format-Data $s.Peak 'N2')
}
