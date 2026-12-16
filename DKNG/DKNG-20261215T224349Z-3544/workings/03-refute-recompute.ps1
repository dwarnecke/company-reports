param(
    [switch]$CycleByDriver,
    [switch]$CalendarCoupon,
    [switch]$Tables,
    [string]$OutputJson
)
$ErrorActionPreference = 'Stop'
# This script uses the model's input data only. It does not import any calculation or schedule.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Independently transcribed filed figures in USD bn, share counts in millions.
$filing = @{
    Cash=[decimal]1.100921; EquityInvestments=[decimal]0.046572; FundCommitment1=[decimal]0.0175
    FundCommitment2=[decimal]0.021; FundPaid1=[decimal]0.0147; FundPaid2=[decimal]0.0037
    Equity=[decimal]0.179636; NotesBook=[decimal]0.942139; TermBook=[decimal]1.251341
    NotesFace=[decimal]0.945; TermOneFace=[decimal]0.591; TermTwoFace=[decimal]0.700
    TradeCurrentAssets=[decimal]0.100449+[decimal]0.121519
    TradeCurrentLiabilities=[decimal]0.858953+[decimal]0.017997
    Productive=[decimal]0.090734+[decimal]0.809503
    UserCash=[decimal]0.557020; UserClaims=[decimal]1.029824
    OtherAssets=[decimal]0.011402+[decimal]0.098839+[decimal]0.076790
    OtherLiabilities=[decimal]0.008762+[decimal]0.080965+[decimal]0.100079+[decimal]0.141700
    Goodwill=[decimal]1.597647
    CoverShares=[decimal]498.291090; SeptemberRSUs=[decimal]31.640; SeptemberOptions=[decimal]15.447
    RevFY25=[decimal]6.054525; RevYTD25=[decimal]4.065332; RevYTD26=[decimal]4.418374
    EBITFY25=[decimal](-0.015817); EBITYTD25=[decimal](-0.167577); EBITYTD26=[decimal](-0.555456)
    NIFY25=[decimal]0.003710; NIYTD25=[decimal](-0.132716); NIYTD26=[decimal](-0.515260)
    AdjustedYTD26=[decimal](-0.034449)
}
$valuationDate = [datetime]'2026-12-15'
$treasury = [decimal]'0.0484'
$erp = [decimal]'0.0462'
$nevadaStakePrior = [decimal]5317237
$nevadaStakeLow = [decimal]4343752
$nevadaWinPeak = [decimal]191538
$nevadaWinLow = [decimal]136380
$conversionDate = [datetime]'2028-03-15'
$termOneDate = [datetime]'2032-03-04'
$termTwoDate = [datetime]'2033-08-25'

function Lower([decimal]$a,[decimal]$b) { if($a -le $b){$a}else{$b} }
function Higher([decimal]$a,[decimal]$b) { if($a -ge $b){$a}else{$b} }
function Square-Check {
    [decimal]$discount=1
    for($k=0;$k -lt 2;$k++) { $discount *= [decimal]1.1 }
    if (([decimal]121/$discount) -ne 100) { throw 'Decimal arithmetic check failed.' }
}
function Get-PortionAfter([datetime]$Date,[datetime]$Start,[datetime]$End) {
    if($Date -le $Start) { return [decimal]1 }
    if($Date -ge $End) { return [decimal]0 }
    [decimal]($End-$Date).Days/($End-$Start).Days
}

Square-Check
$r=$treasury+$erp
$bookDebt=$filing.NotesBook+$filing.TermBook
$faceDebt=$filing.NotesFace+$filing.TermOneFace+$filing.TermTwoFace
$shares=$filing.CoverShares+$filing.SeptemberRSUs+$filing.SeptemberOptions
$ttm = $filing.RevFY25 + $filing.RevYTD26 - $filing.RevYTD25
$ttmEbit=$filing.EBITFY25+$filing.EBITYTD26-$filing.EBITYTD25
$ttmNI=$filing.NIFY25+$filing.NIYTD26-$filing.NIYTD25
$commitments=$filing.FundCommitment1+$filing.FundCommitment2-$filing.FundPaid1-$filing.FundPaid2
$oldExcess=$filing.Cash-$Inputs.MinCash+$filing.EquityInvestments-$commitments
$oldCapital=$bookDebt+$filing.Equity-$oldExcess
$oldLeverage=$bookDebt/$oldCapital
$stubQ4=[decimal]0.225-$filing.AdjustedYTD26-$Inputs.StubCapex-$Inputs.StubTax-$Inputs.StubDebtInterest-$Inputs.StubOtherCash
$cashMove=$stubQ4*([decimal]76/92)
$excess=$oldExcess+$cashMove
$opAssetsOpening=$Inputs.MinCash+$filing.TradeCurrentAssets+$filing.Productive+$filing.UserCash+$filing.OtherAssets+$filing.Goodwill
$opLiabilitiesOpening=$filing.TradeCurrentLiabilities+$filing.UserClaims+$filing.OtherLiabilities
$normalizedPeriodTax=$Inputs.FederalRate+(1-$Inputs.FederalRate)*$Inputs.StateRate

function Build-Scenario([string]$Tag,[decimal]$Discount,[switch]$DebtOff,[switch]$FreezeP8) {
    $profile=$Cases[$Tag]
    $records=[System.Collections.Generic.List[object]]::new()
    $equity=$opAssetsOpening-$opLiabilitiesOpening-$faceDebt
    $debt=$faceDebt
    $fixedAssets=$filing.Productive+$filing.Goodwill+$filing.OtherAssets
    $netTrade=$Inputs.MinCash+$filing.TradeCurrentAssets-$filing.TradeCurrentLiabilities
    [decimal]$makerCollateral=0
    [decimal]$discountDivisor=1
    [decimal]$projectPv=0
    [decimal]$expiredNol=$Inputs.FederalExpireNOL
    [decimal]$permanentNol=$Inputs.FederalIndefNOL
    [decimal]$stateNol=$Inputs.StateNOL
    [decimal]$interestCarry=0
    $leverage=$oldLeverage
    if($DebtOff){$leverage=[decimal]0}
    $amortization=@(.145,.128,.112,.098,.081,.063,.048,.034,.020,.008)
    $normalCoupon=[decimal]$profile.Refi+$Inputs.RefiShift
    $weights=@([decimal]0.35,[decimal]0.31,[decimal]0.28,[decimal]0.32)
    $q4=@([decimal]1.350, ([decimal]6.45-$filing.RevYTD26-[decimal]2.000), [decimal]0.540,[decimal]0.110)
    $capitalLimit=$faceDebt+$Inputs.RevolverAvailable

    for($index=0;$index -lt 10;$index++) {
        $year=$index+1
        $progress=[decimal]$year/10
        $regularHold=[decimal]$profile.Hold[$index]/100+$progress*$Inputs.HoldShift
        $baseHandle=[decimal]$profile.Stake[$index]*[decimal]$profile.Active[$index]
        $baseContractStake=[decimal]$profile.Flow[$index]*(1+$progress*($Inputs.ExchangeAdoptionScale-1))
        $contractYield=[decimal]$profile.Yield[$index]/10000*(1+$progress*($Inputs.ExchangeYieldScale-1))
        $casinoPerPlayer=[decimal]$profile.Win[$index]*12/1000
        $casino=$casinoPerPlayer*[decimal]$profile.Casino[$index]*(1+$progress*($Inputs.CasinoScale-1))
        $fantasy=([decimal]28+[decimal]0.6*$year)*([decimal]6.75+[decimal]0.065*$year)/1000
        $lottery=([decimal]36+[decimal]2.9*$year)*([decimal]4+[decimal]0.075*$year)/1000
        $other=($fantasy+$lottery+[decimal]0.044+[decimal]0.002*$year)*[decimal]$profile.OtherScale
        $sports=$baseHandle*$regularHold
        $prediction=$baseContractStake*$contractYield
        if($year -eq 1){
            $cy = @($sports,$prediction,$casino,$other)
            $quarterLeft=[decimal]16/92
            $dated = for($ix=0;$ix -lt 4;$ix++){ $cy[$ix]+$quarterLeft*($q4[$ix]-$weights[$ix]*$cy[$ix]) }
            $sports,$prediction,$casino,$other = $dated
        }

        $participation=[decimal]1
        if($year -eq 3) { 
            $prior=$records[1]
            $participation=$Inputs.Trough*($prior.Sports+$prior.Pred)/($sports+$prediction)
        } elseif($year -eq 4) {$participation=[decimal]0.86
        } elseif($year -eq 5) {$participation=[decimal]0.90
        } elseif($year -eq 6) {$participation=[decimal]0.97}
        $sports *= $participation
        $prediction *= $participation
        $handle=$sports/$regularHold
        if($CycleByDriver -and $year -eq 3) {
            # Apply the observed direct-betting decline separately from the win shock.
            # The full combined Sports revenue loss stays in place, with residual pressure in hold.
            $handle=$records[1].SportsHandle*$nevadaStakeLow/$nevadaStakePrior
        }
        $predFlow=$prediction/$contractYield
        $rev=$sports+$prediction+$casino+$other
        $core=$rev-$prediction

        $sportRate=$Inputs.BaseSportsTax+$Inputs.TaxShift+[decimal]$profile.TaxSports
        $casinoRate=$Inputs.BaseNetTaxGaming+$Inputs.TaxShift+[decimal]$profile.TaxCasino
        $gameTax=$sportRate*($sports+$handle*[decimal]$profile.GrossSportsPromo[$index]/100)+
            $casinoRate*$casino/(1-$Inputs.BaseCasinoPromo)+[decimal]0.045*$other
        $sportsDirect=$handle*($Inputs.BasePayments+$Inputs.BaseData)+$sports*$Inputs.BaseAccess
        $casinoDirect=$casino*($Inputs.BaseCasinoContent+$Inputs.CasinoContentShift+$Inputs.BaseCasinoPayments)
        $makerMix=[decimal]$profile.MakerFraction
        $venueMix=[decimal]0.70-$makerMix
        $exchangeDirect=$prediction*([decimal]0.30*[decimal]0.16+$venueMix*[decimal]0.12+
            $makerMix*[decimal]$profile.ExternalFraction)
        $direct=$sportsDirect+$casinoDirect+$exchangeDirect+$other*$Inputs.BaseOtherCost
        $marketing=$core*([decimal]$profile.CoreMarketing[$index]/100+$Inputs.MarketingShift)+[decimal]$profile.ExchangeMarketing[$index]
        $tech=$Inputs.TechScale*[decimal]$profile.TechFixed[$index]+[decimal]0.010*$rev
        $gna=[decimal]$profile.GnaFixed[$index]+[decimal]0.016*$rev
        $comp=$rev*([decimal]$profile.Sbc[$index]/100+$Inputs.SBCShift)
        $da=$rev*([decimal]0.0222+[decimal]0.00046*$year)+[decimal]$amortization[$index]
        $capex=$rev*([decimal]$profile.Capex[$index]/100+$Inputs.CapexShift)
        $tradeAssets=$rev*$Inputs.TradeAssetRate
        $tradeClaims=$rev*([decimal]$profile.TradeLiability[$index]/100+$Inputs.NWCShift)
        $operatingCash=Higher $Inputs.MinCash ($Inputs.MinCash+$Inputs.AdditionalCashRate*($rev-$ttm))
        if($FreezeP8 -and $year -ge 9){
            $basis=$records[7]; $scale=$rev/$basis.Revenue
            $gameTax=$basis.GameTax*$scale
            $direct=$basis.Direct*$scale
            $marketing=$basis.Marketing*$scale
            $tech=$basis.Tech*$scale
            $gna=$basis.GA*$scale
            $comp=$basis.SBC*$scale
            $da=$basis.DA*$scale
            $capex=$basis.Capex*$scale
            $tradeAssets=$basis.TradeAssets*$scale
            $tradeClaims=$basis.TradeClaims*$scale
            $operatingCash=$basis.OperatingCash*$scale
        }
        $end=$valuationDate.AddYears($year)
        $begin=$end.AddYears(-1)
        if($CalendarCoupon) {
            $noteFraction=Get-PortionAfter $conversionDate $begin $end
            $b1Fraction=Get-PortionAfter $termOneDate $begin $end
            $b2Fraction=Get-PortionAfter $termTwoDate $begin $end
        } else {
            $noteFraction=switch($year){1{[decimal]0} 2{[decimal]0.75} default{[decimal]1}}
            $b1Fraction=if($year -lt 6){[decimal]0}elseif($year -eq 6){[decimal]0.78}else{[decimal]1}
            $b2Fraction=if($year -lt 7){[decimal]0}elseif($year -eq 7){[decimal]0.31}else{[decimal]1}
        }
        $couponOne=$Inputs.B1Coupon*(1-$b1Fraction)+$normalCoupon*$b1Fraction
        $couponTwo=$Inputs.B2Coupon*(1-$b2Fraction)+$normalCoupon*$b2Fraction
        $obligations=$couponOne*$filing.TermOneFace+$couponTwo*$filing.TermTwoFace+$normalCoupon*$noteFraction*$filing.NotesFace
        $interest=Higher 0 ($obligations+$normalCoupon*($debt-$faceDebt))
        $ebit=$rev-($gameTax+$direct+$marketing+$tech+$gna+$comp+$da)
        $pretax=$ebit-$interest
        $stateUsed=Lower $stateNol ((Higher 0 $pretax)*$Inputs.StateNOLCap)
        $stateNol-=$stateUsed
        $taxState=$Inputs.StateRate*(Higher 0 ($pretax-$stateUsed))
        $interestBudget=Higher 0 (($ebit+$da)*[decimal]0.30)
        $deductInterest=Lower ($interestCarry+$interest) $interestBudget
        $interestCarry+=$interest-$deductInterest
        $federalBase=$ebit-$deductInterest-$taxState
        if($year -eq 10){$expiredNol=[decimal]0}
        $offset=[decimal]0
        if($federalBase -lt 0) {$permanentNol-=$federalBase
        }elseif($federalBase -gt 0) {
            $oldOffset=Lower $expiredNol $federalBase
            $expiredNol-=$oldOffset
            $freshOffset=Lower $permanentNol (($federalBase-$oldOffset)*$Inputs.FederalNOLCap)
            $permanentNol-=$freshOffset
            $offset=$oldOffset+$freshOffset
        }
        $totalTax=$taxState+$Inputs.OtherTax+(Higher 0 ($federalBase-$offset))*$Inputs.FederalRate
        $ni=$pretax-$totalTax
        $tradeNow=$operatingCash+$tradeAssets-$tradeClaims
        $deltaTrade=$tradeNow-$netTrade
        $netTrade=$tradeNow
        $newMaker=$predFlow*[decimal]$profile.ExchangeCapital
        $deltaMaker=$newMaker-$makerCollateral
        $makerCollateral=$newMaker
        $netInvestment=$capex+$deltaTrade+$deltaMaker-$da
        $newFinance=$leverage*$netInvestment
        if($newFinance -gt 0){
            $allowed=Higher 0 ((Lower $capitalLimit ([decimal]$profile.DebtCeiling[$index]))-$debt)
            $newFinance=Lower $newFinance $allowed
        } else { $newFinance=Higher (-$debt) $newFinance }
        $owner=$ni-$netInvestment+$newFinance
        $debt+=$newFinance
        $equity+=$ni-$owner
        $fixedAssets+=$capex-$da
        $linked=$filing.UserCash*([decimal]0.35+[decimal]0.65*($handle+$predFlow)/[decimal]58.038326)
        $opAssets=$operatingCash+$tradeAssets+$linked+$fixedAssets+$makerCollateral
        $opLiabs=$tradeClaims+($filing.UserClaims+$linked-$filing.UserCash)+$filing.OtherLiabilities
        $balanceError=$opAssets-$opLiabs-$debt-$equity
        $fcfeError=$owner-($ni+$da-$capex-$deltaTrade-$deltaMaker+$newFinance)
        if([math]::Abs($balanceError) -gt [decimal]0.000000001 -or [math]::Abs($fcfeError) -gt [decimal]0.000000001) {
            throw "Balance or cash flow failure at $Tag period $year."
        }
        $discountDivisor*=1+$Discount
        $pv=$owner/$discountDivisor
        $projectPv+=$pv
        $records.Add([pscustomobject]@{
            Year=$year; Date=$end.ToString('yyyy-MM-dd'); Sports=$sports; Pred=$prediction; Casino=$casino; Other=$other; Revenue=$rev
            SportsHandle=$handle; SportsHold=$sports/$handle; PredFlow=$predFlow
            GameTax=$gameTax; Direct=$direct; Marketing=$marketing; Tech=$tech; GA=$gna; SBC=$comp; DA=$da
            EBIT=$ebit; Margin=$ebit/$rev; Interest=$interest; IncomeTax=$totalTax; NI=$ni
            Capex=$capex; TradeInvestment=$deltaTrade; OtherInvestment=$deltaMaker; NetInvestment=$netInvestment
            NetBorrow=$newFinance; Owner=$owner; PV=$pv
            OpAssets=$opAssets; OpClaims=$opLiabs; Debt=$debt; Equity=$equity
            OperatingCash=$operatingCash; TradeAssets=$tradeAssets; TradeClaims=$tradeClaims
            UserAssets=$linked; UserClaims=$filing.UserClaims+$linked-$filing.UserCash; FixedAndOther=$fixedAssets+$makerCollateral; AncillaryClaims=$filing.OtherLiabilities
            FederalNOL=$expiredNol+$permanentNol; StateNOL=$stateNol; BalanceError=$balanceError
        })
    }
    $last=$records[9]
    $terminalRevenue=$last.Revenue*(1+$Inputs.Growth)
    $termOperating=$terminalRevenue*$last.Margin
    $termNopat=$termOperating*(1-$normalizedPeriodTax)
    $termNetInvestment=$termNopat*$Inputs.Growth/$Discount
    $termInterest=$normalCoupon*$last.Debt
    $termEarnings=($termOperating-$termInterest)*(1-$normalizedPeriodTax)-$Inputs.OtherTax
    $termFunding=$leverage*$termNetInvestment
    $termCash=$termEarnings-$termNetInvestment+$termFunding
    $termPv=$termCash/(($Discount-$Inputs.Growth)*$discountDivisor)
    $rawEquity=($projectPv+$termPv+$excess)*1000/$shares
    [pscustomobject]@{ID=$Tag; Name=$profile.Name; P=$profile.P; Rows=$records; ExplicitPV=$projectPv; TerminalPV=$termPv
        TermRevenue=$terminalRevenue; TermEbit=$termOperating; TermInterest=$termInterest; TermNetIncome=$termEarnings
        TermNOPAT=$termNopat; TermInvestment=$termNetInvestment; TermBorrow=$termFunding; TermCash=$termCash
        Unfloored=$rawEquity; Value=(Higher 0 $rawEquity)}
}
function Get-Recovery([decimal]$Rate) {
    [decimal]$discount=1
    for($k=0;$k -lt $Inputs.RecoveryPeriod;$k++){ $discount*=1+$Rate }
    $unfloored=($Inputs.RecoveryGross-$Inputs.RecoveryPrior-$Inputs.RecoveryDebt)*1000/$shares/$discount
    [pscustomobject]@{ID='E'; Name='Financial Restructuring'; P=[decimal]0.03
        Unfloored=$unfloored; Value=(Higher 0 $unfloored)}
}

$all=[System.Collections.Generic.List[object]]::new()
[decimal]$weighted=0
[decimal]$printedWeighted=0
[decimal]$probabilities=0
foreach($id in $Cases.Keys) {
    $case=Build-Scenario $id $r
    $lo=Build-Scenario $id ($r-[decimal]0.01)
    $hi=Build-Scenario $id ($r+[decimal]0.01)
    $noNew=Build-Scenario $id $r -DebtOff
    $pre=Build-Scenario $id $r -FreezeP8
    $case | Add-Member -NotePropertyMembers @{Minus=$lo.Value; Plus=$hi.Value; NoBorrow=$noNew.Value; PreFade=$pre.Value}
    $all.Add($case)
}
$default=Get-Recovery $r
$default | Add-Member -NotePropertyMembers @{Minus=(Get-Recovery ($r-[decimal]0.01)).Value; Plus=(Get-Recovery ($r+[decimal]0.01)).Value; NoBorrow=$default.Value; PreFade=$default.Value}
$all.Add($default)
foreach($case in $all) {
    $weighted+=$case.P*$case.Value
    $rounded=[decimal]::Round($case.Value,2,[MidpointRounding]::AwayFromZero)
    $printedWeighted+=$case.P*$rounded
    $probabilities+=$case.P
}
if([math]::Abs($probabilities-1) -gt [decimal]0.000000001){throw 'Probabilities do not sum to one.'}
'Mode cycle {0}, exact refi timing {1}; dates {2}; r={3:P2}; g={4:P2}; cash bridge={5:F6}; excess={6:F6}; shares={7:F6}; L={8:P6}' -f $CycleByDriver,$CalendarCoupon,$valuationDate.ToString('yyyy-MM-dd'),$r,$Inputs.Growth,$cashMove,$excess,$shares,$oldLeverage
'Reported starting figures: TTM revenue {0:F6}, EBIT {1:F6}, NI {2:F6}; gross debt {3:F6}; carrying {4:F6}; FY25 book invested capital proxy reproduced separately.' -f $ttm,$ttmEbit,$ttmNI,$faceDebt,$bookDebt
'Historical handles: 2006-09 win down {0:P4}, 2019-20 stakes down {1:P4}; discount Check = passed' -f (1-$nevadaWinLow/$nevadaWinPeak),(1-$nevadaStakeLow/$nevadaStakePrior)
foreach($case in $all){
    '{0} | {1:F2} | {2:F6} | {3:F6} | {4:F6} | {5:F6} | {6:F6} | {7:F6}' -f $case.ID,$case.P,$case.Value,$case.Unfloored,$case.Minus,$case.Plus,$case.NoBorrow,$case.PreFade
    if($case.ID -ne 'E'){
        $one=$case.Rows[0]; $two=$case.Rows[1]; $three=$case.Rows[2]; $five=$case.Rows[4]; $ten=$case.Rows[9]
        '  P1 rev {0:F6}, NI {1:F6}; P2 rev {2:F6}, NI {3:F6}; P3 book stakes {4:F6}, hold {5:P4}, NI {6:F6}; P5 rev {7:F6}; P10 rev {8:F6}, EBIT {9:F6}' -f $one.Revenue,$one.NI,$two.Revenue,$two.NI,$three.SportsHandle,$three.SportsHold,$three.NI,$five.Revenue,$ten.Revenue,$ten.EBIT
        '  explicit {0:F6} terminal PV {1:F6}, NOPAT {2:F6}, investment {3:F6}, interest {4:F6}, terminal FCFE {5:F6}' -f $case.ExplicitPV,$case.TerminalPV,$case.TermNOPAT,$case.TermInvestment,$case.TermInterest,$case.TermCash
        if($Tables) {
            foreach($row in $case.Rows) {
                '  {0,2} | {1:F6} | {2:F6} | {3:F6} | {4:F6} | {5:F6} | {6:F6} | {7:F6} | {8:F6}' -f $row.Year,$row.EBIT,$row.NI,$row.Owner,$row.PV,$row.OpAssets,$row.OpClaims,$row.Debt,$row.Equity
            }
        }
    }
}
'Weighted underlying {0:F9}; recomputed from two-decimal rows {1:F9} => {2:F2}; p total {3:F10}' -f $weighted,$printedWeighted,[decimal]::Round($printedWeighted,2,[MidpointRounding]::AwayFromZero),$probabilities
if($OutputJson) {
    $all.ToArray() | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $OutputJson -Encoding UTF8
}



