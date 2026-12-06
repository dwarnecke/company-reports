$ErrorActionPreference = 'Stop'

# Fiserv report-stage display calculations. USD millions except per share.
[decimal]$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

[decimal]$r = [decimal]'0.0927'
[decimal]$discount10 = [decimal]1
1..10 | ForEach-Object { $discount10 = $discount10 * ([decimal]1 + $r) }
$discount10 = [decimal]1 / $discount10

[decimal]$shares = [decimal]'533.847720'
[decimal]$quote = [decimal]'62.88'
$outcomes = @(
    [pscustomobject]@{Name='Ecosystem breakout';Probability=[decimal]'0.08';Value=[decimal]'178.29';Revenue=@([decimal]'21840.99',[decimal]'28621.46',[decimal]'37907.76',[decimal]'39234.53');OwnerCash=@([decimal]'3197.29',[decimal]'5540.40',[decimal]'8342.53',[decimal]'8628.13');PV=@([decimal]'2926.04',[decimal]'3556.61',[decimal]'3437.86',[decimal]'61129.06')},
    [pscustomobject]@{Name='Integrated renewal';Probability=[decimal]'0.27';Value=[decimal]'130.93';Revenue=@([decimal]'21595.05',[decimal]'26272.28',[decimal]'31872.36',[decimal]'32828.53');OwnerCash=@([decimal]'3069.29',[decimal]'4796.23',[decimal]'6191.70',[decimal]'6366.14');PV=@([decimal]'2808.91',[decimal]'3078.90',[decimal]'2551.53',[decimal]'41038.41')},
    [pscustomobject]@{Name='Processing utility';Probability=[decimal]'0.47';Value=[decimal]'82.63';Revenue=@([decimal]'21136.57',[decimal]'23069.91',[decimal]'25257.17',[decimal]'25888.60');OwnerCash=@([decimal]'2976.28',[decimal]'3505.99',[decimal]'3655.08',[decimal]'3744.96');PV=@([decimal]'2723.79',[decimal]'2250.64',[decimal]'1506.22',[decimal]'22697.65')},
    [pscustomobject]@{Name='Client erosion';Probability=[decimal]'0.16';Value=[decimal]'7.22';Revenue=@([decimal]'20436.73',[decimal]'17916.70',[decimal]'15498.08',[decimal]'15498.08');OwnerCash=@([decimal]'2278.13',[decimal]'809.59',[decimal]'-512.78',[decimal]'-517.26');PV=@([decimal]'2084.86',[decimal]'519.71',[decimal]'-211.31',[decimal]'-2514.38')},
    [pscustomobject]@{Name='Financial restructuring';Probability=[decimal]'0.02';Value=[decimal]'0.00';Revenue=@([decimal]'20061.31');OwnerCash=@([decimal]'346.13');PV=@([decimal]'316.76')}
)

[decimal]$weighted = 0
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Probability * $outcome.Value
    for ($i=0; $i -lt $outcome.Revenue.Count; $i++) {
        [decimal]$margin = $outcome.OwnerCash[$i] / $outcome.Revenue[$i]
        Write-Output ('KEY|{0}|{1}|margin={2:P4}|revenue_b={3:N6}|ocf_b={4:N6}|pv_b={5:N6}' -f $outcome.Name,$i,$margin,($outcome.Revenue[$i]/1000),($outcome.OwnerCash[$i]/1000),($outcome.PV[$i]/1000))
    }
}

Write-Output ('CHECK|decimal={0}|df10={1}|weighted={2}|quote={3}|value_premium={4:P4}' -f $known,$discount10,$weighted,$quote,(($weighted/$quote)-[decimal]1))
Write-Output ('E1|equity={0}|per_share={1}' -f ([decimal]'34050.738974656949426538960210'+[decimal]'61129.062762476325318990936990'),(([decimal]'34050.738974656949426538960210'+[decimal]'61129.062762476325318990936990')/$shares))
