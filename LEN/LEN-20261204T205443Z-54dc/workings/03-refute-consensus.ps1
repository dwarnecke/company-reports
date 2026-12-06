param([switch]$WriteTables)
$ErrorActionPreference = 'Stop'

# November fiscal-year consensus in USD millions. FY2029 supplies only the P2 four-day stub.
# FY2027–28: https://www.marketscreener.com/quote/stock/LENNAR-CORPORATION-13379/finances/
# FY2029: https://simplywall.st/stocks/us/consumer-durables/nyse-len/lennar/future
$streetSales = [decimal[]](31825,33367,37800)
$streetIncome = [decimal[]](1128,1431,2000)
$streetEPS = [decimal[]]('4.901','6.44','9.86')
$shareBasis = [decimal]'237.900239'
$ignored = . (Join-Path $PSScriptRoot '03-refute-dcf.ps1')

$diagnostics = for ($i=0; $i -lt 2; $i++) {
    $fullDays = 365 + [int][datetime]::IsLeapYear(2027+$i)
    $stubDays = 365 + [int][datetime]::IsLeapYear(2028+$i)
    $streetRev = $streetSales[$i]*($fullDays-4)/$fullDays + $streetSales[$i+1]*4/$stubDays
    $streetNet = $streetIncome[$i]*($fullDays-4)/$fullDays + $streetIncome[$i+1]*4/$stubDays
    $modal = $revised[0].Rows[$i]
    $weight = [decimal]0
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($outcome in $revised[0..2]) {
        $weightedSales += $outcome.P * $outcome.Rows[$i].Revenue
        $weightedIncome += $outcome.P * $outcome.Rows[$i].Net
        $weight += $outcome.P
    }
    $scale = ($streetRev - $modal.Revenue) * ($modal.Net / $modal.Revenue)
    $gap = $streetNet - $modal.Net
    $unallocated = $gap - $scale
    if ([Math]::Abs($scale + $unallocated - $gap) -gt [decimal]'0.000000001') { throw 'Gap reconciliation failed' }
    [pscustomobject]@{
        Period=$i+1; ConsensusRevenue=$streetRev; ConsensusNI=$streetNet; ConsensusFixedEPS=$streetNet/$shareBasis
        PublishedEPS=$streetEPS[$i]; WeightedRev=$weightedSales/$weight; WeightedNI=$weightedIncome/$weight
        WeightedEPS=$weightedIncome/$weight/$shareBasis; ModalRev=$modal.Revenue; ModalNI=$modal.Net
        ModalEPS=$modal.Net/$shareBasis; Gap=$gap; Scale=$scale; BasisPlusMargin=$unallocated
    }
}

$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('| Period | Series | Revenue | Net income | EPS |')
$lines.Add('| --- | --- | ---: | ---: | ---: |')
foreach ($item in $diagnostics) {
    $lines.Add(('| P{0} | Consensus, rebased | {1:N1} | {2:N1} | {3:F2} |' -f $item.Period,$item.ConsensusRevenue,$item.ConsensusNI,$item.ConsensusFixedEPS))
    $lines.Add(('| P{0} | Probability-weighted, conditional on going concern | {1:N1} | {2:N1} | {3:F2} |' -f $item.Period,$item.WeightedRev,$item.WeightedNI,$item.WeightedEPS))
    $lines.Add(('| P{0} | A, Lot Access Holds | {1:N1} | {2:N1} | {3:F2} |' -f $item.Period,$item.ModalRev,$item.ModalNI,$item.ModalEPS))
}
$lines.Add('')
$lines.Add('| Period | Net income gap | Basis | Scale | Margin |')
$lines.Add('| --- | ---: | --- | ---: | --- |')
foreach ($item in $diagnostics) {
    $lines.Add(('| P{0} | {1:+0.00;-0.00;0.00} | Not computable | {2:+0.00;-0.00;0.00} | Not computable. Basis plus margin {3:+0.00;-0.00;0.00} |' -f $item.Period,$item.Gap,$item.Scale,$item.BasisPlusMargin))
}
$lines
if ($WriteTables) { $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8 }
