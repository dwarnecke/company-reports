$ErrorActionPreference = 'Stop'

# Revenue inputs in USD billions. Shares use millions of US businesses.
$valuationDate = [datetime]'2026-12-04'
$baselineUSBusinesses = [decimal]'36.2'
$businessCountGrowth = [decimal]'0.0125'
$startingReportedRevenue = [decimal]'21.917'
$startingMailchimpRevenue = [decimal]'1.268'
$paths = @(
    [pscustomobject]@{ Id='A'; Prob=[decimal]'0.45'; GBS5=[decimal]'19.6'; Consumer5=[decimal]'13.4'; Mail5=0; GBS10=[decimal]'30.5'; Consumer10=[decimal]'16.5'; Mail10=0; USPrimaryBusinesses10=[decimal]'10' }
    [pscustomobject]@{ Id='B'; Prob=[decimal]'0.20'; GBS5=[decimal]'26'; Consumer5=[decimal]'14'; Mail5=0; GBS10=[decimal]'46.5'; Consumer10=[decimal]'18.5'; Mail10=0; USPrimaryBusinesses10=[decimal]'13' }
    [pscustomobject]@{ Id='C'; Prob=[decimal]'0.15'; GBS5=[decimal]'14'; Consumer5=[decimal]'11'; Mail5=0; GBS10=[decimal]'17.5'; Consumer10=[decimal]'12.5'; Mail10=0; USPrimaryBusinesses10=[decimal]'6.5' }
    [pscustomobject]@{ Id='D'; Prob=[decimal]'0.10'; GBS5=[decimal]'19.6'; Consumer5=[decimal]'10.4'; Mail5=0; GBS10=[decimal]'30.5'; Consumer10=[decimal]'10.5'; Mail10=0; USPrimaryBusinesses10=[decimal]'10' }
    [pscustomobject]@{ Id='E'; Prob=[decimal]'0.02'; GBS5=[decimal]'13'; Consumer5=[decimal]'9'; Mail5=0; GBS10=[decimal]'13'; Consumer10=[decimal]'10'; Mail10=0; USPrimaryBusinesses10=[decimal]'5.5' }
    [pscustomobject]@{ Id='F'; Prob=[decimal]'0.02'; GBS5=[decimal]'19.6'; Consumer5=[decimal]'13.4'; Mail5=1; GBS10=[decimal]'30.5'; Consumer10=[decimal]'16.5'; Mail10=1; USPrimaryBusinesses10=[decimal]'10' }
    [pscustomobject]@{ Id='G'; Prob=[decimal]'0.01' }
    [pscustomobject]@{ Id='H'; Prob=[decimal]'0.05'; GBS5=[decimal]'19.6'; Consumer5=[decimal]'11.4'; Mail5=0; GBS10=[decimal]'30.5'; Consumer10=[decimal]'12.5'; Mail10=0; USPrimaryBusinesses10=[decimal]'10' }
)

if (([decimal]'1.10' * [decimal]'1.10') -ne [decimal]'1.21') {
    throw 'Decimal arithmetic check failed.'
}
$probability = [decimal]0
foreach ($path in $paths) { $probability += $path.Prob }
if ($probability -ne 1) { throw "Probabilities sum to $probability" }
$market = $baselineUSBusinesses
for ($year = 1; $year -le 10; $year++) { $market *= 1 + $businessCountGrowth }

'Research outcome periods end {0:yyyy-MM-dd} and {1:yyyy-MM-dd}' -f $valuationDate.AddYears(5), $valuationDate.AddYears(10)
'Reported and ex-Mailchimp starting revenue, USD bn: {0:N3} and {1:N3}' -f $startingReportedRevenue, ($startingReportedRevenue - $startingMailchimpRevenue)
'Period-10 US businesses, millions: {0:N2}' -f $market
foreach ($path in $paths) {
    if ($null -eq $path.GBS5) {
        '{0}: probability {1:N2}, no going-concern revenue' -f $path.Id, $path.Prob
        continue
    }
    '{0}: probability {1:N2}; P5 revenue {2:N0}; P10 revenue {3:N0}; P10 U.S. unit share {4:P1}' -f $path.Id, $path.Prob, ($path.GBS5 + $path.Consumer5 + $path.Mail5), ($path.GBS10 + $path.Consumer10 + $path.Mail10), ($path.USPrimaryBusinesses10 / $market)
}
