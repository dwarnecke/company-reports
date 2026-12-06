param ([switch]$Compact)

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-11-30'
$augustClose = [datetime]'2026-08-02'
$nextFiscalClose = [datetime]'2027-08-01'
[decimal]$treasury = '0.0493'
[decimal]$equityPremium = '0.0441'
[decimal]$shares = '299.956460'
[decimal]$taxRate = '0.240'
[decimal]$lossTaxValue = '2'
[decimal]$leaseReplacement = '35'
[decimal]$operatingCashFloor = '200'
[decimal]$trappedCash = '92'
[decimal]$hybridFace = '300'
[decimal]$hybridProceeds = '296'
[decimal]$paperRepaid = '296'
[decimal]$hybridRate = '0.085'
[decimal]$baseOtherOpRate = '0.0017'
[decimal]$baseSbcRate = '0.00575'
[decimal]$coverageFloor = '3.25'
[decimal]$p1Minority = '17'
[decimal]$laReginaImpliedEquity = '584'
[decimal]$outsideShare = '0.51'
[decimal]$optionPremium = '0.20'
[decimal]$sellerMayPayment = '140'
[decimal]$accInterest = '110'
[decimal]$contingentGrant = '20'
# Filed FY26 amounts, with seller/interest/leases within accrued liabilities.
$b = @{ Cash=394; Ar=578; Inventory=1612; OtherCurrent=136; Ap=1377; Accrued=860; CurrentOpLease=106
        Plant=2868; Goodwill=5321; Intangibles=4198; OtherAssets=541; TaxPayable=4; DeferredTax=1393
        OtherLiab=603; Debt=7137; Seller=135; Dividend=118; Common=3850; PermanentNci=2; RedeemableNci=304 }
# Historical fiscal/quarterly anchors. H1 CFO and capex are cumulative.
$hist = @{ Meals=5928; Snacks=3816; Q1M=1665; Q1S=1012; Q2M=1650; Q2S=914
           Q1EBIT=383; Q2EBIT=282; Q1CFO=224; H1CFO=740; Q1Cap=127; H1Cap=227; FullCap=361
           Q1WC=@(-191,-83,-11,145); H1WC=@(-94,64,-30,137); StubRoutes=3; StubTaxTimingReserve=15 }
# FY27: comparable volume/mix and price; external La Regina revenue adjustment;
# segment gross margins; marketing, admin ex-SBC, R&D; transition costs and reinvestment.
$fy27 = @{ MV='-0.026'; MP='0.011'; SV='-0.070'; SP='0.017'; Mna=12; GM='0.293'; GS='0.255'
           Mkt='0.094'; Admin='0.05575'; RD='0.0105'; Transition=70; Cap=300; DA=400; IntangAmort=40
           Q1MealsGrowth='-0.028'; Q1SnacksGrowth='-0.075'; Q1AdjMargin='0.100'
           Q2EarlyAdjMargin='0.100'; IncStubInterest=7; FY28StubMarginSpread='0.007' }
# Per forecast year: volume/mix, net price, M&S gross margins, selling, admin ex-SBC, R&D,
# cash plant capex/sales, D&A/sales, closing noncash NWC/sales, transition expense, other net investment.
# Rates are decimals. Linear interpolation fills intervals. Whole-fiscal FY28 uses each P2 row.
$cases = [ordered]@{
 A=@{ Name='Shelf Recovery'; Prob='0.25'; G='0.020'; R='0.125'; Buy=4; Nci=19
      Rates=@('0.0470','0.0475','0.0480','0.0485','0.0490','0.0490','0.0490','0.0490','0.0490','0.0490')
      Rows=@(
      '2, .008,.014,.018,.012, .301,.268,.096,.053,.0105, .035,.0415,.056,55,7',
      '3, .014,.014,.028,.012, .312,.282,.096,.050,.0105, .045,.0410,.056,38,7',
      '5, .017,.014,.022,.012, .327,.306,.094,.047,.0100, .0525,.040,.056,15,6',
      '7, .012,.013,.014,.012, .324,.300,.094,.048,.0100, .052,.040,.056,12,5',
      '10,.008,.012,.008,.012, .321,.294,.094,.049,.0100, .052,.040,.056,12,5') }
 B=@{ Name='Cooking Resilience'; Prob='0.45'; G='0.015'; R='0.110'; Buy=4; Nci=18
      Rates=@('0.0470','0.0490','0.0500','0.0510','0.0510','0.0510','0.0510','0.0510','0.0510','0.0510')
      Rows=@(
      '2, .003,.012,-.040,.012, .299,.251,.094,.0545,.0102, .034,.0415,.055,60,5',
      '3, .009,.012,-.025,.010, .308,.250,.094,.052,.0102, .039,.0410,.054,45,5',
      '5, .012,.012,-.010,.010, .320,.254,.093,.050,.0100, .045,.040,.053,22,4',
      '7, .009,.012,-.003,.010, .317,.251,.093,.0505,.0100, .047,.0395,.053,18,3',
      '10,.008,.012,.000,.008, .315,.250,.093,.051,.0100, .047,.039,.053,18,3') }
 C=@{ Name='Retailer Substitution'; Prob='0.20'; G='0.005'; R=$null; Buy=5; Nci=14
      Rates=@('0.0470','0.0505','0.0525','0.0540','0.0550','0.0550','0.0550','0.0550','0.0550','0.0550')
      Rows=@(
      '2,-.029,.009,-.049,.010, .286,.247,.094,.058,.0097, .032,.0415,.057,75,9',
      '3,-.029,.008,-.039,.008, .281,.243,.093,.057,.0094, .032,.041,.058,70,10',
      '5,-.018,.008,-.024,.007, .280,.241,.091,.056,.0092, .036,.040,.057,48,7',
      '7,-.009,.008,-.015,.007, .280,.239,.092,.055,.0091, .039,.039,.056,29,5',
      '10,-.003,.009,-.005,.008, .280,.238,.092,.055,.009,.039,.039,.055,24,4') }
 D=@{ Name='Snacks Pivot'; Prob='0.05'; G='0.015'; R='0.110'; Buy=5; Nci=14
      Rates=@('0.0470','0.0500','0.0515','0.0525','0.0535','0.0535','0.0535','0.0535','0.0535','0.0535')
      Rows=@(
      '2,-.026,.009,.004,.013, .286,.265,.095,.056,.0103, .038,.0415,.056,72,10',
      '3,-.028,.008,.020,.012, .282,.283,.096,.053,.0103, .043,.041,.057,62,11',
      '5,-.018,.009,.022,.013, .283,.304,.096,.050,.0102, .049,.040,.057,32,8',
      '7,-.009,.010,.025,.013, .285,.304,.095,.050,.0100, .0475,.040,.056,22,6',
      '10,-.003,.010,.013,.012, .285,.301,.095,.051,.0100, .047,.039,.056,18,5') }
 F=@{ Name='Sauce Supply Break'; Prob='0.02'; G='0.012'; R=$null; Buy=5; Nci=16
      Rates=@('0.0470','0.0495','0.0530','0.0545','0.0545','0.0545','0.0545','0.0545','0.0545','0.0545')
      Rows=@(
      '2, .003,.011,-.033,.011, .297,.253,.094,.055,.0102, .035,.0415,.056,60,5',
      '3,-.064,.005,-.022,.010, .272,.247,.094,.057,.0102, .044,.041,.068,96,30',
      '5,-.007,.010,-.009,.009, .285,.249,.094,.054,.0101, .052,.040,.065,43,16',
      '7, .004,.011,-.003,.009, .293,.249,.093,.053,.0100, .047,.0395,.059,30,7',
      '10,.004,.011,.000,.008, .295,.249,.093,.053,.0100, .046,.039,.057,22,4') }
}
$keys = @('MV','MP','SV','SP','GM','GS','Mkt','Admin','RD','Cap','DA','WC','Transition','Other')
$preFadeYear = 5
$liquidation = @{ Prob='0.03'; Year=1; AR='0.85'; Inventory='0.55'; Current='0.25'; Plant='0.55'; Brand='0.40'; Other='0.20'; Costs=350 }

[decimal]$knownFactor = '1.10'
if (([decimal]121 / ($knownFactor * $knownFactor)) -ne [decimal]100) { throw 'Decimal discount check failed.' }
Write-Output 'Decimal check passed: 121/(1.10*1.10)=100'
[decimal]$r = $treasury + $equityPremium
function Sum-Decimals($values) {
    [decimal]$sum = 0
    foreach ($value in $values) { $sum += [decimal]$value }
    return $sum
}
function Discount-Factor([decimal]$rate, [int]$year) {
    [decimal]$factor = 1
    for ($j=0; $j -lt $year; $j++) { $factor *= (1 + $rate) }
    return $factor
}
function Drivers($case, [int]$year) {
    $lower=$null
    $upper=$null
    foreach ($line in $case.Rows) {
        $row=$line.Split(',')
        if ([int]$row[0] -le $year) { $lower=$row }
        if ([int]$row[0] -ge $year) { $upper=$row; break }
    }
    if ($null -eq $lower -or $null -eq $upper) { throw "Missing forecast year $year" }
    [decimal]$weight=0
    if ($upper[0] -ne $lower[0]) { $weight=([decimal]$year-[decimal]$lower[0])/([decimal]$upper[0]-[decimal]$lower[0]) }
    $result=@{}
    for ($j=0; $j -lt $keys.Count; $j++) {
        $result[$keys[$j]]=[decimal]$lower[$j+1]+$weight*([decimal]$upper[$j+1]-[decimal]$lower[$j+1])
    }
    return $result
}
function Income([decimal]$m,[decimal]$s,$driver,[decimal]$transition) {
    [decimal]$sales=$m+$s
    [decimal]$mg=$m*[decimal]$driver.GM
    [decimal]$sg=$s*[decimal]$driver.GS
    [decimal]$marketing=$sales*[decimal]$driver.Mkt
    [decimal]$admin=$sales*[decimal]$driver.Admin
    [decimal]$sbc=$sales*$baseSbcRate
    [decimal]$rd=$sales*[decimal]$driver.RD
    [decimal]$other=$sales*$baseOtherOpRate
    [decimal]$ebit=$mg+$sg-$marketing-$admin-$sbc-$rd-$other-$transition
    return @{ M=$m; S=$s; Sales=$sales; MG=$mg; SG=$sg; Mkt=$marketing; Admin=$admin; SBC=$sbc; RD=$rd; OtherOp=$other; Transition=$transition; EBIT=$ebit }
}
function Bridge-Income($fy,$priorStub,$nextStub) {
    $result=@{}
    foreach ($k in $fy.Keys) { $result[$k]=[decimal]$fy[$k]-[decimal]$priorStub[$k]+[decimal]$nextStub[$k] }
    return $result
}
# Segment seasonality from Q1 and the first 29/30 days of Q2. Fixed selling and R&D
# remain in the annual cost plan. Seasonal EBIT adjustments flow through marketing.
[decimal]$stubDays=($valuationDate-$augustClose).Days
[decimal]$nextStubDays=($valuationDate.AddYears(1)-$nextFiscalClose).Days
[decimal]$daysPerQuarter=91
[decimal]$q2Fraction=($stubDays-$daysPerQuarter)/$daysPerQuarter
[decimal]$nextQ2Fraction=($nextStubDays-$daysPerQuarter)/$daysPerQuarter
[decimal]$nextMWeight=([decimal]$hist.Q1M+$nextQ2Fraction*$hist.Q2M)/$hist.Meals
[decimal]$nextSWeight=([decimal]$hist.Q1S+$nextQ2Fraction*$hist.Q2S)/$hist.Snacks
[decimal]$capWeight=([decimal]$hist.Q1Cap+($hist.H1Cap-$hist.Q1Cap)*$q2Fraction)/$hist.FullCap
[decimal]$nextCapWeight=([decimal]$hist.Q1Cap+($hist.H1Cap-$hist.Q1Cap)*$nextQ2Fraction)/$hist.FullCap
[decimal]$daysWeight=$stubDays/364
[decimal]$nextDaysWeight=$nextStubDays/364
[decimal]$fy27Meals=[decimal]$hist.Meals*(1+[decimal]$fy27.MV+[decimal]$fy27.MP)+$fy27.Mna
[decimal]$fy27Snacks=[decimal]$hist.Snacks*(1+[decimal]$fy27.SV+[decimal]$fy27.SP)
$fy27Income=Income $fy27Meals $fy27Snacks $fy27 $fy27.Transition
[decimal]$q1Meals=[decimal]$hist.Q1M*(1+[decimal]$fy27.Q1MealsGrowth)
[decimal]$q1Snacks=[decimal]$hist.Q1S*(1+[decimal]$fy27.Q1SnacksGrowth)
[decimal]$q2MealsToDate=$fy27Meals/$hist.Meals*$hist.Q2M*$q2Fraction
[decimal]$q2SnacksToDate=$fy27Snacks/$hist.Snacks*$hist.Q2S*$q2Fraction
$fy27Stub=Income ($q1Meals+$q2MealsToDate) ($q1Snacks+$q2SnacksToDate) $fy27 ($fy27.Transition*$daysWeight)
[decimal]$q1Est=$q1Meals+$q1Snacks
[decimal]$stubAdjustedEbit=$q1Est*[decimal]$fy27.Q1AdjMargin+($fy27Stub.Sales-$q1Est)*[decimal]$fy27.Q2EarlyAdjMargin
$fy27Stub.Mkt += ($fy27Stub.EBIT+$fy27Stub.Transition)-$stubAdjustedEbit
$fy27Stub.EBIT=$stubAdjustedEbit-$fy27Stub.Transition

# Last filed operating capital and prospective date bridge.
[decimal]$augCashInUse=$operatingCashFloor+$trappedCash
[decimal]$augExcess=[decimal]$b.Cash-$augCashInUse
[decimal]$augWc=[decimal]$b.Ar+$b.Inventory+$b.OtherCurrent-$b.Ap-($b.Accrued-$accInterest-$b.Seller-$b.CurrentOpLease)
[decimal]$augOther=[decimal]$b.Goodwill+$b.Intangibles+$b.OtherAssets-$contingentGrant-($b.OtherLiab-$contingentGrant+$b.CurrentOpLease+$b.TaxPayable+$b.DeferredTax)
[decimal]$augIC=$augWc+$augOther+$augCashInUse+$b.Plant
[decimal]$L=([decimal]$b.Debt)/$augIC
[decimal]$augFin=[decimal]$b.Debt+$b.Seller+$accInterest+$b.Dividend+$b.RedeemableNci+$b.PermanentNci+$b.Common-$augExcess
if ($augIC -ne $augFin) { throw "Opening balance does not reconcile ($augIC vs $augFin)." }

[decimal]$historicStubEbit=[decimal]$hist.Q1EBIT+$q2Fraction*[decimal]$hist.Q2EBIT
[decimal]$historicStubCfo=[decimal]$hist.Q1CFO+$q2Fraction*([decimal]$hist.H1CFO-$hist.Q1CFO)
[decimal]$stubCfo=$historicStubCfo+($stubAdjustedEbit-$historicStubEbit)*(1-$taxRate)-$fy27.IncStubInterest-$hist.StubTaxTimingReserve
[decimal]$stubCap=[decimal]$fy27.Cap*$capWeight
[decimal]$stubLeaseCap=$leaseReplacement*$daysWeight
[decimal]$stubDividends=[decimal]$b.Dividend+$shares*[decimal]'0.25'
[decimal]$stubDeltaWc=-(Sum-Decimals $hist.Q1WC)-$q2Fraction*((Sum-Decimals $hist.H1WC)-(Sum-Decimals $hist.Q1WC))
[decimal]$valuationCash=[decimal]$b.Cash+$stubCfo-$stubCap-$stubLeaseCap-$stubDividends-$hist.StubRoutes+$hybridProceeds-$paperRepaid
[decimal]$excess=[math]::Max([decimal]0,($valuationCash-$trappedCash-$operatingCashFloor))
if ($valuationCash -lt $augCashInUse) { throw 'Stub cash falls below the modeled cash floor. Update the financing bridge.' }
[decimal]$openingDebt=[decimal]$b.Debt+$hybridFace-$paperRepaid
[decimal]$openingWc=$augWc+$stubDeltaWc
[decimal]$openingPlant=[decimal]$b.Plant+$stubCap+$stubLeaseCap-([decimal]$fy27.DA-$fy27.IntangAmort)*$daysWeight
[decimal]$openingOther=$augOther+$hist.StubRoutes-([decimal]$fy27.IntangAmort*$daysWeight)
[decimal]$openingIC=$augCashInUse+$openingWc+$openingPlant+$openingOther
[decimal]$openingCommon=$openingIC-$openingDebt-$b.Seller-$accInterest-$b.RedeemableNci-$b.PermanentNci
[decimal]$buyoutPrice=$laReginaImpliedEquity*$outsideShare*(1+$optionPremium)

function Run-Case($case, [decimal]$discount, [switch]$NoBorrow, [switch]$Freeze) {
    $annual=@()
    $fy28=Drivers $case 2
    [decimal]$fm=$fy27Meals*(1+$fy28.MV+$fy28.MP)
    [decimal]$fs=$fy27Snacks*(1+$fy28.SV+$fy28.SP)
    $fy28Whole=Income $fm $fs $fy28 $fy28.Transition
    $fy28Stub=Income ($fm*$nextMWeight) ($fs*$nextSWeight) $fy28 ($fy28.Transition*$nextDaysWeight)
    [decimal]$fy28StubAdjEbit=$fy28Stub.Sales*(($fy28Whole.EBIT+$fy28Whole.Transition)/$fy28Whole.Sales-[decimal]$fy27.FY28StubMarginSpread)
    $fy28Stub.Mkt += ($fy28Stub.EBIT+$fy28Stub.Transition)-$fy28StubAdjEbit
    $fy28Stub.EBIT=$fy28StubAdjEbit-$fy28Stub.Transition
    $p1Income=Bridge-Income $fy27Income $fy27Stub $fy28Stub
    [decimal]$p1Cap=[decimal]$fy27.Cap-$stubCap+$fy28Whole.Sales*$fy28.Cap*$nextCapWeight
    [decimal]$p1Da=[decimal]$fy27.DA*(1-$daysWeight)+$fy28Whole.Sales*$fy28.DA*$nextDaysWeight

    [decimal]$m=$fy27Meals
    [decimal]$s=$fy27Snacks
    [decimal]$debt=$openingDebt
    [decimal]$workingCapital=$openingWc
    [decimal]$cash=$augCashInUse
    [decimal]$cashRatio=$operatingCashFloor/$p1Income.Sales
    [decimal]$plant=$openingPlant
    [decimal]$netOther=$openingOther
    [decimal]$seller=$b.Seller
    [decimal]$nciBalance=$b.RedeemableNci
    [decimal]$common=$openingCommon
    [decimal]$lossRemaining=$lossTaxValue
    [decimal]$pv=0
    $freezeAt=Drivers $case $preFadeYear
    $freezeIncome=$null
    for ($year=1; $year -le 10; $year++) {
        if ($year -eq 1) {
            $op=$p1Income
            $driver=$fy28
            [decimal]$cashCap=$p1Cap
            [decimal]$da=$p1Da
        } else {
            $driver=Drivers $case $year
            $m *= (1+$driver.MV+$driver.MP)
            $s *= (1+$driver.SV+$driver.SP)
            $op=Income $m $s $driver $driver.Transition
            [decimal]$cashCap=$op.Sales*$driver.Cap
            [decimal]$da=$op.Sales*$driver.DA
        }
        $m=$op.M
        $s=$op.S
        if ($year -eq $preFadeYear) { $freezeIncome=$op }
        if ($Freeze -and $year -gt $preFadeYear) {
            foreach ($component in @('MG','SG','Mkt','Admin','SBC','RD','OtherOp','Transition','EBIT')) {
                $op[$component]=($freezeIncome[$component]/$freezeIncome.Sales)*$op.Sales
            }
            $cashCap=$op.Sales*$freezeAt.Cap
            $da=$op.Sales*$freezeAt.DA
            $driver.WC=$freezeAt.WC
        }
        [decimal]$cap=$cashCap+$leaseReplacement
        [decimal]$newCash=$trappedCash+$cashRatio*$op.Sales
        [decimal]$newWc=$driver.WC*$op.Sales
        [decimal]$deltaWc=$newWc-$workingCapital+$newCash-$cash
        [decimal]$netOpInvest=$cap-$da+$deltaWc+$driver.Other
        # Interest on beginning debt. Junior note assumes the initial-rate floor at reset.
        [decimal]$interest=($debt-$hybridFace)*[decimal]$case.Rates[$year-1]+$hybridFace*$hybridRate
        [decimal]$coverage=($op.EBIT+$op.Transition+$da)/$interest
        [decimal]$assetDebtFlow=$L*$netOpInvest
        if (($NoBorrow -or $coverage -lt $coverageFloor) -and $assetDebtFlow -gt 0) {
            $assetDebtFlow=0
        }
        [decimal]$sellerPrincipal=0
        [decimal]$sellerInterest=0
        if ($year -eq 1) { $sellerPrincipal=$seller; $sellerInterest=$sellerMayPayment-$seller }
        [decimal]$taxBase=$op.EBIT-$interest
        [decimal]$tax=[math]::Max([decimal]0,($taxBase*$taxRate))
        [decimal]$taxUse=[math]::Min($tax,$lossRemaining)
        if ($year -lt 2) { $taxUse=0 }
        $tax-=$taxUse
        $lossRemaining-=$taxUse
        [decimal]$minority=0
        if ($year -le $case.Buy) { $minority=$case.Nci }
        if ($year -eq 1) { $minority=$p1Minority }
        if ($case.Name -eq 'Sauce Supply Break' -and $year -ge 3) { $minority=0 }
        [decimal]$netIncome=$taxBase-$sellerInterest-$tax-$minority
        [decimal]$buyout=0
        [decimal]$bookNciReleased=0
        if ($year -eq $case.Buy) { $buyout=$buyoutPrice; $bookNciReleased=$nciBalance }
        [decimal]$financingFlow=$assetDebtFlow-$sellerPrincipal
        [decimal]$otherInvestment=$driver.Other+$buyout
        [decimal]$owner=$netIncome+$da-$cap-$deltaWc-$otherInvestment+$financingFlow
        $pv+=$owner/(Discount-Factor $discount $year)

        $debt+=$assetDebtFlow
        $seller-=$sellerPrincipal
        $nciBalance-=$bookNciReleased
        [decimal]$amort=[math]::Max([decimal]25,([decimal]40-($year-1)*[decimal]'1.5'))
        $plant+=$cap-($da-$amort)
        $netOther+=$driver.Other-$amort
        $cash=$newCash
        $workingCapital=$newWc
        $common+=$netIncome-$owner-($buyout-$bookNciReleased)
        [decimal]$ic=$cash+$workingCapital+$plant+$netOther
        [decimal]$fin=$common+$debt+$seller+$nciBalance+$b.PermanentNci+$accInterest
        if ([math]::Abs([decimal]($ic-$fin)) -gt [decimal]'0.0000001') { throw "Balance mismatch $($case.Name) period $year ($ic vs $fin)." }
        $annual+= [pscustomobject]@{
            Y=$year; M=$m; S=$s; Sales=$op.Sales; GM=$op.MG; GS=$op.SG; Mkt=$op.Mkt; Admin=$op.Admin; RD=$op.RD
            SBC=$op.SBC; OtherOp=$op.OtherOp; Transition=$op.Transition; EBIT=$op.EBIT; Interest=$interest+$sellerInterest
            Tax=$tax; Minority=$minority; NI=$netIncome; DA=$da; PlantCap=$cashCap; Cap=$cap; WcInv=$deltaWc
            Other=$driver.Other; Buy=$buyout; SellerPay=$sellerPrincipal; NewDebt=$assetDebtFlow; Owner=$owner; Coverage=$coverage
            Cash=$cash; WC=$workingCapital; Plant=$plant; OtherAssets=$netOther; IC=$ic; Debt=$debt; Seller=$seller
            NCI=$nciBalance; Common=$common }
    }

    [decimal]$longGrowth=$case.G
    [decimal]$return=$discount
    if ($null -ne $case.R) { $return=[decimal]$case.R }
    if ($discount -le $longGrowth -or $return -le 0) { throw 'Invalid terminal inputs.' }
    $last=$annual[-1]
    [decimal]$terminalEbit=$last.EBIT*(1+$longGrowth)
    [decimal]$terminalInterest=($last.Debt-$hybridFace)*[decimal]$case.Rates[-1]+$hybridFace*$hybridRate
    [decimal]$terminalNopat=$terminalEbit*(1-$taxRate)
    [decimal]$terminalNi=$terminalNopat-$terminalInterest*(1-$taxRate)
    [decimal]$terminalReinvest=$longGrowth/$return
    [decimal]$terminalInvest=$terminalNopat*$terminalReinvest
    [decimal]$terminalDebt=0
    [decimal]$terminalCoverage=($terminalEbit+($last.Transition+$last.DA)*(1+$longGrowth))/$terminalInterest
    if (-not $NoBorrow -and $terminalCoverage -ge $coverageFloor) { $terminalDebt=$L*$terminalInvest }
    [decimal]$terminalOwner=$terminalNi-$terminalInvest+$terminalDebt
    [decimal]$terminalValue=$terminalOwner/($discount-$longGrowth)
    [decimal]$pvTerminal=$terminalValue/(Discount-Factor $discount 10)
    [decimal]$unfloored=($pv+$pvTerminal+$excess)/$shares
    return @{ Rows=$annual; PV=$pv; TV=$terminalValue; PVTV=$pvTerminal; UF=$unfloored; Value=[math]::Max([decimal]0,$unfloored)
        G=$longGrowth; R=$return; Reinvest=$terminalReinvest; NOPAT11=$terminalNopat; NI11=$terminalNi
        I11=$terminalInvest; B11=$terminalDebt; OCF11=$terminalOwner; Cov11=$terminalCoverage
        FY28M=$fm; FY28S=$fs; FY28NormEBIT=$fy28Whole.EBIT; FY28StubSales=$fy28Stub.Sales; FY28StubEBIT=$fy28Stub.EBIT }
}
function Format-Row($values) {
    $items=foreach ($v in $values) {
        if ($v -is [decimal]) {
            $format='0.00'
            if ($Compact) { $format='0' }
            $v.ToString($format,[cultureinfo]::InvariantCulture)
        } else { [string]$v }
    }
    return ('| '+($items -join ' | ')+' |')
}

# ROIC uses average capital (debt, financial claims, all equity less cash above floor).
# Historical balances 2024 through 2026 include acquisitions and impairment carrying values.
[decimal]$ic24=7184+3796+115+103
[decimal]$ic25=6857+3904+120+109
[decimal]$roic25=[decimal]1487*(1-[decimal]'0.244')/(($ic24+$ic25)/2)
[decimal]$roic26=[decimal]1181*(1-[decimal]'0.234')/(($ic25+$augIC)/2)
[decimal]$gaap25=[decimal]1124*(1-[decimal]'0.244')/(($ic24+$ic25)/2)
[decimal]$gaap26=[decimal]852*(1-[decimal]'0.234')/(($ic25+$augIC)/2)

Write-Output ('Constants r={0} rf={1} ERP={2} shares={3} excess={4:F2} L={5:G29} IC_Aug={6}' -f $r,$treasury,$equityPremium,$shares,$excess,$L,$augIC)
Write-Output ('Aug OWC {0} net other {1} excess {2}. Nov OWC {3:F2} PP&E {4:F2} net other {5:F2} IC {6:F2} debt {7} operating common {8:F2}' -f $augWc,$augOther,$augExcess,$openingWc,$openingPlant,$openingOther,$openingIC,$openingDebt,$openingCommon)
Write-Output ('Aug-Nov: days {0}, FY28 overlap days {1}, prior stub adjusted EBIT {2:F2}, prior CFO {3:F2}, new CFO {4:F2}, capex {5:F2}, lease principal {6:F2}, dividends {7:F2}, net route {8}, cash {9:F2}' -f $stubDays,$nextStubDays,$historicStubEbit,$historicStubCfo,$stubCfo,$stubCap,$stubLeaseCap,$stubDividends,$hist.StubRoutes,$valuationCash)
Write-Output ('FY27 M {0:F2} S {1:F2} adj EBIT {2:F2} normalized EBIT {3:F2}; elapsed sales {4:F2} EBIT {5:F2}, Q1 sales {6:F2}' -f $fy27Meals,$fy27Snacks,($fy27Income.EBIT+$fy27Income.Transition),$fy27Income.EBIT,$fy27Stub.Sales,$fy27Stub.EBIT,$q1Est)
Write-Output ('Invested capital 2024/25/26 {0}/{1}/{2}; ROIC FY25/26 adjusted {3:P2}/{4:P2}, GAAP {5:P2}/{6:P2}; seller put pricing {7:F2}' -f $ic24,$ic25,$augIC,$roic25,$roic26,$gaap25,$gaap26,$buyoutPrice)

$summary=[ordered]@{}
foreach ($id in $cases.Keys) {
    $case=$cases[$id]
    $base=Run-Case $case $r
    $low=Run-Case $case ($r-[decimal]'0.01')
    $high=Run-Case $case ($r+[decimal]'0.01')
    $no=Run-Case $case $r -NoBorrow
    $frozen=Run-Case $case $r -Freeze
    $summary[$id]=@{ Base=$base; Low=$low.Value; High=$high.Value; No=$no.Value; Frozen=$frozen.Value; Prob=[decimal]$case.Prob }
    Write-Output ('CASE {0} {1}, FY28 M {2:F2} S {3:F2} normalized EBIT {4:F2}; FY28 opening stub sales {5:F2} EBIT {6:F2}' -f $id,$case.Name,$base.FY28M,$base.FY28S,$base.FY28NormEBIT,$base.FY28StubSales,$base.FY28StubEBIT)
    if ($Compact) {
        Write-Output '| P | M / S sales | Gross profit | EBIT / margin | Interest / tax / NCI | Net income | D&A / capex | WC / other / buyout | Net borrowing | Owner cash | Op cash / noncash WC / PP&E | Operating capital | Debt / common book |'
        foreach ($j in $base.Rows) {
            $netBorrow=$j.NewDebt-$j.SellerPay
            Format-Row @(
                $j.Y, ('{0:F0} / {1:F0}' -f $j.M,$j.S), ($j.GM+$j.GS)
                ('{0:F0} / {1:F2}%' -f $j.EBIT,(100*$j.EBIT/$j.Sales))
                ('{0:F0} / {1:F0} / {2:F0}' -f $j.Interest,$j.Tax,$j.Minority), $j.NI
                ('{0:F0} / {1:F0}' -f $j.DA,$j.Cap)
                ('{0:F0} / {1:F0} / {2:F0}' -f $j.WcInv,$j.Other,$j.Buy), $netBorrow, $j.Owner
                ('{0:F0} / {1:F0} / {2:F0}' -f $j.Cash,$j.WC,$j.Plant), $j.IC
                ('{0:F0} / {1:F0}' -f $j.Debt,$j.Common)
            )
        }
    } else {
    Write-Output '| P | Meals | Snacks | Meals GP | Snacks GP | Mkt | Admin ex SBC | R&D | SBC | Other op | Transition | EBIT | Interest | Tax | Minority | Common NI |'
    foreach ($j in $base.Rows) { Format-Row @($j.Y,$j.M,$j.S,$j.GM,$j.GS,$j.Mkt,$j.Admin,$j.RD,$j.SBC,$j.OtherOp,$j.Transition,$j.EBIT,$j.Interest,$j.Tax,$j.Minority,$j.NI) }
    Write-Output '| P | D&A | Cash capex | Incl leases | WC invest | Other op invest | NCI purchase | Seller principal | New debt | Owner cash | Covenant proxy |'
    foreach ($j in $base.Rows) { Format-Row @($j.Y,$j.DA,$j.PlantCap,$j.Cap,$j.WcInv,$j.Other,$j.Buy,$j.SellerPay,$j.NewDebt,$j.Owner,$j.Coverage) }
    Write-Output '| P | Op cash | Noncash WC | Net plant | Net other op | IC | Debt | Seller | Redeemable NCI | Common book |'
    foreach ($j in $base.Rows) { Format-Row @($j.Y,$j.Cash,$j.WC,$j.Plant,$j.OtherAssets,$j.IC,$j.Debt,$j.Seller,$j.NCI,$j.Common) }
    }
    $blockedYears=@($base.Rows | Where-Object { $_.Coverage -lt $coverageFloor } | ForEach-Object { $_.Y })
    if ($blockedYears.Count -gt 0) { Write-Output ('Coverage below 3.25 in {0} periods {1}, terminal {2:F3}' -f $id,($blockedYears -join ','),$base.Cov11) }
    $p10=$base.Rows[-1]
    [decimal]$p10Net=$p10.Cap-$p10.DA+$p10.WcInv+$p10.Other
    Write-Output ('P10 checks {0}: M+S sales {1:F2}, S sales mix {2:P2}, cash capex {3:F2}, DA {4:F2}, net op investment {5:F2}, coverage {6:F2}' -f $id,$p10.Sales,($p10.S/$p10.Sales),$p10.PlantCap,$p10.DA,$p10Net,$p10.Coverage)
    Write-Output ('Terminal {0}: g={1:P2}, R={2:P2}, reinvest={3:P2}, NOPAT={4:F2}, NI={5:F2}, invest={6:F2}, borrow={7:F2}, owner={8:F2}, TV={9:F2}, PV10={10:F2}, PVTV={11:F2}, raw/floored={12:F4}/{13:F4}, EBIT10 margin={14:P3}, growth10={15:P3}' -f $id,$base.G,$base.R,$base.Reinvest,$base.NOPAT11,$base.NI11,$base.I11,$base.B11,$base.OCF11,$base.TV,$base.PV,$base.PVTV,$base.UF,$base.Value,($base.Rows[-1].EBIT/$base.Rows[-1].Sales),($base.Rows[-1].Sales/$base.Rows[-2].Sales-1))
}
# Liquidation is a gross asset-and-claims cross-check, not a DCF of the defaulted equity.
[decimal]$eRecovery=$valuationCash+$b.Ar*[decimal]$liquidation.AR+$b.Inventory*[decimal]$liquidation.Inventory+$b.OtherCurrent*[decimal]$liquidation.Current+$openingPlant*[decimal]$liquidation.Plant+($b.Goodwill+$b.Intangibles)*[decimal]$liquidation.Brand+($b.OtherAssets-$contingentGrant)*[decimal]$liquidation.Other
[decimal]$eClaims=$openingDebt+$accInterest+$b.Seller+$b.Ap+$liquidation.Costs
[decimal]$eResidual=$eRecovery-$eClaims
[decimal]$eUnfloored=$eResidual/(Discount-Factor $r $liquidation.Year)/$shares
[decimal]$eValue=[math]::Max($eUnfloored,[decimal]0)
Write-Output ('CASE E liquidation: gross {0:F2} claims/admin {1:F2} raw residual {2:F2} unfloored/share {3:F4} floor/share {4:F2}' -f $eRecovery,$eClaims,$eResidual,$eUnfloored,$eValue)
Write-Output 'Sensitivity summary: ID, minus 100, plus 100, no incremental borrowing, frozen ratios, base'
[decimal]$weighted=$eValue*[decimal]$liquidation.Prob
[decimal]$totalPr=[decimal]$liquidation.Prob
foreach ($id in $summary.Keys) {
    $v=$summary[$id]
    $weighted+=$v.Base.Value*$v.Prob
    $totalPr+=$v.Prob
    Write-Output ('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} |' -f $id,$v.Low,$v.High,$v.No,$v.Frozen,$v.Base.Value)
}
if ($totalPr -ne 1) { throw "Probabilities sum to $totalPr." }
Write-Output ('Weighted outcome average {0:F6}' -f $weighted)

