# DraftKings weigh-stage outcome economics and probability checks
# Revenue is USD billions. Margin inputs are proportions of revenue.
# Normalized net-income margins are after interest, tax, minority claims, and SBC.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$value) {
    return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
}
function Pct([decimal]$value) { return ('{0:N2}%' -f ($value * (D '100'))) }

# A small known calculation tests decimal arithmetic before the outcome work.
$test = (D '1.25') + (D '2.75')
if ($test -ne (D '4.00')) { throw 'Decimal arithmetic self-test failed.' }

$outcomes = @(
    [pscustomobject]@{ID='O1'; Name='Hybrid Coexistence'; Probability=D '0.33'; Revenue2029=D '9.4'; Revenue2036=D '14.5'; NI=D '0.140'; DA=D '0.035'; PPE=D '0.007'; WC=D '0.005'; SoftwareLicenses=D '0.022'; OtherReinvestment=D '0.003'; NetBorrowing=D '0.000'},
    [pscustomobject]@{ID='O2'; Name='Core Retrenchment'; Probability=D '0.27'; Revenue2029=D '8.3'; Revenue2036=D '11.5'; NI=D '0.130'; DA=D '0.037'; PPE=D '0.006'; WC=D '0.004'; SoftwareLicenses=D '0.020'; OtherReinvestment=D '0.002'; NetBorrowing=D '0.000'},
    [pscustomobject]@{ID='O3'; Name='Exchange Breakout'; Probability=D '0.22'; Revenue2029=D '10.5'; Revenue2036=D '18.0'; NI=D '0.180'; DA=D '0.032'; PPE=D '0.008'; WC=D '0.006'; SoftwareLicenses=D '0.024'; OtherReinvestment=D '0.005'; NetBorrowing=D '0.000'},
    [pscustomobject]@{ID='O4'; Name='Competitive Squeeze'; Probability=D '0.09'; Revenue2029=D '7.3'; Revenue2036=D '9.0'; NI=D '0.060'; DA=D '0.040'; PPE=D '0.007'; WC=D '0.002'; SoftwareLicenses=D '0.025'; OtherReinvestment=D '0.002'; NetBorrowing=D '0.000'},
    [pscustomobject]@{ID='O5'; Name='Regulatory Collision'; Probability=D '0.08'; Revenue2029=D '6.0'; Revenue2036=D '7.0'; NI=D '0.020'; DA=D '0.045'; PPE=D '0.008'; WC=D '0.000'; SoftwareLicenses=D '0.025'; OtherReinvestment=D '0.010'; NetBorrowing=D '0.000'},
    # In O6, WC is negative because liquidation/working-capital release is a source of cash.
    [pscustomobject]@{ID='O6'; Name='Capital Restructuring'; Probability=D '0.01'; Revenue2029=D '5.5'; Revenue2036=D '0'; NI=D '-0.100'; DA=D '0.050'; PPE=D '0.006'; WC=D '-0.010'; SoftwareLicenses=D '0.025'; OtherReinvestment=D '0.020'; NetBorrowing=D '0.000'}
)

$probabilitySum = ($outcomes | Measure-Object -Property Probability -Sum).Sum
Write-Output ('Probability sum: {0}' -f $probabilitySum)
if ($probabilitySum -ne (D '1.00')) { throw 'Probabilities do not sum exactly to 1.00.' }

Write-Output 'ID | Name | Probability | Revenue 2029 | Revenue 2036 | 2027-29 revenue CAGR from $7.55b | 2029-36 revenue CAGR | Owner-cash margin'
foreach ($o in $outcomes) {
    $ownerCashMargin = $o.NI + $o.DA - $o.PPE - $o.WC - $o.SoftwareLicenses - $o.OtherReinvestment + $o.NetBorrowing

    # Power calculations are presentation checks only and use [math]::Pow as allowed.
    $cagrTo2029 = [decimal]([math]::Pow([double]($o.Revenue2029 / (D '7.55')), (1.0 / 2.0)) - 1.0)
    if ($o.Revenue2036 -gt 0) {
        $cagrTo2036 = [decimal]([math]::Pow([double]($o.Revenue2036 / $o.Revenue2029), (1.0 / 7.0)) - 1.0)
        $cagrText = Pct $cagrTo2036
        $revenue2036Text = '$' + ('{0:N1}b' -f $o.Revenue2036)
    } else {
        $cagrText = 'n.m. (old equity restructured)'
        $revenue2036Text = 'n.m.'
    }
    Write-Output ('{0} | {1} | {2} | ${3:N1}b | {4} | {5} | {6} | {7}' -f $o.ID,$o.Name,(Pct $o.Probability),$o.Revenue2029,$revenue2036Text,(Pct $cagrTo2029),$cagrText,(Pct $ownerCashMargin))
    Write-Output ('  bridge: NI {0} + D&A {1} - PPE {2} - WC investment {3} - software/licenses {4} - other reinvestment {5} + net borrowing {6}' -f (Pct $o.NI),(Pct $o.DA),(Pct $o.PPE),(Pct $o.WC),(Pct $o.SoftwareLicenses),(Pct $o.OtherReinvestment),(Pct $o.NetBorrowing))
}
