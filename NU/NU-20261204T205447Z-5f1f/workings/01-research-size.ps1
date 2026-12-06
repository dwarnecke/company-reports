# Active customers in millions, annual IFRS gross revenue per average active customer in USD.
# Geography order is Brazil, Mexico, Colombia, other. Amounts and denominators are judgments.
$adultMarket = @([decimal]175,[decimal]110,[decimal]45)
$scenarios = @(
    @{Id='R'; Probability=[decimal]0.50; Customers5=@(121,22,8,0); Arpac5=@(245,133,115,0); Customers10=@(132,35,13,0); Arpac10=@(300,215,185,0)}
    @{Id='B'; Probability=[decimal]0.25; Customers5=@(120,15,5,0); Arpac5=@(242,85,92,0); Customers10=@(130,20,7,0); Arpac10=@(285,115,110,0)}
    @{Id='C'; Probability=[decimal]0.15; Customers5=@(112,15,5,0); Arpac5=@(205,75,80,0); Customers10=@(112,17,6,0); Arpac10=@(218,90,92,0)}
    @{Id='G'; Probability=[decimal]0.07; Customers5=@(122,24,9,4); Arpac5=@(245,140,120,175); Customers10=@(133,37,14,24); Arpac10=@(305,220,190,300)}
)
$resolutionProbability = [decimal]0.03
$probability = $resolutionProbability
$coreMarket = [decimal]0
foreach ($adults in $adultMarket) { $coreMarket += $adults }
'| ID | P5 revenue USD bn | P10 revenue USD bn | P10 core active users m | P10 core market share | P10 Brazil market share |'
'|---|---:|---:|---:|---:|---:|'
foreach ($scenario in $scenarios) {
    $probability += $scenario.Probability
    $revenue5 = [decimal]0
    $revenue10 = [decimal]0
    $coreActive = [decimal]0
    for ($i=0; $i -lt 4; $i++) {
        $revenue5 += [decimal]$scenario.Customers5[$i] * [decimal]$scenario.Arpac5[$i]
        $revenue10 += [decimal]$scenario.Customers10[$i] * [decimal]$scenario.Arpac10[$i]
    }
    for ($i=0; $i -lt $adultMarket.Count; $i++) { $coreActive += [decimal]$scenario.Customers10[$i] }
    '| {0} | {1:N3} | {2:N3} | {3:N0} | {4:P1} | {5:P1} |' -f $scenario.Id,($revenue5/[decimal]1000),($revenue10/[decimal]1000),$coreActive,($coreActive/$coreMarket),([decimal]$scenario.Customers10[0]/$adultMarket[0])
}
if ($probability -ne [decimal]1) { throw 'Probabilities do not sum to 1.' }
'Probability sum = {0:N2}' -f $probability

