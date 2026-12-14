[CmdletBinding()]
param(
    [ValidateSet('Base','Scan','Schedules','Both')][string]$Mode='Both',
    [string]$Assumption='',
    [decimal]$Override=0
)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'

# Nominal USD millions. Percent inputs, except probabilities and sourced market rates.
$treasury=[decimal]'0.0493'
$erp=[decimal]'0.0462'
$r=$treasury+$erp
$g=2.25
$moatReturn=11.0
$shares=[decimal]'305.971614'
$valuation=[datetime]'2026-12-11'
$opening=@{
    FiledCash=283; Dividend=77; Trapped=103; Minimum=100; AR=804; Inventory=1631
    Prepaid=126; AP=1544; Accrual=812; TaxPayable=17; Plant=2828; Goodwill=5313
    Intangibles=4187; OtherAssets=538; OtherLiabilities=604; DeferredTax=1398
    Debt=7080; Hybrid=300; Outside=309; Equity=3869; IfConverted=137
}
# Segment arrays: sales, COGS, other items. Recast December 9 exhibit and Q1 filing.
$lastFiscal=@{ Meals=@(6041,4248,836); Snacks=@(3703,2710,621) }
$oldQuarter=@{ Meals=@(1699,1177,218); Snacks=@(978,697,165) }
$oldWinter=@{ Meals=1681; Snacks=883 }
$latestQuarter=@{ Meals=@(1746,1265,205); Snacks=@(897,684,166); AdjustedCorp=44 }
$historicalPhasing=@{
    DA=@(413,99,102,100)
    Capex=@(361,127,100,107)
}
# Pricing evidence from Conagra's July 2026 notes. Apply only to the
# post-P2 blended non-hybrid coupon of the healthier refinancing paths.
$refinancingUpdate=[decimal]'0.20'
$distress=@{ Probability=[decimal]'.05'; Period=3; EBITDA=720; Multiple=[decimal]'6.5'; Cash=100; Debt=7080; OtherPriority=300; Fees=160 }

# Fiscal segment rows: sales, COGS percent, selling/R&D/admin percent.
# FY27 percentages apply to remaining quarters. FY28 percentages apply to the early stub.
# Volume by bucket = doors times equivalent cases per door; NetPrice is per equivalent case.
# Nine values on operating-driver rows correspond to P2–P10.
$cases=[ordered]@{
 A=@{
    Name='Core Stabilization'; Probability=[decimal]'.55'; Moat=$true
    FY27Meals=@(6030,70.8,14.1); FY27Snacks=@(3420,74.4,15.1)
    FY28Meals=@(6170,70.3,13.6); FY28Snacks=@(3490,73,16)
    Corporate=@(152,155); FiscalDA=@(409,406); FiscalCapex=@(300,355)
    CoreDoor=@(0,.1,0,0,0,0,0,0,0); CoreVelocity=@(-.2,0,.2,.2,.2,.3,.3,.3,.3)
    CookingDoor=@(.6,.7,.7,.6,.5,.4,.3,.3,.2); CookingVelocity=@(.8,1.2,1.3,1.1,1,.9,.8,.7,.6)
    PremiumDoor=@(1.6,1.7,1.6,1.5,1.4,1.2,1,.8,.7); PremiumVelocity=@(1,1.6,1.9,1.7,1.5,1.2,.9,.8,.7)
    MealPrice=@(1.1,1.3,1.5,1.6,1.6,1.6,1.6,1.6,1.6)
    SnackCoreDoor=@(.2,.6,.8,.7,.6,.4,.4,.3,.3); SnackCoreVelocity=@(.1,1,1.3,1.2,1,1,.9,.9,.9)
    SaltyDoor=@(-.8,-.3,0,.1,.1,.1,.1,.1,.1); SaltyVelocity=@(-1.3,-.6,-.2,0,.1,.2,.3,.3,.3)
    SnackPrice=@(.6,1,1.2,1.4,1.5,1.5,1.5,1.5,1.5)
    MealUnitCost=@(62,61.6,61.2,61.1,61.1,61.1,61.1,61.1,61.1)
    SnackUnitCost=@(64.1,63.5,62.9,62.7,62.7,62.7,62.7,62.7,62.7)
    MealSelling=@(13.6,13.6,13.5,13.5,13.5,13.5,13.5,13.5,13.5)
    SnackSelling=@(16,16,16,15.9,15.9,15.9,15.9,15.9,15.9)
    CashProgram=@(43,33,24,14,8,6,6,6,6,6); Capex=@(3.5,3.7,3.9,4.05,4.15,4.2,4.2,4.2,4.2,4.2)
    DA=@(4.2,4.12,4,3.85,3.7,3.66,3.62,3.58,3.54,3.5)
    Routes=@(9,11,13,14,14,14,14,14,14,14); Coupon=@(4.75,4.85,4.95,5.05,5.1,5.15,5.15,5.15,5.15,5.15,5.15)
    Minority=@(20,21,23,10)
 }
 B=@{
    Name='Premium Meal Expansion'; Probability=[decimal]'.20'; Moat=$true
    FY27Meals=@(6085,70.7,14.05); FY27Snacks=@(3450,74.4,15.1)
    FY28Meals=@(6350,69.8,13.8); FY28Snacks=@(3525,72.9,16.1)
    Corporate=@(151,156); FiscalDA=@(409,415); FiscalCapex=@(307,412)
    CoreDoor=@(.1,.3,.3,.3,.2,.1,.1,.1,0); CoreVelocity=@(0,.25,.4,.35,.3,.3,.3,.3,.3)
    CookingDoor=@(1.1,1.4,1.6,1.5,1.25,1,.9,.8,.65); CookingVelocity=@(1.5,2.3,2.6,2.5,2,1.7,1.4,1.2,1)
    PremiumDoor=@(4.8,5.8,6.2,6.3,5.8,5.1,4.5,3.8,3.2); PremiumVelocity=@(5.6,7.2,7.6,7.5,6.8,6.1,5.4,4.9,4)
    MealPrice=@(1.35,1.55,1.65,1.8,1.8,1.8,1.75,1.65,1.6)
    SnackCoreDoor=@(.2,.6,.8,.7,.6,.4,.4,.3,.3); SnackCoreVelocity=@(.1,1,1.3,1.2,1,1,.9,.9,.9)
    SaltyDoor=@(-.8,-.3,0,.1,.1,.1,.1,.1,.1); SaltyVelocity=@(-1.3,-.6,-.2,0,.1,.2,.3,.3,.3)
    SnackPrice=@(.6,1,1.2,1.4,1.5,1.5,1.5,1.5,1.5)
    MealUnitCost=@(61.9,61.4,60.9,60.6,60.4,60.3,60.3,60.3,60.3)
    SnackUnitCost=@(64.05,63.4,62.9,62.65,62.65,62.65,62.65,62.65,62.65)
    MealSelling=@(14,14.15,14.15,14,13.9,13.8,13.8,13.8,13.8)
    SnackSelling=@(16,16,16,15.95,15.95,15.95,15.95,15.95,15.95)
    CashProgram=@(44,37,27,19,12,8,8,8,8,8); Capex=@(3.7,4.6,4.9,5.1,5.15,5.15,5.15,5.15,5.15,5.15)
    DA=@(4.2,4.15,4.1,4.05,4,3.95,3.9,3.85,3.8,3.75)
    Routes=@(10,13,15,17,17,17,17,17,17,17); Coupon=@(4.75,4.8,4.9,4.95,5,5.05,5.05,5.05,5.05,5.05,5.05)
    Minority=@(22,25,28,12)
 }
 C=@{
    Name='Shelf Economics Erode'; Probability=[decimal]'.20'; Moat=$false
    FY27Meals=@(5980,71,14.1); FY27Snacks=@(3370,74.9,15.2)
    FY28Meals=@(5880,71.7,14); FY28Snacks=@(3290,75.5,16)
    Corporate=@(155,157); FiscalDA=@(408,397); FiscalCapex=@(298,320)
    CoreDoor=@(-.8,-1.1,-1.05,-.9,-.7,-.65,-.5,-.35,-.2); CoreVelocity=@(-.9,-1.1,-.95,-.9,-.65,-.45,-.3,-.25,-.2)
    CookingDoor=@(0,0,-.2,-.2,-.1,0,0,0,0); CookingVelocity=@(.2,-.2,-.15,0,.2,.25,.3,.3,.3)
    PremiumDoor=@(-.7,-.95,-1.3,-1.5,-1.2,-1,-.75,-.5,-.25); PremiumVelocity=@(-.9,-1.5,-1.6,-1.5,-1.35,-1,-.7,-.2,0)
    MealPrice=@(.1,.1,.2,.3,.5,.6,.7,.7,.85)
    SnackCoreDoor=@(-.7,-.9,-1.1,-1.2,-.8,-.7,-.65,-.4,-.2); SnackCoreVelocity=@(-.8,-1,-1,-.9,-.65,-.5,-.3,-.2,-.15)
    SaltyDoor=@(-1.2,-1.4,-1.5,-1.3,-.9,-.7,-.6,-.45,-.2); SaltyVelocity=@(-1.5,-1.8,-1.8,-1.4,-1.05,-.7,-.55,-.35,-.15)
    SnackPrice=@(.2,0,.05,.15,.3,.4,.5,.7,.85)
    MealUnitCost=@(63,63.45,63.75,64,64,64,64,64,64)
    SnackUnitCost=@(65.2,65.4,65.6,65.65,65.7,65.7,65.7,65.7,65.7)
    MealSelling=@(14,14,14.15,14.25,14.3,14.3,14.3,14.3,14.3)
    SnackSelling=@(16.1,16.1,16.2,16.3,16.4,16.4,16.4,16.4,16.4)
    CashProgram=@(48,43,38,33,27,20,14,10,8,8); Capex=@(3.3,3.5,3.55,3.6,3.65,3.65,3.65,3.65,3.65,3.65)
    DA=@(4.2,4.25,4.25,4.2,4.1,4,3.9,3.8,3.7,3.6)
    Routes=@(8,8,9,9,9,9,9,9,9,9); Coupon=@(4.95,5.25,5.55,5.8,6,6.05,6.1,6.1,6.1,6.1,6.1)
    Minority=@(18,17,15,6)
 }
}
$ranges=[ordered]@{
    MealMargin=@(-1.4,1.4); SnackMargin=@(-2,2); Growth=@(-.9,1.1); NetPrice=@(-.30,.35)
    TerminalGrowth=@(1.75,2.75); Coupon=@(-.65,.95); Capex=@(-.45,.65)
    WorkingCapital=@(-.8,1.2); MoatReturn=@(9.55,14); CashTax=@(-1.5,1.5)
    MinorityPrice=@(298,357); OperatingCash=@(75,150)
    Depreciation=@(-.25,.25); ProgramCost=@(75,135)
    DistressMultiple=@(5,9.5); DistressEBITDA=@(600,790)
}
if ($Assumption -and -not $ranges.Contains($Assumption)) { throw "Unknown assumption $Assumption" }

function Percent([decimal]$x) { $x / [decimal]100 }
function MaxDecimal([decimal]$a,[decimal]$b) { if ($a -ge $b) { $a } else { $b } }
function MinDecimal([decimal]$a,[decimal]$b) { if ($a -le $b) { $a } else { $b } }
function AbsDecimal([decimal]$a) { if ($a -lt 0) { -$a } else { $a } }
function V([string]$name,[decimal]$override,[string]$key,[decimal]$default=0) {
    if ($name -eq $key) { return $override }
    $default
}
function Get-Stub([string]$segment,[decimal[]]$f27,[decimal[]]$f28) {
    $history=[decimal]$lastFiscal[$segment][0]
    $first=[decimal]$oldQuarter[$segment][0]
    $winter=[decimal]$oldWinter[$segment]
    $actual=$latestQuarter[$segment]
    $firstDays=[decimal]($valuation-[datetime]'2026-11-01').Days
    $nextDays=[decimal]($valuation.AddYears(1)-[datetime]'2027-10-31').Days
    $rest=$f27[0]-[decimal]$actual[0]
    $used=$rest*($winter/($history-$first))*($firstDays/[decimal]91)
    $coming=$f28[0]*($first+$winter*$nextDays/[decimal]91)/$history
    $left=$rest-$used
    [pscustomobject]@{
        RestFY27=$rest; UsedFY27=$used; EarlyFY28=$coming; Sales=$left+$coming
        Cost=$left*(Percent $f27[1])+$coming*(Percent $f28[1])
        OpEx=$left*(Percent $f27[2])+$coming*(Percent $f28[2])
        FY27EBIT=([decimal]$actual[0]-$actual[1]-$actual[2])+$rest*(1-(Percent ($f27[1]+$f27[2])))
    }
}
function Get-CashCostSplice([decimal[]]$history,[decimal[]]$forecast) {
    $firstDays=[decimal]($valuation-[datetime]'2026-11-01').Days
    $nextDays=[decimal]($valuation.AddYears(1)-[datetime]'2027-10-31').Days
    $rest=$forecast[0]-$history[3]
    $used=$rest*$history[2]/($history[0]-$history[1])*$firstDays/[decimal]91
    $early=$forecast[1]*($history[1]+$history[2]*$nextDays/[decimal]91)/$history[0]
    $rest-$used+$early
}
function Get-Coupon($case,[int]$index,[string]$name,[decimal]$override) {
    $bump=[decimal]0
    if ($case.Moat -and $index -ge 2) { $bump=$refinancingUpdate }
    Percent ([decimal]$case.Coupon[$index]+$bump+(V $name $override 'Coupon'))
}

function Invoke-Valuation([decimal]$discount,[string]$name='',[decimal]$override=0,[switch]$NoBorrow,[switch]$Hold) {
    $tg=Percent (V $name $override 'TerminalGrowth' $g)
    if ($discount -le $tg) { throw 'Terminal growth exceeds discount' }
    $excess=(MaxDecimal 0 ([decimal]$opening.FiledCash-$opening.Dividend-$opening.Trapped-(V $name $override 'OperatingCash' $opening.Minimum)))
    $cash=[decimal]$opening.FiledCash-$opening.Dividend-$excess
    $startWC=[decimal]$opening.AR+$opening.Inventory+$opening.Prepaid-$opening.AP-$opening.Accrual+$opening.IfConverted-$opening.TaxPayable
    $otherOps=[decimal]$opening.OtherAssets-$opening.OtherLiabilities-$opening.DeferredTax
    $ic=$cash+$startWC+$opening.Plant+$opening.Goodwill+$opening.Intangibles+$otherOps
    $L=[decimal]$opening.Debt/$ic
    $debtShare=$L
    if ($NoBorrow) { $debtShare=0 }
    $weighted=[decimal]0
    $values=[ordered]@{}
    foreach ($id in $cases.Keys) {
        $c=$cases[$id]
        $Rnew=$discount
        if ($c.Moat) { $Rnew=MaxDecimal $discount (Percent (V $name $override 'MoatReturn' $moatReturn)) }
        $explicitReturn=$r
        if ($c.Moat) { $explicitReturn=MaxDecimal $r (Percent (V $name $override 'MoatReturn' $moatReturn)) }
        $mealStub=Get-Stub 'Meals' $c.FY27Meals $c.FY28Meals
        $snackStub=Get-Stub 'Snacks' $c.FY27Snacks $c.FY28Snacks
        $early=[decimal]([datetime]'2027-08-01'-$valuation).Days/[decimal]365
        $bucket=@{
            Core=$mealStub.Sales*[decimal]'.68'; Cooking=$mealStub.Sales*[decimal]'.15'
            Premium=$mealStub.Sales*[decimal]'.17'; SnackCore=$snackStub.Sales*[decimal]'.66'
            Salty=$snackStub.Sales*[decimal]'.34'
        }
        $rows=[System.Collections.Generic.List[object]]::new()
        $debt=[decimal]$opening.Debt
        $plant=[decimal]$opening.Plant
        $intangibles=[decimal]$opening.Intangibles
        $other=$otherOps
        $nci=[decimal]$opening.Outside
        $common=[decimal]$opening.Equity+$opening.IfConverted-$excess
        if ($ic -ne $debt+$nci+$common) { throw 'Opening balances do not reconcile' }
        $prevSales=[decimal]9744
        $mealPriceChange=[decimal]1
        $snackPriceChange=[decimal]1
        $wc=$startWC
        $df=[decimal]1
        $pv=[decimal]0
        for ($year=1; $year -le 10; $year++) {
            $i=$year-1
            $fixedMeals=[decimal]0
            $fixedSnacks=[decimal]0
            if ($year -eq 1) {
                $meals=$mealStub.Sales; $snacks=$snackStub.Sales
                $mealCost=$mealStub.Cost; $snackCost=$snackStub.Cost
                $mealOpex=$mealStub.OpEx; $snackOpex=$snackStub.OpEx
                $corp=[decimal]$c.Corporate[0]*$early+[decimal]$c.Corporate[1]*(1-$early)
                $da=Get-CashCostSplice $historicalPhasing.DA $c.FiscalDA
                $capex=Get-CashCostSplice $historicalPhasing.Capex $c.FiscalCapex
            } else {
                $j=$year-2
                $priceShock=Percent (V $name $override 'NetPrice')
                $mealPriceChange*=1+$priceShock/(1+(Percent $c.MealPrice[$j]))
                $snackPriceChange*=1+$priceShock/(1+(Percent $c.SnackPrice[$j]))
                foreach ($key in @('Core','Cooking','Premium','SnackCore','Salty')) {
                    $price=$c.MealPrice[$j]
                    if ($key -in @('SnackCore','Salty')) { $price=$c.SnackPrice[$j] }
                    $doors=$c[$key+'Door'][$j]
                    $velocity=[decimal]$c[$key+'Velocity'][$j]+(V $name $override 'Growth')
                    $bucket[$key]*=(1+(Percent $doors))*(1+(Percent $velocity))*(1+(Percent $price)+$priceShock)
                }
                $meals=$bucket.Core+$bucket.Cooking+$bucket.Premium
                $snacks=$bucket.SnackCore+$bucket.Salty
                $fixedMeals=[decimal]500*(1+[decimal]'.019'*$j)
                $fixedSnacks=[decimal]315*(1+[decimal]'.016'*$j)
                if ($id -eq 'B') { $fixedMeals+=[decimal]17*$j }
                if ($id -eq 'C') { $fixedMeals-=[decimal]3*$j; $fixedSnacks-=[decimal]4*$j }
                $phase=(MinDecimal 1 ([decimal]$year/[decimal]5))
                $mealCost=($meals/$mealPriceChange)*(Percent ([decimal]$c.MealUnitCost[$j]-$phase*(V $name $override 'MealMargin')))+$fixedMeals
                $snackCost=($snacks/$snackPriceChange)*(Percent ([decimal]$c.SnackUnitCost[$j]-$phase*(V $name $override 'SnackMargin')))+$fixedSnacks
                $mealOpex=$meals*(Percent $c.MealSelling[$j])
                $snackOpex=$snacks*(Percent $c.SnackSelling[$j])
                $corp=[decimal]$c.Corporate[1]+[decimal]2.8*$j
                $da=($meals+$snacks)*(Percent $c.DA[$i])
                $capex=($meals+$snacks)*(Percent $c.Capex[$i])
            }
            $sales=$meals+$snacks
            $program=[decimal]$c.CashProgram[$i]*(Percent (V $name $override 'ProgramCost' 100))
            $da+=$sales*(Percent (V $name $override 'Depreciation'))
            $clean=$sales-$mealCost-$snackCost-$mealOpex-$snackOpex-$corp
            $ebit=$clean-$program
            $capexShift=$sales*(Percent (V $name $override 'Capex'))
            $capex+=$capexShift
            $phase=(MinDecimal 1 ([decimal]$i/[decimal]7))
            $ar=$sales*([decimal]'.083'-[decimal]'.002'*$phase)
            $cost=$mealCost+$snackCost
            $inventory=$cost*([decimal]'.232'-[decimal]'.012'*$phase)
            if ($id -eq 'B') { $inventory+=$cost*[decimal]'.009'*$phase }
            $prepaid=$sales*[decimal]'.013'
            $ap=$cost*[decimal]'.217'
            $accrual=$sales*([decimal]'.069'-$phase*(Percent (V $name $override 'WorkingCapital')))
            $taxPayable=$sales*[decimal]'.00175'
            $targetWC=$ar+$inventory+$prepaid-$ap-$accrual-$taxPayable
            $wcSpend=$targetWC-$wc
            $routes=[decimal]$c.Routes[$i]
            $taxRate=Percent ([decimal]24.5+(V $name $override 'CashTax'))
            if ($year -le 2) { $taxRate-=[decimal]'.01' }
            if ($year -gt 5 -and -not $Hold) {
                $fade=[decimal]($year-5)/[decimal]5
                $sustaining=$da+($tg/$explicitReturn)*$ebit*(1-$taxRate)-$wcSpend-$routes
                $capex=$capex*(1-$fade)+$sustaining*$fade
            }
            if ($year -eq 5) {
                $preFade=@{ Margin=$ebit/$sales; Capex=$capex/$sales; DA=$da/$sales; WC=$targetWC/$sales; Route=$routes/$sales }
            }
            if ($Hold -and $year -gt 5) {
                $ebit=$sales*$preFade.Margin
                $clean=$ebit+$program
                $corp=$sales-$mealCost-$snackCost-$mealOpex-$snackOpex-$clean
                $capex=$sales*$preFade.Capex
                $da=$sales*$preFade.DA
                $routes=$sales*$preFade.Route
                $targetWC=$sales*$preFade.WC
                $accrual=$ar+$inventory+$prepaid-$ap-$taxPayable-$targetWC
                $wcSpend=$targetWC-$wc
            }
            $coupon=Get-Coupon $c $i $name $override
            $hybridRate=[decimal]'.085'
            if ($year -ge 6) { $hybridRate=[decimal]'.0875' }
            $interest=($debt-$opening.Hybrid)*$coupon+[decimal]$opening.Hybrid*$hybridRate
            $tax=($ebit-$interest)*$taxRate
            if ($year -le 2) { $tax-=[decimal]1 }
            $net=$ebit-$interest-$tax
            $minority=[decimal]0
            $redemption=[decimal]0
            if ($year -le 4) { $minority=[decimal]$c.Minority[$i] }
            if ($year -eq 4) { $redemption=V $name $override 'MinorityPrice' 357 }
            $netCommon=$net-$minority
            $netInvestment=$capex-$da+$wcSpend+$routes+$redemption
            $borrowing=$debtShare*$netInvestment
            $owner=$netCommon-$netInvestment+$borrowing
            $intangDA=(MaxDecimal 28 ([decimal]41-($year-1)*[decimal]1.5))
            $plant+=$capex-$da+$intangDA
            $intangibles-=$intangDA
            $other+=$routes
            $wc=$targetWC
            $debtOpening=$debt
            $debt+=$borrowing
            $common+=$netCommon-$owner
            if ($redemption -ne 0) {
                $common-=$redemption-$nci
                $nci=0
            }
            $operating=$cash+$wc+$plant+$opening.Goodwill+$intangibles+$other
            if ((AbsDecimal ($operating-$debt-$common-$nci)) -gt [decimal]'.000000001') { throw "Balance check $id period $year" }
            $df*=1+$discount
            $rowPV=$owner/$df
            $pv+=$rowPV
            $rows.Add([pscustomobject][ordered]@{
                P=$year; End=$valuation.AddYears($year).ToString('yyyy-MM-dd')
                Meals=$meals; Snacks=$snacks; Sales=$sales; Growth=$sales/$prevSales-1
                MealCOGS=$mealCost; SnackCOGS=$snackCost; FixedMealMemo=$fixedMeals; FixedSnackMemo=$fixedSnacks
                MealOpEx=$mealOpex; SnackOpEx=$snackOpex; Corporate=$corp; Program=$program
                CleanEBIT=$clean; EBIT=$ebit; Margin=$ebit/$sales; SBCMemo=$sales*[decimal]'.0059'
                OpeningDebt=$debtOpening; Interest=$interest; Tax=$tax; NetIncome=$net; Minority=$minority; CommonNI=$netCommon
                DA=$da; Capex=$capex; WCI=$wcSpend; Routes=$routes; Redemption=$redemption
                Investment=$netInvestment; Borrowing=$borrowing; OwnerCF=$owner; PV=$rowPV
                Cash=$cash; AR=$ar; Inventory=$inventory; Prepaid=$prepaid; AP=$ap; Accrual=$accrual
                TaxPayable=$taxPayable; WC=$wc; Plant=$plant; Goodwill=$opening.Goodwill
                Intangibles=$intangibles; OtherOperating=$other; Capital=$operating; Debt=$debt; Equity=$common; NCI=$nci
            })
            $prevSales=$sales
        }
        $last=$rows[9]
        $termSales=$last.Sales*(1+$tg)
        $termEBIT=$last.EBIT*(1+$tg)
        $termInterest=($debt-$opening.Hybrid)*(Get-Coupon $c 10 $name $override)+[decimal]$opening.Hybrid*[decimal]'.0875'
        $termTax=Percent ([decimal]24.5+(V $name $override 'CashTax'))
        $nopat=$termEBIT*(1-$termTax)
        $termNI=($termEBIT-$termInterest)*(1-$termTax)
        $termInvest=($tg/$Rnew)*$nopat
        if ($Hold) {
            $termInvest=$termSales*($preFade.Capex-$preFade.DA+$preFade.Route)+($termSales-$last.Sales)*$preFade.WC
        }
        $termBorrow=$debtShare*$termInvest
        $termOwner=$termNI-$termInvest+$termBorrow
        $terminal=$termOwner/($discount-$tg)
        $pvTerminal=$terminal/$df
        $unfloored=($pv+$pvTerminal+$excess)/$shares
        $value=(MaxDecimal 0 ($unfloored))
        $weighted+=$value*$c.Probability
        $values[$id]=[pscustomobject]@{
            Probability=$c.Probability; Name=$c.Name; Value=$value; Unfloored=$unfloored
            FY27Sales=[decimal]$c.FY27Meals[0]+[decimal]$c.FY27Snacks[0]
            FY27CleanEBIT=$mealStub.FY27EBIT+$snackStub.FY27EBIT-$c.Corporate[0]
            PVForecast=$pv; PVTerminal=$pvTerminal; Terminal=$terminal
            TermSales=$termSales; TermEBIT=$termEBIT; TermInterest=$termInterest; TermNI=$termNI
            TermNOPAT=$nopat; R=$Rnew; ReinvestShare=$termInvest/$nopat
            TermInvest=$termInvest; TermBorrow=$termBorrow; TermOwner=$termOwner
            MealStub=$mealStub; SnackStub=$snackStub; Rows=$rows
        }
    }
    $gross=(V $name $override 'DistressEBITDA' $distress.EBITDA)*(V $name $override 'DistressMultiple' $distress.Multiple)+$distress.Cash
    $shortfall=$gross-$distress.Debt-$distress.OtherPriority-$distress.Fees
    $df=[decimal]1
    for ($i=0; $i -lt $distress.Period; $i++) { $df*=1+$discount }
    $raw=$shortfall/$df/$shares
    $value=(MaxDecimal 0 ($raw))
    $values['D']=[pscustomobject]@{ Probability=$distress.Probability; Name='Forced Restructuring'; Value=$value; Unfloored=$raw; Gross=$gross; Shortfall=$shortfall }
    $weighted+=$value*$distress.Probability
    [pscustomobject]@{ Weighted=$weighted; Discount=$discount; Growth=$tg; L=$L; Capital=$ic; Excess=$excess; OpeningCash=$cash; OpeningWC=$startWC; Outcomes=$values }
}

$check=[decimal]1
for ($i=0; $i -lt 2; $i++) { $check*=[decimal]'1.10' }
if ([decimal]121/$check -ne 100) { throw 'Discount smoke test' }
$prob=$distress.Probability
foreach ($id in $cases.Keys) { $prob+=$cases[$id].Probability }
if ($prob -ne 1) { throw 'Probabilities must sum to one' }
$result=Invoke-Valuation $r $Assumption $Override
$result | Select-Object Weighted,Discount,Growth,L,Capital,Excess,OpeningCash,OpeningWC | Format-List
foreach ($id in $result.Outcomes.Keys) {
    $row=$result.Outcomes[$id]
    [pscustomobject]@{ ID=$id; Name=$row.Name; Probability=$row.Probability; Unfloored=$row.Unfloored; Value=$row.Value }
}
if ($Mode -in @('Scan','Both')) {
    $minus=Invoke-Valuation ($r-[decimal]'.01') $Assumption $Override
    $plus=Invoke-Valuation ($r+[decimal]'.01') $Assumption $Override
    $noBorrow=Invoke-Valuation $r $Assumption $Override -NoBorrow
    $held=Invoke-Valuation $r $Assumption $Override -Hold
    $sensitivity=foreach ($id in $result.Outcomes.Keys) {
        [pscustomobject]@{ ID=$id; Minus=$minus.Outcomes[$id].Value; Plus=$plus.Outcomes[$id].Value; WithoutBorrow=$noBorrow.Outcomes[$id].Value; PreFade=$held.Outcomes[$id].Value }
    }
    $sensitivity | Select-Object ID,@{N='Minus';E={'{0:N2}' -f $_.Minus}},@{N='Plus';E={'{0:N2}' -f $_.Plus}},@{N='WithoutBorrow';E={'{0:N2}' -f $_.WithoutBorrow}},@{N='PreFade';E={'{0:N2}' -f $_.PreFade}} | Format-Table -AutoSize
    $scan=foreach ($key in $ranges.Keys) {
        $range=$ranges[$key]
        $low=Invoke-Valuation $r $key $range[0]; $high=Invoke-Valuation $r $key $range[1]
        [pscustomobject]@{ Assumption=$key; Low=$range[0]; High=$range[1]; LowValue=$low.Weighted; HighValue=$high.Weighted; Spread=(AbsDecimal ($high.Weighted-$low.Weighted)) }
    }
    $scan | Sort-Object Spread -Descending | Format-Table -AutoSize
}
if ($Mode -in @('Schedules','Both')) {
    foreach ($id in $cases.Keys) {
        "Outcome $id"
        $row=$result.Outcomes[$id]
        $row | Select-Object FY27Sales,FY27CleanEBIT,PVForecast,PVTerminal,Terminal,TermSales,TermEBIT,TermInterest,TermNI,TermNOPAT,R,ReinvestShare,TermInvest,TermBorrow,TermOwner | Format-List
        $row.MealStub,$row.SnackStub | Format-Table -AutoSize
        $row.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-schedule.csv")
        $row.Rows | Select-Object P,Sales,EBIT,Margin,CommonNI,Investment,Borrowing,OwnerCF | Format-Table -AutoSize
    }
    $result.Outcomes.D | Format-List
}

