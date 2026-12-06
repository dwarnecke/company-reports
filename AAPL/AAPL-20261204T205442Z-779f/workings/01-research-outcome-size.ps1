$ErrorActionPreference = 'Stop'

# Rough outcome scale inputs. Units in millions, net price in USD, revenue in USD bn.
$outcomes = @(
    @{ID='A'; Probability=0.40; Units5=255; Price5=1110; Services5=160; Other5=115; Units10=275; Price10=1240; Services10=230; Other10=140; New=1200; Used=275; Feature=75; Substitute=0}
    @{ID='B'; Probability=0.20; Units5=280; Price5=1175; Services5=195; Other5=135; Units10=325; Price10=1360; Services10=300; Other10=175; New=1250; Used=275; Feature=75; Substitute=0}
    @{ID='C'; Probability=0.15; Units5=255; Price5=1090; Services5=139; Other5=115; Units10=263; Price10=1190; Services10=178; Other10=135; New=1200; Used=275; Feature=75; Substitute=0}
    @{ID='D'; Probability=0.08; Units5=255; Price5=1110; Services5=138; Other5=115; Units10=275; Price10=1240; Services10=195; Other10=140; New=1200; Used=275; Feature=75; Substitute=0}
    @{ID='E'; Probability=0.10; Units5=218; Price5=1020; Services5=127; Other5=105; Units10=170; Price10=1010; Services10=133; Other10=100; New=1040; Used=285; Feature=75; Substitute=150}
    @{ID='F'; Probability=0.05; Units5=225; Price5=1090; Services5=148; Other5=108; Units10=228; Price10=1170; Services10=195; Other10=125; New=1200; Used=275; Feature=75; Substitute=0}
    @{ID='G'; Probability=0.02; Units5=170; Price5=1100; Services5=128; Other5=100; Units10=230; Price10=1230; Services10=185; Other10=125; New=1120; Used=290; Feature=80; Substitute=0}
)
# Published industry shipments in millions, Counterpoint historical and IDC current.
$peaks = [decimal[]]@(1505,1392,1270)
$troughs = [decimal[]]@(1331,1171,953)
$counterpointDeclines = [decimal[]]@(0.139,0.06)
$oldASP = [decimal]322
$reportedASPIncrease2021 = [decimal]0.12
$industryRevenue2021 = [decimal]448
$industryRevenue2023Rounded = [decimal]410

function Get-PhoneSales($units, $price) {
    return [decimal]$units * [decimal]$price / 1000
}
if ((Get-PhoneSales 200 500) -ne 100) { throw 'Revenue check failed' }
$probability = [decimal]0
$results = foreach ($outcome in $outcomes) {
    $probability += [decimal]$outcome.Probability
    $market = [decimal]$outcome.New + $outcome.Used + $outcome.Feature + $outcome.Substitute
    $phone5 = Get-PhoneSales $outcome.Units5 $outcome.Price5
    $phone10 = Get-PhoneSales $outcome.Units10 $outcome.Price10
    $sales5 = $phone5 + $outcome.Services5 + $outcome.Other5
    $sales10 = $phone10 + $outcome.Services10 + $outcome.Other10
    [pscustomobject]@{
        ID=$outcome.ID
        Probability=('{0:N2}' -f $outcome.Probability)
        Phone5=$phone5
        P5=([decimal]::Round($sales5/10,0,[MidpointRounding]::AwayFromZero)*10)
        Phone10=$phone10
        P10=([decimal]::Round($sales10/10,0,[MidpointRounding]::AwayFromZero)*10)
        Market=$market
        BroadShare=('{0:P1}' -f ([decimal]$outcome.Units10/$market))
        NewSmartphoneShare=('{0:P1}' -f ([decimal]$outcome.Units10/$outcome.New))
    }
}
if ($probability -ne 1) { throw "Probabilities sum to $probability" }
$results | Format-Table -AutoSize
'Probability total: {0:N2}' -f $probability
for ($i=0; $i -lt $peaks.Count; $i++) {
    'Industry shipment contraction {0:N0}m to {1:N0}m: {2:P1}' -f $peaks[$i],$troughs[$i],(1-$troughs[$i]/$peaks[$i])
}

'Counterpoint current cycle cumulative contraction: {0:P1}' -f (1-(1-$counterpointDeclines[0])*(1-$counterpointDeclines[1]))
'Implied 2020 ASP and revenue cross-vintage proxy: {0:C0}, {1:N0}bn' -f ($oldASP/(1+$reportedASPIncrease2021)),($oldASP/(1+$reportedASPIncrease2021)*$troughs[0]/1000)
'2021 to 2023 change in revenue, rounded input: {0:P1}' -f ($industryRevenue2023Rounded/$industryRevenue2021-1)
