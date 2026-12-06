param([switch]$Save)
$ErrorActionPreference='Stop'
# Source input arrays are re-entered from the FY26 10-K, FY27 Q3 10-Q and documented model drivers.
# Amounts are USD billions. This script neither imports a forecast schedule nor calls the model.
$common = @{ Treasury=.0508d; ERP=.0462d; Growth=.035d; DomesticMinimum=5.5d; Trapped=6d; Cash=13.432d
    QuotedAndOtherInvestments=4.486d; Basic=7.918469898d; AwardDilution=.021d; Accounts=12.769d
    Inventory=70.630d; Prepaid=4.611d; Payables=71.410d; Accrued=32.550d
    RealAndLeasePPE=152.871d; LeaseAsset=16.001d; LeaseOwed=16.860d; Goodwill=29.027d
    OtherAssets=12.274d; OtherLiabilities=17.271d; IncomeTaxDue=.487d; DebtDerivative=1.382d
    BookParent=100.223d; Minority=6.538d; DividendClaim=1.984d
    FY27Q4EBIT=9.143d; RemainingQ4=.64d; BaseSBC=.00415d }
[decimal]$debtOpening=12.277d+3.221d+41.962d+.893d+5.939d
[decimal]$shareCount=$common.Basic+$common.AwardDilution
[decimal]$excess=$common.Cash-$common.DomesticMinimum-$common.Trapped+$common.QuotedAndOtherInvestments
[decimal]$capital=$debtOpening+$common.DebtDerivative+$common.BookParent+$common.Minority+$common.DividendClaim-$excess
[decimal]$gearing=$debtOpening/$capital
[decimal]$discount=$common.Treasury+$common.ERP
[decimal]$assumedFY27=753.841d
$observed=[decimal[]]@(369.954d,107.490d,77.016d,.063d)
$initial=[decimal[]]@(298.650d,117.250d,70.350d,7.900d,3.900d,3.400d,2.200d,1.504d,58.700d,33.100d,24.700d,27.600d,1.790d,68.300d,11.600d,5.800d,14.276d,2.740d,.081d)
$startingUnits=[decimal[]]@(4625d,5805d,605d)
$index=@((0..7),(8..12),(13..17),@(18))
$prob=[ordered]@{ A=.55d; B=.25d; C=.15d; D=.04d; E=.01d }
$first=@(.012d,.004d,.020d,.010d,.15d,.004d,0d,.103d,.016d)
$paths=@{
 A=@(@(.012d,.011d,.008d),@(.004d,.006d,.006d),@(.020d,.013d,.010d),@(.010d,.012d,.009d),@(.15d,.10d,.045d),@(.004d,.006d,.005d),@(0d,0d,0d),@(.115d,.162d,.200d),@(.016d,.013d,.009d))
 B=@(@(.015d,.021d,.012d),@(.013d,.027d,.014d),@(.025d,.022d,.013d),@(.016d,.021d,.011d),@(.24d,.19d,.075d),@(.004d,.008d,.007d),@(.000d,.003d,.004d),@(.120d,.200d,.255d),@(.018d,.016d,.011d))
 C=@(@(.001d,-.001d,.006d),@(-.016d,-.010d,.001d),@(.014d,.012d,.009d),@(.002d,.004d,.006d),@(.07d,.045d,.025d),@(.002d,.003d,.003d),@(-.002d,-.007d,-.0055d),@(.115d,.157d,.184d),@(.015d,.012d,.009d))
 D=@(@(.006d,.004d,.006d),@(-.005d,-.005d,.004d),@(.016d,.012d,.010d),@(.006d,.007d,.008d),@(.10d,.07d,.040d),@(.003d,.004d,.004d),@(-.002d,-.010d,-.008d),@(.112d,.150d,.174d),@(.014d,.011d,.009d))
}
$premium=@{A=.024d;B=.030d;C=.012d;D=.006d}
function SumDecimal($items) {
    [decimal]$output=0
    foreach($item in $items) { $output += [decimal]$item }
    return $output
}
function SegmentRevenue($mix) {
    foreach($ix in $index) { SumDecimal $mix[$ix] }
}
function Coefficients([int]$period,$nodes) {
    for($j=0;$j -lt $first.Count;$j++) {
        if($period -eq 1) { $first[$j];continue }
        $a=$nodes[$j]
        if($period -le 5) { ($a[0]*(5-$period)+$a[1]*($period-2))/3d }
        else { ($a[1]*(10-$period)+$a[2]*($period-5))/5d }
    }
}
function IncomeDrivers($mix,$segment,$yearsIn,$p,$id) {
    [decimal]$year=$yearsIn
    [decimal]$sum=SumDecimal $segment
    [decimal]$run=[math]::Min(1d,($year-1)/3d)
    [decimal]$marginMovement=$p[6]+.0025d*$run
    [decimal]$usMarginDelivery=.049d
    if($id -eq 'C') { $usMarginDelivery*=1+.12d*$run }
    [decimal]$marginUS=($mix[0]*(.255d+$marginMovement)+$mix[1]*(.388d+$marginMovement)+$mix[2]*(.166d+$marginMovement/3)+
        $mix[3]*.125d+$mix[4]*.77d+$mix[5]*.69d+$mix[6]*.88d+$mix[7]*.48d)
    [decimal]$marginIntl=($mix[8]*.207d+$mix[9]*.244d+$mix[10]*.205d+$mix[11]*.207d+$mix[12]*.71d+$segment[1]*$marginMovement*.22d)
    [decimal]$marginClub=($mix[13]*.129d+$mix[14]*.169d+$mix[15]*.177d+$mix[16]*.056d+$mix[17]*.90d+$segment[2]*$marginMovement*.34d)
    [decimal[]]$amort=@(
        ($segment[0]*(.0208d+.0013d*[math]::Min(($year-1)/5d,1d)-.0005d*[math]::Max(0d,($year-6)/4d))),
        ($segment[1]*.0188d),($segment[2]*.0087d),($sum*.00272d)
    )
    [decimal]$sbc=$sum*$common.BaseSBC
    [decimal[]]$ebit=@(
        ($marginUS-$segment[0]*(.139d-.003d*[math]::Min(($year-1)/6d,1d)+.004d+.051d-.0008d*$run)-
            (SumDecimal $mix[0..2])*$p[7]*$usMarginDelivery-$amort[0]-.66d*$sbc),
        ($marginIntl-$segment[1]*(.111d-.0014d*($year-1)/9+.0086d+.0358d+(.105d+.005d*($year-1))*.049d)-$amort[1]-.19d*$sbc),
        ($marginClub-$segment[2]*(.0655d-.001d*($year-1)/9+.0027d+.0285d+(.085d+.006d*($year-1))*.049d)-$amort[2]-.08d*$sbc),
        ($segment[3]-$amort[3]-$sum*(.00010d+.00126d)-.07d*$sbc)
    )
    return @{EBIT=$ebit; DA=(SumDecimal $amort); COGS=$sum-$marginUS-$marginIntl-$marginClub-$segment[3]}
}
function Evaluate([string]$id,[string]$mode,[decimal]$required,[bool]$freeze=$false,[bool]$noDebt=$false) {
    [decimal]$df=1
    [decimal]$discUnit=1/(1+$required)
    [decimal]$finance=$gearing
    if($noDebt){$finance=0}
    if($id -eq 'E') {
        [decimal]$gross=8d+.80d*$common.Accounts+.55d*$common.Inventory+.48d*$common.RealAndLeasePPE+.65d*$common.QuotedAndOtherInvestments+6d
        [decimal]$claims=$debtOpening+$common.Payables+.72d*$common.Accrued+$common.DebtDerivative+11d+4d+7d
        for($five=1;$five -le 5;$five++){$df*=$discUnit}
        return [pscustomobject]@{ID=$id;Value=[math]::Max(0d,($gross-$claims)*$df/$shareCount);Raw=($gross-$claims)*$df/$shareCount;Gross=$gross;Claims=$claims}
    }
    [decimal]$terminalReturn=$required+$premium[$id]
    [decimal]$effectiveTax=.245d
    [decimal]$debt=$debtOpening
    [decimal]$netAssets=$common.RealAndLeasePPE
    [decimal]$longAssets=$common.OtherAssets-$common.QuotedAndOtherInvestments
    [decimal]$equity=$common.BookParent+$common.DividendClaim-$excess
    [decimal]$wc0=$common.Accounts+$common.Inventory+$common.Prepaid-$common.Payables-$common.Accrued
    [decimal]$cash0=$common.Cash-($excess-$common.QuotedAndOtherInvestments)
    [decimal]$lease0=$common.LeaseAsset-$common.LeaseOwed
    [decimal]$take=.105d
    [decimal]$pv=0
    $y0=[decimal[]]$initial.Clone()
    $units=[decimal[]]$startingUnits.Clone()
    $details=[Collections.Generic.List[object]]::new()
    for($y=1;$y -le 10;$y++){
        [decimal]$target=[math]::Min(1d,($y-1)/3d)
        [decimal]$tail=[math]::Max(0d,($y-6)/4d)
        [decimal[]]$f=Coefficients $y $paths[$id]
        [decimal]$ticket=.02d
        [decimal]$nextTake=$take
        if($id -eq 'B' -and $y -gt 1){$nextTake+=.00075d}
        [decimal]$clubOpenRate=.010d-($y-1)*.00025d
        if($id -eq 'B' -and $y -gt 1){$clubOpenRate*=1.3d}
        [decimal[]]$deltaUnits=@(($units[0]*$f[5]),($units[1]*(.021d-($y-1)*.0005d)),($units[2]*$clubOpenRate))
        [decimal]$usOpen=1+$f[5]
        [decimal]$clubOpen=1+$clubOpenRate
        [decimal[]]$growth=@(
          ($usOpen*(1+$f[0])*1.02d),($usOpen*(1+$f[1])*1.016d),($usOpen*(1.021d+$f[0]/2)*1.009d),
          (1.02d+$f[0]),((1+$f[4]+.003d)*1.01d),((1+$f[4])*$nextTake/$take),((1+$f[4]*.69d)*1.02d),1.02d,
          (1.015d*(1+$f[2])*1.02d),(1.017d*(1+1.32d*$f[2])*1.02d),(1.004d*(1+.58d*$f[2])*1.02d),
          (1.010d*(1+1.18d*$f[2])*1.02d),(1.02d+.64d*$f[4]),
          ($clubOpen*(1+$f[3])*1.02d),($clubOpen*(1+$f[3]+$f[1]/2)*1.015d),($clubOpen*(1.009d+$f[3])*1.02d),
          ($clubOpen*(1+$f[3]/4)*1.012d),($clubOpen*(1.010d+$f[3])*1.028d),1.035d
        )
        [decimal[]]$annual=for($i=0;$i -lt $y0.Count;$i++){ $y0[$i]*$growth[$i] }
        [decimal[]]$spliced=$annual.Clone()
        if($y -eq 1){
            for($segmentId=0;$segmentId -lt 4;$segmentId++){
                [decimal]$prior=SumDecimal $initial[$index[$segmentId]]
                [decimal]$stub=($prior-$observed[$segmentId])*$common.RemainingQ4
                [decimal]$nextFiscal=SumDecimal $annual[$index[$segmentId]]
                [decimal]$ratio=1-$stub/$prior+$stub/$nextFiscal
                foreach($i in $index[$segmentId]){ $spliced[$i]=$annual[$i]*$ratio }
            }
        }
        $y0=$spliced.Clone()
        if($y -eq 4){
            $spliced[1]*=.978d;$spliced[14]*=.978d;$spliced[4]*=.965d;$spliced[5]*=.965d;$spliced[11]*=.995d
        }
        if($y -eq 5){foreach($i in @(1,4,5,14)){$spliced[$i]*=.996d}}
        $take=$nextTake
        [decimal[]]$sc=SegmentRevenue $spliced
        [decimal]$sale=SumDecimal $sc
        $build=IncomeDrivers $spliced $sc $y $f $id
        [decimal[]]$segmentProfit=$build.EBIT
        if($y -eq 1){
            [decimal[]]$annualSegments=SegmentRevenue $annual
            [decimal]$annualSales=SumDecimal $annualSegments
            [decimal]$q4Pct=1-(SumDecimal $observed)/$assumedFY27
            if($mode -eq 'corrected'){
                $full=IncomeDrivers $annual $annualSegments $y $f $id
                $segmentProfit=$full.EBIT
                [decimal]$fromPeriod=SumDecimal $segmentProfit
            } else {
                [decimal]$fromPeriod=(SumDecimal $segmentProfit)*$annualSales/$sale
            }
            [decimal]$stubEBIT=$common.RemainingQ4*($common.FY27Q4EBIT-$q4Pct*1.045d*$fromPeriod)
            [decimal[]]$split=@(.72d,.18d,.10d,0d)
            for($i=0;$i -lt 4;$i++){$segmentProfit[$i]+=$split[$i]*$stubEBIT}
        }
        [decimal]$markdown=0
        if($y -eq 4){$markdown=.0035d}
        if($y -eq 5){$markdown=.0009d}
        $segmentProfit[0]-=$sc[0]*$markdown
        $segmentProfit[1]-=$sc[1]*$markdown*.4d
        $segmentProfit[2]-=$sc[2]*$markdown*.5d
        [decimal]$EBIT=SumDecimal $segmentProfit
        [decimal]$taxRate=$effectiveTax
        if($id -eq 'D'){ $taxRate+=.003d*$target }
        [decimal]$daysInv=45.6d-4.4d*[math]::Min(1d,$y/4d)
        [decimal]$daysAP=47d-4d*[math]::Min(1d,$y/4d)
        if($id -eq 'C'){$daysInv+=1.5d*$target}
        if($id -eq 'D'){$daysInv+=2d*$target;$daysAP-=3d*$target}
        if($y -eq 4){$daysInv+=1.6d}
        if($y -eq 5){$daysInv+=.4d}
        [decimal]$inventory=$build.COGS*$daysInv/365
        [decimal]$trade=$build.COGS*$daysAP/365
        [decimal]$AR=$sale*.01665d
        [decimal]$prepay=$sale*.00595d
        [decimal]$accrued=$sale*.0424d
        [decimal]$WC1=$AR+$inventory+$prepay-$trade-$accrued
        [decimal]$cash1=$common.Trapped+$common.DomesticMinimum*$sale/$assumedFY27
        [decimal]$leaseAsset=$common.LeaseAsset*$sale/$assumedFY27
        [decimal]$leaseDebt=$common.LeaseOwed*$sale/$assumedFY27
        [decimal]$lease1=$leaseAsset-$leaseDebt
        [decimal]$mergers=$sale*.00060d
        if($id -eq 'B'){$mergers*=1.45d}
        [decimal]$otherInvest=$mergers+$cash1-$cash0+$lease1-$lease0
        [decimal]$DA=$build.DA
        [decimal]$wcSpend=$WC1-$wc0
        [decimal]$unfaded=(SumDecimal @(
            ($sc[0]*(.0207d+$f[8])+$deltaUnits[0]*.052d),
            ($sc[1]*.02272d+$deltaUnits[1]*.012d),
            ($sc[2]*.01678d+$deltaUnits[2]*.055d),
            ($sale*.00452d)
        ))
        [decimal]$targetCap=$DA-$wcSpend-$otherInvest+($common.Growth/$terminalReturn)*$EBIT*(1-$taxRate)
        [decimal]$capex=(1-$tail)*$unfaded+$tail*$targetCap
        if($freeze -and $y -gt 6){
            $anchor=$details[5]
            $DA=$sale*$anchor.DA/$anchor.Sales
            $WC1=$sale*$anchor.WC/$anchor.Sales
            $capex=$sale*$anchor.Capex/$anchor.Sales
            $EBIT=$sale*$anchor.EBIT/$anchor.Sales
            $wcSpend=$WC1-$wc0
            $accrued=$AR+$inventory+$prepay-$trade-$WC1
        }
        [decimal]$coupon=.0475d+.003d*$tail
        if($id -eq 'D'){$coupon+=.004d*$target}
        [decimal]$interest=$debt*$coupon
        [decimal]$minorityIncome=$segmentProfit[1]*(1-$taxRate)*.115d
        [decimal]$NI=($EBIT-$interest)*(1-$taxRate)-$minorityIncome
        [decimal]$investment=$capex-$DA+$wcSpend+$otherInvest
        [decimal]$borrowing=$investment*$finance
        [decimal]$owner=$NI-$investment+$borrowing
        $df*=$discUnit
        $pv+=$df*$owner
        $equity+=$NI-$owner
        $debt+=$borrowing
        $netAssets+=$capex-$DA
        $longAssets+=$mergers
        [decimal]$totalAssets=$cash1+$AR+$inventory+$prepay+$netAssets+$leaseAsset+$common.Goodwill+$longAssets
        [decimal]$claims=$trade+$accrued+$leaseDebt+$common.OtherLiabilities+$common.IncomeTaxDue+$debt
        [decimal]$residual=$totalAssets-$claims-$common.Minority-$equity
        if([math]::Abs($residual) -gt .000000001d){throw "Balance failure $id/$y/${mode}: $residual"}
        $details.Add([pscustomobject]@{ID=$id; P=$y; Sales=$sale; US=$sc[0]; International=$sc[1]; Sam=$sc[2];
            EBIT=$EBIT; NI=$NI; DA=$DA; Capex=$capex; WC=$WC1; WCSpend=$wcSpend; Other=$otherInvest; Borrow=$borrowing;
            Owner=$owner; PV=$df*$owner; Discount=$df; Debt=$debt; Assets=$totalAssets; Liabilities=$claims; Equity=($common.Minority+$equity);
            BSCheck=$residual; SBC=$sale*$common.BaseSBC; Interest=$interest; MinorityIncome=$minorityIncome;
            Tax=($EBIT-$interest)*$taxRate; SegmentUSEBIT=$segmentProfit[0]; SegmentIntlEBIT=$segmentProfit[1]; SegmentSamEBIT=$segmentProfit[2]})
        $wc0=$WC1;$cash0=$cash1;$lease0=$lease1
        for($i=0;$i -lt 3;$i++){$units[$i]+=$deltaUnits[$i]}
    }
    $end=$details[9]
    [decimal]$p11EBIT=$end.EBIT*(1+$common.Growth)
    [decimal]$p11NOPAT=$p11EBIT*(1-$taxRate)
    [decimal]$cashNI=($p11EBIT-$debt*$coupon)*(1-$taxRate)-$end.MinorityIncome*(1+$common.Growth)
    [decimal]$p11Investment=$common.Growth/$terminalReturn*$p11NOPAT
    [decimal]$p11Borrow=$finance*$p11Investment
    [decimal]$p11CF=$cashNI-$p11Investment+$p11Borrow
    [decimal]$pvEnd=$p11CF/($required-$common.Growth)*$df
    [decimal]$unfloored=($pv+$pvEnd+$excess)/$shareCount
    [pscustomobject]@{ID=$id;Value=[math]::Max(0d,$unfloored);Raw=$unfloored;Forecast=$pv;Terminal=$pvEnd;
        TerminalInvestment=$p11Investment;TerminalNOPAT=$p11NOPAT;TerminalReturn=$terminalReturn;TerminalIncome=$cashNI;
        TerminalBorrow=$p11Borrow;TerminalCF=$p11CF;EndSales=$end.Sales;Details=$details}
}
[decimal]$testFactor=1d/1.1d
if([math]::Abs(121d*$testFactor*$testFactor-100d) -gt .000000001d){throw 'Decimal check failed'}
if((SumDecimal $prob.Values) -ne 1d){throw 'Probability check failed'}
$valuations=@();$detailRows=@()
foreach($id in $prob.Keys){
    $before=Evaluate $id 'original' $discount
    $after=Evaluate $id 'corrected' $discount
    $valuations+=[pscustomobject]@{ID=$id;Probability=$prob[$id];Original=$before.Value;Corrected=$after.Value;Raw=$after.Raw;
        BeforeP1=if($id -ne 'E'){$before.Details[0].EBIT};AfterP1=if($id -ne 'E'){$after.Details[0].EBIT};
        BeforeNI=if($id -ne 'E'){$before.Details[0].NI};AfterNI=if($id -ne 'E'){$after.Details[0].NI};
        Minus100=(Evaluate $id 'corrected' ($discount-.01d)).Value;Plus100=(Evaluate $id 'corrected' ($discount+.01d)).Value;
        NoBorrow=(Evaluate $id 'corrected' $discount $false $true).Value;Hold=(Evaluate $id 'corrected' $discount $true).Value;
        Forecast=$after.Forecast;Terminal=$after.Terminal;TerminalInvestment=$after.TerminalInvestment;TerminalNOPAT=$after.TerminalNOPAT;
        R=$after.TerminalReturn;TerminalIncome=$after.TerminalIncome;TerminalBorrow=$after.TerminalBorrow;TerminalCF=$after.TerminalCF;
        ERecovery=$after.Gross;EClaims=$after.Claims}
    if($id -ne 'E'){$detailRows+=@($after.Details)}
}
$valuations
[pscustomobject]@{WeightedOriginal=SumDecimal ($valuations|ForEach-Object{$_.Probability*$_.Original});
    WeightedCorrected=SumDecimal ($valuations|ForEach-Object{$_.Probability*$_.Corrected});
    Rate=$discount;Capital=$capital;Debt=$debtOpening;L=$gearing;Shares=$shareCount;Excess=$excess}
if($Save){
    $valuations|Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv') -NoTypeInformation
    $detailRows|Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed.csv') -NoTypeInformation
}



