param([switch]$Full)
$ErrorActionPreference = 'Stop'
# USD millions, except USD/kg, kt LCE and rates.
[decimal]$treasury = .0493
[decimal]$erp = .0441
[decimal]$r = $treasury + $erp
[decimal]$historyRoic = .1033
[decimal]$premium = $historyRoic - $r
[decimal]$shock = .01
[decimal]$shares = (118009849 + 536000 + [decimal]2299769 * [decimal]7.618) / [decimal]1000000
[decimal]$prefCash = [decimal]2.299769 * [decimal]18.125 * 2
[decimal]$minCash = 400
[decimal]$securities = [decimal]22.209 + [decimal]4.564
[decimal]$trapped = 0
$sep = @{
    Cash=[decimal]1845.999; Debt=[decimal]1887.933; DivPayable=[decimal]62.134
    Equity=[decimal]10541.570; NCI=[decimal]278.459
    AR=[decimal]751.440; Inventory=[decimal]1392.595; OtherCurrent=[decimal]242.729
    AP=[decimal]1014.156; AccruedTaxes=[decimal]536.825; Prepayment=[decimal]284.4
    Fixed=[decimal]8582.086; JV=[decimal]1009.601; OtherAssets=[decimal]2232.092
    OtherLiab=[decimal]1477.838
}
# Reclassify current operating leases of 24.257, prepaid sales of 87.5
# current and 196.9 noncurrent, and short-term debt of 6.581.
# 536.825 = 530.903 + 124.260 - 24.257 - 87.500 - 6.581.
# 1477.838 = 45.326 + 104.655 + 1138.299 + 362.201 + 24.257 - 196.900.
$q = @{
    Vol=[decimal]56; Price=[decimal]15.25; Special=[decimal]375; PCS=[decimal]43
    EnergyUnit=[decimal]10.7; EnergyFixed=[decimal]55
    SpecialCost=[decimal]0.65; PcsCost=[decimal]0.80
    SG=[decimal]115; RD=[decimal]8; DA=[decimal]180; Capex=[decimal]74
    Closure=[decimal]18; JV=[decimal]105; NCI=[decimal]16; Tax=[decimal]30
}
$c = @{
    MinimumCash=[decimal]0.067; AR=[decimal]0.12; Inventory=[decimal]0.34; OtherCurrent=[decimal]0.035
    AP=[decimal]0.25; Accrued=[decimal]0.09; PrepaidUse=[decimal]87.5
    Funding=[decimal]0.065; Inflation=[decimal]0.025; SBC=[decimal]0.006
    SpecialOpening=[decimal]1545.508; PcsOpening=[decimal]172
    PcsVol=[decimal]0.01; PcsPrice=[decimal]0.015
    PriceRef=[decimal]11.5; PriceCost=[decimal]0.42
    EnergyFixed=[decimal]170; SpecialFixed=[decimal]140; EnergySgFixed=[decimal]100; Corporate=[decimal]100
    EnergySG=[decimal]0.035; SpecialSG=[decimal]0.065; PcsSG=[decimal]0.087
    EnergyRD=[decimal]0.0055; SpecialRD=[decimal]0.008; PcsRD=[decimal]0.015
    SpecialVar=[decimal]0.54; PcsVar=[decimal]0.8
    NciIncome=[decimal]0.041; NciPayout=[decimal]0.85
    AffiliateBase=[decimal]185; AffiliateSlope=[decimal]45; AffiliateTax=[decimal]0.30
    TaxMin=[decimal]90; TaxSalesRef=[decimal]6000; PreFade=6
    ChileRoyaltyReference=[decimal]16; ChileExemptKt=[decimal]24; ChileRoyaltyMarginal=[decimal]0.40
    ChileVariableFraction=[decimal]0.22; DleUnit=[decimal]5.75; DleRoyalty=[decimal]3.30
    ChileLateCash=[decimal]24.2; ChileTax=[decimal]0.27
}
# 2027 calendar inputs for P1, then annual periods ending each November.
$b = @{
    ExChile=[decimal[]](172,185,195,208,222,236,248,259,268,276)
    Price=[decimal[]](16.5,15.75,16,16.25,16.5,16.75,17,17.25,17.5,17.75)
    Chile=[decimal[]](70.4,73,76.3,42.7,29.1,29.3,29.2,29.2,28.9,28.6)
    ChileOp=[decimal[]](350.7,354.4,364.7,320.6,291,291.2,291.2,295.1,295,294.9)
    ChileRoyalty=[decimal[]](171.2,181.1,193.5,66.6,15.5,16.2,16,15.8,14.6,13.8)
    Unit=[decimal[]](7.85,7.85,7.90,8.00,8.10,8.20,8.30,8.40,8.50,8.62)
    DA=[decimal[]](660,655,650,655,665,675,690,705,720,735)
    Capex=[decimal[]](440,520,600,660,720,755,790,825,855,880)
    Mine=[decimal[]](1,1.06,1.10,1.13,1.16,1.19,1.22,1.25,1.28,1.30)
    SpecialVol=[decimal[]](.025,.025,.025,.024,.022,.020,.018,.015,.012,.010)
    SpecialPrice=[decimal[]](.014,.014,.014,.014,.015,.015,.015,.015,.015,.015)
    JvPayout=[decimal[]](.75,.75,.80,.80,.80,.80,.80,.82,.82,.82)
    Closure=[decimal[]](52,0,0,0,0,0,0,0,0,0)
}
$b.Closure[1]=$b.Closure[0]/12
$paths = [ordered]@{
    A=@{Name='Integrated Incumbent'; P=[decimal]0.55; G=[decimal]0.025; Moat=$true; Tax=[decimal]0.23; Spread=[decimal]0}
    B=@{Name='Chilean Extraction'; P=[decimal]0.15; G=[decimal]0.025; Moat=$true; Tax=[decimal]0.24; Spread=[decimal]0
        Vol=[decimal[]](0,0,0,0,4,13,24,32,38,42)
        Unit=[decimal[]](0,0,0,.10,.22,.25,.18,.10,.04,0)
        Capex=[decimal[]](35,110,300,530,620,470,310,190,175,180)
        DA=[decimal[]](0,0,0,0,18,55,100,137,150,155)}
    C=@{Name='Atacama Curtailment'; P=[decimal]0.10; G=[decimal]0.023; Moat=$true; Tax=[decimal]0.22; Spread=[decimal]0.003
        Vol=[decimal[]](0,0,-10,-15,-16,-17,-17,-17,-17,-17)
        Unit=[decimal[]](0,0,.25,.40,.55,.63,.67,.68,.69,.70)
        Capex=[decimal[]](0,20,65,100,70,20,-35,-45,-50,-55)
        DA=[decimal[]](0,0,0,-12,-20,-30,-35,-35,-38,-40)
        Closure=[decimal[]](0,0,15,45,35,20,0,0,0,0)}
    D=@{Name='Cost Convergence'; P=[decimal]0.10; G=[decimal]0.023; Moat=$false; Tax=[decimal]0.23; Spread=[decimal]0.003
        Vol=[decimal[]](0,0,0,-3,-6,-8,-10,-12,-13,-14)
        Price=[decimal[]](0,0,-.75,-1.50,-2.25,-2.75,-3,-3.15,-3.20,-3.25)
        Unit=[decimal[]](0,0,0,-.05,-.10,-.15,-.20,-.22,-.24,-.25)
        Capex=[decimal[]](0,0,-15,-35,-60,-80,-85,-90,-95,-100)
        DA=[decimal[]](0,0,0,-8,-17,-30,-40,-48,-55,-60)
        Closure=[decimal[]](0,0,0,10,22,20,8,0,0,0)}
    E=@{Name='Sodium Substitution'; P=[decimal]0.05; G=[decimal]0.020; Moat=$true; Tax=[decimal]0.23; Spread=[decimal]0.002
        Vol=[decimal[]](0,0,0,-5,-12,-21,-30,-39,-47,-53)
        Price=[decimal[]](0,0,0,-.30,-.55,-.80,-1.05,-1.25,-1.35,-1.40)
        Unit=[decimal[]](0,0,0,0,.05,.10,.15,.18,.20,.22)
        Capex=[decimal[]](0,0,0,-30,-65,-100,-120,-140,-145,-150)
        DA=[decimal[]](0,0,0,0,-10,-23,-40,-56,-65,-72)
        Closure=[decimal[]](0,0,0,0,10,20,20,12,0,0)}
    F=@{Name='Flame Retardant Shift'; P=[decimal]0.03; G=[decimal]0.025; Moat=$true; Tax=[decimal]0.23; Spread=[decimal]0.001
        SpecialVol=[decimal[]](0,0,-.02,-.06,-.10,-.14,-.17,-.18,-.19,-.19)
        SpecialPrice=[decimal[]](0,0,-.01,-.015,-.02,-.025,-.03,-.03,-.03,-.03)
        SpecialCost=[decimal[]](0,0,.005,.015,.025,.035,.045,.045,.045,.045)
        MoreRD=[decimal[]](0,0,10,20,28,28,24,20,18,16)
        Capex=[decimal[]](0,0,20,45,55,55,40,20,15,10)
        DA=[decimal[]](0,0,0,5,10,15,18,20,21,22)}
}
$distress = @{
    P=[decimal]0.02; Year=4
    Assets=[decimal[]](200,550,750,2050,950,100)
    Claims=[decimal[]](2600,1350,460,230,160)
}

function Assert-Near([decimal]$actual,[decimal]$expected) {
    $difference=$actual-$expected
    if ($difference -gt [decimal]0.000001 -or $difference -lt [decimal](-.000001)) {
        throw "Reconciliation failed: $actual / $expected"
    }
}
function Max-D([decimal]$a,[decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function Min-D([decimal]$a,[decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function PV([decimal]$rate,[int]$n) {
    [decimal]$denom = 1
    for ($j=0; $j -lt $n; $j++) { $denom *= (1+$rate) }
    1/$denom
}
function Delta($s,[string]$key,[int]$index) {
    if ($s.ContainsKey($key)) { return $s[$key][$index] }
    [decimal]0
}
function WC([decimal]$sales,[decimal]$cogs,[decimal]$prepay) {
    $ar=$sales*$c.AR; $inv=$cogs*$c.Inventory; $other=$sales*$c.OtherCurrent
    $ap=$cogs*$c.AP; $accrued=$sales*$c.Accrued; $cash=$sales*$c.MinimumCash
    @{
        AR=$ar; Inventory=$inv; Other=$other; AP=$ap; Accrued=$accrued; Cash=$cash; Prepay=$prepay
        Net=$cash+$ar+$inv+$other-$ap-$accrued-$prepay
    }
}
Assert-Near (100*(PV .10 2)) ([decimal]100/[decimal]1.21)
$septWC = $minCash+$sep.AR+$sep.Inventory+$sep.OtherCurrent-$sep.AP-$sep.AccruedTaxes-$sep.Prepayment
$ic = $septWC+$sep.Fixed+$sep.JV+$sep.OtherAssets-$sep.OtherLiab
Assert-Near $ic ($sep.Equity+$sep.NCI+$sep.Debt+$sep.DivPayable-($sep.Cash-$minCash+$securities))
$L = $sep.Debt/$ic

$q.Li = $q.Vol*$q.Price
$q.Sales = $q.Li+$q.Special+$q.PCS
$q.Cogs = $q.EnergyUnit*$q.Vol + $q.EnergyFixed + $q.Special*$q.SpecialCost + $q.PCS*$q.PcsCost
$q.SBC = $q.Sales*$c.SBC
$q.EBIT = $q.Sales-$q.Cogs-$q.SG-$q.RD-$q.SBC-$q.DA-$q.Closure
$q.Interest = $sep.Debt*$c.Funding/4
$q.Net = $q.EBIT-$q.Interest-$q.Tax+$q.JV-$q.NCI
$q.JvRetained = $q.JV*(1-$b.JvPayout[0])
$q.NciRetained = $q.NCI*(1-$c.NciPayout)
$q.WC = WC ($q.Sales*4) ($q.Cogs*4) ($sep.Prepayment-$c.PrepaidUse/4)
$q.DeltaWC = $q.WC.Net-$septWC
$q.Owner = $q.Net+$q.DA-$q.Capex-$q.DeltaWC-$q.JvRetained+$q.NciRetained
$q.AdjEbitda = $q.EBIT+$q.DA+$q.Closure+$q.JV/(1-$c.AffiliateTax)-$q.NCI
$octNov = [decimal]2/3
$cashAtVal = $sep.Cash+$octNov*($q.Owner+$q.WC.Cash-$minCash)-$sep.DivPayable
$minAtVal = $minCash+$octNov*($q.WC.Cash-$minCash)
$excess = $cashAtVal-$minAtVal+$securities-$trapped
$start = @{
    Debt=$sep.Debt; Minority=$sep.NCI+$octNov*$q.NciRetained
    Equity=$sep.Equity+$octNov*$q.Net-$excess
    WC=$septWC+$octNov*$q.DeltaWC; Fixed=$sep.Fixed+$octNov*($q.Capex-$q.DA)
    JV=$sep.JV+$octNov*$q.JvRetained; Prepay=$sep.Prepayment-$octNov*$c.PrepaidUse/4
}
Assert-Near ($start.WC+$start.Fixed+$start.JV+$sep.OtherAssets-$sep.OtherLiab) ($start.Debt+$start.Equity+$start.Minority)

function Forecast([string]$id,[decimal]$rate,[bool]$noBorrow,[bool]$freeze) {
    $s=$paths[$id]
    $interestRate=$c.Funding+$s.Spread
    $state=$start.Clone()
    [decimal]$pvYears=0
    [decimal]$infl=1
    [decimal]$spBase=$c.SpecialOpening
    [decimal]$pcsBase=$c.PcsOpening
    [decimal]$prevSales=0
    [decimal]$maxLeverage=0
    $held=@{}
    $rows=foreach ($i in 0..9) {
        $p=$i+1
        $volumeDelta=Delta $s Vol $i
        $volume=$b.ExChile[$i]+$b.Chile[$i]+$volumeDelta
        $price=$b.Price[$i]+(Delta $s Price $i)
        $spBase *= (1+$b.SpecialVol[$i])*(1+$b.SpecialPrice[$i])
        $sp=$spBase*(1+(Delta $s SpecialVol $i))*(1+(Delta $s SpecialPrice $i))
        $pcsBase *= (1+$c.PcsVol)*(1+$c.PcsPrice)
        $pcs=$pcsBase
        $li=$volume*$price
        $jv=(Max-D 0 ($c.AffiliateBase+$c.AffiliateSlope*($price-$c.PriceRef)))*$b.Mine[$i]
        $nci=$sp*$c.NciIncome
        $exChile=$b.ExChile[$i]
        $chileConventional=$b.Chile[$i]
        [decimal]$dle=0
        switch ($id) {
            B { $dle=$volumeDelta }
            C { $chileConventional+=$volumeDelta }
            default { $exChile+=$volumeDelta }
        }
        $energyUnit=$b.Unit[$i]+$c.PriceCost*(Max-D 0 ($price-$c.PriceRef))
        $exemptSelling=Max-D 0 ($b.Chile[$i]-$c.ChileExemptKt)
        $royaltyBase=$b.ChileRoyalty[$i]+$c.ChileRoyaltyMarginal*($price-$c.ChileRoyaltyReference)*$exemptSelling
        $covered=Max-D 0 ($chileConventional-$c.ChileExemptKt)
        $conventionalRoyalties=(Max-D 0 $royaltyBase)*$covered/$exemptSelling
        $conventionalOperating=$b.ChileOp[$i]*(1+$c.ChileVariableFraction*($chileConventional/$b.Chile[$i]-1))
        $dleRoyalties=$c.DleRoyalty+$c.ChileRoyaltyMarginal*($price-$c.ChileRoyaltyReference)
        $energyCogs=$exChile*$energyUnit+$c.EnergyFixed*$infl+$conventionalOperating+$conventionalRoyalties+
            $dle*($c.DleUnit*$infl+(Max-D 0 $dleRoyalties))+$volume*(Delta $s Unit $i)
        $spCogs=$sp*($c.SpecialVar+(Delta $s SpecialCost $i))+$c.SpecialFixed*$infl
        $cogs=$energyCogs+$spCogs+$pcs*$c.PcsVar
        $sg=($c.EnergySgFixed+$c.Corporate)*$infl+$li*$c.EnergySG+$sp*$c.SpecialSG+$pcs*$c.PcsSG
        $rd=$li*$c.EnergyRD+$sp*$c.SpecialRD+$pcs*$c.PcsRD+(Delta $s MoreRD $i)
        $da=$b.DA[$i]+(Delta $s DA $i)
        $capex=$b.Capex[$i]+(Delta $s Capex $i)
        $closure=$b.Closure[$i]+(Delta $s Closure $i)
        [decimal]$pref=0
        $recognition=$c.PrepaidUse
        if ($p -eq 1) {
            $dec=[decimal]1/3
            $fy=[decimal]11/12
            $li=$li*$fy+$q.Li*$dec
            $volume=$volume*$fy+$q.Vol*$dec
            $price=$li/$volume
            $sp=$sp*$fy+$q.Special*$dec
            $pcs=$pcs*$fy+$q.PCS*$dec
            $jv=$jv*$fy+$q.JV*$dec
            $nci=$nci*$fy+$q.NCI*$dec
            $cogs=$cogs*$fy+$q.Cogs*$dec
            $sg=$sg*$fy+$q.SG*$dec
            $rd=$rd*$fy+$q.RD*$dec
            $da=$da*$fy+$q.DA*$dec
            $capex=$capex*$fy+$q.Capex*$dec
            $closure=$closure*$fy+$q.Closure*$dec
            $pref=$prefCash
            $recognition=$c.PrepaidUse*$fy+$c.PrepaidUse/4*$dec
        }
        $sales=$li+$sp+$pcs
        $sbc=$sales*$c.SBC
        if ($p -eq $c.PreFade) {
            $held=@{Cogs=$cogs/$sales; SG=$sg/$sales; RD=$rd/$sales; DA=$da/$sales; Capex=$capex/$sales; Closure=$closure/$sales}
        }
        if ($freeze -and $p -gt $c.PreFade) {
            $cogs=$sales*$held.Cogs; $sg=$sales*$held.SG; $rd=$sales*$held.RD
            $da=$sales*$held.DA; $capex=$sales*$held.Capex; $closure=$sales*$held.Closure
        }
        $ebit=$sales-$cogs-$sg-$rd-$sbc-$da-$closure
        $interest=$state.Debt*$interestRate
        $tax=Max-D ($c.TaxMin*$sales/$c.TaxSalesRef) (($ebit-$interest)*$s.Tax)
        if ($p -eq 1) {
            $restTaxFloor=$c.TaxMin*($sales-$q.Sales/3)/$c.TaxSalesRef
            $restTax=($ebit-$q.EBIT/3-$interest*$fy)*$s.Tax
            $tax=$q.Tax/3+(Max-D $restTaxFloor $restTax)
        }
        $net=$ebit-$interest-$tax+$jv-$nci-$pref
        $state.Prepay=Max-D 0 ($state.Prepay-$recognition)
        $work=WC $sales $cogs $state.Prepay
        $dwc=$work.Net-$state.WC
        $jvRetained=$jv*(1-$b.JvPayout[$i])
        $nciRetained=$nci*(1-$c.NciPayout)
        $other=$jvRetained-$nciRetained
        $investment=$capex-$da+$dwc+$other
        $debtDraw=$L*$investment
        if ($noBorrow) { $debtDraw=Min-D 0 $debtDraw }
        $debtDraw=Max-D (-$state.Debt) $debtDraw
        $owner=$net-$investment+$debtDraw
        $pvOwner=(PV $rate $p)*$owner
        $pvYears+=$pvOwner
        $state.WC=$work.Net
        $state.Fixed+=$capex-$da
        $state.JV+=$jvRetained
        $state.Debt+=$debtDraw
        $state.Minority+=$nciRetained
        $state.Equity+=$net-$owner
        $assets=$work.Cash+$work.AR+$work.Inventory+$work.Other+$state.Fixed+$state.JV+$sep.OtherAssets
        $liabs=$work.AP+$work.Accrued+$work.Prepay+$sep.OtherLiab
        Assert-Near $assets ($liabs+$state.Debt+$state.Equity+$state.Minority)
        $grossDebtRatio=$state.Debt/($ebit+$da+$closure+$jv/(1-$c.AffiliateTax)-$nci)
        $maxLeverage=Max-D $maxLeverage $grossDebtRatio
        [decimal]$growth=0
        if ($prevSales -gt 0) { $growth=$sales/$prevSales-1 }
        [pscustomobject]@{
            P=$p; Vol=$volume; Price=$price; Li=$li; Sp=$sp; PCS=$pcs; Sales=$sales; Growth=$growth
            COGS=$cogs; SG=$sg; RD=$rd; SBC=$sbc; DA=$da; Closure=$closure; EBIT=$ebit; Margin=$ebit/$sales
            Interest=$interest; Tax=$tax; JVI=$jv; NCI=$nci; Pref=$pref; Net=$net
            Capex=$capex; dWC=$dwc; Other=$other; Inv=$investment; dDebt=$debtDraw; FCFE=$owner; PV=$pvOwner
            Cash=$work.Cash; AR=$work.AR; Stock=$work.Inventory; OCA=$work.Other; AP=$work.AP; AccTax=$work.Accrued; Prepay=$work.Prepay
            WC=$work.Net; Fixed=$state.Fixed; JV=$state.JV; Assets=$assets; Liabs=$liabs
            Debt=$state.Debt; Minority=$state.Minority; Equity=$state.Equity
        }
        $prevSales=$sales
        $infl*=1+$c.Inflation
    }
    $ten=$rows[-1]
    $g=$s.G
    if ($g -ge $rate) { throw "Growth must be below the discount rate for $id." }
    $newReturn=$rate
    if ($s.Moat) { $newReturn+=$premium }
    $reinvest=$g/$newReturn
    $op11=$ten.EBIT*(1+$g)
    $jv11=$ten.JVI*(1+$g)
    $nci11=$ten.NCI*(1+$g)
    $int11=$ten.Debt*$interestRate
    $taxMin11=$c.TaxMin*$ten.Sales*(1+$g)/$c.TaxSalesRef
    $nopat11=$op11-(Max-D $taxMin11 ($op11*$s.Tax))+$jv11-$nci11
    $net11=$op11-$int11-(Max-D $taxMin11 (($op11-$int11)*$s.Tax))+$jv11-$nci11
    $inv11=$reinvest*$nopat11
    $debt11=$L*$inv11
    if ($noBorrow) { $debt11=Min-D 0 $debt11 }
    $owner11=$net11-$inv11+$debt11
    $tv=$owner11/($rate-$g)
    $pvtv=$tv*(PV $rate 10)
    $raw=($pvYears+$pvtv+$excess)/$shares
    # Supplemental expiration exposure: SRK's conventional P10 cash reference
    # plus the modeled P10 realization delta and any DLE module contribution.
    # 2045 is the first full no-sales year in SRK's annual profile.
    $chileVolume=$b.Chile[-1]
    if ($id -eq 'C') { $chileVolume+=(Delta $s Vol 9) }
    $chileOwner10=$c.ChileLateCash*$chileVolume/$b.Chile[-1]+
        ($ten.Price-$c.ChileRoyaltyReference)*$chileVolume*(1-$c.ChileTax)
    if ($id -eq 'B') {
        $chileOwner10+=(Delta $s Vol 9)*($ten.Price-$c.DleUnit-$c.DleRoyalty)*(1-$c.ChileTax)-(Delta $s Capex 9)
    }
    $chileOwner19=(Max-D 0 $chileOwner10)/(PV $g 9)
    $chileMemo=$chileOwner19/($rate-$g)*(PV $rate 18)/$shares
    [pscustomobject]@{
        ID=$id; Name=$s.Name; P=$s.P; R=$newReturn; G=$g; Reinvest=$reinvest
        Growth10=$ten.Growth; Margin10=$ten.Margin; Capex10=$ten.Capex/$ten.Sales; DA10=$ten.DA/$ten.Sales
        NOPAT11=$nopat11; Net11=$net11; Invest11=$inv11; Borrow11=$debt11; Owner11=$owner11
        PVYears=$pvYears; TV=$tv; PVTV=$pvtv; Raw=$raw; Value=(Max-D 0 $raw)
        ChileMemo=$chileMemo; EndDebt=$ten.Debt; LeverageMax=$maxLeverage; Rows=$rows
    }
}

function Schedule($rows,[string[]]$fields) {
    $fields -join '|'
    foreach ($row in $rows) {
        $values=foreach ($field in $fields) {
            $style=if ($field -eq 'P') { 'F0' } elseif ($field -in 'Margin','Growth') { 'P1' } else { 'F1' }
            $row.$field.ToString($style,[Globalization.CultureInfo]::InvariantCulture)
        }
        $values -join '|'
    }
}

'CONSTANTS'
"Treasury=$treasury ERP=$erp r=$r ShareMillions=$shares L=$L InvestedCapital=$ic"
"SeptCash=$($sep.Cash) NovCash=$cashAtVal NovMin=$minAtVal Securities=$securities Excess=$excess OpeningDebt=$($start.Debt) PreferredCash=$prefCash"
"NovWC=$($start.WC) NovFixed=$($start.Fixed) NovJV=$($start.JV) OtherOpAssets=$($sep.OtherAssets) OtherOpLiab=$($sep.OtherLiab) NovEquity=$($start.Equity) NovMinority=$($start.Minority) NovPrepay=$($start.Prepay)"
"Q4Sales=$($q.Sales) ES=$($q.Li) SP=$($q.Special) PCS=$($q.PCS) EBIT=$($q.EBIT) Capex=$($q.Capex) DA=$($q.DA) Affiliate=$($q.JV) NetCommonBeforePreferred=$($q.Net) OwnerBeforePreferred=$($q.Owner) WCDelta=$($q.DeltaWC)"
"FY26Bridge: Sales=$([decimal]4725.141+$q.Sales) AdjEbitda=$([decimal]2167.421+$q.AdjEbitda) DAndA=$([decimal]482.010+$q.DA) Capex=$([decimal]250.781+$q.Capex)"
$summaries=@()
foreach ($id in $paths.Keys) {
    $base=Forecast $id $r $false $false
    $low=Forecast $id ($r-$shock) $false $false
    $high=Forecast $id ($r+$shock) $false $false
    $noDebt=Forecast $id $r $true $false
    $frozen=Forecast $id $r $false $true
    if ($Full) {
        "OUTCOME $id $($base.Name)"
        Schedule $base.Rows @('P','Vol','Price','Li','Sp','PCS','Sales','Growth','COGS','SG','RD','SBC','DA','Closure','EBIT','Margin','Interest','Tax','JVI','NCI','Pref','Net')
        Schedule $base.Rows @('P','Capex','dWC','Other','Inv','dDebt','FCFE','PV','Cash','AR','Stock','OCA','AP','AccTax','Prepay','WC','Fixed','JV','Assets','Liabs','Debt','Minority','Equity')
    }
    $digest=$base | Select-Object * -ExcludeProperty Rows
    Add-Member -InputObject $digest -NotePropertyMembers @{Low=$low.Value; High=$high.Value; NoDebt=$noDebt.Value; Frozen=$frozen.Value}
    $summaries+=@($digest)
}
[decimal]$recoveryAssets=0
[decimal]$recoveryClaims=0
foreach ($item in $distress.Assets) { $recoveryAssets+=$item }
foreach ($item in $distress.Claims) { $recoveryClaims+=$item }
$recoveryRaw=($recoveryAssets-$recoveryClaims)*(PV $r $distress.Year)/$shares
$recovery=Max-D 0 $recoveryRaw
"G: Assets=$recoveryAssets Claims=$recoveryClaims Year=$($distress.Year) Raw=$recoveryRaw Value=$recovery"
$summaries | ConvertTo-Csv -NoTypeInformation
[decimal]$weighted=$distress.P*$recovery
[decimal]$prob=$distress.P
foreach ($row in $summaries) {
    $weighted+=$row.P*$row.Value
    $prob+=$row.P
}
Assert-Near $prob 1
"WeightedValue=$weighted"

