[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# MarketScreener Company Events and Financial Calendar, annual Net Sales and Net Income,
# retrieved December 4, 2026. Issuer 10-Q, September 2026, Item 1 for 9M GAAP actuals.
# Amounts in USD millions. Consensus EPS is re-derived from the net-income series.
$sales26 = [decimal]20830
$sales27 = [decimal]23476
$sales28 = [decimal]26145
$income26 = [decimal]1448
$income27 = [decimal]1955
$income28 = [decimal]2242
$sales9m26 = [decimal]15469.087
$income9m26 = [decimal]1092.226
$shares = [decimal]78.178413
$nonoperatingInterest = [decimal]239.359 * [decimal]0.039
$tax = [decimal]0.255
$stub26 = [decimal]27/92
$part27 = [decimal]338/365
$stub27 = [decimal]27/365
$part28 = [decimal]339/366

if (([decimal]40 * ([decimal]1/4) + [decimal]100 * ([decimal]1/2)) -ne 60) {
    throw 'Known stub calculation failed.'
}
$q4Sales26 = $sales26-$sales9m26
$q4Income26 = $income26-$income9m26
$consensus = @(
    [pscustomobject]@{ Revenue=$q4Sales26*$stub26+$sales27*$part27; NetIncome=$q4Income26*$stub26+$income27*$part27 }
    [pscustomobject]@{ Revenue=$sales27*$stub27+$sales28*$part28; NetIncome=$income27*$stub27+$income28*$part28 }
)
$modelPath = Join-Path $PSScriptRoot '03-refute-rebuild.ps1'
$model = @((& $modelPath -Report ConsensusInputs) | Where-Object { $_ -notmatch '^"Period"' })
$model = @(@('Period,CommonRevenue,CommonNI,CommonEPS,WeightedRevenue,WeightedNI,WeightedEPS,ERevenue,ENI')+$model | ConvertFrom-Csv)
for ($i=0; $i -lt $consensus.Count; $i++) {
    $street=$consensus[$i]
    $period=$model[$i]
    $aRevenue=[decimal]$period.CommonRevenue
    $aIncome=[decimal]$period.CommonNI
    $gap=$street.NetIncome-$aIncome
    $scale=($street.Revenue-$aRevenue)*($aIncome/$aRevenue)
    $combined=$gap-$scale
    'P{0}: consensus rev {1:F2}, NI {2:F2}, EPS {3:F2}; weighted rev {4:F2}, NI {5:F2}, EPS {6:F2}; A rev {7:F2}, NI {8:F2}, EPS {9:F2}' -f ($i+1),$street.Revenue,$street.NetIncome,($street.NetIncome/$shares),([decimal]$period.WeightedRevenue),([decimal]$period.WeightedNI),([decimal]$period.WeightedEPS),$aRevenue,$aIncome,([decimal]$period.CommonEPS)
    'P{0}: net income gap {1:F2}; scale {2:F2}; combined basis and margin {3:F2}; model-only known interest exclusion after tax {4:F2}' -f ($i+1),$gap,$scale,$combined,($nonoperatingInterest*(1-$tax))
}
'Q4 2026 implied from full-year series: revenue {0:F3}, GAAP-style net income {1:F3}' -f $q4Sales26,$q4Income26
