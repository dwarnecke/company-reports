$ErrorActionPreference = 'Stop'
$Annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual.csv')
$Summary = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-outcomes.csv')
$Matrix = [Collections.Generic.List[string]]::new()
$Matrix.Add('# Annual forecast schedules')
$Matrix.Add('')
$Matrix.Add('USD billions, except percentages. Each series runs from P1 to P10. Rounding in this report is for display. Full precision and detailed segment costs are in 02-model-annual.csv.')
$LineNames = [ordered]@{
    Mobility='Mobility revenue'; Delivery='Standalone Delivery revenue'; Target='Acquired Delivery revenue'; Freight='Freight revenue'
    Revenue='Revenue'; EBIT='Operating income'; SBC='SBC included in cost'; InsuranceIncome='Income on operating insurance assets'
    Interest='Interest'; CashTax='Cash tax'; NCIIncome='Minority net income'; NetIncome='Common net income'
    DA='D&A'; Capex='Capex'; WC='Working-capital investment'; Other='Other net investment'; Borrow='Net borrowing'
    OwnerCF='Owner cash flow'; ReleasedPledge='Released nonoperating collateral'; PV='Present value of total cash'
    OperatingCash='Minimum operating cash'; TradeNet='Net trade working capital'; ClaimReserves='Claims reserves'
    ClaimCollateral='Claims collateral'; Plant='Plant and amortizing assets'; GoodwillAndOtherCapital='Goodwill and other invested capital'
    DeferredTax='Deferred tax assets'; OtherOpAssetsNet='Other net operating assets'; OperatingCapital='Net operating capital'
    Debt='Debt'; CommonBook='Common operating book equity'; MinorityBook='Minority operating book equity'
}
foreach ($Case in $Summary) {
    $Matrix.Add('')
    $Matrix.Add("## $($Case.ID)")
    $Matrix.Add('')
    $Matrix.Add(('Fair value ${0:N2} per share, unfloored ${1:N2}. Explicit PV ${2:N2}bn, terminal PV ${3:N2}bn and excess assets ${4:N2}bn.' -f
        [decimal]$Case.Base,[decimal]$Case.Raw,[decimal]$Case.ExplicitPV,[decimal]$Case.TerminalPV,[decimal]$Case.Excess))
    if ($Case.ID -eq 'I') { continue }
    $Matrix.Add('')
    $Matrix.Add('| Line | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |')
    $Matrix.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    $Rows = @($Annual | Where-Object ID -eq $Case.ID)
    foreach ($Key in $LineNames.Keys) {
        $Cells = foreach ($Row in $Rows) { '{0:N2}' -f [decimal]$Row.$Key }
        $Matrix.Add('| ' + $LineNames[$Key] + ' | ' + ($Cells -join ' | ') + ' |')
    }
    $Matrix.Add('')
    $Matrix.Add('Operating capital equals debt plus common and minority operating book equity throughout.')
}
$Matrix | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
