$ErrorActionPreference = 'Stop'

# Annual and October-quarter inputs in filed US$ thousands. Positive cash-use inputs are expenditures.
# FY26 Form 10-K pp. F-6–F-7 and notes 11, 13, 19, FY25 Form 10-K note 11,
# October 2026 Form 10-Q pp. 9–10 and notes 9–12, and October 2025 Form 10-Q note 9.
$financials = @(
    [ordered]@{ Line='Revenue'; FY26=37250; FY25=66837; FY24=224; Q26=0; Q25=0 }
    [ordered]@{ Line='Operating income'; FY26=-133147; FY25=-73321; FY24=-56402; Q26=-48632; Q25=-29822 }
    [ordered]@{ Line='Net income'; FY26=-137311; FY25=-87656; FY24=-29221; Q26=-57970; Q25=-10341 }
    [ordered]@{ Line='Cash-flow D&A and accretion'; FY26=6921; FY25=4486; FY24=2183; Q26=2292; Q25=1479 }
    [ordered]@{ Line='ARO accretion'; FY26=2200; FY25=1654; FY24=988; Q26=582; Q25=529 }
    [ordered]@{ Line='Cash PP&E purchases'; FY26=8783; FY25=5480; FY24=1988; Q26=2616; Q25=1128 }
    [ordered]@{ Line='Working-capital investment'; FY26=-(1145-2315+7622-529); FY25=-(-2305+232+519-2993+228); FY24=-(-69626-74+10360+22); Q26=-(-2452-2075-10333+5); Q25=-(-2077-3004-4473-142) }
    [ordered]@{ Line='SBC expensed'; FY26=8041; FY25=6015; FY24=5172; Q26=3596; Q25=1679 }
    [ordered]@{ Line='SBC capitalized'; FY26=5; FY25=3; FY24=0; Q26=4; Q25=1 }
    [ordered]@{ Line='Mineral-property operating expenditure'; FY26=102365; FY25=66064; FY24=32383; Q26=33123; Q25=20920 }
    [ordered]@{ Line='Development within mineral property'; FY26=57799; FY25=33891; FY24=6650; Q26=23244; Q25=13444 }
    [ordered]@{ Line='Exploration within mineral property'; FY26=23228; FY25=11140; FY24=14669; Q26=4783; Q25=3717 }
    [ordered]@{ Line='Conversion project expense'; FY26=6284; FY25=0; FY24=0; Q26=2291; Q25=0 }
    [ordered]@{ Line='Sweetwater acquisition'; FY26=0; FY25=179598; FY24=0; Q26=0; Q25=0 }
    [ordered]@{ Line='Other mineral rights cash investment'; FY26=0; FY25=215; FY24=1440; Q26=0; Q25=0 }
    [ordered]@{ Line='Investee stakes, securities and contributions'; FY26=(1052+40000+40428); FY25=(538+25695); FY24=(2876+9238+12115); Q26=0; Q25=0 }
    [ordered]@{ Line='Operating cash flow'; FY26=-98558; FY25=-64458; FY24=-106487; Q26=-53381; Q25=-34308 }
)
$segmentRows = @(
    @{ Name='Wyoming'; Revenue=0; Cost=0; Other=64067; DA=5126 }
    @{ Name='Texas'; Revenue=0; Cost=0; Other=28993; DA=1591 }
    @{ Name='Saskatchewan'; Revenue=0; Cost=0; Other=17494; DA=181 }
    @{ Name='Other mining'; Revenue=0; Cost=0; Other=1472; DA=19 }
    @{ Name='Corporate trading'; Revenue=37250; Cost=20355; Other=0; DA=0 }
    @{ Name='Corporate unallocated'; Revenue=0; Cost=0; Other=31095; DA=4 }
)
$basic = [decimal]495652696
$options = [decimal]3774307
$strike = [decimal]3.97
$rsu = [decimal]1535168
$prsuMaximum = [decimal]2863154
$sharesFY24 = [decimal]410355768
$sharesFY25 = [decimal]454015855
$sharesFY26 = [decimal]495572369
$latestQuarterPounds = [decimal]80399
$marketPoundsMillions = [decimal]68920 * [decimal]2.5998 / 1000
$tradingPoundsMillions = [decimal]0.4
$spot = [decimal]89.78
$term = [decimal]98.50
$trustUraniumValue = [decimal]7350269513
$trustUraniumPounds = [decimal]81697348
$cash = [decimal]434.672
$atmLimit = [decimal]600
$atmUsed = [decimal]190.64

$factor = [decimal]1
1..2 | ForEach-Object { $factor *= [decimal]1.10 }
if ([decimal]::Round([decimal]100 / $factor, 6) -ne [decimal]82.644628) { throw 'Decimal arithmetic check failed' }

$d = $financials[3]
$a = $financials[4]
$financials += [ordered]@{ Line='Cash-flow D&A excluding ARO accretion'; FY26=$d.FY26-$a.FY26; FY25=$d.FY25-$a.FY25; FY24=$d.FY24-$a.FY24; Q26=$d.Q26-$a.Q26; Q25=$d.Q25-$a.Q25 }
$financials | ForEach-Object {
    $ltm = [decimal]$_.FY26 + [decimal]$_.Q26 - [decimal]$_.Q25
    [pscustomobject]@{ Line=$_.Line; LTM=$ltm/1000; FY26=[decimal]$_.FY26/1000; FY25=[decimal]$_.FY25/1000; FY24=[decimal]$_.FY24/1000 }
} | Format-Table -AutoSize

$total = [decimal]0
foreach ($row in $segmentRows) {
    $operatingIncome = [decimal]$row.Revenue - [decimal]$row.Cost - [decimal]$row.Other - [decimal]$row.DA
    $total += $operatingIncome
    '{0}: {1:N3} US$m' -f $row.Name, ($operatingIncome / 1000)
}
if ($total -ne $financials[1].FY26) { throw 'Segments do not reconcile' }
'Fully issued share-equivalent proxy: {0:N0}. Maximum option strike proceeds US$m: {1:N3}' -f ($basic+$options+$rsu+$prsuMaximum), ($options*$strike/1000000)
'Share count change FY24–FY25, FY25–FY26, FY24–latest: {0:P2}, {1:P2}, {2:P2}' -f ($sharesFY25/$sharesFY24-1), ($sharesFY26/$sharesFY25-1), ($basic/$sharesFY24-1)
'Today: {0:N3} million lb market, US${1:N2}bn at spot, US${2:N2}bn at term, {3:P3} LTM delivery share, {4:P3} annualized production share (mixed stages)' -f $marketPoundsMillions, ($marketPoundsMillions*$spot/1000), ($marketPoundsMillions*$term/1000), ($tradingPoundsMillions/$marketPoundsMillions), ($latestQuarterPounds*4/1000000/$marketPoundsMillions)
'December 15 Sprott physical uranium mark: US${0:N2}/lb; market at that mark US${1:N2}bn' -f ($trustUraniumValue/$trustUraniumPounds), ($marketPoundsMillions*$trustUraniumValue/$trustUraniumPounds/1000)
'Cash divided by LTM operating cash burn and PP&E: {0:N2} years. Remaining gross ATM authorization US${1:N2}m.' -f ($cash/([decimal]117.631+[decimal]10.271)), ($atmLimit-$atmUsed)
