# LPL Financial Holdings Inc. (LPLA) refute-stage independent recomputation.
# Units are USD millions except per-share amounts, percentages, bps, dates and shares.

$ErrorActionPreference = 'Stop'

# Known-value decimal test required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

function D([string]$x) { [decimal]$x }
function P([decimal]$x) { $x / [decimal]100 }
function A([string]$x) { @($x.Split(',') | ForEach-Object { [decimal]$_.Trim() }) }
function R2([decimal]$x) { [math]::Round($x, 2) }

# Filing inputs used to re-derive the TTM baseline: FY2025 + 9M2026 - 9M2025.
$ttmInputs = [ordered]@{
    Revenue       = A '16989.479,15469.087,12057.009'
    NetIncome     = A '863.024,1092.226,562.305'
    DandA          = A '630.012,543.803,442.639'
    Capex          = A '570.376,594.897,398.695'
    WorkingCapital = A '846.340,447.595,1031.270'
    Sbc            = A '79.362,68.693,58.979'
    LoanCash       = A '1751.748,761.403,1565.992'
    LoanAmort      = A '430.787,435.975,295.429'
    NetBorrowing   = A '1776.930,537.000,2041.930'
}

# Common model inputs, re-entered from the filings and the model report.
$valuationDate = [datetime]'2026-11-15'
$treasury10Y = D '0.0515'
$erp = D '0.0441'
$r = $treasury10Y + $erp
$g = D '0.03'
$shares = D '78.178413'
$excessAssets = D '162.759'
$debtSep30 = D '7836.000'
$equitySep30 = D '5812.318'
$investedCapitalSep30 = $debtSep30 + $equitySep30 - $excessAssets
$L = $debtSep30 / $investedCapitalSep30
$advisorLoansSep30 = D '3979.817'
$reportedAssetsSep30 = D '2564600'
$commonwealthAssetsSep30 = D '340000'
$commonwealthExpectedRetention = D '0.83'
$commonwealthExpectedLoss = $commonwealthAssetsSep30 * ([decimal]1-$commonwealthExpectedRetention)

$stubDays = D '46'
$stubYear = D '365'
$stubGrossProfit = D '6647.600'
$stubNetInvestment = $stubGrossProfit * (D '0.13') * $stubDays / $stubYear
$openingInvestedCapital = $investedCapitalSep30 + $stubNetInvestment
$openingDebt = $debtSep30 + $L*$stubNetInvestment
$openingAdvisorLoans = $advisorLoansSep30 + $stubGrossProfit*(D '0.06')*$stubDays/$stubYear
$stubNna = D '0.045'; $stubMarket = D '0.03'
$stubAssetFactor = [decimal]1 + ($stubNna+$stubMarket)*$stubDays/$stubYear
$modeledOpeningAssets = $reportedAssetsSep30*$stubAssetFactor
# The model's retained-outcome language uses 83%, but its opening balance retained 100%.
# The correction removes the expected 17% loss from the 9/30 Commonwealth balance.
$correctedOpeningAssets = $modeledOpeningAssets - $commonwealthExpectedLoss

$scenarios = @(
    [ordered]@{ ID='O1'; Name='Scaled flywheel'; Prob=D '0.24';
        Nna=A '7,8,9,9,8,7,6,5,3,1.5'; Market=A '5,5,5,4.5,4,3.5,3,2.5,2,2'; Yield=A '27,27.4,27.5,27.4,27.2,26.9,26.6,26.4,26.2,26'; GpMargin=A '31.2,31.4,31.6,31.8,32,32,32,32,32,32'; EbitMargin=A '40,41,41.5,41,40,39.5,39,38.5,38,37.5'; DandA=A '12,11,10,9,8,8,8,8,8,8'; Capex=A '13,12,11,10,8,8,8.2,8.3,8.4,8.5'; Wc=A '3,3,3,3,3,2.5,2,1.8,1.4,1'; LoanCash=A '14,13,12,11,10,9,8.5,8,7.5,7'; LoanAmort=A '10,9.5,9,8,7,6.5,6,5.8,5.6,5.5'; Other=A '3,3,2.5,2.5,2,2,1.8,1.5,1.2,1'; Tax=A '26.5,26.3,26.2,26,25.8,25.7,25.6,25.5,25.5,25.5'; Interest=A '5.3,5.3,5.2,5.2,5.1,5.1,5.1,5.1,5.1,5.1' },
    [ordered]@{ ID='O2'; Name='Competitive balance'; Prob=D '0.45';
        Nna=A '5,5.5,5.5,5,4.5,4,3.5,3,2,1'; Market=A '5,5,5,4.5,4,3.5,3,2.5,2,2'; Yield=A '26.2,26.4,26.5,26.4,26.2,26,25.8,25.6,25.4,25.2'; GpMargin=A '31,31.1,31.2,31.3,31.4,31.5,31.5,31.5,31.5,31.5'; EbitMargin=A '38.5,39,39,38.5,38,37.8,37.5,37,36.5,36'; DandA=A '12,11,10,9.5,9,9,8.8,8.5,8.3,8'; Capex=A '13,12,11,10,9,9,9,9,8.8,8.5'; Wc=A '3,3,3,3,3,2.5,2,1.8,1.4,1'; LoanCash=A '15,15,14,13.5,13,12,11,10,9,8'; LoanAmort=A '9.5,9,8.5,8,8,7.8,7.5,7.2,6.8,6.5'; Other=A '3,3,3,3,3,2.8,2.5,2,1.5,1'; Tax=A '26.5,26.3,26.2,26,25.8,25.7,25.6,25.5,25.5,25.5'; Interest=A '5.4,5.4,5.3,5.3,5.2,5.2,5.2,5.2,5.2,5.2' },
    [ordered]@{ ID='O3'; Name='Recruiting treadmill'; Prob=D '0.22';
        Nna=A '5,5,5,5,5,4.5,4,3.5,2,1'; Market=A '5,5,5,4.5,4,3.5,3,2.5,2,2'; Yield=A '25.7,25.5,25.3,25.1,24.9,24.8,24.7,24.6,24.5,24.4'; GpMargin=A '30.5,30.4,30.3,30.2,30.1,30,30,30,30,30'; EbitMargin=A '36.5,36,35.5,35,34.5,34,34,33.5,33,32.5'; DandA=A '12,11,10.5,10,10,9.8,9.5,9,8.5,8'; Capex=A '13,12,11,10,9,9,9,9,8.8,8.5'; Wc=A '3,3,3,3,3,2.5,2,1.8,1.4,1'; LoanCash=A '19,20,20,19,19,18,17,15,13.5,12'; LoanAmort=A '9,9.5,10,10,9,9,9,9,9.2,9.5'; Other=A '3,3,3,3,3,3,2.5,2,1.5,1'; Tax=A '26.5,26.3,26.2,26,25.8,25.7,25.6,25.5,25.5,25.5'; Interest=A '5.7,5.8,5.8,5.9,5.9,5.9,5.9,5.9,5.9,5.9' },
    [ordered]@{ ID='O4'; Name='Service fracture'; Prob=D '0.07';
        Nna=A '-5,-4,-2,0,1,2,2,2,1.5,1'; Market=A '3,3,3,3,3,2.5,2.5,2,2,2'; Yield=A '23.5,22.5,22.5,23,23.5,24,24.2,24.3,24.4,24.5'; GpMargin=A '29.5,28,28,28.5,29,29.5,29.7,29.8,29.9,30'; EbitMargin=A '28,18,15,18,22,25,27,29,30,31'; DandA=A '13.5,12,11,10,9,8.5,8,8,8,8'; Capex=A '10,8,7,7,7,7.5,8,8.3,8.4,8.5'; Wc=A '0,-1,-1,0,1,1,1,1,1,1'; LoanCash=A '6,4,3,4,6,7,7,7,7,7'; LoanAmort=A '10,9,8,7,7,6.5,6,5.8,5.6,5.5'; Other=A '20,18,14,12,10,8,6,4,2,1'; Tax=A '26.5,26.3,26.2,26,25.8,25.7,25.6,25.5,25.5,25.5'; Interest=A '6.3,6.8,7,6.8,6.5,6.3,6.1,6,5.9,5.9' }
)

function Discount([int]$t, [decimal]$rate) {
    $f=[decimal]1
    1..$t | ForEach-Object { $f=$f*([decimal]1+$rate) }
    [decimal]1/$f
}

function V($s, [string]$field, [int]$i, [bool]$preFade) {
    if ($preFade -and $i -ge 5) { [decimal]$s[$field][4] } else { [decimal]$s[$field][$i] }
}

function Run-GoingConcern($s, [decimal]$openingAssets, [bool]$preFade, [bool]$forceHurdleTerminal) {
    $assets=$openingAssets; $debt=$openingDebt; $ic=$openingInvestedCapital
    $pv=[decimal]0; $maxBalanceError=[decimal]0; $rows=@()
    for($i=0;$i -lt 10;$i++) {
        $growth=P ((V $s 'Nna' $i $preFade)+(V $s 'Market' $i $preFade))
        $gpMargin=P (V $s 'GpMargin' $i $preFade); $ebitMargin=P (V $s 'EbitMargin' $i $preFade)
        $interestRate=P (V $s 'Interest' $i $preFade); $taxRate=P (V $s 'Tax' $i $preFade)
        $dandaRatio=P (V $s 'DandA' $i $preFade); $capexRatio=P (V $s 'Capex' $i $preFade)
        $wcRatio=P (V $s 'Wc' $i $preFade); $loanCashRatio=P (V $s 'LoanCash' $i $preFade)
        $loanAmortRatio=P (V $s 'LoanAmort' $i $preFade); $otherRatio=P (V $s 'Other' $i $preFade)
        $endAssets=$assets*([decimal]1+$growth)
        $averageAssets=($assets+$endAssets)/[decimal]2
        $gp=$averageAssets*(V $s 'Yield' $i $preFade)/[decimal]10000
        $revenue=$gp/$gpMargin
        $ebit=$gp*$ebitMargin
        $interest=$debt*$interestRate
        $pretax=$ebit-$interest
        $tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0}
        $ni=$pretax-$tax
        $danda=$gp*$dandaRatio; $capex=$gp*$capexRatio
        $wc=$gp*$wcRatio; $loanCash=$gp*$loanCashRatio
        $loanAmort=$gp*$loanAmortRatio; $other=$gp*$otherRatio
        $netInvestment=$capex-$danda+$wc+$loanCash-$loanAmort+$other
        $borrowing=$L*$netInvestment
        $ownerCash=$ni+$danda-$capex-$wc-$loanCash+$loanAmort-$other+$borrowing
        $endDebt=$debt+$borrowing; $endIc=$ic+$netInvestment
        # Equity roll-forward must equal retained owner earnings under the financing rule.
        $balanceError=($endIc-$endDebt)-(($ic-$debt)+$ni-$ownerCash)
        if([math]::Abs([double]$balanceError) -gt [double]$maxBalanceError){$maxBalanceError=[decimal][math]::Abs([double]$balanceError)}
        $df=Discount ($i+1) $r; $pv+=$ownerCash*$df
        $rows += [pscustomobject]@{Period=$i+1;Assets=$endAssets;Revenue=$revenue;GP=$gp;EBIT=$ebit;Interest=$interest;NI=$ni;DandA=$danda;Capex=$capex;WC=$wc;LoanCash=$loanCash;LoanAmort=$loanAmort;Other=$other;NetInvestment=$netInvestment;Borrowing=$borrowing;OwnerCash=$ownerCash;Debt=$endDebt;IC=$endIc}
        $assets=$endAssets; $debt=$endDebt; $ic=$endIc
    }
    $last=$rows[-1]; $taxRate=P (V $s 'Tax' 9 $preFade); $interestRate=P (V $s 'Interest' 9 $preFade)
    $terminalGpMargin=P (V $s 'GpMargin' 9 $preFade); $terminalEbitMargin=P (V $s 'EbitMargin' 9 $preFade)
    $tRevenue=$last.Revenue*([decimal]1+$g); $tGp=$tRevenue*$terminalGpMargin
    $tEbit=$tGp*$terminalEbitMargin
    if($forceHurdleTerminal){$tEbit=$last.IC*$r/([decimal]1-$taxRate)}
    $tInterest=$last.Debt*$interestRate; $tPretax=$tEbit-$tInterest
    $tTax=if($tPretax -gt 0){$tPretax*$taxRate}else{[decimal]0}; $tNi=$tPretax-$tTax
    $tDandA=$tGp*($last.DandA/$last.GP); $tCapex=$tGp*($last.Capex/$last.GP); $tWc=$tGp*($last.WC/$last.GP)
    $tLoanCash=$tGp*($last.LoanCash/$last.GP); $tLoanAmort=$tGp*($last.LoanAmort/$last.GP)
    $tNetInvestment=$last.IC*$g
    $tOther=$tNetInvestment-($tCapex-$tDandA+$tWc+$tLoanCash-$tLoanAmort)
    $tBorrowing=$L*$tNetInvestment
    $tOwnerCash=$tNi+$tDandA-$tCapex-$tWc-$tLoanCash+$tLoanAmort-$tOther+$tBorrowing
    $tv=$tOwnerCash/($r-$g); $pvTv=$tv*(Discount 10 $r); $equity=$pv+$pvTv+$excessAssets
    [pscustomobject]@{Rows=$rows;PVExplicit=$pv;TerminalGP=$tGp;TerminalEBIT=$tEbit;TerminalNI=$tNi;TerminalNetInvestment=$tNetInvestment;TerminalOwnerCash=$tOwnerCash;TV=$tv;PVTV=$pvTv;Equity=$equity;PerShare=$equity/$shares;MaxBalanceError=$maxBalanceError;TerminalReturn=($tEbit*([decimal]1-$taxRate)/$last.IC)}
}

function Run-FundingBreak([decimal]$openingAssets) {
    $assets=$openingAssets; $debt=$openingDebt; $pv=[decimal]0; $period1=$null
    $nna=A '-12,-20'; $market=A '-10,-10'; $yield=A '20,16'; $gpMargin=A '28,25'; $ebitMargin=A '5,-10'; $interestRate=A '8,12';
    $dandaRatio=A '17.6,14'; $capexRatio=A '8,4'; $wcRatio=A '-3,-5'; $loanCashRatio=A '2,0'; $loanAmortRatio=A '8,10'; $otherRatio=A '20,25'
    for($i=0;$i -lt 2;$i++){
        $growth=P ($nna[$i]+$market[$i]); $endAssets=$assets*([decimal]1+$growth); $gp=(($assets+$endAssets)/2)*$yield[$i]/10000
        $ebit=$gp*(P $ebitMargin[$i]); $interest=$debt*(P $interestRate[$i]); $ni=$ebit-$interest
        $danda=$gp*(P $dandaRatio[$i]); $capex=$gp*(P $capexRatio[$i]); $wc=$gp*(P $wcRatio[$i]); $loanCash=$gp*(P $loanCashRatio[$i]); $loanAmort=$gp*(P $loanAmortRatio[$i]); $other=$gp*(P $otherRatio[$i])
        $ownerCash=$ni+$danda-$capex-$wc-$loanCash+$loanAmort-$other
        if($i -eq 0){$period1=[pscustomobject]@{Revenue=$gp/(P $gpMargin[$i]);GP=$gp;EBIT=$ebit;Interest=$interest;NI=$ni;DandA=$danda;Capex=$capex;OwnerCash=$ownerCash}}
        $pv+=$ownerCash*(Discount ($i+1) $r); $assets=$endAssets
    }
    $unfloored=$pv+$excessAssets
    [pscustomobject]@{Unfloored=$unfloored/$shares;PerShare=[decimal]0;Period1=$period1}
}

$probabilitySum=($scenarios | ForEach-Object {$_.Prob} | Measure-Object -Sum).Sum + (D '0.02')
if([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001){throw "Probability sum is $probabilitySum"}

$results=@(); $weightedModeled=[decimal]0; $weightedCorrected=[decimal]0; $weightedHurdle=[decimal]0; $weightedPreFade=[decimal]0
foreach($s in $scenarios){
    $modeled=Run-GoingConcern $s $modeledOpeningAssets $false $false
    $corrected=Run-GoingConcern $s $correctedOpeningAssets $false $false
    $hurdle=Run-GoingConcern $s $correctedOpeningAssets $false $true
    $preFade=Run-GoingConcern $s $correctedOpeningAssets $true $false
    if($modeled.MaxBalanceError -gt (D '0.0000001') -or $corrected.MaxBalanceError -gt (D '0.0000001')){throw "Balance sheet failed for $($s.ID)"}
    $results += [pscustomobject]@{Scenario=$s;Modeled=$modeled;Corrected=$corrected;Hurdle=$hurdle;PreFade=$preFade}
    $weightedModeled+=$s.Prob*$modeled.PerShare; $weightedCorrected+=$s.Prob*$corrected.PerShare; $weightedHurdle+=$s.Prob*$hurdle.PerShare; $weightedPreFade+=$s.Prob*$preFade.PerShare
}
$o5Modeled=Run-FundingBreak $modeledOpeningAssets; $o5Corrected=Run-FundingBreak $correctedOpeningAssets

"Known decimal test: 2 + 3 = $known"
"Valuation date: $($valuationDate.ToString('yyyy-MM-dd'))"
"Rate: $treasury10Y + $erp = $r"
"Invested capital: $investedCapitalSep30; L: $L; probability sum: $probabilitySum"
"TTM RECOMPUTATION"
foreach($key in $ttmInputs.Keys){$v=$ttmInputs[$key]; "$key = $($v[0]) + $($v[1]) - $($v[2]) = $($v[0]+$v[1]-$v[2])"}
$ttmOwnerCashBeforeAcquisitions = (D '1392.945') + (D '731.176') - (D '766.578') - (D '262.665') - (D '947.159') + (D '571.333') + (D '272.000')
$ttmOwnerCashAfterAcquisitions = $ttmOwnerCashBeforeAcquisitions - (D '393.810')
"TTM owner cash before acquisition cash=$ttmOwnerCashBeforeAcquisitions; after acquisition cash=$ttmOwnerCashAfterAcquisitions"
"Opening assets modeled=$modeledOpeningAssets; expected Commonwealth loss=$commonwealthExpectedLoss; corrected=$correctedOpeningAssets"
"SCENARIO RECOMPUTATION"
foreach($x in $results){
    $p1=$x.Corrected.Rows[0]
    "$($x.Scenario.ID): modeled=$([math]::Round([double]$x.Modeled.PerShare,6)); corrected=$([math]::Round([double]$x.Corrected.PerShare,6)); effect=$([math]::Round([double]($x.Corrected.PerShare-$x.Modeled.PerShare),6)); hurdle-terminal=$([math]::Round([double]$x.Hurdle.PerShare,6)); hurdle-effect=$([math]::Round([double]($x.Hurdle.PerShare-$x.Corrected.PerShare),6)); prefade=$([math]::Round([double]$x.PreFade.PerShare,6)); terminal-return=$([math]::Round([double](100*$x.Corrected.TerminalReturn),4))%; max-balance-error=$($x.Corrected.MaxBalanceError)"
    "  P1 revenue=$([math]::Round([double]$p1.Revenue,2)); GP=$([math]::Round([double]$p1.GP,2)); pretax-margin-on-GP=$([math]::Round([double](100*($p1.EBIT-$p1.Interest)/$p1.GP),2))%; capex=$([math]::Round([double]$p1.Capex,2)); D&A=$([math]::Round([double]$p1.DandA,2)); owner-cash=$([math]::Round([double]$p1.OwnerCash,2))"
}
"O5: modeled=0.00; corrected=0.00; modeled-unfloored=$([math]::Round([double]$o5Modeled.Unfloored,2)); corrected-unfloored=$([math]::Round([double]$o5Corrected.Unfloored,2))"
"  O5 corrected P1 revenue=$([math]::Round([double]$o5Corrected.Period1.Revenue,2)); GP=$([math]::Round([double]$o5Corrected.Period1.GP,2)); pretax-margin-on-GP=$([math]::Round([double](100*($o5Corrected.Period1.EBIT-$o5Corrected.Period1.Interest)/$o5Corrected.Period1.GP),2))%; capex=$([math]::Round([double]$o5Corrected.Period1.Capex,2)); D&A=$([math]::Round([double]$o5Corrected.Period1.DandA,2)); owner-cash=$([math]::Round([double]$o5Corrected.Period1.OwnerCash,2))"
"Weighted modeled=$([math]::Round([double]$weightedModeled,6)); corrected=$([math]::Round([double]$weightedCorrected,6)); retention effect=$([math]::Round([double]($weightedCorrected-$weightedModeled),6)); hurdle-terminal=$([math]::Round([double]$weightedHurdle,6)); hurdle effect=$([math]::Round([double]($weightedHurdle-$weightedCorrected),6)); prefade=$([math]::Round([double]$weightedPreFade,6))"
