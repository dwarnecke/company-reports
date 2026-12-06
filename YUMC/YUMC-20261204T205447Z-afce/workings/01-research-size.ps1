$ErrorActionPreference = 'Stop'

# Average trading units in thousands, all-in venue sales in USD millions
# per unit, effective franchised sales mix, and residual USD billions.
# For this rough check, blended productivity applies to both ownership classes.
$Cases = @(
    @{ Id = 'G1'; Probability = '0.50'; P5 = @(34, '0.72', '0.30', '0.20'); P10 = @(45, '0.75', '0.33', '0.25'); Ticket = '5.90' },
    @{ Id = 'G2'; Probability = '0.15'; P5 = @(36, '0.78', '0.31', '0.30'); P10 = @(53, '0.83', '0.33', '0.45'); Ticket = '5.70' },
    @{ Id = 'G3'; Probability = '0.25'; P5 = @(27, '0.63', '0.28', '0.16'); P10 = @(30, '0.63', '0.32', '0.18'); Ticket = '5.10' },
    @{ Id = 'G4'; Probability = '0.04'; P5 = @(14, '0.58', '0.22', '0.15'); P10 = @(19, '0.61', '0.27', '0.20'); Ticket = '7.20' },
    @{ Id = 'G5'; Probability = '0.05'; P5 = @(34, '0.72', '0.30', '0.20'); P10 = @(45, '0.75', '0.33', '0.25'); Ticket = '5.90' },
    @{ Id = 'D1'; Probability = '0.01' }
)
[decimal]$FranchiseCapture = '0.25'
[decimal]$FxCnyPerUsd = '6.7050'
[decimal]$Industry2025CnyBillions = '5798.2'
[decimal]$IndustryNominalGrowth = '0.035'
[decimal]$IndustryTicket2036Cny = 39
$ElapsedYears = 11

[decimal]$check = 10
for ($i = 0; $i -lt 2; $i++) { $check *= [decimal]'1.1' }
if ($check -ne [decimal]'12.1') { throw 'Decimal calculation check failed.' }

[decimal]$industrySales = $Industry2025CnyBillions
for ($i = 0; $i -lt $ElapsedYears; $i++) {
    $industrySales *= 1 + $IndustryNominalGrowth
}
$industryOrders = $industrySales / $IndustryTicket2036Cny
'National paid foodservice proxy: 2025 USD {0:N1}bn; period 10 USD {1:N1}bn; {2:N1}bn orders' -f
    ($Industry2025CnyBillions / $FxCnyPerUsd), ($industrySales / $FxCnyPerUsd), $industryOrders
[decimal]$probabilityTotal = 0
foreach ($case in $Cases) {
    $probabilityTotal += [decimal]$case.Probability
    if ($case.Id -eq 'D1') { continue }

    $revenues = foreach ($period in @('P5', 'P10')) {
        $units, $unitSales, $franchiseMix, $residual = $case[$period]
        $systemSales = [decimal]$units * [decimal]$unitSales
        $recognition = 1 - [decimal]$franchiseMix * (1 - $FranchiseCapture)
        $systemSales * $recognition + [decimal]$residual
    }
    $orders = [decimal]$case.P10[0] * [decimal]$case.P10[1] / [decimal]$case.Ticket
    '{0}: P5 USD {1:N1}bn; P10 USD {2:N1}bn; {3:N2}bn system orders; P10 order share {4:P2}' -f
        $case.Id, $revenues[0], $revenues[1], $orders, ($orders / $industryOrders)
}
if ($probabilityTotal -ne 1) { throw 'Scenario probabilities must add to one.' }
'Probability sum: {0:N2}' -f $probabilityTotal
