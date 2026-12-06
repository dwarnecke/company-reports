# Judgment inputs. Members in millions, annual premium in USD, other sales in USD billions.
$medicareMarket2036 = [decimal]81
$maMarket2036 = [decimal]46
$reformedMaMarket2036 = [decimal]37
$outcomes = @(
    [pscustomobject]@{ ID='A'; Probability='0.50'; Members5='7.4'; Members10='9.0'; Price5=20000; Price10=23000; Other5=27; Other10=33; MA2036=$maMarket2036 }
    [pscustomobject]@{ ID='B'; Probability='0.25'; Members5='6.0'; Members10='6.5'; Price5=20000; Price10=23000; Other5=25; Other10=30; MA2036=$maMarket2036 }
    [pscustomobject]@{ ID='C'; Probability='0.15'; Members5='8.4'; Members10='10.8'; Price5=20000; Price10=23000; Other5=34; Other10=47; MA2036=$maMarket2036 }
    [pscustomobject]@{ ID='D'; Probability='0.08'; Members5='5.3'; Members10='5.0'; Price5=18000; Price10=20000; Other5=25; Other10=31; MA2036=$reformedMaMarket2036 }
)
$restructuringProbability = [decimal]'0.02'
# September 2026 10-Q MD&A, individual and group MA rows. USD millions, people in millions.
$maRevenueQ3 = [decimal]28619 + [decimal]2793
$maMembersQ3End = [decimal]'6.4569' + [decimal]'0.7283'
$maRevenueQ3Prior = [decimal]22456 + [decimal]2240
$maMembersQ3PriorEnd = [decimal]'5.2373' + [decimal]'0.5698'

$ErrorActionPreference = 'Stop'
'Q3 2026 and Q3 2025 MA revenue per month per ending member, USD: {0:N0} / {1:N0}' -f ($maRevenueQ3 / $maMembersQ3End / [decimal]3), ($maRevenueQ3Prior / $maMembersQ3PriorEnd / [decimal]3)
$totalProbability = $restructuringProbability
foreach ($outcome in $outcomes) {
    $totalProbability += [decimal]$outcome.Probability
    $revenue5 = [decimal]$outcome.Members5 * [decimal]$outcome.Price5 / [decimal]1000 + [decimal]$outcome.Other5
    $revenue10 = [decimal]$outcome.Members10 * [decimal]$outcome.Price10 / [decimal]1000 + [decimal]$outcome.Other10
    $totalShare = [decimal]$outcome.Members10 / $medicareMarket2036
    $maShare = [decimal]$outcome.Members10 / [decimal]$outcome.MA2036
    '{0}: P5 ${1:N1}bn, P10 ${2:N1}bn, broad share {3:P1}, MA share {4:P1}' -f $outcome.ID, $revenue5, $revenue10, $totalShare, $maShare
}
if ($totalProbability -ne [decimal]1) { throw 'Outcome weights do not sum to one.' }
'Probability sum: {0:N2}' -f $totalProbability
