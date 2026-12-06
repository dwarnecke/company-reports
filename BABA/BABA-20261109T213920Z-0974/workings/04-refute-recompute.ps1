# Alibaba Group Holding Limited (BABA) refute-stage independent recomputation
# Units: RMB millions except ratios and USD/ADS. The model-stage driver arrays
# are imported, but every cash-flow, balance-sheet, discounting and value
# formula below is independently rebuilt rather than reading modeled schedules.

$ErrorActionPreference = 'Stop'

function D([string]$s) { [decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$n,[decimal]$d) { if($d -eq 0){ return [decimal]0 }; $n/$d }

$refuteKnown = (D '12.5') * (D '0.08')
if($refuteKnown -ne (D '1')){ throw 'Decimal sanity test failed' }

# Independently rederive the TTM baseline from filing inputs.
$refuteTTMRevenue=(D '1023670')+(D '268953')-(D '247652')
$refuteTTMNI=(D '105904')+(D '10537')-(D '43116')
$refuteTTMDA=((D '37067')+(D '10051'))+((D '11814')+(D '665'))-((D '6891')+(D '807'))
$refuteTTMCapex=(D '126063')+(D '67678')-(D '38676')
function Refute-WC([decimal]$assets,[decimal]$tax,[decimal]$ap,[decimal]$merchant,[decimal]$deferred){$assets-$tax-$ap-$merchant-$deferred}
$refuteWCMar25=Refute-WC (D '202175') (D '11638') (D '332537') (D '274') (D '68335')
$refuteWCMar26=Refute-WC (D '251837') (D '10630') (D '359893') (D '236') (D '77415')
$refuteWCJun25=Refute-WC (D '228197') (D '8939') (D '371624') (D '255') (D '68225')
$refuteWCJun26=Refute-WC (D '296572') (D '9204') (D '412767') (D '233') (D '79439')
$refuteTTMWCRaw=($refuteWCMar26-$refuteWCMar25)+($refuteWCJun26-$refuteWCMar26)-($refuteWCJun25-$refuteWCMar25)
$fy25DividendPayableEstimate=(D '4600')*(D '7.1636')
$fy26DividendPayableEstimate=(D '2500')*(D '6.7851')
$refuteTTMWC=$refuteTTMWCRaw+$fy26DividendPayableEstimate-$fy25DividendPayableEstimate
$refuteFY26Borrow=(D '84228')-(D '78458')+(D '22276')+(D '10986')
$refuteTTMBorrow=$refuteFY26Borrow+(D '11005')-(D '3287')
$refuteTTMOwner=$refuteTTMNI+$refuteTTMDA-$refuteTTMCapex-$refuteTTMWC+$refuteTTMBorrow
if($refuteTTMRevenue-ne(D '1044971') -or $refuteTTMNI-ne(D '73325') -or $refuteTTMDA-ne(D '51899') -or $refuteTTMCapex-ne(D '155065') -or $refuteTTMWCRaw-ne(D '15775') -or $refuteTTMBorrow-ne(D '46750')){throw 'Independent TTM baseline failed'}

# Load only the model-stage stated driver arrays and constants. Suppress its
# printed schedules; this file does not use BabaModelResults.
$null = . "$PSScriptRoot\03-model-dcf.ps1"

# Re-verified constants and June balance-sheet inputs.
$rModeled = (D '0.0486') + (D '0.0441')
$rCurrent = (D '0.0488') + (D '0.0441')
$sharesRefute = D '2515205947.875'
$researchExcessAssets = D '831977.5275'
$juneDebt = D '266530'
$juneCommonEquity = D '1049038'
$juneNCI = D '57272'
$juneMezzanine = D '7584'
$juneExcessLiquidity = (D '474505') - (D '150000')
$juneNonTreasuryInvestments = D '254210'
$juneEquityMethod = D '203207'
$juneDividendPayable = $fy26DividendPayableEstimate # declared before June 30: already reduced retained earnings, not yet cash
$juneExcessAssets = $juneExcessLiquidity + $juneNonTreasuryInvestments + $juneEquityMethod - $juneDividendPayable
$juneICCorrect = $juneDebt + $juneCommonEquity + $juneNCI + $juneMezzanine - $juneExcessAssets
$juneICModeled = D '548446.4725'

if($juneExcessAssets -ne (D '764959.25')){ throw 'June excess assets failed' }
if($juneICCorrect -ne (D '615464.75')){ throw 'June invested capital failed' }

$lModeled = $juneDebt/$juneICModeled
$lCorrect = $juneDebt/$juneICCorrect

# Filing reconciliation: total FY2026 SBC was 14,821; adjusted EBITA added back
# only non-cash/equity-settled SBC of 11,180. The 3,641 cash-settled component is
# already inside adjusted EBITA and must not be subtracted again.
$fy26CashSettledSBCRatio = ((D '14821')-(D '11180'))/(D '1023670')

function Recompute-Case {
    param(
        [string]$Name,
        [decimal]$JuneIC,
        [decimal]$JuneNWC,
        [decimal]$Leverage,
        [decimal]$BridgeWCAnnual,
        [decimal]$NWCRatioCorrection,
        [bool]$CorrectSBC,
        [decimal]$RmbPerUsd,
        [bool]$CapUnsupportedTerminalReturns,
        [decimal]$Rate
    )

    # Independently rebuild the June 30-November 9 bridge.
    $bridgeFraction = (D '132')/(D '365')
    $bridgeRevenue = (D '1075812')*$bridgeFraction
    $bridgeEBIT = (((D '27329')-(D '2962')-(D '665'))*(D '4'))*$bridgeFraction
    $bridgeInterest = $juneDebt*(D '0.0363')*$bridgeFraction
    $bridgePretax = $bridgeEBIT-$bridgeInterest
    $bridgeTax = if($bridgePretax -gt 0){$bridgePretax*(D '0.23')}else{D '0'}
    $bridgeNCI = $bridgeRevenue*(D '0.0025')
    $bridgeCommonNI = $bridgePretax-$bridgeTax-$bridgeNCI
    $bridgeDA = (D '49916')*$bridgeFraction
    $bridgeCapex = (D '270712')*$bridgeFraction
    $bridgeWC = $BridgeWCAnnual*$bridgeFraction
    $bridgeNetInvestment = $bridgeCapex-$bridgeDA+$bridgeWC
    $bridgeBorrowing = $Leverage*$bridgeNetInvestment
    $bridgeOwnerCash = $bridgeCommonNI-$bridgeNetInvestment+$bridgeBorrowing

    $valuationDebtLocal = $juneDebt+$bridgeBorrowing
    $valuationExcessLocal = $researchExcessAssets+$bridgeOwnerCash
    $valuationFixedLocal = (D '329197')+$bridgeCapex-$bridgeDA
    $valuationNWCLocal = $JuneNWC+$bridgeWC
    $legacyCapitalLocal = $JuneIC-(D '329197')-$JuneNWC
    $valuationICLocal = $valuationFixedLocal+$valuationNWCLocal+$legacyCapitalLocal

    if([math]::Abs([double](($valuationDebtLocal/$valuationICLocal)-$Leverage)) -gt 1e-12){
        throw "$Name bridge did not preserve L"
    }

    $caseRows = @()
    foreach($s in $scenarios){
        $ecom=D '823448'; $cloud=D '193748'; $apps=D '13352'; $other=D '115212'
        $debtLocal=$valuationDebtLocal; $fixedLocal=$valuationFixedLocal; $nwcLocal=$valuationNWCLocal
        $factor=D '1'; $pvExplicit=D '0'; $schedule=@(); $cumPre=D '0'

        for($i=0;$i -lt 10;$i++){
            $openingICCheck=$fixedLocal+$nwcLocal+$legacyCapitalLocal
            $openingDebtCheck=$debtLocal
            $openingEquityCheck=$openingICCheck-$openingDebtCheck
            $ecom *= (D '1')+$s.EcomGrowth[$i]
            $cloud *= (D '1')+$s.CloudGrowth[$i]
            $apps *= (D '1')+$s.AppsGrowth[$i]
            $other *= (D '1')+$s.OtherGrowth[$i]
            $gross=$ecom+$cloud+$apps+$other
            $revenue=$gross*((D '1')-$eliminationRatio)

            $ecomE=$ecom*$s.EcomMargin[$i]
            $cloudE=$cloud*$s.CloudMargin[$i]
            $appsE=$apps*$s.AppsMargin[$i]
            $otherE=$other*$s.OtherMargin[$i]
            $adjEBITA=$ecomE+$cloudE+$appsE+$otherE

            $sbcRatio=$sbcRatios[$i]
            if($CorrectSBC){$sbcRatio -= $fy26CashSettledSBCRatio}
            $sbcReversal=$revenue*$sbcRatio
            $amort=$revenue*$amortRatios[$i]
            $unallocated=$revenue*(D '0.003')
            $ebit=$adjEBITA-$sbcReversal-$amort-$unallocated

            $interest=$debtLocal*$interestRates[$i]
            $pretax=$ebit-$interest
            $tax=if($pretax -gt 0){$pretax*(D '0.23')}else{D '0'}
            $nciCharge=if($pretax -gt 0){$revenue*$s.NCIRatio}else{D '0'}
            $commonNI=$pretax-$tax-$nciCharge

            $da=$revenue*$s.DARatio[$i]
            $capex=$revenue*$s.CapexRatio[$i]
            $closingNWC=$revenue*($s.NWCRatio[$i]+$NWCRatioCorrection)
            $wcInvestment=$closingNWC-$nwcLocal
            $netInvestment=$capex-$da+$wcInvestment
            $borrowing=$Leverage*$netInvestment
            $ownerCash=$commonNI-$netInvestment+$borrowing
            $preBorrow=$ownerCash-$borrowing

            $debtLocal += $borrowing
            $fixedLocal += $capex-$da
            $nwcLocal=$closingNWC
            $icLocal=$fixedLocal+$nwcLocal+$legacyCapitalLocal
            $bookEquityLocal=$icLocal-$debtLocal
            if([math]::Abs([double](($icLocal-$openingICCheck)-$netInvestment)) -gt 0.000001){throw "$Name $($s.ID) IC roll-forward failed"}
            if([math]::Abs([double](($debtLocal-$openingDebtCheck)-$borrowing)) -gt 0.000001){throw "$Name $($s.ID) debt roll-forward failed"}
            if([math]::Abs([double](($bookEquityLocal-$openingEquityCheck)-($commonNI-$ownerCash))) -gt 0.000001){throw "$Name $($s.ID) equity roll-forward failed"}

            $factor *= (D '1')+$Rate
            $pvCash=$ownerCash/$factor
            $pvExplicit += $pvCash
            $cumPre += $preBorrow
            $schedule += [pscustomobject]@{
                T=$i+1; Revenue=$revenue; EBIT=$ebit; Interest=$interest; CommonNI=$commonNI
                DA=$da; Capex=$capex; NWC=$nwcLocal; WCInvestment=$wcInvestment
                NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCash=$ownerCash
                PreBorrow=$preBorrow; CumPre=$cumPre; Debt=$debtLocal; IC=$icLocal; DF=(D '1')/$factor; PVCash=$pvCash
                Ecom=$ecom; Cloud=$cloud; Apps=$apps; Other=$other; EcomE=$ecomE; CloudE=$cloudE; AppsE=$appsE; OtherE=$otherE
            }
        }

        $last=$schedule[-1]
        $g=$s.TerminalG
        $terminalRevenue=$last.Revenue*((D '1')+$g)
        $terminalEBITMargin=$last.EBIT/$last.Revenue
        $terminalEBIT=$terminalRevenue*$terminalEBITMargin
        $terminalInterest=$last.Debt*(D '0.04')
        $terminalPretax=$terminalEBIT-$terminalInterest
        $terminalTax=if($terminalPretax -gt 0){$terminalPretax*(D '0.23')}else{D '0'}
        $terminalNCI=if($terminalPretax -gt 0){$terminalRevenue*$s.NCIRatio}else{D '0'}
        $terminalNI=$terminalPretax-$terminalTax-$terminalNCI
        $terminalDA=$terminalRevenue*$s.DARatio[-1]
        $terminalCapex=$terminalRevenue*$s.CapexRatio[-1]
        $terminalNWC=$terminalRevenue*($s.NWCRatio[-1]+$NWCRatioCorrection)
        $terminalWC=$terminalNWC-$last.NWC
        $terminalNetInvestment=$terminalCapex-$terminalDA+$terminalWC
        $terminalNOPAT=$terminalEBIT*((D '1')-(D '0.23'))
        $terminalCapApplied=$false

        # O1 and O2 lack a research-classified structural moat protecting new
        # cloud/AI capital. Cap g/reinvestment at r by raising terminal
        # reinvestment to g/r of terminal NOPAT; O3's terminal return is directly
        # tied to the structural Alipay commerce cost advantage.
        if($CapUnsupportedTerminalReturns -and $s.ID -in @('O1','O2')){
            $requiredNetInvestment=$terminalNOPAT*$g/$Rate
            if($requiredNetInvestment -gt $terminalNetInvestment){
                $terminalCapex += $requiredNetInvestment-$terminalNetInvestment
                $terminalNetInvestment=$requiredNetInvestment
                $terminalCapApplied=$true
            }
        }

        $terminalBorrowing=$Leverage*$terminalNetInvestment
        $terminalCash=$terminalNI-$terminalNetInvestment+$terminalBorrowing
        $terminalValue=$terminalCash/($Rate-$g)
        $pvTerminal=$terminalValue/$factor
        $equity=$pvExplicit+$pvTerminal+$valuationExcessLocal
        if($equity -lt 0){$equity=D '0'}
        $usd=(($equity*(D '1000000'))/$sharesRefute)/$RmbPerUsd
        $reinvestmentRate=$terminalNetInvestment/$terminalNOPAT
        $impliedReturn=if($reinvestmentRate -ne 0){$g/$reinvestmentRate}else{D '0'}

        # Independent pre-fade sensitivity. The model-stage formula applied the
        # P6 NWC ratio only to the P10-P11 revenue increment. Correctly holding
        # the P6 ratio means terminal closing NWC equals terminal revenue times
        # the P6 ratio, less the actual P10 closing NWC.
        $p6=$schedule[5]
        $pfEBITMargin=$p6.EBIT/$p6.Revenue
        $pfDARatio=$p6.DA/$p6.Revenue
        $pfCapexRatio=$p6.Capex/$p6.Revenue
        $pfNWCRatio=$p6.NWC/$p6.Revenue
        $pfEBIT=$terminalRevenue*$pfEBITMargin
        $pfPretax=$pfEBIT-$terminalInterest
        $pfTax=if($pfPretax-gt 0){$pfPretax*(D '0.23')}else{D '0'}
        $pfNCI=if($pfPretax-gt 0){$terminalRevenue*$s.NCIRatio}else{D '0'}
        $pfNI=$pfPretax-$pfTax-$pfNCI
        $pfDA=$terminalRevenue*$pfDARatio
        $pfCapex=$terminalRevenue*$pfCapexRatio
        $pfWCCorrect=($terminalRevenue*$pfNWCRatio)-$last.NWC
        $pfWCBug=($terminalRevenue-$last.Revenue)*$pfNWCRatio
        $pfNetInvCorrect=$pfCapex-$pfDA+$pfWCCorrect
        $pfNetInvBug=$pfCapex-$pfDA+$pfWCBug
        $pfCashCorrect=$pfNI-$pfNetInvCorrect+($Leverage*$pfNetInvCorrect)
        $pfCashBug=$pfNI-$pfNetInvBug+($Leverage*$pfNetInvBug)
        $pfEquityCorrect=$pvExplicit+($pfCashCorrect/($Rate-$g))/$factor+$valuationExcessLocal
        $pfEquityBug=$pvExplicit+($pfCashBug/($Rate-$g))/$factor+$valuationExcessLocal
        if($pfEquityCorrect-lt 0){$pfEquityCorrect=D '0'}
        if($pfEquityBug-lt 0){$pfEquityBug=D '0'}
        $pfUSDCorrect=(($pfEquityCorrect*(D '1000000'))/$sharesRefute)/$RmbPerUsd
        $pfUSDBug=(($pfEquityBug*(D '1000000'))/$sharesRefute)/$RmbPerUsd

        # Representative-path partition gates, recomputed from the schedules.
        $late=$schedule[6..9]
        $aiMargins=@($late|ForEach-Object{($_.CloudE+$_.AppsE)/($_.Cloud+$_.Apps)})
        $appPos=@($late|Where-Object{$_.AppsE -gt 0}).Count
        $cashCount=@($late|Where-Object{($_.PreBorrow/$_.Revenue) -ge (D '0.08') -and ($_.Capex/$_.Revenue) -ge (D '0.06')}).Count
        $aiStreak=0; for($j=0;$j -lt $aiMargins.Count-1;$j++){if($aiMargins[$j]-ge(D '0.15') -and $aiMargins[$j+1]-ge(D '0.15')){$aiStreak=1}}
        $commerceDeclineStreak=0; $cur=0; for($j=1;$j -lt $schedule.Count;$j++){if($schedule[$j].Ecom-lt$schedule[$j-1].Ecom){$cur++;if($cur-gt$commerceDeclineStreak){$commerceDeclineStreak=$cur}}else{$cur=0}}
        $o1AIShare=($last.Cloud+$last.Apps)/$last.Revenue; $o1AIStreak=$aiStreak
        $o1AppsPositive=$appPos; $o1CashCount=$cashCount; $o1CommerceDeclineStreak=$commerceDeclineStreak
        $o1Pass=($o1AIShare-ge(D '0.30') -and $aiStreak -eq 1 -and $appPos -ge 2 -and $cashCount -ge 3 -and $commerceDeclineStreak -lt 3)

        $capexTwo=$false; for($j=3;$j -le 4;$j++){if(($schedule[$j].Capex/$schedule[$j].Revenue)-le(D '0.05') -and ($schedule[$j+1].Capex/$schedule[$j+1].Revenue)-le(D '0.05')){$capexTwo=$true}}
        $commerceMajority=0; foreach($q in $schedule[6..9]){$pos=(D '0');foreach($v in @($q.EcomE,$q.CloudE,$q.AppsE,$q.OtherE)){if($v-gt 0){$pos+=$v}};if($pos-gt 0 -and ($q.EcomE/$pos)-ge(D '0.70')){$commerceMajority++}}
        $o3CapexTwo=$capexTwo; $o3CommerceMajority=$commerceMajority
        $o3Pass=($capexTwo -and $commerceMajority -ge 3)

        $expansionCount=@($schedule[0..5]|Where-Object{($_.Capex/$_.Revenue)-ge(D '0.08')}).Count
        $debtIncrease=$schedule[5].Debt-$valuationDebtLocal
        $o4ExpansionCount=$expansionCount; $o4CumPreP6=$schedule[5].CumPre; $o4DebtIncrease=$debtIncrease
        $o4Pass=($expansionCount-ge 4 -and $schedule[5].CumPre-lt 0 -and $debtIncrease-gt(D '100000'))

        $caseRows += [pscustomobject]@{
            ID=$s.ID; Probability=$s.Probability; Value=$usd; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
            Equity=$equity; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT
            TerminalEBITMargin=$terminalEBITMargin; TerminalNI=$terminalNI; TerminalNOPAT=$terminalNOPAT
            TerminalDA=$terminalDA; TerminalCapex=$terminalCapex; TerminalWC=$terminalWC
            TerminalBorrowing=$terminalBorrowing; TerminalCash=$terminalCash; TerminalNetInvestment=$terminalNetInvestment
            TerminalReinvestmentRate=$reinvestmentRate; TerminalImpliedReturn=$impliedReturn
            TerminalCapApplied=$terminalCapApplied; PreFadeCorrect=$pfUSDCorrect; PreFadeBug=$pfUSDBug
            Schedule=$schedule; O1Pass=$o1Pass; O3Pass=$o3Pass; O4Pass=$o4Pass
            O1AIShare=$o1AIShare; O1AIStreak=$o1AIStreak; O1AppsPositive=$o1AppsPositive
            O1CashCount=$o1CashCount; O1CommerceDeclineStreak=$o1CommerceDeclineStreak
            O3CapexTwo=$o3CapexTwo; O3CommerceMajority=$o3CommerceMajority
            O4ExpansionCount=$o4ExpansionCount; O4CumPreP6=$o4CumPreP6; O4DebtIncrease=$o4DebtIncrease
        }
    }

    $weighted=D '0'; foreach($x in $caseRows){$weighted += $x.Probability*$x.Value}
    [pscustomobject]@{
        Name=$Name; L=$Leverage; BridgeWC=$bridgeWC; BridgeOwnerCash=$bridgeOwnerCash
        BridgeRevenue=$bridgeRevenue; BridgeEBIT=$bridgeEBIT; BridgeInterest=$bridgeInterest
        BridgeTax=$bridgeTax; BridgeNCI=$bridgeNCI; BridgeCommonNI=$bridgeCommonNI
        BridgeDA=$bridgeDA; BridgeCapex=$bridgeCapex; BridgeNetInvestment=$bridgeNetInvestment
        BridgeBorrowing=$bridgeBorrowing
        ValuationDebt=$valuationDebtLocal; ValuationIC=$valuationICLocal; ValuationExcess=$valuationExcessLocal
        FX=$RmbPerUsd; Rate=$Rate; Results=$caseRows; Weighted=$weighted
    }
}

$cases=@()
$juneNWCRaw=D '-205071'
$juneNWCOperating=$juneNWCRaw+$fy26DividendPayableEstimate
$cases += Recompute-Case 'A-modeled' $juneICModeled $juneNWCRaw $lModeled (D '15775') (D '0') $false (D '6.6538') $false $rModeled
$cases += Recompute-Case 'B-correct-L' $juneICCorrect $juneNWCRaw $lCorrect (D '15775') (D '0') $false (D '6.6538') $false $rModeled
$latestQuarterOperatingWC=($refuteWCJun26-$refuteWCMar26)+$fy26DividendPayableEstimate
$nwcRatioCorrection=$fy26DividendPayableEstimate/(D '1075812')
$cases += Recompute-Case 'C-correct-working-capital' $juneICCorrect $juneNWCOperating $lCorrect ($latestQuarterOperatingWC*(D '4')) $nwcRatioCorrection $false (D '6.6538') $false $rModeled
$cases += Recompute-Case 'D-correct-SBC' $juneICCorrect $juneNWCOperating $lCorrect ($latestQuarterOperatingWC*(D '4')) $nwcRatioCorrection $true (D '6.6538') $false $rModeled
$cases += Recompute-Case 'E-current-FX' $juneICCorrect $juneNWCOperating $lCorrect ($latestQuarterOperatingWC*(D '4')) $nwcRatioCorrection $true (D '6.6760') $false $rModeled
$cases += Recompute-Case 'F-current-rate' $juneICCorrect $juneNWCOperating $lCorrect ($latestQuarterOperatingWC*(D '4')) $nwcRatioCorrection $true (D '6.6760') $false $rCurrent
$cases += Recompute-Case 'G-terminal-moat-cap' $juneICCorrect $juneNWCOperating $lCorrect ($latestQuarterOperatingWC*(D '4')) $nwcRatioCorrection $true (D '6.6760') $true $rCurrent

"Known test: 12.5 * 0.08 = $refuteKnown"
"TTM: revenue $refuteTTMRevenue; common NI $refuteTTMNI; D&A-like $refuteTTMDA; capex $refuteTTMCapex; raw/corrected WC investment $refuteTTMWCRaw/$refuteTTMWC; net borrowing $refuteTTMBorrow; corrected owner cash $refuteTTMOwner"
"Dividend-payable estimates FY2025/FY2026: $fy25DividendPayableEstimate/$fy26DividendPayableEstimate; latest-quarter corrected operating WC investment $latestQuarterOperatingWC"
"NWC ratio correction: $nwcRatioCorrection"
"June excess assets: $juneExcessAssets; June IC corrected: $juneICCorrect"
"Modeled L: $lModeled; corrected L: $lCorrect"
"FY2026 cash-settled SBC ratio already in adjusted EBITA: $fy26CashSettledSBCRatio"

foreach($c in $cases){
    "`n$($c.Name): r $($c.Rate); L $($c.L); bridge WC $($c.BridgeWC); bridge owner cash $($c.BridgeOwnerCash); valuation excess $($c.ValuationExcess); FX $($c.FX)"
    foreach($x in $c.Results){
        '{0} value {1:N6}; PV explicit {2:N3}; PV terminal {3:N3}; terminal net investment {4:N3}; implied return {5:P6}; pre-fade corrected/bugged {6:N6}/{7:N6}; gates O1/O3/O4 {8}/{9}/{10}' -f $x.ID,$x.Value,$x.PVExplicit,$x.PVTerminal,$x.TerminalNetInvestment,$x.TerminalImpliedReturn,$x.PreFadeCorrect,$x.PreFadeBug,$x.O1Pass,$x.O3Pass,$x.O4Pass
    }
    'Weighted {0:N6}' -f $c.Weighted
}

"`nSequential signed effects"
for($k=1;$k -lt $cases.Count;$k++){
    $prev=$cases[$k-1]; $cur=$cases[$k]
    "$($cur.Name) minus $($prev.Name)"
    foreach($x in $cur.Results){$p=$prev.Results|Where-Object ID -eq $x.ID; '{0} {1:+0.000000;-0.000000;0.000000}' -f $x.ID,($x.Value-$p.Value)}
    'Weighted {0:+0.000000;-0.000000;0.000000}' -f ($cur.Weighted-$prev.Weighted)
}

# Exact reproduction checks against the model-stage reported values.
$modeled=$cases[0]
$reported=@{O1=(D '216.2109');O2=(D '120.1645');O3=(D '118.6493');O4=(D '66.6669')}
foreach($x in $modeled.Results){if([math]::Abs([double]($x.Value-$reported[$x.ID]))-gt 0.001){throw "Independent recomputation failed for $($x.ID): $($x.Value)"}}
if([math]::Abs([double]($modeled.Weighted-(D '127.5122556')))-gt 0.001){throw 'Weighted reproduction failed'}

$final=$cases[-1]
$probabilitySum=(($scenarios|ForEach-Object{$_.Probability}|Measure-Object -Sum).Sum)+(D '0.02')
if([math]::Abs([double]($probabilitySum-(D '1')))-gt 1e-9){throw 'Probability sum failed'}
if(-not ($final.Results|Where-Object ID -eq 'O1').O1Pass){throw 'O1 partition test failed'}
if(-not ($final.Results|Where-Object ID -eq 'O3').O3Pass){throw 'O3 partition test failed'}
if(-not ($final.Results|Where-Object ID -eq 'O4').O4Pass){throw 'O4 partition test failed'}

$global:BabaRefuteCases=$cases
$global:BabaRefuteFinal=$final

"`nFinal bridge detail"
'Revenue {0:N3}; EBIT {1:N3}; interest {2:N3}; tax {3:N3}; NCI {4:N3}; common NI {5:N3}' -f $final.BridgeRevenue,$final.BridgeEBIT,$final.BridgeInterest,$final.BridgeTax,$final.BridgeNCI,$final.BridgeCommonNI
'D&A {0:N3}; capex {1:N3}; WC investment {2:N3}; net investment {3:N3}; net borrowing {4:N3}; owner cash {5:N3}' -f $final.BridgeDA,$final.BridgeCapex,$final.BridgeWC,$final.BridgeNetInvestment,$final.BridgeBorrowing,$final.BridgeOwnerCash
'Valuation debt {0:N3}; IC {1:N3}; excess assets {2:N3}; excess assets per ADS USD {3:N6}' -f $final.ValuationDebt,$final.ValuationIC,$final.ValuationExcess,((($final.ValuationExcess*(D '1000000'))/$sharesRefute)/$final.FX)

"`nFinal outcome detail"
foreach($x in $final.Results){
    $p1=$x.Schedule[0]; $p10=$x.Schedule[-1]
    '{0} P1 revenue {1:N3}; EBIT {2:N3}; common NI {3:N3}; D&A {4:N3}; capex {5:N3}; WC investment {6:N3}; borrowing {7:N3}; owner cash {8:N3}; closing debt {9:N3}; IC {10:N3}' -f $x.ID,$p1.Revenue,$p1.EBIT,$p1.CommonNI,$p1.DA,$p1.Capex,$p1.WCInvestment,$p1.Borrowing,$p1.OwnerCash,$p1.Debt,$p1.IC
    '{0} P10 revenue {1:N3}; EBIT {2:N3}; common NI {3:N3}; D&A {4:N3}; capex {5:N3}; WC investment {6:N3}; borrowing {7:N3}; owner cash {8:N3}; debt {9:N3}; IC {10:N3}; equity value {11:N3}' -f $x.ID,$p10.Revenue,$p10.EBIT,$p10.CommonNI,$p10.DA,$p10.Capex,$p10.WCInvestment,$p10.Borrowing,$p10.OwnerCash,$p10.Debt,$p10.IC,$x.Equity
}
"All refute recomputation checks passed."
