$ErrorActionPreference = 'Stop'
$scenarioIds = @('A','B','C','D')
$units = 'USD millions except ratios and per-share values. Figures rounded for display. Costs and investment outflows are positive.'
$summary = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-summary.csv')
$longRunGrowth = .03
$tax = .24
$discount = .096
$protectedReturn = .16
$debtShare = 4500/6545
$excess = 1828.08913043478

function Number($value) { ([double]$value).ToString('#,0;-#,0;0',[cultureinfo]::InvariantCulture) }
function In-Order($values) { ($values | ForEach-Object { Number $_ }) -join ' / ' }
function Per-Share($value) { '$' + ([decimal]$value).ToString('0.00',[cultureinfo]::InvariantCulture) }

$lines = @('# Revised schedules', '', $units, '', 'Family order is AEC / AutoCAD / Manufacturing / Media and Other / MaintainX. Delivery excludes acquired amortization, which is included separately. R&D and other operating costs carry SBC. Operating liabilities exclude debt. Assets equal operating liabilities plus debt and operating equity at full precision.')
$terminal = @('| ID | Year-11 EBIT / NOPAT | Interest / NI | Net investment / borrowing | Owner cash flow | Terminal value | Explicit PV / terminal PV | Equity per share |', '|---|---:|---:|---:|---:|---:|---:|---:|')
foreach($id in $scenarioIds) {
    $case = $summary | Where-Object ID -EQ $id
    $schedule = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv"))
    $operations = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-operations.csv"))
    $lines += '', "### $id - $($case.Name)", '', '| P | Revenue | AEC / CAD / Mfg / Media / MX | Delivery / S&M / R&D / G&A / amort. / exit | EBIT / interest / tax / NI | Capex / D&A / WC investment / other | Net inv. / borrowing | Owner CF / PV | Assets / op. liabilities / debt / op. equity |', '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    for($i=0; $i -lt $schedule.Count; $i++) {
        $s = $schedule[$i]
        $o = $operations[$i]
        $families = In-Order @($o.AEC,$o.AutoCAD,$o.Manufacturing,$o.MediaOther,$o.MaintainX)
        $costs = In-Order @($o.Direct,$o.Sales,$o.RD,$o.GA,$s.IntAmort,$o.Exit)
        $earnings = In-Order @($s.EBIT,$s.Interest,$s.Tax,$s.NetIncome)
        $capital = In-Order @($s.Capex,$s.DA,$s.WCInvestment,$s.OtherInvestment)
        $funding = In-Order @($s.NetInvestment,$s.Borrowing)
        $cash = In-Order @($s.OwnerCF,$s.PV)
        $balance = In-Order @($s.OperatingAssets,$s.OperatingLiabilities,$s.Debt,$s.OperatingEquity)
        $lines += "| $($s.Year) | $(Number $s.Sales) | $families | $costs | $earnings | $capital | $funding | $cash | $balance |"
    }
    $termEbit = [double]$schedule[-1].EBIT*(1+$longRunGrowth)
    $nopat = $termEbit*(1-$tax)
    $return = $protectedReturn
    if($id -eq 'C') { $return = $discount }
    $invest = $longRunGrowth/$return*$nopat
    $borrow = $debtShare*$invest
    $terminal += "| $id | $(In-Order @($termEbit,$nopat)) | $(In-Order @($case.TerminalInterest,$case.TerminalNI)) | $(In-Order @($invest,$borrow)) | $(Number $case.TerminalOwner) | $(Number $case.TV) | $(In-Order @($case.PVExplicit,$case.PVTerminal)) | $(Per-Share $case.Corrected) |"
    if([math]::Abs(([double]$case.TerminalNI-$invest+$borrow)-[double]$case.TerminalOwner) -gt .000001) { throw "Terminal check failed: $id" }
}
$lines += '', '### Terminal reconciliation', '', "Each continuing outcome adds $(Number $excess) of common excess assets after discounting.", ''
$lines += $terminal
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md')
$lines
