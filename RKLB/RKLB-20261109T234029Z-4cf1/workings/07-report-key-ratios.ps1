# Report-only presentation ratios from the reviewed schedules.
# USD millions; no valuation assumptions are changed.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$Known = [decimal]10 / [decimal]4
if ($Known -ne [decimal]2.5) { throw 'Decimal test failed' }

$Rows = @(
    [pscustomobject]@{Name='Integrated platform'; Period='P1'; Revenue=[decimal]1553; Cash=[decimal](-341.098093)},
    [pscustomobject]@{Name='Integrated platform'; Period='P5'; Revenue=[decimal]3593.1; Cash=[decimal](-257.309882)},
    [pscustomobject]@{Name='Integrated platform'; Period='P10'; Revenue=[decimal]4916.5; Cash=[decimal]163.209475},
    [pscustomobject]@{Name='Integrated platform'; Period='Terminal'; Revenue=[decimal]5064.0; Cash=[decimal]175.524202},
    [pscustomobject]@{Name='Organic launch prime'; Period='P1'; Revenue=[decimal]1180; Cash=[decimal](-488.560838)},
    [pscustomobject]@{Name='Organic launch prime'; Period='P5'; Revenue=[decimal]2215.1; Cash=[decimal](-79.462604)},
    [pscustomobject]@{Name='Organic launch prime'; Period='P10'; Revenue=[decimal]3170.5; Cash=[decimal]179.911459},
    [pscustomobject]@{Name='Organic launch prime'; Period='Terminal'; Revenue=[decimal]3265.62; Cash=[decimal]191.316204},
    [pscustomobject]@{Name='Network integrator'; Period='P1'; Revenue=[decimal]1553; Cash=[decimal](-333.365440)},
    [pscustomobject]@{Name='Network integrator'; Period='P5'; Revenue=[decimal]3150; Cash=[decimal](-268.374449)},
    [pscustomobject]@{Name='Network integrator'; Period='P10'; Revenue=[decimal]3915; Cash=[decimal]25.567041},
    [pscustomobject]@{Name='Network integrator'; Period='Terminal'; Revenue=[decimal]4012.875; Cash=[decimal]29.799102},
    [pscustomobject]@{Name='Aerospace retrenchment'; Period='P1'; Revenue=[decimal]1180; Cash=[decimal](-488.560838)},
    [pscustomobject]@{Name='Aerospace retrenchment'; Period='P5'; Revenue=[decimal]1658; Cash=[decimal]15.940987},
    [pscustomobject]@{Name='Aerospace retrenchment'; Period='P10'; Revenue=[decimal]1880; Cash=[decimal]58.451382},
    [pscustomobject]@{Name='Aerospace retrenchment'; Period='Terminal'; Revenue=[decimal]1917.6; Cash=[decimal]60.052718},
    [pscustomobject]@{Name='Financial restructuring'; Period='P1'; Revenue=[decimal]1513; Cash=[decimal](-498.892642)}
)

Write-Output "DECIMAL_TEST 10/4=$Known PASS"
foreach ($Row in $Rows) {
    [decimal]$Margin = $Row.Cash / $Row.Revenue
    Write-Output ("{0} {1} margin={2}%" -f $Row.Name,$Row.Period,(($Margin*100).ToString('0.00')))
}
