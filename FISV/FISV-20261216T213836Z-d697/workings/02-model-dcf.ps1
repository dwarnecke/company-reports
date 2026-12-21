param(
    [ValidateSet('Summary','Schedules','Rank','All')] [string]$Mode = 'All'
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Currency USD billions. Shares billions. Rates are decimals.
$treasury = [decimal]0.0490
$premium = [decimal]0.0462
$r = $treasury + $premium
$valuationDate = [datetime]'2026-12-16'
$shares = [decimal]0.543705720
$excess = [decimal]0.109
$reportedDebt = [decimal]27.063
$advanceFunding = [decimal]0.641
$totalBookEquity = [decimal]21.084
$financingDebt = $reportedDebt - $advanceFunding
$investedCapital = $financingDebt + $totalBookEquity - $excess
$L = $financingDebt / $investedCapital
$minimumCash = [decimal]0.545
$startingPPAndIntangibles = [decimal]12.831
$startingContractAsset = [decimal]1.056
$startingTradeAssets = [decimal]3.826 + 3.030 - 1.004 - 0.350
$startingTradeLiabilities = [decimal]4.435 + 1.014
$startingAdvances = [decimal]1.004 + 0.350 - $advanceFunding
$fixedAssets = [decimal]30.953 + 2.885 + 1.122 - $excess
$fixedLiabilities = [decimal]1.434 + 1.218
$startNci = [decimal]0.024

# FY26 projected 9M filed results plus Q4. Clover allocations within Merchant are estimates.
# Revenue lines: Clover payment, software and hardware; other SMB; enterprise; wholesale;
# Digital Payments; Issuing; Bank; Postage and other.
$fy26 = @(
    [decimal]2.450, [decimal]0.830, [decimal]0.220, [decimal]3.322, [decimal]2.252,
    [decimal]1.028, [decimal]3.844, [decimal]3.293, [decimal]2.341, [decimal]1.375
)
$q4 = @(
    [decimal]0.656, [decimal]0.231, [decimal]0.060, [decimal]0.793, [decimal]0.595,
    [decimal]0.265, [decimal]0.990, [decimal]0.900, [decimal]0.600, [decimal]0.350
)
# Driver growth, in percentage points: Clover stores, spend/store, payment yield, software/store,
# hardware/store, SMB volume/yield, enterprise volume/yield, wholesale transactions/price,
# digital transactions/yield, issuing accounts and use/yield, bank net institutions/fees and attachment,
# pass-through scope. First row is FY27, second FY28-30, third FY31-33, fourth FY36.
$profiles = [ordered]@{
 A = @{
   Name='Franchise Repair'; P=[decimal]0.45; Size5=26.5; Size10=33; ReturnPremium=$true
   Drivers=@(
     @(7,5,0,5,-3,1,-2,6,-1,1,-3,5,-2,5,-1,0,2,-8),
     @(8,5,-0.5,6,-3,2,-1,6,-0.7,3,-2,5,-1.5,5,-0.3,0.4,2.2,-3),
     @(7,4,-0.5,5,-2.5,2,-0.6,5,0,2,-1.3,4,-0.5,4.5,0,0.3,2,-1),
     @(3.2,2,-0.6,2,0,2,-0.5,3.5,-0.4,2,-0.8,3.3,-0.4,3,0,0.1,2,1)
   )
   M7=@(14.0,36.0,7.7,7.0,5.6); M10=@(14.0,36.6,7.8,7.3,5.5)
   F7=@(21.2,8.1,5.4,17.3,6.7); F10=@(21.3,8.3,5.5,17.8,6.6)
   Cap27=@(12.4,12.8,0.25); Cap7=@(11.0,11.1,0.40); Cap10=@(10.4,10.6,0.45)
   Other=@(0.010,0.012,0.013); Refi=@(0.055,0.058,0.056); CycleCost=1
   WCTail=1.03; AdvanceTail=0.90; Nci=0.010; Affiliate=0.068
 }
 B = @{
   Name='Platform Wins'; P=[decimal]0.20; Size5=31; Size10=46; ReturnPremium=$true
   Drivers=@(
     @(10,6,0.5,8,-1,2,-1.5,8,-0.3,2,-2,6,-1.5,5,0,0.5,3,-8),
     @(13,6,0.5,10,-1,4,-0.5,10,0.5,5,-1,7,-0.3,7,0.5,1,3.5,-3),
     @(12,5,0.3,8,-1,4,0,9,0.5,4,-0.8,6,0,6,0.5,1,3,-1),
     @(3.5,2,0,3,0,2.5,-0.3,4,0,2.5,-0.4,4,0,3.5,0.4,0.5,2.6,1)
   )
   M7=@(12.8,33.8,7.3,6.4,5.5); M10=@(13.1,34.8,7.4,6.6,5.8)
   F7=@(20.1,7.8,5.1,16.5,6.7); F10=@(20.7,8.0,5.3,16.8,6.6)
   Cap27=@(13.2,13.1,0.25); Cap7=@(12.1,11.7,0.45); Cap10=@(11.4,11.4,0.50)
   Other=@(0.015,0.017,0.014); Refi=@(0.054,0.056,0.054); CycleCost=1
   WCTail=1.09; AdvanceTail=1.03; Nci=0.011; Affiliate=0.078
 }
 C = @{
   Name='Merchant Unbundling'; P=[decimal]0.20; Size5=22; Size10=24; ReturnPremium=$true
   Drivers=@(
     @(6,4,-1,2,-4,0,-4,3,-2,2,-4,5,-2.1,4,-0.5,-0.1,2,-8),
     @(4,4,-2,1,-3,-2,-4.2,3,-2.3,3,-4,4,-2,4,-0.8,0,2,-3),
     @(3,4,-1.6,1,-2,-2,-3,3,-1.7,3,-3.5,4,-1.5,3.8,-0.6,0,2,-1),
     @(3,2,-1,1,0,1,-1.5,3,-1.5,2.5,-2,3,-1,3,-0.5,0,2,1)
   )
   M7=@(15.2,40.6,8.4,8.0,6.0); M10=@(15.3,40.1,8.2,7.9,5.8)
   F7=@(22.0,8.2,5.5,17.7,6.7); F10=@(22.1,8.5,5.6,17.9,6.6)
   Cap27=@(12.6,12.8,0.25); Cap7=@(10.4,10.9,0.35); Cap10=@(9.8,10.3,0.38)
   Other=@(0.007,0.010,0.010); Refi=@(0.057,0.068,0.066); CycleCost=1.2
   WCTail=0.96; AdvanceTail=0.75; Nci=0.007; Affiliate=0.047
 }
 D = @{
   Name='Core Displacement'; P=[decimal]0.08; Size5=23; Size10=27; ReturnPremium=$false
   Drivers=@(
     @(7,5,0,5,-3,1,-2,6,-1,1,-3,2,-2,3,-1,-1,1,-8),
     @(8,5,-0.5,5,-3,2,-1,6,-0.7,3,-2,0,-3,-2,-1.5,-6,0,-3),
     @(7,4,-0.5,4,-2,2,-0.6,5,0,2,-1.3,1,-2,0,-1,-4,-0.5,-1),
     @(3.2,2,-0.6,2,0,2,-0.5,3.5,-0.4,2,-0.8,3,-1,2.5,-0.5,-0.5,1.7,1)
   )
   M7=@(14.1,36.0,7.7,7.0,5.6); M10=@(14.1,36.7,7.8,7.3,5.5)
   F7=@(25.0,8.6,6.7,21.4,7.1); F10=@(24.0,8.7,6.4,19.5,7.0)
   Cap27=@(12.5,13.1,0.25); Cap7=@(11.1,11.5,0.39); Cap10=@(10.6,10.5,0.43)
   Other=@(0.010,0.011,0.012); Refi=@(0.058,0.070,0.068); CycleCost=1.15
   WCTail=1.00; AdvanceTail=0.91; Nci=0.009; Affiliate=0.062
 }
 E = @{
   Name='Rail Bypass'; P=[decimal]0.05; Size5=23; Size10=25; ReturnPremium=$false
   Drivers=@(
     @(7,4,-0.6,4,-3,1,-2.8,5,-1.5,2,-3.5,5,-2.3,4,-1.5,0,2,-8),
     @(6,4,-2.2,4,-3,0,-3.6,4,-2.8,1,-4,4,-3.4,2,-3.4,0,1.5,-3),
     @(5,4,-2.6,3,-2,0,-3.5,4,-2.6,1,-3.5,4,-3.1,1,-2.9,0,1.5,-1),
     @(3,2,-1.5,2,0,1.5,-1.7,3,-1.5,2,-1.7,3.2,-1.5,2.4,-1.3,0,2,1)
   )
   M7=@(15.0,39.2,8.5,7.9,6.0); M10=@(15.0,39.0,8.4,7.9,5.9)
   F7=@(23.2,9.3,6.0,19.5,6.9); F10=@(23.0,9.0,6.0,19.1,6.8)
   Cap27=@(12.7,13.1,0.25); Cap7=@(11.7,12.0,0.40); Cap10=@(10.7,11.2,0.44)
   Other=@(0.009,0.012,0.012); Refi=@(0.058,0.068,0.067); CycleCost=1.13
   WCTail=1.04; AdvanceTail=0.68; Nci=0.008; Affiliate=0.053
 }
 F = @{Name='Creditor Restructuring'; P=[decimal]0.02 }
}
$m27 = @(14.6,36.5,8.5,7.8,5.7)
$f27 = @(22.6,8.0,5.6,19.6,6.4)
$mQ4 = @(14.5,36.1,7.6,7.6,5.6)
$fQ4 = @(22.0,8.0,5.4,18.6,6.4)
$taxBenefits = @(0.075,0.055,0.035,0.020,0.010,0,0,0,0,0)
$acquiredDA = @(1.110,0.990,0.880,0.770,0.660,0.550,0.460,0.390,0.340,0.310)
$tempCosts = @(0.235,0.175,0.105,0.060,0.035,0.020,0,0,0,0)
$operatingCashRate = [decimal]0.026
# Baseline ranges here are replaceable as further primary evidence arrives.
$base = @{
 Growth=[decimal]0.0275; FranchiseReturn=[decimal]0.120
 Efficiency=[decimal]0.015; MerchantYield=[decimal]0
 MerchantWins=[decimal]0; BankWins=[decimal]0; SoftwareAttach=[decimal]0
 Capital=[decimal]1; Tax=[decimal]0.235; Refi=[decimal]0; StubPaydown=[decimal]0.20
}
$ranges = [ordered]@{
 Efficiency=@(0.006,0.034); MerchantYield=@(-0.012,0.008); Growth=@(0.020,0.035)
 Capital=@(0.87,1.16); MerchantWins=@(-0.020,0.026); Tax=@(0.207,0.257)
 FranchiseReturn=@(0.104,0.148); Refi=@(-0.006,0.012); BankWins=@(-0.027,0.018)
 SoftwareAttach=@(-0.035,0.055); StubPaydown=@(-0.35,0.65)
}
# Default branch: rights transferred to creditors. USD billions.
$fRecovery = @{OperatingSale=[decimal]14.0; Other=[decimal]0.65; Senior=[decimal]27.063; PriorityAndCosts=[decimal]1.1}

function Sum-Range($Values,[int]$Start,[int]$End) {
    [decimal]$total=0
    for($i=$Start; $i -le $End; $i++){ $total += [decimal]$Values[$i] }
    $total
}
function Mix([decimal]$From,[decimal]$To,[decimal]$Weight) {
    $From + ($To - $From) * $Weight
}
function Mix-Vector($From,$To,[decimal]$Weight) {
    for($i=0; $i -lt $From.Count; $i++){ Mix $From[$i] $To[$i] $Weight }
}
function Step-Product([decimal]$Opening,[decimal]$Quantity,[decimal]$Price) {
    $Opening * (1+$Quantity) * (1+$Price)
}
function Borrowing([decimal]$Investment,[decimal]$Share) { $Investment * $Share }
function Forecast-FiscalRevenue($Profile,$Parameters) {
    $rows = [Collections.Generic.List[object]]::new()
    $driversUsed = [Collections.Generic.List[object]]::new()
    $rows.Add($fy26.Clone())
    $driversUsed.Add($Profile.Drivers[0])
    $a = $fy26.Clone()
    for($t=1; $t -le 10; $t++){
        if($t -eq 1){ $raw=$Profile.Drivers[0] }
        elseif($t -le 4){ $raw=$Profile.Drivers[1] }
        elseif($t -le 7){ $raw=$Profile.Drivers[2] }
        else { $raw=@(Mix-Vector $Profile.Drivers[2] $Profile.Drivers[3] (([decimal]$t-7)/3)) }
        $d=@($raw | ForEach-Object { [decimal]$_/100 })
        $d[0]+=$Parameters.MerchantWins
        $d[2]+=$Parameters.MerchantYield
        $d[3]+=$Parameters.SoftwareAttach
        $d[6]+=$Parameters.MerchantYield
        $d[7]+=$Parameters.MerchantWins * [decimal]0.65
        $d[8]+=$Parameters.MerchantYield
        $d[10]+=$Parameters.MerchantYield * [decimal]0.45
        $d[15]+=$Parameters.BankWins
        $d[11]+=$Parameters.BankWins * [decimal]0.30
        $d[13]+=$Parameters.BankWins * [decimal]0.40
        $driversUsed.Add($d)
        $a=@(
            (Step-Product ($a[0]*(1+$d[0])) $d[1] $d[2])
            (Step-Product $a[1] $d[0] $d[3])
            (Step-Product $a[2] $d[0] $d[4])
            (Step-Product $a[3] $d[5] $d[6])
            (Step-Product $a[4] $d[7] $d[8])
            (Step-Product $a[5] $d[9] $d[10])
            (Step-Product $a[6] $d[11] $d[12])
            (Step-Product $a[7] $d[13] $d[14])
            (Step-Product $a[8] $d[15] $d[16])
            ($a[9]*(1+$d[17]))
        )
        $rows.Add($a)
    }
    @{Rows=$rows; Drivers=$driversUsed}
}
function Business-Cost([decimal]$Revenue,$Rates) {
    $amounts=@($Rates | ForEach-Object { $Revenue * [decimal]$_/100 })
    @{Personnel=$amounts[0]; Direct=$amounts[1]; Other=$amounts[2]; Alloc=$amounts[3]; DA=$amounts[4]; Total=(Sum-Range $amounts 0 4)}
}
function Get-Valuation($Key,$Parameters,[decimal]$Discount,[bool]$NoNew,[bool]$Freeze) {
    $p=$profiles[$Key]
    if($Key -eq 'F'){
        $unfloored=($fRecovery.OperatingSale+$fRecovery.Other-$fRecovery.Senior-$fRecovery.PriorityAndCosts)/$shares
        return @{Key=$Key; Raw=$unfloored; Value=[decimal]0; P=$p.P}
    }
    $f=Forecast-FiscalRevenue $p $Parameters
    $operatingDebt = $financingDebt - $Parameters.StubPaydown
    $openingDebt = $operatingDebt
    $commonEquity = $totalBookEquity - $startNci - $excess + $Parameters.StubPaydown
    $opCash=$minimumCash
    $netTrade=$startingTradeAssets-$startingTradeLiabilities
    $contract=$startingContractAsset
    $advance=$startingAdvances
    $productive=$startingPPAndIntangibles
    $initialAssets=$opCash+$startingTradeAssets+$contract+$advance+$productive+$fixedAssets
    $initialClaims=$startingTradeLiabilities+$fixedLiabilities+$operatingDebt+$commonEquity+$startNci
    if([Math]::Abs($initialAssets-$initialClaims) -gt 0.00000001){throw "Opening balance sheet: $initialAssets vs $initialClaims"}
    $yearRows=[Collections.Generic.List[object]]::new()
    $w=[decimal]0
    $qW=[decimal]15/92
    $cycleShort=[decimal]0
    $factor=[decimal]1
    $pv=[decimal]0
    $lastRev=[decimal]0
    for($t=1;$t -le 10;$t++){
        $fiscalYear=$valuationDate.Year+$t
        $daysThisYear=([datetime]"$($fiscalYear+1)-01-01"-[datetime]"$fiscalYear-01-01").Days
        $daysPriorYear=([datetime]"$fiscalYear-01-01"-[datetime]"$($fiscalYear-1)-01-01").Days
        $thisW=[decimal]($daysThisYear-15)/$daysThisYear
        $priorW=[decimal]15/$daysPriorYear
        if($t -eq 1){ $previous=$q4; $priorW=$qW } else { $previous=$f.Rows[$t-1] }
        $rv=@(0..9 | ForEach-Object { [decimal]$previous[$_]*$priorW+[decimal]$f.Rows[$t][$_]*$thisW })
        if($t -eq 4){ $cycleShort=(Sum-Range $rv 0 5)-$yearRows[$t-2].M*[decimal]0.907 }
        if($t -eq 4 -or $t -eq 5){
            $mShort=$cycleShort
            if($t -eq 5){$mShort *= [decimal]0.50}
            $weights=@(0.27,0.03,0.03,0.33,0.27,0.07)
            for($i=0;$i -lt 6;$i++){ $rv[$i] -= $mShort*[decimal]$weights[$i] }
            $fScale=if($t -eq 4){[decimal]1}else{[decimal]0.5}
            $rv[6]*=1-$fScale*[decimal]0.045
            $rv[7]*=1-$fScale*[decimal]0.035
            $rv[8]*=1-$fScale*[decimal]0.012
        }
        $mv=Sum-Range $rv 0 5
        $fv=Sum-Range $rv 6 8
        $cv=[decimal]$rv[9]
        $revenue=$mv+$fv+$cv
        $opRev=$mv+$fv
        $tm=$t
        if($Freeze -and $t -gt 7){$tm=7}
        if($tm -le 7){
          $w=([decimal]$tm-1)/6
          $mRates=@(Mix-Vector $m27 $p.M7 $w)
          $fRates=@(Mix-Vector $f27 $p.F7 $w)
          $cap=@(Mix-Vector $p.Cap27 $p.Cap7 $w)
          $otherRate=Mix $p.Other[0] $p.Other[1] $w
        } else {
          $w=([decimal]$tm-7)/3
          $mRates=@(Mix-Vector $p.M7 $p.M10 $w)
          $fRates=@(Mix-Vector $p.F7 $p.F10 $w)
          $cap=@(Mix-Vector $p.Cap7 $p.Cap10 $w)
          $otherRate=Mix $p.Other[1] $p.Other[2] $w
        }
        # Separate existing savings embedded in segment mix from Project Elevate retention.
        $speed=$tm
        if($speed -gt 6){$speed=6}
        $progress=[decimal]($speed-1)/5
        $mRates[3]-=$Parameters.Efficiency*100*$progress*[decimal]0.85
        $fRates[3]-=$Parameters.Efficiency*100*$progress*[decimal]1.15
        if($t -eq 1) {
            $mStub=(Sum-Range $q4 0 5)*$qW/$mv
            $fStub=(Sum-Range $q4 6 8)*$qW/$fv
            $mRates=@(Mix-Vector $mRates $mQ4 $mStub)
            $fRates=@(Mix-Vector $fRates $fQ4 $fStub)
        }
        if($t -eq 4 -or $t -eq 5){
            $shockFactor=if($t -eq 4){[decimal]1}else{[decimal]0.45}
            $mRates[0]+=$shockFactor*[decimal]0.8*[decimal]$p.CycleCost
            $mRates[2]+=$shockFactor*[decimal]1.0*[decimal]$p.CycleCost
            $fRates[0]+=$shockFactor*[decimal]0.35*[decimal]$p.CycleCost
            $fRates[3]+=$shockFactor*[decimal]0.35*[decimal]$p.CycleCost
        }
        # Local operating funding charge is excluded from parent interest.
        $localInterest=$mv*[decimal]0.0095*(Mix 1 $p.AdvanceTail (([decimal]$t-1)/9))
        $mc=Business-Cost $mv $mRates
        $fc=Business-Cost $fv $fRates
        $otherDA=$opRev*[decimal]0.024+[decimal]$acquiredDA[$t-1]
        $otherEbit=$cv*[decimal]0.012-$opRev*[decimal]0.020-$otherDA-[decimal]$tempCosts[$t-1]
        $da=$mc.DA+$fc.DA+$otherDA
        $mEbit=$mv-$mc.Total-$localInterest
        $fEbit=$fv-$fc.Total
        $ebit=$mEbit+$fEbit+$otherEbit
        $capex=($mv*$cap[0]+$fv*$cap[1])*[decimal]$Parameters.Capital/100+[decimal]$cap[2]
        $tradeRatio=[decimal]0.031*(Mix 1 $p.WCTail (([decimal]$tm-1)/9))
        $tradeAssetRatio=[decimal]0.272 + ($tradeRatio-[decimal]0.031)
        $newOpCash=$revenue*$operatingCashRate
        $newTradeAssets=$opRev*$tradeAssetRatio
        $newTradeLiab=$opRev*[decimal]0.241
        $newNetTrade=$newTradeAssets-$newTradeLiab
        $newContract=$opRev*[decimal]0.054
        $newAdvance=$mv*[decimal]0.067*(Mix 1 $p.AdvanceTail (([decimal]$tm-1)/9))
        $wc=$newOpCash-$opCash+$newNetTrade-$netTrade+$newContract-$contract
        $purchased=$opRev*$otherRate
        $otherInvest=$purchased+$newAdvance-$advance
        if($Freeze -and $t -gt 7){
            $held=$yearRows[6]
            $ebit=$revenue*$held.Ebit/$held.Revenue
            $da=$revenue*$held.DA/$held.Revenue
            $capex=$revenue*$held.Capex/$held.Revenue
        }
        $investment=$capex-$da+$wc+$otherInvest
        $debtRate=(Mix $p.Refi[0] $p.Refi[1] ([decimal]([Math]::Min($t,6)-1)/5))
        if($t -gt 6){$debtRate=Mix $p.Refi[1] $p.Refi[2] (([decimal]$t-6)/4)}
        $debtRate+=$Parameters.Refi
        $interest=$operatingDebt*$debtRate
        $tax=($ebit-$interest)*$Parameters.Tax-[decimal]$taxBenefits[$t-1]
        if($tax -lt 0){$tax=0}
        $affiliate=[decimal]$p.Affiliate*(1+[decimal]0.025*($t-1))
        $nci=[decimal]$p.Nci*(1+[decimal]0.025*($t-1))
        $net=$ebit-$interest-$tax+$affiliate-$nci
        $netLoan=Borrowing $investment $L
        if($NoNew -and $netLoan -gt 0){$netLoan=[decimal]0}
        $owner=$net-$investment+$netLoan
        $factor*=1+$Discount
        $yearPV=$owner/$factor
        $pv+=$yearPV
        $operatingDebt+=$netLoan
        $commonEquity+=$net-$owner
        $productive+=$capex-$da+$purchased
        $assets=$newOpCash+$newTradeAssets+$newContract+$newAdvance+$productive+$fixedAssets
        $opLiab=$newTradeLiab+$fixedLiabilities
        $mismatch=$assets-$opLiab-$operatingDebt-$commonEquity-$startNci
        if([Math]::Abs($mismatch) -gt 0.00000001){throw "Unbalanced result at $Key/${t}: $mismatch"}
        $growth=if($t -gt 1){$revenue/$lastRev-1}else{[decimal]0}
        $yearRows.Add(@{
            Period=$t; Revenue=$revenue; M=$mv; F=$fv; C=$cv; Lines=$rv; MEbit=$mEbit; FEbit=$fEbit
            Ebit=$ebit; DA=$da; Capex=$capex; WC=$wc; Other=$otherInvest; Investment=$investment
            OpeningDebt=$operatingDebt-$netLoan; Debt=$operatingDebt; DebtRate=$debtRate; Loan=$netLoan
            Interest=$interest; Tax=$tax; Net=$net; Owner=$owner; Pv=$yearPV; Factor=$factor
            OpCash=$newOpCash; TradeAssets=$newTradeAssets; Contract=$newContract; Advance=$newAdvance
            Productive=$productive; Assets=$assets; OpLiab=$opLiab; Equity=$commonEquity
            MCosts=$mc; FCosts=$fc; CorpEbit=$otherEbit; Growth=$growth; Affiliate=$affiliate; Nci=$nci
        })
        $lastRev=$revenue
        $opCash=$newOpCash
        $netTrade=$newNetTrade
        $contract=$newContract
        $advance=$newAdvance
    }
    $last=$yearRows[9]
    $g=$Parameters.Growth
    $Rnew=if($p.ReturnPremium){$Parameters.FranchiseReturn}else{$Discount}
    if($Discount -le $g -or $Rnew -le 0){throw 'Invalid terminal rates'}
    $termEbit=$last.Ebit*(1+$g)
    $termNopat=$termEbit*(1-$Parameters.Tax)
    $termInt=$last.Debt*$last.DebtRate
    $termNi=($termEbit-$termInt)*(1-$Parameters.Tax)+($last.Affiliate-$last.Nci)*(1+$g)
    $termInv=$g/$Rnew*$termNopat
    $termLoan=Borrowing $termInv $L
    if($NoNew){$termLoan=[decimal]0}
    $termOwner=$termNi-$termInv+$termLoan
    $termValue=$termOwner/($Discount-$g)
    $termPV=$termValue/$last.Factor
    $raw=($pv+$termPV+$excess)/$shares
    $value=$raw
    if($value -lt 0){$value=[decimal]0}
    @{Key=$Key; Raw=$raw; Value=$value; P=$p.P; Rows=$yearRows; OpeningDebt=$openingDebt;
        R=$Rnew; ReinvestShare=$g/$Rnew; PV=$pv; TermPV=$termPV; TermEbit=$termEbit
        TermNopat=$termNopat; TermInt=$termInt; TermNI=$termNi; TermInv=$termInv; TermLoan=$termLoan
        TermOwner=$termOwner; TermValue=$termValue; Drivers=$f.Drivers}
}
function Get-Weighted($Parameters) {
    [decimal]$total=0
    foreach($key in $profiles.Keys){
        $v=Get-Valuation $key $Parameters $r $false $false
        $total+=$v.P*$v.Value
    }
    $total
}
function F2([decimal]$Value){ $Value.ToString('0.00',[cultureinfo]::InvariantCulture) }
function P1([decimal]$Value){ $Value.ToString('0.0%',[cultureinfo]::InvariantCulture) }
if((Step-Product 100 0.10 0.10) -ne [decimal]121 -or
   (([decimal]121/(([decimal]1.1)*[decimal]1.1)) -ne [decimal]100) -or
   (Borrowing 10 .6) -ne [decimal]6){throw 'Known arithmetic control failed'}
$totalP=[decimal]0
foreach($p in $profiles.Values){$totalP+=$p.P}
if($totalP -ne 1){throw 'Probabilities must sum to 1'}

"r=$r; L=$L; invested capital=$investedCapital; financing debt=$financingDebt; shares=$shares; excess=$excess"
if($Mode -in @('Summary','All','Schedules')){
    foreach($key in $profiles.Keys){
        $v=Get-Valuation $key $base $r $false $false
        if($key -eq 'F'){
            "F | raw $(F2 $v.Raw) | equity $(F2 $v.Value)"
            continue
        }
        $minus=Get-Valuation $key $base ($r-[decimal]0.01) $false $false
        $plus=Get-Valuation $key $base ($r+[decimal]0.01) $false $false
        $no=Get-Valuation $key $base $r $true $false
        $hold=Get-Valuation $key $base $r $false $true
        $last=$v.Rows[9]
        "$key | P5 $(F2 $v.Rows[4].Revenue) | P10 $(F2 $last.Revenue) | P10 g $(P1 $last.Growth) | P10 EBIT margin $(P1 ($last.Ebit/$last.Revenue)) | raw $(F2 $v.Raw) | equity $(F2 $v.Value) | -100 $(F2 $minus.Value) | +100 $(F2 $plus.Value) | no new $(F2 $no.Value) | hold $(F2 $hold.Value)"
        "Terminal $key | R $(P1 $v.R) | reinvestment $(P1 $v.ReinvestShare) | EBIT $(F2 $v.TermEbit) | NOPAT $(F2 $v.TermNopat) | interest $(F2 $v.TermInt) | NI $(F2 $v.TermNI) | Inv $(F2 $v.TermInv) | Borrow $(F2 $v.TermLoan) | OC $(F2 $v.TermOwner) | TV $(F2 $v.TermValue) | interim PV $(F2 $v.PV) | terminal PV $(F2 $v.TermPV)"
        if($Mode -in @('Schedules','All')){
            '| P | Merchant | Financial | Corp | Rev | M EBIT | F EBIT | EBIT | Margin | Int | Tax | Common NI | D&A | Capex | WC | Other inv | Borrow | Owner CF | PV |'
            '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
            foreach($y in $v.Rows){
                $cols=@($y.M,$y.F,$y.C,$y.Revenue,$y.MEbit,$y.FEbit,$y.Ebit)|ForEach-Object{F2 $_}
                $tail=@($y.Interest,$y.Tax,$y.Net,$y.DA,$y.Capex,$y.WC,$y.Other,$y.Loan,$y.Owner,$y.Pv)|ForEach-Object{F2 $_}
                "| $($y.Period) | $($cols -join ' | ') | $(P1 ($y.Ebit/$y.Revenue)) | $($tail -join ' | ') |"
            }
            '| P | Op cash | Trade assets | Contracts | Net advances | Net productive assets | Total op assets | Op liabilities | Debt | Common book equity |'
            '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
            foreach($y in $v.Rows){
                $cols=@($y.OpCash,$y.TradeAssets,$y.Contract,$y.Advance,$y.Productive,$y.Assets,$y.OpLiab,$y.Debt,$y.Equity)|ForEach-Object{F2 $_}
                "| $($y.Period) | $($cols -join ' | ') |"
            }
            'P | Clover | Legacy SMB | Enterprise | Wholesale | Digital | Issuing | Banking | M personnel/direct/other/allocated/DA | F personnel/direct/other/allocated/DA'
            foreach($y in $v.Rows){
                $lineValues=$y.Lines
                $items=@((Sum-Range $lineValues 0 2),$lineValues[3],$lineValues[4],$lineValues[5],$lineValues[6],$lineValues[7],$lineValues[8])|ForEach-Object{F2 $_}
                $m=@($y.MCosts.Personnel,$y.MCosts.Direct,$y.MCosts.Other,$y.MCosts.Alloc,$y.MCosts.DA)|ForEach-Object{F2 $_}
                $f=@($y.FCosts.Personnel,$y.FCosts.Direct,$y.FCosts.Other,$y.FCosts.Alloc,$y.FCosts.DA)|ForEach-Object{F2 $_}
                "$($y.Period) | $($items -join ' | ') | $($m -join '/') | $($f -join '/')"
            }
        }
    }
    "Weighted value: $(F2 (Get-Weighted $base))"
}
if($Mode -in @('Rank','All')){
    $changes=foreach($key in $ranges.Keys){
        $test=$base.Clone()
        $test[$key]=[decimal]$ranges[$key][0]
        $low=Get-Weighted $test
        $test[$key]=[decimal]$ranges[$key][1]
        $high=Get-Weighted $test
        [pscustomobject]@{Assumption=$key; Low=$ranges[$key][0]; High=$ranges[$key][1]; LowValue=(F2 $low); HighValue=(F2 $high); Span=[Math]::Abs($high-$low)}
    }
    $changes|Sort-Object Span -Descending|Format-Table -AutoSize|Out-String -Width 180
}

