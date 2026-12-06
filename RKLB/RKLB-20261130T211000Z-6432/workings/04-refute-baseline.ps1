
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Filing amounts in USD millions, FY25, 9M26, 9M25 respectively.
# Source: each issuer's FY25 10-K and September 2026 10-Q financial statements.
$rocket = [ordered]@{
    Revenue = [decimal[]]@(601.799,702.248,422.147)
    Gross = [decimal[]]@(207.181,251.140,138.949)
    Research = [decimal[]]@(270.716,261.330,191.937)
    Sga = [decimal[]]@(165.303,182.482,124.808)
    Ebit = [decimal[]]@(-228.838,-192.672,-177.796)
    Net = [decimal[]]@(-198.209,-173.957,-145.287)
    DA = [decimal[]]@(43.935,57.651,29.191)
    Capex = [decimal[]]@(156.285,84.185,106.631)
    Sbc = [decimal[]]@(71.099,66.001,52.894)
    AcquisitionCash = [decimal[]]@(132.441,44.271,132.441)
    CFO = [decimal[]]@(-165.521,-127.254,-100.990)
}
$iridium = [ordered]@{
    Revenue = [decimal[]]@(871.659,690.027,658.719)
    Ebit = [decimal[]]@(235.980,116.339,180.731)
    Net = [decimal[]]@(114.372,138.169,89.507)
    DA = [decimal[]]@(210.207,169.698,157.479)
    Capex = [decimal[]]@(100.280,79.238,66.791)
    Sbc = [decimal[]]@(51.579,48.972,43.992)
    CFO = [decimal[]]@(400.073,281.706,291.478)
}
# Rocket Lab's nine working-capital cash effects are receivables, contracts, inventory,
# prepaids, suppliers, accruals, employee benefits, advances, other current liabilities.
$rocketWorking = @(
    ,[decimal[]]@(0.667,2.296,-39.885,-15.460,10.220,-1.931,1.523,-21.606,0.849)
    ,[decimal[]]@(-68.468,-60.769,-83.731,-20.501,6.892,-0.280,11.875,144.485,9.859)
    ,[decimal[]]@(-19.442,12.608,-25.567,-17.455,-1.634,2.671,43.417,-9.187,-1.358)
)
$rocketOtherWorking = @(
    ,[decimal[]]@(15.834,-11.507,0.223)
    ,[decimal[]]@(-48.622,-10.775,0.223)
    ,[decimal[]]@(10.132,-8.269,0.062)
)
# Iridium's separately printed deferred revenue cash movement combines maturities.
$iridiumWorking = @(
    ,[decimal[]]@(5.577,4.706,7.368,-4.705,-12.173,-10.238)
    ,[decimal[]]@(-0.817,11.297,-12.271,-9.707,20.513,-1.083)
    ,[decimal[]]@(4.813,5.342,2.940,-6.038,-14.035,-14.345)
)
$workingCases = @(,$rocketWorking) + @(,$rocketOtherWorking) + @(,$iridiumWorking)

# Check the trailing formula on a known input and independently reconcile reported EBIT.
$test = [decimal[]]@(100,90,75)
if ($test[0] + $test[1] - $test[2] -ne 115) { throw 'Known trailing check failed.' }
for ($i = 0; $i -lt 3; $i++) {
    if ($rocket.Gross[$i] - $rocket.Research[$i] - $rocket.Sga[$i] -ne $rocket.Ebit[$i]) { throw 'Rocket operating history did not reconcile.' }
}
for ($i = 0; $i -lt 3; $i++) {
    [decimal[]]$use = [decimal[]]::new(3)
    for ($p = 0; $p -lt 3; $p++) {
        foreach ($movement in $workingCases[$i][$p]) { $use[$p] -= $movement }
    }
    'WC group {0}: FY25={1:F3} / 9M26={2:F3} / 9M25={3:F3} / TTM={4:F3}' -f $i,$use[0],$use[1],$use[2],($use[0]+$use[1]-$use[2])
}
foreach ($company in @($rocket,$iridium)) {
    foreach ($entry in $company.GetEnumerator()) {
        $v=$entry.Value
        '{0,-18} FY25={1:F3} / 9M26={2:F3} / 9M25={3:F3} / TTM={4:F3}' -f $entry.Key,$v[0],$v[1],$v[2],($v[0]+$v[1]-$v[2])
    }
}


