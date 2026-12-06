$ErrorActionPreference = 'Stop'

# Revenue in USD billions. Respiratory quantities are million pathogen-dose equivalents.
# Oncology quantities are thousand patient starts. Size inputs are conditional judgments.
$fluMarket = [decimal] 935
$covidMarket = [decimal] 120
$rsvMarket = [decimal] 45
$melanomaMarket = [decimal] 75
$lungIncidenceMillions = [decimal] '2.8'
$nsclcProportion = [decimal] '.80'
$eligibleLungProportion = [decimal] '.22'
$lungMarketRounded = [decimal] 500
$oncologyPriceThousands = [decimal] 120
$allocation = [decimal] '.50'
$cases = @(
    @{ Id = 'A'; Probability = '.35'; Doses = @(43,50); Price = @(56,57); StandReady = @('.24','.20'); Melanoma = @(16,22); Lung = @(0,0); Other = @('.15','.18'); Market = 'Respiratory' }
    @{ Id = 'B'; Probability = '.25'; Doses = @(43,50); Price = @(56,57); StandReady = @('.24','.20'); Melanoma = @(18,22); Lung = @(25,102); Other = @('.15','.18'); Market = 'Oncology' }
    @{ Id = 'C'; Probability = '.20'; Doses = @(65,82); Price = @(56,55); StandReady = @('.25','.20'); Melanoma = @(0,0); Lung = @(0,0); Other = @('.12','.13'); Market = 'Respiratory' }
    @{ Id = 'D'; Probability = '.15'; Doses = @(15,11); Price = @(56,55); StandReady = @('.30','.10'); Melanoma = @(0,0); Lung = @(0,0); Other = @('.12','.10'); Market = 'COVID' }
    @{ Id = 'E'; Probability = '.05'; Market = 'None' }
)

if (([decimal] '.1' + [decimal] '.2') -ne [decimal] '.3') {
    throw 'Decimal arithmetic check failed'
}
$respiratoryMarket = $fluMarket + $covidMarket + $rsvMarket
$oncologyMarket = $melanomaMarket + $lungMarketRounded
$probability = [decimal] 0
foreach ($case in $cases) {
    $probability += [decimal] $case.Probability
    if ($case.Market -eq 'None') {
        Write-Output 'E: No going-concern sizing'
        continue
    }
    $marketSize = $respiratoryMarket
    $marketUnits = [decimal] $case.Doses[1]
    if ($case.Market -eq 'Oncology') {
        $marketSize = $oncologyMarket
        $marketUnits = [decimal] $case.Melanoma[1] + $case.Lung[1]
    }
    if ($case.Market -eq 'COVID') {
        $marketSize = $covidMarket
    }
    $periods = @(5,10)
    for ($i = 0; $i -lt $periods.Count; $i++) {
        $respiratory = [decimal] $case.Doses[$i] * $case.Price[$i] / 1000 + [decimal] $case.StandReady[$i]
        $partnerSales = ([decimal] $case.Melanoma[$i] + $case.Lung[$i]) * $oncologyPriceThousands / 1000
        $attributable = $partnerSales * $allocation
        $total = $respiratory + $attributable + [decimal] $case.Other[$i]
        Write-Output ('{0} P{1}: respiratory ${2:N2}bn, alliance net sales ${3:N2}bn, allocated revenue equivalent ${4:N2}bn, total ${5:N2}bn' -f $case.Id,$periods[$i],$respiratory,$partnerSales,$attributable,$total)
    }
    Write-Output ("{0} P10: market units {1}, size {2}, share {3:P1}" -f $case.Id,$marketUnits,$marketSize,($marketUnits / $marketSize))
}
if ($probability -ne 1) {
    throw "Probability total is $probability"
}
Write-Output ("Probability total {0:P0}" -f $probability)
Write-Output ("Eligible NSCLC check before rounding: {0:N1} thousand" -f ($lungIncidenceMillions * 1000 * $nsclcProportion * $eligibleLungProportion))
