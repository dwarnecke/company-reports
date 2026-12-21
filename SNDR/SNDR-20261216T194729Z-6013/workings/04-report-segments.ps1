$ErrorActionPreference='Stop'
$segments = @(
    @{Name='Truckload'; Sales=[decimal]'2470.4'; Prior=[decimal]'2170.7'; EBIT=[decimal]'108'}
    @{Name='Intermodal'; Sales=[decimal]'1075.1'; Prior=[decimal]'1041.2'; EBIT=[decimal]'64.7'}
    @{Name='Logistics'; Sales=[decimal]'1333.0'; Prior=[decimal]'1281.3'; EBIT=[decimal]'25'}
)
$consolidatedSales=[decimal]'5674.3'
$debt=[decimal]'393.6'
$capital=[decimal]'3208.1'
if ([decimal]10/[decimal]20*100 -ne 50) { throw 'Decimal control failed.' }
foreach ($segment in $segments) {
    '{0}: share {1:P1}, growth {2:P1}, margin {3:P1}' -f $segment.Name,($segment.Sales/$consolidatedSales),($segment.Sales/$segment.Prior-1),($segment.EBIT/$segment.Sales)
}
'Debt share {0:P1}' -f ($debt/$capital)
