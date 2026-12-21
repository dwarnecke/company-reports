# USD million, shares in millions, SC6 dollars per tonne, and chemical dollars per tonne.
$slide = @{ Sales=@(2550d,4100d,6000d); EBITDA=@(750d,2200d,4000d); JVIncome=@(250d,650d,1050d); Tonnes=230d }
$brine = @{ Capital=1013.675846d; Production=45d; CashOpex=5.006d; Life=40; Hurdle=0.12d }
$peer = @{ SC6=2077d; Greenbushes=2130d; ALBIndex=19730d; Exar=17580d; Conversion=1760.36d }
$owner = @{ Capacity=24.5d; Capex=1683d; AISC=4.628d; Life=25; Hurdle=0.12d }
function Get-CapitalCharge($Project) {
    [decimal]$discount = 1d
    [decimal]$annuity = 0d
    for ($period=1; $period -le $Project.Life; $period++) {
        $discount /= 1d + $Project.Hurdle
        $annuity += $discount
    }
    return $Project.Capital / $Project.Production / $annuity
}
for ($i=1; $i -lt $slide.Sales.Count; $i++) {
    $incrementalCost = $slide.Sales[$i]-$slide.Sales[$i-1] - ($slide.EBITDA[$i]-$slide.EBITDA[$i-1]) +
        ($slide.JVIncome[$i]-$slide.JVIncome[$i-1])
    "ALB consolidated EBITDA cash cost slope proxy, bracket $i = $($incrementalCost / $slide.Tonnes / 10d)"
}
$ioneercf = @{Capital=$owner.Capex; Production=$owner.Capacity; Life=$owner.Life; Hurdle=$owner.Hurdle}
"Cauchari expansion capex/annual kg = $($brine.Capital / $brine.Production)"
"Cauchari expansion 12% annual capital charge plus cash opex, USD/kg = $((Get-CapitalCharge $brine) + $brine.CashOpex)"
"Ioneer early-life illustrative 12% capital charge plus AISC, USD/kg = $((Get-CapitalCharge $ioneercf) + $owner.AISC)"
"Q3 Exar realized/ALB index proxy = $($peer.Exar / $peer.ALBIndex)"
"Q3 PLS SC6/ALB index proxy = $($peer.SC6 / $peer.ALBIndex)"
"Q3 Greenbushes SC6/ALB index proxy = $($peer.Greenbushes / $peer.ALBIndex)"
"Carolina conversion only, 2021 USD per kg LCE = $($peer.Conversion / 1000d / 0.880d)"

