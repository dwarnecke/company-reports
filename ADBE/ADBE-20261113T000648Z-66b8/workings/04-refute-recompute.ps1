# Adobe refute-stage independent recomputation.
# All monetary values are USD millions except per-share values.
# This script re-enters the source figures and model drivers; it does not invoke
# the model-stage script or use its calculated schedules.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$text) { [decimal]::Parse($text, [Globalization.CultureInfo]::InvariantCulture) }
function F2([decimal]$value) { $value.ToString('N2', [Globalization.CultureInfo]::InvariantCulture) }
function F4([decimal]$value) { $value.ToString('N4', [Globalization.CultureInfo]::InvariantCulture) }
function FP([decimal]$value) { ((D '100') * $value).ToString('N2', [Globalization.CultureInfo]::InvariantCulture) + '%' }

$decimalTest = (D '1.25') + (D '2.75')
if ($decimalTest -ne (D '4.00')) { throw 'Decimal arithmetic test failed.' }

# Independently re-entered filing baseline: FY2025 + 9M FY2026 - 9M FY2025.
$ttm = [ordered]@{
    Revenue = (D '23769') + (D '19776') - (D '17575')
    NetIncome = (D '7130') + (D '5428') - (D '5274')
    Da = (D '818') + (D '582') - (D '634')
    Capex = (D '179') + (D '180') - (D '145')
    WcInvestment = (D '-605') + (D '274') - (D '136')
    SbcExpense = (D '1942') + (D '1584') - (D '1453')
}
$ttmNetBorrowing = ((D '1997')-(D '1500')) + ((D '493')-(D '250')) - ((D '1997')-(D '1500'))
$ttmOwnerCashPreAcquisition = $ttm.NetIncome + $ttm.Da - $ttm.Capex - $ttm.WcInvestment + $ttmNetBorrowing
$ttmOwnerCashPostAcquisition = $ttmOwnerCashPreAcquisition - (D '1560')

# Independently re-entered common constants.
$treasury10y = D '.0510'
$erp = D '.0441'
$r = $treasury10y + $erp
$shares = D '389.7'
$excessAssets = (D '5639') - (D '340') - (D '2000')
$openingDebt = D '6363'
$openingBookEquity = D '11764'
$openingIc = $openingDebt + $openingBookEquity - $excessAssets
$L = $openingDebt / $openingIc
$openingNwc = D '-6683'
$openingLongAssets = D '19511'
$operatingCash = D '2000'
if (($operatingCash + $openingNwc + $openingLongAssets) -ne $openingIc) { throw 'Opening balance sheet failed.' }

# Period-one source checks.
$q3AnnualRevenue = (D '6760') * (D '4')
$q3AdjustedMargin = ((D '2354') + (D '18')) / (D '6760')
$q3AnnualDa = ((D '582')-(D '367')) * (D '4')
$q3AnnualCapex = ((D '180')-(D '95')) * (D '4')
$q3Tax = (D '530')/(D '2357')
$q4RevenueMid = ((D '6800')+(D '6850'))/(D '2')
$q4CmpMid = ((D '4665')+(D '4695'))/(D '2')
$q4BpcMid = ((D '1930')+(D '1950'))/(D '2')
$q4OtherMid = $q4RevenueMid-$q4CmpMid-$q4BpcMid
$q4Fraction = (D '15')/(D '91')
$fy27Fraction = (D '350')/(D '365')
$q4CmpRemain = $q4CmpMid*$q4Fraction
$q4BpcRemain = $q4BpcMid*$q4Fraction
$q4OtherRemain = $q4OtherMid*$q4Fraction
$startCmp = (D '4650')*(D '4')
$startBpc = (D '1910')*(D '4')
$startOther = $q3AnnualRevenue-$startCmp-$startBpc

$interestRates = @((D '.0425'),(D '.0450'),(D '.0475'),(D '.0500'),(D '.0520'),(D '.0530'),(D '.0530'),(D '.0530'),(D '.0530'),(D '.0530'))
$taxRates = @((D '.2250'),(D '.2275'),(D '.2300'),(D '.2300'),(D '.2300'),(D '.2300'),(D '.2300'),(D '.2300'),(D '.2300'),(D '.2300'))

# Q3 filing: $171 interest income for nine months; cash and short-term
# investments of $6,595 at FY2025 and $5,639 at Q3 FY2026. The derived annual
# blended yield is applied only to the $2,000 balance classified as operating.
$filedNineMonthInterestIncome=D '171'
$openingCashInvestments=D '6595'
$closingCashInvestments=D '5639'
$blendedCashYield=($filedNineMonthInterestIncome*(D '4')/(D '3'))/(($openingCashInvestments+$closingCashInvestments)/(D '2'))
$operatingCashInterest=$operatingCash*$blendedCashYield
[decimal]$operatingCashInterestPv=D '0'; [decimal]$cashInterestDf=D '1'
for($i=0;$i -lt 10;$i++){
    $cashInterestDf/=(D '1')+$r
    $operatingCashInterestPv += $operatingCashInterest*((D '1')-$taxRates[$i])*$cashInterestDf
}
$operatingCashInterestTerminal=$operatingCashInterest*((D '1')-$taxRates[9])/$r*$cashInterestDf
$operatingCashInterestEquityValue=$operatingCashInterestPv+$operatingCashInterestTerminal
$operatingCashInterestPerShare=$operatingCashInterestEquityValue/$shares
$directPerSharePerBillionCash=(D '1000')/$shares

$outcomes = @(
    [ordered]@{
        ID='W1'; Name='Agent Platform'; P=D '.28'; G=D '.0300'
        Cmp=@((D '.120'),(D '.120'),(D '.115'),(D '.110'),(D '.100'),(D '.085'),(D '.070'),(D '.060'),(D '.050'),(D '.040'))
        Bpc=@((D '.140'),(D '.130'),(D '.120'),(D '.110'),(D '.100'),(D '.085'),(D '.070'),(D '.060'),(D '.050'),(D '.040'))
        Other=@((D '-.070'),(D '-.050'),(D '-.030'),(D '0'),(D '.010'),(D '.015'),(D '.020'),(D '.025'),(D '.030'),(D '.030'))
        Margin=@((D '.380'),(D '.390'),(D '.400'),(D '.405'),(D '.410'),(D '.410'),(D '.410'),(D '.408'),(D '.406'),(D '.405'))
        Da=@((D '.030'),(D '.0295'),(D '.029'),(D '.0285'),(D '.028'),(D '.027'),(D '.026'),(D '.025'),(D '.0235'),(D '.022'))
        Capex=@((D '.012'),(D '.012'),(D '.0125'),(D '.013'),(D '.0135'),(D '.014'),(D '.014'),(D '.014'),(D '.0145'),(D '.015'))
        Wc=@((D '.005'),(D '.004'),(D '.003'),(D '.003'),(D '.003'),(D '.003'),(D '.003'),(D '.003'),(D '.003'),(D '.003'))
        Reinvest=@((D '.005'),(D '.008'),(D '.012'),(D '.015'),(D '.018'),(D '.020'),(D '.022'),(D '.024'),(D '.025'),(D '.025'))
        FiledValue=D '517.59'
    },
    [ordered]@{
        ID='W2'; Name='Core Compounding'; P=D '.42'; G=D '.0250'
        Cmp=@((D '.090'),(D '.090'),(D '.085'),(D '.080'),(D '.075'),(D '.060'),(D '.050'),(D '.045'),(D '.035'),(D '.030'))
        Bpc=@((D '.100'),(D '.095'),(D '.090'),(D '.085'),(D '.080'),(D '.065'),(D '.055'),(D '.045'),(D '.035'),(D '.030'))
        Other=@((D '-.050'),(D '-.030'),(D '-.020'),(D '0'),(D '.010'),(D '.015'),(D '.020'),(D '.025'),(D '.025'),(D '.025'))
        Margin=@((D '.370'),(D '.372'),(D '.374'),(D '.375'),(D '.375'),(D '.373'),(D '.370'),(D '.367'),(D '.364'),(D '.360'))
        Da=@((D '.030'),(D '.0295'),(D '.029'),(D '.0285'),(D '.028'),(D '.027'),(D '.026'),(D '.025'),(D '.0235'),(D '.022'))
        Capex=@((D '.012'),(D '.0115'),(D '.0115'),(D '.012'),(D '.012'),(D '.012'),(D '.0125'),(D '.0125'),(D '.013'),(D '.013'))
        Wc=@((D '.004'),(D '.003'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'),(D '.002'))
        Reinvest=@((D '.003'),(D '.005'),(D '.007'),(D '.010'),(D '.012'),(D '.015'),(D '.018'),(D '.021'),(D '.025'),(D '.030'))
        FiledValue=D '378.03'
    },
    [ordered]@{
        ID='W3'; Name='Enterprise Refuge'; P=D '.20'; G=D '.0200'
        Cmp=@((D '.050'),(D '.040'),(D '.030'),(D '.020'),(D '.010'),(D '0'),(D '.005'),(D '.010'),(D '.015'),(D '.020'))
        Bpc=@((D '.100'),(D '.090'),(D '.080'),(D '.080'),(D '.070'),(D '.060'),(D '.050'),(D '.040'),(D '.030'),(D '.025'))
        Other=@((D '-.080'),(D '-.060'),(D '-.040'),(D '-.020'),(D '0'),(D '.010'),(D '.015'),(D '.020'),(D '.020'),(D '.020'))
        Margin=@((D '.355'),(D '.350'),(D '.345'),(D '.340'),(D '.335'),(D '.330'),(D '.325'),(D '.320'),(D '.315'),(D '.310'))
        Da=@((D '.032'),(D '.032'),(D '.0315'),(D '.031'),(D '.0305'),(D '.030'),(D '.029'),(D '.028'),(D '.0265'),(D '.025'))
        Capex=@((D '.012'),(D '.012'),(D '.012'),(D '.0125'),(D '.013'),(D '.013'),(D '.0135'),(D '.014'),(D '.0145'),(D '.015'))
        Wc=@((D '.003'),(D '.002'),(D '.001'),(D '.001'),(D '.001'),(D '.001'),(D '.001'),(D '.001'),(D '.001'),(D '.001'))
        Reinvest=@((D '.015'),(D '.015'),(D '.015'),(D '.016'),(D '.017'),(D '.018'),(D '.020'),(D '.022'),(D '.024'),(D '.025'))
        FiledValue=D '256.59'
    },
    [ordered]@{
        ID='W4'; Name='Interface Displacement'; P=D '.10'; G=D '0'
        Cmp=@((D '0'),(D '.010'),(D '0'),(D '-.010'),(D '-.020'),(D '-.030'),(D '-.030'),(D '-.020'),(D '-.010'),(D '0'))
        Bpc=@((D '.040'),(D '.030'),(D '.020'),(D '.010'),(D '0'),(D '-.020'),(D '-.010'),(D '0'),(D '.010'),(D '.010'))
        Other=@((D '-.120'),(D '-.100'),(D '-.080'),(D '-.060'),(D '-.040'),(D '-.030'),(D '-.020'),(D '-.010'),(D '0'),(D '.005'))
        Margin=@((D '.330'),(D '.300'),(D '.270'),(D '.240'),(D '.220'),(D '.210'),(D '.200'),(D '.190'),(D '.185'),(D '.180'))
        Da=@((D '.030'),(D '.029'),(D '.028'),(D '.027'),(D '.026'),(D '.025'),(D '.024'),(D '.023'),(D '.0215'),(D '.020'))
        Capex=@((D '.012'),(D '.011'),(D '.010'),(D '.009'),(D '.009'),(D '.010'),(D '.012'),(D '.014'),(D '.017'),(D '.020'))
        Wc=@((D '.010'),(D '.008'),(D '.006'),(D '.004'),(D '.002'),(D '.001'),(D '0'),(D '0'),(D '0'),(D '0'))
        Reinvest=@((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
        FiledValue=D '125.58'
    }
)

function Recompute($c, [bool]$preFade=$false) {
    [decimal]$cmp=$startCmp; [decimal]$bpc=$startBpc; [decimal]$other=$startOther
    [decimal]$debt=$openingDebt; [decimal]$nwc=$openingNwc; [decimal]$long=$openingLongAssets
    [decimal]$df=D '1'; [decimal]$pv=D '0'; $rows=@()
    for ($i=0; $i -lt 10; $i++) {
        $j=if($preFade -and $i -ge 5){4}else{$i}
        if ($i -eq 0) {
            $cmp=$q4CmpRemain + ($startCmp*((D '1')+$c.Cmp[$j])*$fy27Fraction)
            $bpc=$q4BpcRemain + ($startBpc*((D '1')+$c.Bpc[$j])*$fy27Fraction)
            $other=$q4OtherRemain + ($startOther*((D '1')+$c.Other[$j])*$fy27Fraction)
        } else {
            $cmp*=(D '1')+$c.Cmp[$j]; $bpc*=(D '1')+$c.Bpc[$j]; $other*=(D '1')+$c.Other[$j]
        }
        $rev=$cmp+$bpc+$other
        $ebit=$rev*$c.Margin[$j]
        $openingPeriodDebt=$debt
        $interest=$openingPeriodDebt*$interestRates[$i]
        $pretax=$ebit-$interest
        $tax=$pretax*$taxRates[$i]
        $ni=$pretax-$tax
        $nopat=$ebit*((D '1')-$taxRates[$i])
        $da=$rev*$c.Da[$j]
        $capex=$rev*$c.Capex[$j]
        $wc=$rev*$c.Wc[$j]
        $reinvest=$rev*$c.Reinvest[$j]
        $netInvestment=$capex-$da+$wc+$reinvest
        $netBorrowing=$L*$netInvestment
        $ownerCash=$ni+$da-$capex-$wc-$reinvest+$netBorrowing
        $debt+=$netBorrowing; $nwc+=$wc; $long+=$capex+$reinvest-$da
        $ic=$operatingCash+$nwc+$long
        $priorIc=if($i -eq 0){$openingIc}else{$rows[$i-1].Ic}
        if ([math]::Abs([double]($ic-($priorIc+$netInvestment))) -gt .000001) { throw "$($c.ID) balance failure in year $($i+1)" }
        if ([math]::Abs([double]($debt-($L*$ic))) -gt .000001) { throw "$($c.ID) leverage failure in year $($i+1)" }
        $df/=(D '1')+$r
        $pvFlow=$ownerCash*$df; $pv+=$pvFlow
        $rows += [pscustomobject]@{Rev=$rev;Ebit=$ebit;Interest=$interest;Ni=$ni;Nopat=$nopat;Da=$da;Capex=$capex;Wc=$wc;Reinvest=$reinvest;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;Debt=$debt;Nwc=$nwc;Long=$long;Ic=$ic;Df=$df;Pv=$pvFlow}
    }
    $last=$rows[9]; $g=$c.G
    $tIndex=if($preFade){4}else{9}
    $tRev=$last.Rev*((D '1')+$g)
    $tEbit=$tRev*$c.Margin[$tIndex]
    $tNopat=$tEbit*((D '1')-$taxRates[9])
    $tInterest=$last.Debt*$interestRates[9]
    $tNi=($tEbit-$tInterest)*((D '1')-$taxRates[9])
    $tDa=$tRev*$c.Da[$tIndex]; $tCapex=$tRev*$c.Capex[$tIndex]; $tWc=$tRev*$c.Wc[$tIndex]; $tReinvest=$tRev*$c.Reinvest[$tIndex]
    $tNetInvestment=$tCapex-$tDa+$tWc+$tReinvest
    $tNetBorrowing=$L*$tNetInvestment
    $tOwnerCash=$tNi+$tDa-$tCapex-$tWc-$tReinvest+$tNetBorrowing
    $naiveTv=$tOwnerCash/($r-$g)

    $terminalSustainable=($tNetBorrowing -ge (D '0'))
    if ($g -eq (D '0')) {
        if ($tNetBorrowing -ne (D '0')) { $terminalSustainable=$false }
        $correctTv=$tOwnerCash/$r
        $constantComponent=$tOwnerCash
    } else {
        # With terminal operating ratios fixed, all operating cash components and
        # net borrowing grow at g. Interest does not, unless NB_11 = g*Debt_10.
        # Debt opening year n = (D10-NB11/g) + (NB11/g)*(1+g)^(n-1).
        # Decompose owner cash into one growing perpetuity plus one level perpetuity.
        $afterTaxInterestRate=$interestRates[9]*((D '1')-$taxRates[9])
        $growingCashBeforeInterest=$tNopat+$tDa-$tCapex-$tWc-$tReinvest+$tNetBorrowing
        $growingComponent=$growingCashBeforeInterest-$afterTaxInterestRate*($tNetBorrowing/$g)
        $constantComponent=-$afterTaxInterestRate*($last.Debt-($tNetBorrowing/$g))
        if ([math]::Abs([double](($growingComponent+$constantComponent)-$tOwnerCash)) -gt .000001) { throw "$($c.ID) terminal decomposition failed." }
        $correctTv=$growingComponent/($r-$g)+$constantComponent/$r
    }

    # Independent numerical check: roll 500 terminal years one by one. The
    # remaining discounted tail is below one cent of enterprise value here.
    [decimal]$checkTv=D '0'
    if($terminalSustainable){
        [decimal]$checkDebt=$last.Debt; [decimal]$checkEbit=$tEbit; [decimal]$checkDa=$tDa
        [decimal]$checkCapex=$tCapex; [decimal]$checkWc=$tWc; [decimal]$checkReinvest=$tReinvest
        [decimal]$checkBorrowing=$tNetBorrowing; [decimal]$checkDf=D '1'
        for($n=1; $n -le 500; $n++){
            $checkInterest=$checkDebt*$interestRates[9]
            $checkNi=($checkEbit-$checkInterest)*((D '1')-$taxRates[9])
            $checkOwner=$checkNi+$checkDa-$checkCapex-$checkWc-$checkReinvest+$checkBorrowing
            $checkDf/=(D '1')+$r; $checkTv+=$checkOwner*$checkDf
            $checkDebt+=$checkBorrowing
            $checkEbit*=(D '1')+$g; $checkDa*=(D '1')+$g; $checkCapex*=(D '1')+$g
            $checkWc*=(D '1')+$g; $checkReinvest*=(D '1')+$g; $checkBorrowing*=(D '1')+$g
        }
        if ([math]::Abs([double]($checkTv-$correctTv)) -gt .01) { throw "$($c.ID) terminal numerical check failed: $checkTv vs $correctTv" }
    }
    $naiveEquity=$pv+$naiveTv*$last.Df+$excessAssets
    $correctEquity=$pv+$correctTv*$last.Df+$excessAssets
    $naivePerShare=$naiveEquity/$shares
    $correctPerShare=$correctEquity/$shares
    $reinvestmentRate=if($tNopat -eq (D '0')){D '0'}else{$tNetInvestment/$tNopat}
    $cashFlowRonic=if($reinvestmentRate -eq (D '0')){D '0'}else{$g/$reinvestmentRate}
    $bsRonic=if($tNetInvestment -eq (D '0')){D '0'}else{($tNopat-$last.Nopat)/$tNetInvestment}
    [pscustomobject]@{ID=$c.ID;Name=$c.Name;P=$c.P;Rows=$rows;Filed=$c.FiledValue;Naive=$naivePerShare;Correct=$correctPerShare;Effect=$correctPerShare-$naivePerShare;Pv=$pv;NaivePvTerminal=$naiveTv*$last.Df;CorrectPvTerminal=$correctTv*$last.Df;TerminalCheck=$checkTv;TerminalSustainable=$terminalSustainable;TerminalOwnerCash=$tOwnerCash;TerminalNetInvestment=$tNetInvestment;TerminalNetBorrowing=$tNetBorrowing;Debt10=$last.Debt;ConstantComponent=$constantComponent;Nopat10=$last.Nopat;Nopat11=$tNopat;ReinvestmentRate=$reinvestmentRate;CashFlowRonic=$cashFlowRonic;BsRonic=$bsRonic}
}

$results=@(); [decimal]$probabilitySum=D '0'; [decimal]$filedWeighted=D '0'; [decimal]$naiveWeighted=D '0'; [decimal]$correctWeighted=D '0'; [decimal]$fullyCorrectedWeighted=D '0'
foreach($o in $outcomes){
    $z=Recompute $o $false
    $pre=Recompute $o $true
    $z | Add-Member -NotePropertyName FullyCorrected -NotePropertyValue ($z.Correct+$operatingCashInterestPerShare)
    $z | Add-Member -NotePropertyName PreFadeNaive -NotePropertyValue $pre.Naive
    $z | Add-Member -NotePropertyName PreFadeCorrected -NotePropertyValue ($pre.Correct+$operatingCashInterestPerShare)
    $z | Add-Member -NotePropertyName PreFadeSustainable -NotePropertyValue $pre.TerminalSustainable
    $z | Add-Member -NotePropertyName PreFadeTerminalBorrowing -NotePropertyValue $pre.TerminalNetBorrowing
    $z | Add-Member -NotePropertyName PreFadeDebt10 -NotePropertyValue $pre.Debt10
    $results+=$z; $probabilitySum+=$z.P; $filedWeighted+=$z.P*$z.Filed; $naiveWeighted+=$z.P*$z.Naive; $correctWeighted+=$z.P*$z.Correct; $fullyCorrectedWeighted+=$z.P*$z.FullyCorrected
}
if($probabilitySum -ne (D '1')){throw 'Probability total failed.'}

# Consistent historical ROIC comparison: both history and forecasts retain the
# same $2,000 operating-cash balance inside invested capital.
$fy25Ebit=D '8706'; $fy25TaxRate=(D '1604')/(D '8734'); $fy25Nopat=$fy25Ebit*((D '1')-$fy25TaxRate)
$fy24IcExAllCash=D '11847'; $fy25IcExAllCash=D '11238'
$consistentAverageIc=(($fy24IcExAllCash+$operatingCash)+($fy25IcExAllCash+$operatingCash))/(D '2')
$consistentHistoricalRoic=$fy25Nopat/$consistentAverageIc
$inconsistentAverageIc=($fy24IcExAllCash+$fy25IcExAllCash)/(D '2')
$inconsistentHistoricalRoic=$fy25Nopat/$inconsistentAverageIc

Write-Output "Decimal test: 1.25 + 2.75 = $(F2 $decimalTest) [PASS]"
Write-Output "TTM revenue $(F2 $ttm.Revenue); NI $(F2 $ttm.NetIncome); D&A $(F2 $ttm.Da); capex $(F2 $ttm.Capex); WC investment $(F2 $ttm.WcInvestment); SBC $(F2 $ttm.SbcExpense)"
Write-Output "TTM owner cash pre-acquisition $(F2 $ttmOwnerCashPreAcquisition); post-acquisition $(F2 $ttmOwnerCashPostAcquisition)"
Write-Output "r=$(F4 $treasury10y)+$(F4 $erp)=$(F4 $r); excess assets $(F2 $excessAssets); IC $(F2 $openingIc); L $(FP $L); probability $(F4 $probabilitySum)"
Write-Output "Q3 annualized: revenue $(F2 $q3AnnualRevenue); adjusted margin $(FP $q3AdjustedMargin); D&A $(F2 $q3AnnualDa); capex $(F2 $q3AnnualCapex); tax $(FP $q3Tax); Q4 guidance midpoint $(F2 $q4RevenueMid)"
Write-Output ''
Write-Output 'Outcome | filed | reproduced naive | terminal-corrected | fully corrected | terminal effect | cash-income effect | PV explicit | naive PV terminal | corrected PV terminal | Debt10 | NB11 | constant OCF component | total RONIC cash-flow | total RONIC balance-sheet'
foreach($z in $results){
    Write-Output "$($z.ID) | $(F2 $z.Filed) | $(F2 $z.Naive) | $(F2 $z.Correct) | $(F2 $z.FullyCorrected) | $(F2 $z.Effect) | $(F2 $operatingCashInterestPerShare) | $(F2 $z.Pv) | $(F2 $z.NaivePvTerminal) | $(F2 $z.CorrectPvTerminal) | $(F2 $z.Debt10) | $(F2 $z.TerminalNetBorrowing) | $(F2 $z.ConstantComponent) | $(FP $z.CashFlowRonic) | $(FP $z.BsRonic)"
}
Write-Output "Filed weighted from rounded values $(F2 $filedWeighted); reproduced naive weighted $(F2 $naiveWeighted); corrected weighted $(F2 $correctWeighted); weighted effect $(F2 ($correctWeighted-$naiveWeighted))"
Write-Output "Operating-cash yield $(FP $blendedCashYield); pretax income $(F2 $operatingCashInterest); PV explicit $(F2 $operatingCashInterestPv); PV terminal $(F2 $operatingCashInterestTerminal); per-share effect $(F2 $operatingCashInterestPerShare); fully corrected weighted $(F2 $fullyCorrectedWeighted)"
Write-Output "Direct asset-only effect per USD 1bn cash reclassification: $(F2 $directPerSharePerBillionCash) per share (before L and income changes)"
Write-Output 'Pre-fade check (period-5 ratios held through period 10):'
foreach($z in $results){Write-Output "$($z.ID) | modeled $(F2 $z.PreFadeNaive) | corrected $(F2 $z.PreFadeCorrected) | terminal sustainable $($z.PreFadeSustainable) | Debt10 $(F2 $z.PreFadeDebt10) | NB11 $(F2 $z.PreFadeTerminalBorrowing)"}
Write-Output "Historical NOPAT $(F2 $fy25Nopat); old average IC $(F2 $inconsistentAverageIc), ROIC $(FP $inconsistentHistoricalRoic); consistent average IC $(F2 $consistentAverageIc), ROIC $(FP $consistentHistoricalRoic)"
Write-Output ''
Write-Output 'Period 1 check: outcome | revenue | vs Q3 run rate | margin | D&A | capex | tax'
foreach($z in $results){
    $x=$z.Rows[0]
    Write-Output "$($z.ID) | $(F2 $x.Rev) | $(FP ($x.Rev/$q3AnnualRevenue-(D '1'))) | $(FP ($x.Ebit/$x.Rev)) | $(F2 $x.Da) | $(F2 $x.Capex) | $(FP ($taxRates[0]))"
}
