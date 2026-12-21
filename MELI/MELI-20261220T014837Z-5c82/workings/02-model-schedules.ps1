$ErrorActionPreference = 'Stop'
$annual = Import-Csv "$PSScriptRoot\02-model-annual.csv"
$terminal = Import-Csv "$PSScriptRoot\02-model-terminal.csv"
$values = Import-Csv "$PSScriptRoot\02-model-values.csv"
$cycle = Import-Csv "$PSScriptRoot\02-model-cycle-check.csv"
$operations = Import-Csv "$PSScriptRoot\02-model-segments.csv"

function Amount($value) { '{0:0.00;-0.00;0.00}' -f [double]$value }
function Percent($value) { '{0:0.0%;-0.0%;0.0%}' -f [double]$value }
function Join-Amounts($values) { ($values | ForEach-Object { Amount $_ }) -join '/' }
function Row($cells) { '| ' + ($cells -join ' | ') + ' |' }

$report = @(foreach ($end in $terminal) {
    $id = $end.ID
    $trajectory = @($annual | Where-Object ID -eq $id)
    $stress = $cycle | Where-Object ID -eq $id
    $caseValue = $values | Where-Object ID -eq $id
    "### $id. $($caseValue.Name)"
    ''
    '| P | Rev / growth | BR/MX/AR/Other | EBIT / margin | Interest / tax / NI | Capex/D&A/change WC/other inv. | Net invest / borrow / OCF | PP&E/WC/net credit/other | Debt / op. equity |'
    '|---:|---|---|---|---|---|---|---|---|'
    foreach ($a in $trajectory) {
        Row @($a.Period, "$(Amount $a.Revenue) / $(Percent $a.Growth)", (Join-Amounts @($a.Brazil,$a.Mexico,$a.Argentina,$a.OtherRevenue)),
            "$(Amount $a.EBIT) / $(Percent $a.Margin)", (Join-Amounts @($a.Interest,$a.Tax,$a.NetIncome)),
            (Join-Amounts @($a.Capex,$a.DA,$a.WCI,$a.OtherInvestment)), (Join-Amounts @($a.NetInvestment,$a.NetBorrowing,$a.OCF)),
            (Join-Amounts @($a.Fixed,$a.WC,$a.NetCredit,$a.OtherNet)), (Join-Amounts @($a.Debt,$a.Equity)))
    }
    ''
    'P3 margin shock ' + (Percent $stress.MarginDifference) + '. P5/P10 ' + (Join-Amounts @($end.P5,$end.P10)) + '. PV cash/terminal ' + (Join-Amounts @($end.PVExplicit,$end.PVTerminal)) + '. Value ' + (Amount $end.Value) + '.'
    ''
})
$report | Set-Content -Encoding UTF8 "$PSScriptRoot\02-model-schedules.md"
$report

'| ID | Terminal sales | EBIT | NOPAT | Interest | NI | Invest | Borrow | OCF | Undiscounted terminal | PV years 1-10 | PV terminal |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($t in $terminal) {
    Row (@($t.ID)+@(@($t.TerminalRevenue,$t.TerminalEBIT,$t.TerminalNOPAT,$t.TerminalInterest,$t.TerminalIncome,
        $t.TerminalInvestment,$t.TerminalBorrowing,$t.TerminalOCF,$t.TerminalValue,$t.PVExplicit,$t.PVTerminal) | ForEach-Object {Amount $_}))
}

'| ID | Commerce/Fintech P1 | Commerce/Fintech P10 | Goods/parcel/processing P10 | Funding/loss/servicing P10 | Selling & local / Tech / Admin P10 | Capex/D&A % P10 |'
'|---|---|---|---|---|---|---|'
foreach ($t in $terminal) {
    $id=$t.ID
    $first=$annual | Where-Object { $_.ID -eq $id -and $_.Period -eq '1' }
    $last=$annual | Where-Object { $_.ID -eq $id -and $_.Period -eq '10' }
    $geo=$operations | Where-Object { $_.ID -eq $id -and $_.Period -eq '10' }
    $denominator=[double]$last.Revenue
    $costRates = @(foreach($field in 'Goods','Parcel','Processing','Funding','Loss','Servicing','LocalOpex') {
        $amount=($geo | ForEach-Object { [double]$_.$field } | Measure-Object -Sum).Sum
        Percent ($amount/$denominator)
    })
    Row @($id,(Join-Amounts @($first.Commerce,$first.Fintech)),(Join-Amounts @($last.Commerce,$last.Fintech)),
        ($costRates[0..2] -join '/'),($costRates[3..5] -join '/'),($costRates[6]+'/'+(Percent ([double]$last.Technology/$denominator))+'/'+(Percent ([double]$last.Admin/$denominator))),
        ((Percent ([double]$last.Capex/$denominator))+'/'+(Percent ([double]$last.DA/$denominator))))
}
