$ErrorActionPreference='Stop'
# MarketScreener, December 16 retrieval, projected income statement annual and quarterly.
# USD billions and billions of shares. Q4 2028 is a derived calendar residual.
$shares=12.455d
$stub=15d/92d
$annualSales=@(499.617d,638.306d,785.934d)
$annualNI=@(240.615d,186.502d,228.321d)
$publishedAnnualEPS=@(19.53d,14.89d,18.36d)
$q4Sales=@(142.268d,179.627d,($annualSales[2]-172.711d-186.758d-197.622d))
$q4NI=@(39.185d,51.580d,($annualNI[2]-54.289d-57.840d-60.558d))
# Corrected model, 03-refute-audit.ps1 -Mode ConsensusInputs, through 9 decimals.
$aSales=@(576.596195652d,574.768923913d)
$aNI=@(145.371090228d,102.489594637d)
$portfolioSales=@(570.830233696d,559.491328655d)
$portfolioNI=@(143.917379325d,96.675273903d)
$coveredProbability=.99d

if([decimal]::Round((100d*121d/110d),2) -ne 110d){throw 'Known arithmetic check failed.'}

function Get-Cagr([decimal]$First,[decimal]$Last,[int]$Years){
    $lower=0d
    $upper=1d
    for($j=0;$j -lt 60;$j++){
        $middle=($lower+$upper)/2d
        $multiple=1d
        for($k=0;$k -lt $Years;$k++){$multiple*=1d+$middle}
        if($First*$multiple -lt $Last){$lower=$middle}else{$upper=$middle}
    }
    ($lower+$upper)/2d
}

'Q4 2026 / 2027 / 2028 revenue {0:N3} / {1:N3} / {2:N3}; net income {3:N3} / {4:N3} / {5:N3}' -f $q4Sales[0],$q4Sales[1],$q4Sales[2],$q4NI[0],$q4NI[1],$q4NI[2]
'| Period | Series | Revenue | Net income | EPS |'
'|---|---|---:|---:|---:|'
$gaps=@()
for($i=0;$i -lt 2;$i++){
    $consensusSales=$annualSales[$i+1]+$stub*($q4Sales[$i]-$q4Sales[$i+1])
    $consensusNI=$annualNI[$i+1]+$stub*($q4NI[$i]-$q4NI[$i+1])
    $consensusEPS=$consensusNI/$shares
    $condRevenue=$portfolioSales[$i]/$coveredProbability
    $condIncome=$portfolioNI[$i]/$coveredProbability
    '| P{0} | Consensus rebased | {1:N2} | {2:N2} | {3:N2} |' -f ($i+1),$consensusSales,$consensusNI,$consensusEPS
    '| P{0} | Model weighted, conditional on going concern | {1:N2} | {2:N2} | {3:N2} |' -f ($i+1),$condRevenue,$condIncome,($condIncome/$shares)
    '| P{0} | A, Integrated Discovery | {1:N2} | {2:N2} | {3:N2} |' -f ($i+1),$aSales[$i],$aNI[$i],($aNI[$i]/$shares)
    $gap=$consensusNI-$aNI[$i]
    $scale=($consensusSales-$aSales[$i])*$aNI[$i]/$aSales[$i]
    $remainder=$gap-$scale
    if([math]::Abs($scale+$remainder-$gap) -gt .000000001d){throw 'Gap does not bridge.'}
    $gaps+=('| P{0} | +{1:N2} | Not computable | +{2:N2} | Not separately computable. Basis plus margin +{3:N2}. |' -f ($i+1),$gap,$scale,$remainder)
}
'| Period | Net income gap | Basis | Scale | Margin |'
'|---|---:|---|---:|---|'
$gaps
'H CAGR P5, P10, P5 to P10 and 2023 to 2025 actual {0:P2}, {1:P2}, {2:P2}, {3:P2}; P10 ad share {4:P2}.' -f (Get-Cagr 471.098d 708d 5),(Get-Cagr 471.098d 994d 10),(Get-Cagr 708d 994d 5),(Get-Cagr 307.394d 402.836d 2),(562d/2650d)
'Share-only diagnostic VertexUno {0:N2} and CMBIGM {1:N2}. Remaining date, numerator and method differences are separate.' -f (337.63d*12.426d/$shares),(5159.024d/$shares)
