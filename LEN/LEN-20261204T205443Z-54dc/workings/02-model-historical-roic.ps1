# FY22-25 year-end book common equity, homebuilding debt, cash in USD millions.
$common = '24100.500','26580.664','27870.135','21959.417'
$debt = '4047.294','2816.482','2258.283','4084.686'
$cash = '4616.124','6273.724','4662.643','3441.324'
$coreCash = [decimal]850
$operating = '5366.559','4769.763','2667.824'
$interestInCost = '257.893','179.992','174.818'
$pretax = '5202.304','5184.908','2813.863'
$cashTax = '1864.941','790.476','988.544'
$structuralTax = [decimal]'0.255'
$invested = for ($i=0; $i -lt 4; $i++) {
    [decimal]$common[$i] + [decimal]$debt[$i] - [decimal]$cash[$i] + $coreCash
}
for ($i=0; $i -lt 3; $i++) {
    $income = ([decimal]$operating[$i] + [decimal]$interestInCost[$i]) * (1 - $structuralTax)
    $average = ($invested[$i] + $invested[$i+1]) / 2
    'FY{0} book invested capital {1:F3}; average {2:F3}; normalized hybrid NOPAT {3:F3}; ROIC {4:P2}; cash tax-to-pretax {5:P2}' -f
        (2023+$i),$invested[$i+1],$average,$income,($income/$average),([decimal]$cashTax[$i]/[decimal]$pretax[$i])
}
