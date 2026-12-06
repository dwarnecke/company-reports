Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Independent refute-stage recomputation from the 2025 10-K and 2026 Q3 10-Q.
# USD millions. TTM = FY2025 + 9M2026 - 9M2025.

$Inputs = [ordered]@{
    Revenue = @([decimal]67.671,[decimal]29.870,[decimal]44.654)
    NetIncomeCommon = @([decimal]-412.694,[decimal]-330.350,[decimal]-316.908)
    DA = @([decimal]9.767,[decimal]6.207,[decimal]7.387)
    Capex = @([decimal]1.129,[decimal]2.776,[decimal]1.003)
    SBC = @([decimal]80.219,[decimal]45.950,[decimal]63.480)
    WorkingCapitalInvestment = @([decimal]54.698,[decimal]28.769,[decimal]49.596)
    CFO = @([decimal]-394.736,[decimal]-285.889,[decimal]-325.451)
}

[decimal]$Control = 2 + 3
if ($Control -ne 5) { throw 'Control failed' }

foreach ($Line in $Inputs.GetEnumerator()) {
    [decimal]$TTM = $Line.Value[0] + $Line.Value[1] - $Line.Value[2]
    Write-Output ("{0}|FY2025={1:F3}|9M2026={2:F3}|9M2025={3:F3}|TTM={4:F3}" -f $Line.Key,$Line.Value[0],$Line.Value[1],$Line.Value[2],$TTM)
}

[decimal]$Rate = [decimal]0.0510 + [decimal]0.0441
[decimal]$CashAndSecurities = 156.098 + 318.012 + 140.697
[decimal]$Excess = $CashAndSecurities - 200 + 11.497
[decimal]$Shares = 140.358512 + 6.298156 + 5.700490
[decimal]$IC = 613.089 + 73.731 - $Excess
[decimal]$Leverage = 73.731 / $IC
Write-Output ("CONTROL={0:F0}|r={1:P4}|liquid={2:F3}|excess={3:F3}|shares={4:F6}|IC={5:F3}|L={6:P8}" -f $Control,$Rate,$CashAndSecurities,$Excess,$Shares,$IC,$Leverage)
