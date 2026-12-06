$ErrorActionPreference = 'Stop'

# Source columns: FY2025, FY2024, FY2023, 9M2026, 9M2025. USD thousands.
# FY2025 10-K F-4/F-6 and Q3 2026 10-Q pages 4 and 6.
$inputs = [ordered]@{
    'Revenue'                             = @(67671, 57877, 36275, 29870, 44654)
    'Research and development'            = @(388861, 466311, 435069, 246678, 300209)
    'General and administrative'         = @(119800, 125829, 116497, 118809, 86725)
    'Operating income'                    = @(-440990, -534263, -515291, -335617, -342280)
    'Net income'                          = @(-412694, -519021, -481192, -330350, -316908)
    'D&A'                                 = @(9767, 10285, 8976, 6207, 7387)
    'Gross cash capex'                     = @(1129, 5778, 13985, 2776, 1003)
    'SBC'                                 = @(80219, 154273, 134050, 45950, 63480)
    'Cash flow from operations'            = @(-394736, -348880, -394086, -285889, -325451)
    'Receivables cash effect'              = @(-951, 27939, -32688, 1969, -2533)
    'Prepaids and other current assets'    = @(-26352, 5184, -27168, -11188, -17662)
    'Payables cash effect'                 = @(5987, 6800, 2522, -9167, -972)
    'Accrued expenses cash effect'         = @(-5271, -10383, 6024, -3093, -14298)
    'Deferred revenue cash effect'         = @(-28111, -22076, -2778, -7290, -14131)
    'Separately reported cash acquisitions and capitalized intangibles' = @(0, 0, 0, 0, 0)
}
$workingCapitalRows = @('Receivables cash effect', 'Prepaids and other current assets', 'Payables cash effect', 'Accrued expenses cash effect', 'Deferred revenue cash effect')
$workingCapital = foreach ($index in 0..4) {
    $cashEffect = [decimal]0
    foreach ($name in $workingCapitalRows) { $cashEffect += [decimal]$inputs[$name][$index] }
    -$cashEffect
}
$inputs['Working-capital investment'] = @($workingCapital)

function Get-TrailingAmount([decimal]$year, [decimal]$current, [decimal]$prior) {
    $year + $current - $prior
}
if ((Get-TrailingAmount 100 75 70) -ne [decimal]105) { throw 'Trailing amount check failed.' }

'| Line ($m) | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
'|---|---:|---:|---:|---:|'
foreach ($name in $inputs.Keys) {
    $v = $inputs[$name]
    $ttm = Get-TrailingAmount $v[0] $v[3] $v[4]
    '| {0} | {1:F3} | {2:F3} | {3:F3} | {4:F3} |' -f $name, ($ttm / [decimal]1000), ([decimal]$v[0] / 1000), ([decimal]$v[1] / 1000), ([decimal]$v[2] / 1000)
}
