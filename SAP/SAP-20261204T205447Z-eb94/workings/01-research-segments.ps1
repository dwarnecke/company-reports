$fx = [decimal]1.0801
# 2025 Form 20-F, F-35 to F-37. EUR millions.
$segments = @(
    @{Name = 'Applications, Technology & Support'; Business = 'ERP and applications, technology, licenses, maintenance and related services'; Values = @(32847, 30248, 13345)},
    @{Name = 'Core Services'; Business = 'Implementation, advisory and related customer services'; Values = @(3953, 3927, 432)},
    @{Name = 'Unallocated and reconciling costs'; Business = 'Headquarters and items excluded from segment measures'; Values = @(0, 0, -(3358 + 411 + 3 + 387))},
    @{Name = 'IFRS consolidated'; Business = 'Published group figures'; Values = @(36800, 34176, 9617)}
)
'| Segment | What it sells and how it earns | Revenue FY25 | Revenue FY24 | Operating income FY25 |'
'|---|---|---:|---:|---:|'
foreach ($segment in $segments) {
    $cells = foreach ($amount in $segment.Values) { '{0:N1} [{1:N0}]' -f ([decimal]$amount * $fx), $amount }
    '| {0} | {1} | {2} |' -f $segment.Name, $segment.Business, ($cells -join ' | ')
}
