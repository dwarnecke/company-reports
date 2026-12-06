# Source inputs, USD millions. JFrog FY2024–25 Forms 10-K and Q3 2025–26 Forms 10-Q.
$periods = @(
    @{Period='FY2024'; OpenEquity=679.123; OpenLiquid=545.010; EndEquity=773.526; EndLiquid=522.007; EBIT=-91.098},
    @{Period='FY2025'; OpenEquity=773.526; OpenLiquid=522.007; EndEquity=887.447; EndLiquid=704.414; EBIT=-91.853},
    @{Period='TTM Sep-26'; OpenEquity=859.418; OpenLiquid=651.058; EndEquity=1010.048; EndLiquid=880.888; EBIT=-49.351}
)
[decimal]$minimumCash = [decimal]508.922 * 8 / 52
[decimal]$discreteRD = 3.612
$peers = @(
    @{Name='ServiceNow FY25'; Revenue=13278; SBC=1955; Sales=4388; SalesSBC=586},
    @{Name='Dynatrace FY26'; Revenue=2018.387; SBC=299.626; Sales=690.489; SalesSBC=84.480},
    @{Name='Atlassian FY26'; Revenue=6572.308; SBC=1606.561; Sales=1541.178; SalesSBC=206.368},
    @{Name='Salesforce FY26'; Revenue=41525; SBC=3480; Sales=0; SalesSBC=0}
)
$historicalTax = @(
    @{Period='FY2023'; Revenue=349.886; CashTax=4.998; GAAPTax=6.740; PreTax=-54.516},
    @{Period='FY2024'; Revenue=428.488; CashTax=4.240; GAAPTax=3.416; PreTax=-65.820},
    @{Period='FY2025'; Revenue=531.840; CashTax=7.944; GAAPTax=5.782; PreTax=-66.037}
)
if (([decimal]0.1 + [decimal]0.2) * [decimal]10 -ne [decimal]3) { throw 'Decimal check failed' }
'Period | Start capital | End capital | EBIT / average capital'
foreach ($p in $periods) {
    $start = [decimal]$p.OpenEquity - [decimal]$p.OpenLiquid + $minimumCash
    $end = [decimal]$p.EndEquity - [decimal]$p.EndLiquid + $minimumCash
    $average = ($start+$end)/2
    '{0} | {1:F3} | {2:F3} | {3:P2}' -f $p.Period,$start,$end,([decimal]$p.EBIT/$average)
    if ($p.Period -eq 'TTM Sep-26') { 'TTM ROIC excluding acquisition-related credit {0:P2}' -f (([decimal]$p.EBIT-$discreteRD)/$average) }
}
'Peer | SBC / revenue | S&M less S&M SBC / revenue where available'
foreach ($p in $peers) {
    '{0} | {1:P2} | {2}' -f $p.Name,([decimal]$p.SBC/[decimal]$p.Revenue),$(if ($p.Sales -eq 0) { 'ND' } else { '{0:P2}' -f (([decimal]$p.Sales-[decimal]$p.SalesSBC)/[decimal]$p.Revenue) })
}
'Period | Cash taxes / revenue | GAAP tax / pre-tax income'
foreach ($p in $historicalTax) {
    '{0} | {1:P2} | {2:P2}' -f $p.Period,([decimal]$p.CashTax/[decimal]$p.Revenue),([decimal]$p.GAAPTax/[decimal]$p.PreTax)
}
