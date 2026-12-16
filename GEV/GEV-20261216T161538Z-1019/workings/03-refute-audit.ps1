param([switch]$Export)
$ErrorActionPreference='Stop'
. "$PSScriptRoot/02-model-inputs.ps1"

function Entry($vector,[string]$field,[int]$i,[decimal]$fallback=0) {
    if ($vector.ContainsKey($field)) { return [decimal]$vector[$field][$i] }
    return $fallback
}
function Positive([decimal]$n) { if ($n -gt 0) { return $n }; return [decimal]0 }
function Price([decimal]$x) { [decimal]::Round($x,2,[MidpointRounding]::AwayFromZero) }
function Factor([decimal]$rate,[int]$years) {
    $factor=[decimal]1
    for($y=1;$y -le $years;$y++){ $factor*=1+$rate }
    return 1/$factor
}
if (121*(Factor 0.10 2) -ne 100) { throw 'Known discount calculation failed.' }

# Independently entered from the filed 3Q26 income, cash-flow, EPS and balance-sheet
# tables and the Oct. 28 earnings release. Rounded input amounts are as disclosed.
$dated = @{
    TotalCash=[decimal]16.764; RequiredCash=[decimal]6.5; Restricted=[decimal]0.4; Equity=[decimal]12.538
    Debt=[decimal]2.826; Pension=[decimal]1.05; Minority=[decimal]1.156
    CurrentAR=[decimal]11.587; Inventory=[decimal]13.045; Contracts=[decimal]9.791; Advances=[decimal]45.747
    AP=[decimal]10.786; PPE=[decimal]7.820; Intangible=[decimal]4.343; Goodwill=[decimal]9.609
    NineMonthSales=[decimal]33.084; NineMonthFCF=[decimal]15.307; FY26Sales=[decimal]47; FY26FCF=[decimal]16.5
    AShares=[decimal]264.677066; BuybackShares=[decimal]1.4; Dilution=[decimal]3; BuybackCash=[decimal]1.3; NovemberDividend=[decimal]0.50
    RateTreasury=[decimal]0.0484; RatePremium=[decimal]0.0462
}
$r=$dated.RateTreasury+$dated.RatePremium
$g=$constants.Growth
$shareCount=$dated.AShares-$dated.BuybackShares+$dated.Dilution
$sep30=Get-Date '2026-09-30'
$dec16=Get-Date '2026-12-16'
$dec31=Get-Date '2026-12-31'
$fractionPast=[decimal]($dec16-$sep30).Days/($dec31-$sep30).Days
$fractionStub=[decimal]($dec31-$dec16).Days/($dec31-$sep30).Days
$fractionFY27=[decimal]350/365
$stubRestFCF=$dated.FY26FCF-$dated.NineMonthFCF
$cashOnDate=$dated.TotalCash+$stubRestFCF*$fractionPast-$dated.BuybackCash-($dated.AShares-$dated.BuybackShares)*$dated.NovemberDividend/1000
$excessSep=$dated.TotalCash-$dated.RequiredCash-$dated.Restricted
$netCashBridge=$cashOnDate-$dated.RequiredCash-$dated.Restricted-$dated.Pension
$L=$dated.Debt/($dated.Equity+$dated.Debt+$dated.Pension-$excessSep)
$q4Normalized=($stub.PowerEbitda+$stub.GridEbitda+$stub.WindEbitda-[decimal]0.14-$stub.DA-$dated.Debt*$constants.ExistingRate/4)*(1-$constants.Tax)-$stub.NCI
$stubUnwind=($q4Normalized+$stub.DA-$stub.Capex-$stub.Other-$stubRestFCF)*$fractionPast
$startReceivable=$dated.CurrentAR+$stub.AR*$fractionPast
$startInventory=$dated.Inventory+$stub.Inventory*$fractionPast
$startContract=$dated.Contracts+$stub.ContractAsset*$fractionPast
$startPayable=$dated.AP+$stub.AP*$fractionPast
$startAdvance=$dated.Advances+($stub.AR+$stub.Inventory+$stub.ContractAsset-$stub.AP)*$fractionPast-$stubUnwind
$startTax=$constants.OpeningTaxTimingAsset
$startCash=$dated.RequiredCash+$dated.Restricted
$startWC=$startReceivable+$startInventory+$startContract-$startPayable-$startAdvance+$startTax+$startCash
$startPPE=$dated.PPE+($stub.Capex-[decimal]0.55*$stub.DA)*$fractionPast
$startIntangible=$dated.Intangible-[decimal]0.45*$stub.DA*$fractionPast
$sepWC=$dated.CurrentAR+$dated.Inventory+$dated.Contracts-$dated.AP-$dated.Advances
$startOther=$dated.Equity+$dated.Pension+$dated.Debt-$dated.TotalCash-$dated.PPE-$dated.Intangible-$dated.Goodwill-$sepWC-$startTax+$stub.Other*$fractionPast
$startOpEquity=$startWC+$startPPE+$startIntangible+$dated.Goodwill+$startOther-$dated.Debt-$dated.Pension-$dated.Minority

# December 3 company conference, p. 2. Use the disclosed floor for the
# reduction and realized October cash per share for the unreported cash cost.
$q4ShareReduction=[decimal]0.02
$revisedShares=$dated.AShares*(1-$q4ShareReduction)+$dated.Dilution
$laterShares=$shareCount-$revisedShares
$laterCashCost=$laterShares*($dated.BuybackCash/$dated.BuybackShares)
$revisedCash=$cashOnDate-$laterCashCost
$revisedNetCashBridge=$netCashBridge-$laterCashCost

# Incremental near-term advances, carried in the operating balance sheet and
# recognized over the equipment delivery window in 3Q26 10-Q Note 9.
$p1AdvanceIncrement=[decimal]4.0
$advanceRemaining=[decimal[]]@(1,0.67,0.40,0.275,0.1375,0,0,0,0,0)

function Replay($case,[decimal]$rate,[int]$stage=0,[switch]$CashFunded,[switch]$Frozen) {
    $sharesForRun=$shareCount
    $bridgeForRun=$netCashBridge
    if ($stage -ge 4) {
        $sharesForRun=$revisedShares
        $bridgeForRun=$revisedNetCashBridge
    }
    if ($case.ID -eq 'G') {
        $proceeds=[decimal]11+$dated.CurrentAR*[decimal]0.70+$dated.Inventory*[decimal]0.45+$dated.Contracts*[decimal]0.40+$dated.PPE*[decimal]0.55
        $claims=$dated.AP+[decimal]31.3
        $raw=($proceeds-$claims)*(Factor $rate 6)*1000/$sharesForRun
        return [pscustomobject]@{ID='G'; Name=$case.Name; Probability=$case.Probability; Value=0.00; Raw=$raw; Gross=$proceeds; Claims=$claims; Rows=@()}
    }
    $borrowFraction=$L
    if ($CashFunded) { $borrowFraction=0 }
    $plant=$startPPE; $intangible=$startIntangible; $goodwill=$dated.Goodwill; $otherAssets=$startOther
    $oldWC=$startWC; $debt=$dated.Debt; $oldDebt=$dated.Debt; $equity=$startOpEquity
    $fleet=[decimal]800; $oldTax=$startTax; $pv=[decimal]0; $history=@(); $previousSales=$dated.FY26Sales
    for($i=0;$i -lt 10;$i++) {
        $p=$i+1
        $share=[decimal]$i/9
        $gw=Entry $case GasGW $i (Entry $base GasGW $i)
        $gasPrice=(Entry $base GasPrice $i)+(Entry $case GasPriceAdd $i)
        $gasRevenue=$gw*$gasPrice
        $service=[decimal]2.28*(1+[decimal]0.028*$i)+[decimal]11.9*($fleet+$gw/2)/800*(Entry $base FleetUse $i)*(Entry $base FleetPrice $i)*(Entry $case PowerServices $i 1)
        $fleet+=$gw-8
        $otherPower=(Entry $base OtherPowerEquipment $i)+(Entry $case OtherPower $i)
        $reactor=Entry $case Nuclear $i
        $power=$gasRevenue+$service+$otherPower+$reactor
        $gridVolume=Entry $case GridScale $i 1
        $gridOwn=$gridVolume*([decimal]0.070*(Entry $base Transformer $i)*(Entry $base TransformerPrice $i)+[decimal]0.052*(Entry $base GridProjects $i)*(Entry $base ProjectPrice $i)+(Entry $base OtherGrid $i))+(Entry $case GridExtra $i)
        $trench=[decimal]0
        if (!$case.Block){$trench=Entry $base Trench $i}
        $grid=$gridOwn+$trench
        $windServices=Entry $base WindService $i
        $windUnits=(Entry $base USWindGW $i)+(Entry $base OtherWindGW $i)
        $windEquipment=$windUnits*(Entry $base WindASP $i)+[decimal]0.00095*(Entry $base Repowers $i)+(Entry $base Offshore $i)+(Entry $case WindAdd $i)
        $wind=$windEquipment+$windServices
        $segmentSales=@($power,$grid,$wind)
        $quarterSales=@($stub.Power,$stub.Grid,$stub.Wind)
        $names=@('Power','Grid','Wind')
        $operatingContribution=@(
            ($gasRevenue*((Entry $base GasCM $i)+[decimal]$case.GasCostAdd*$share)+$service*((Entry $base ServiceCM $i)+[decimal]$case.ServiceCostAdd*$share)+$otherPower*[decimal]0.22+$reactor*([decimal]0.15+[decimal]0.14*$share)),
            ($gridOwn*(Entry $base GridCM $i)+$trench*[decimal]0.483),
            ($windEquipment*(Entry $base WindCM $i)+$windServices*[decimal]0.372-(Entry $base WindProjectLoss $i))
        )
        $cost=(Entry $base Corporate $i)
        $capex=(Entry $base CentralCapex $i)
        $elimination=($power+$grid+$wind)*[decimal]0.012
        for($s=0;$s -lt 3;$s++){
            $name=$names[$s]
            $cost += $segmentSales[$s]*((Entry $base "${name}Factory" $i)+(Entry $base "${name}SGA" $i)+(Entry $base "${name}RD" $i))-$operatingContribution[$s]
            $capex += $segmentSales[$s]*((Entry $base "Capex${name}" $i)+[decimal]$case.CapexAdd*$share)
        }
        $acquisition=[decimal]0; $dealDebt=[decimal]0; $acqPlant=[decimal]0; $acqInt=[decimal]0; $breakFee=[decimal]0
        if ($p -eq 2) {
            if ($case.Block) { $breakFee=$constants.RegulatoryBreakFee }
            else {
                $acquisition=$constants.TrenchCost; $acqPlant=$constants.TrenchPPE; $acqInt=$constants.TrenchIntangible
                if (!$CashFunded) { $dealDebt=$constants.TrenchDebt }
            }
        }
        $dep=($plant+$acqPlant)*[decimal]0.105+$capex*[decimal]0.055
        $amort=Entry $base LegacyAmort $i
        if (!$case.Block -and $p -ge 2) { $amort+=[decimal]0.275 }
        if ($amort -gt ($intangible+$acqInt)) { $amort=$intangible+$acqInt }
        $da=$dep+$amort
        $earnings=-$cost-$da
        $otherInvestment=Entry $base OtherInvested $i
        if ($p -eq 1) {
            for($s=0;$s -lt 3;$s++){ $segmentSales[$s]=$segmentSales[$s]*$fractionFY27+$quarterSales[$s]*$fractionStub }
            $elimination=$elimination*$fractionFY27+$stub.Elim*$fractionStub
            $capex=$capex*$fractionFY27+$stub.Capex*$fractionStub
            $dep=$dep*$fractionFY27+$stub.DA*[decimal]0.55*$fractionStub
            $amort=$amort*$fractionFY27+$stub.DA*[decimal]0.45*$fractionStub
            $da=$dep+$amort
            $earnings=$earnings*$fractionFY27+$stub.EBIT*$fractionStub
            $otherInvestment=$otherInvestment*$fractionFY27+$stub.Other*$fractionStub
        }
        $sales=$segmentSales[0]+$segmentSales[1]+$segmentSales[2]-$elimination
        $ar=$sales*(Entry $base Receivables $i); $inv=$sales*(Entry $base Inventory $i); $contract=$sales*(Entry $base ContractAsset $i); $payable=$sales*(Entry $base Payable $i)
        $advance=$sales*((Entry $base AdvanceRatio $i)+[decimal]$case.AdvanceAdd*$share)
        if ($stage -ge 5) { $advance+=$p1AdvanceIncrement*$advanceRemaining[$i] }
        $opCash=$startCash+($sales-$dated.FY26Sales)*[decimal]0.035
        if ($Frozen -and $p -gt $case.Fade) {
            $f=$history[$case.Fade-1]
            $scalar=$sales/$f.Sales
            $capex=$f.Capex*$scalar; $da=$f.DA*$scalar; $earnings=$f.EBIT*$scalar
            $amort=$f.Amort*$scalar
            if ($amort -gt ($intangible+$acqInt)) { $amort=$intangible+$acqInt }
            $dep=$da-$amort
            $ar=$f.AR*$scalar; $inv=$f.Inventory*$scalar; $contract=$f.Contract*$scalar; $payable=$f.AP*$scalar; $advance=$f.Advance*$scalar; $opCash=$f.Cash*$scalar
        }
        $taxAsset=Positive ($startTax+($advance-$startAdvance)*$constants.AdvanceTaxTiming)
        if ($Frozen -and $p -gt $case.Fade -and $stage -ge 3) { $taxAsset=$f.TaxAsset*$scalar }
        $wc=$ar+$inv+$contract-$payable-$advance+$taxAsset+$opCash
        $investment=$capex-$da+$wc-$oldWC+$otherInvestment
        $organicDebt=$borrowFraction*$investment
        if (($organicDebt+$debt+$dealDebt) -lt 0){ $organicDebt=-$debt-$dealDebt }
        $newDebt=$organicDebt+$dealDebt

        # Stage 1 preserves the existing note maturity schedule and rate on new debt.
        if ($stage -ge 1) {
            # Use note coupons until maturity, then replace those principals at the
            # model's borrowing rate. Maturities are in February, about one sixth
            # into each December-to-December forecast period.
            $noteNotionals=[decimal[]]@(0.6,1,1)
            $couponRates=[decimal[]]@(0.04250,0.04875,0.05500)
            $remainingOld=$oldDebt
            $interest=($debt-$oldDebt+$dealDebt)*$constants.RefundingRate
            for($note=0;$note -lt 3;$note++){
                $principal=$noteNotionals[$note]
                if($principal -gt $remainingOld){$principal=$remainingOld}
                $coupon=$couponRates[$note]
                $maturityPeriod=@(5,10,30)[$note]
                if($p -eq $maturityPeriod){$coupon=($coupon+5*$constants.RefundingRate)/6}
                if($p -gt $maturityPeriod){$coupon=$constants.RefundingRate}
                $interest+=$principal*$coupon
                $remainingOld-=$principal
            }
            $originalOtherRate=($dated.Debt*$constants.ExistingRate-[decimal]0.12925)/($dated.Debt-[decimal]2.6)
            $interest+=$remainingOld*$originalOtherRate
        } else {
            $interest=$debt*$constants.ExistingRate+$dealDebt*$constants.RefundingRate
            if ($p -ge 5) { $interest=$debt*$constants.RefundingRate }
        }
        $taxable=$earnings-$interest
        $taxShield=Entry $base TaxShield $i
        $tax=Positive ($taxable*$constants.Tax-$taxShield)
        $taxWithFee=Positive (($taxable-$breakFee)*$constants.Tax-$taxShield)
        $fee=$breakFee-($tax-$taxWithFee)
        $nci=[decimal]0.040+$sales*[decimal]0.0005
        $common=$taxable-$tax-$nci
        $owner=$common-$investment-$acquisition-$fee+$newDebt
        $debt+=$newDebt
        if ($debt -lt $oldDebt){$oldDebt=$debt}
        $equity+=$common-$fee-$owner
        $plant+=$capex+$acqPlant-$dep; $intangible+=$acqInt-$amort; $goodwill+=$acquisition-$acqPlant-$acqInt; $otherAssets+=$otherInvestment
        $operatingAssets=$wc+$plant+$intangible+$goodwill+$otherAssets
        $difference=$operatingAssets-$debt-$dated.Pension-$dated.Minority-$equity
        if ([math]::Abs($difference) -gt [decimal]'0.000000001') { throw "Balance $($case.ID), $p : $difference" }
        $pv+=$owner*(Factor $rate $p)
        $history += [pscustomobject]@{
            ID=$case.ID; P=$p; FY=2026+$p; Sales=$sales; Growth=$sales/$previousSales-1
            Power=$segmentSales[0]; Grid=$segmentSales[1]; Wind=$segmentSales[2]; EBIT=$earnings; Margin=$earnings/$sales; CommonNI=$common
            Interest=$interest; CashTax=$taxWithFee+$taxAsset-$oldTax; Dep=$dep; Amort=$amort; DA=$da; Capex=$capex; WCI=$wc-$oldWC; Other=$otherInvestment+$acquisition+$fee
            Borrow=$newDebt; OwnerCF=$owner; Debt=$debt; Equity=$equity; Assets=$operatingAssets; Difference=$difference
            AR=$ar; Inventory=$inv; Contract=$contract; AP=$payable; Advance=$advance; Cash=$opCash; TaxAsset=$taxAsset; MinorityProfit=$nci
            DriverCalendarYear=2026+$p; DriverBasis=if($p -eq 1){'FY27 segment activity before December stub blend'}else{'Calendar approximation to valuation year'}
            GasGW=$gw; GasPrice=$gasPrice; Service=$service; Trench=$trench; WindGW=$windUnits; BlendedSBC=$sales*[decimal]0.0058
        }
        $oldWC=$wc; $oldTax=$taxAsset; $previousSales=$sales
    }
    $end=$history[9]
    $newReturn=$rate
    if ($case.Moat){$newReturn=$constants.MoatReturn}
    $termNopat=$end.EBIT*(1+$g)*(1-$constants.Tax)
    $termInvest=$termNopat*$g/$newReturn
    $termBorrow=$termInvest*$borrowFraction
    $interestAfterTax=$constants.RefundingRate*(1-$constants.Tax)
    $cfBeforeInterest=$termNopat-$end.MinorityProfit*(1+$g)-$termInvest+$termBorrow
    $termCF=$cfBeforeInterest-$debt*$interestAfterTax
    $terminal=$termCF/($rate-$g)
    $transition=[decimal]0
    $steadyDebt=$termBorrow/$g
    if ($stage -ge 2) {
        $transition=($steadyDebt-$debt)*$interestAfterTax/$rate
        $terminal=($cfBeforeInterest-$steadyDebt*$interestAfterTax)/($rate-$g)+$transition
    }
    if ($stage -eq 5 -and $rate -eq $r -and !$CashFunded -and !$Frozen) {
        $debtReplay=$debt
        $borrowReplay=$termBorrow
        $cashReplay=$cfBeforeInterest
        $discountReplay=[decimal]1
        $terminalReplay=[decimal]0
        for ($year=1;$year -le 450;$year++) {
            $discountReplay*=1+$rate
            $terminalReplay+=($cashReplay-$debtReplay*$interestAfterTax)/$discountReplay
            $debtReplay+=$borrowReplay
            $borrowReplay*=1+$g
            $cashReplay*=1+$g
        }
        if ([math]::Abs($terminal-$terminalReplay) -gt [decimal]'0.000000001') { throw "Terminal debt transition $($case.ID) failed the direct cash-flow check." }
    }
    $terminalPV=$terminal*(Factor $rate 10)
    $value=($pv+$terminalPV+$bridgeForRun)*1000/$sharesForRun
    return [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Raw=$value; Value=(Positive $value); Rows=$history
        PV=$pv; TerminalPV=$terminalPV; TV=$terminal; Transition=$transition; SteadyDebt=$steadyDebt; R=$newReturn
        P11NOPAT=$termNopat; P11Investment=$termInvest; P11Borrow=$termBorrow; P11CF=$termCF; P11NI=$termCF+$termInvest-$termBorrow
    }
}

$pTotal=[decimal]0
foreach($case in $cases){
    $pTotal+=$case.Probability
    if (($case.Probability -ge [decimal]0.10 -and $case.Probability%[decimal]0.05 -ne 0) -or ($case.Probability%[decimal]0.01 -ne 0)){throw 'Probability increment error.'}
}
if ([math]::Abs($pTotal-1) -gt [decimal]'0.000000001'){throw 'Probability total error.'}
$stages=@{}
foreach($stage in 0..5){
    $stages[$stage]=@(foreach($case in $cases){Replay $case $r $stage})
}
$original=Import-Csv "$PSScriptRoot/02-model-valuation.csv"
$oldRows=Import-Csv "$PSScriptRoot/02-model-periods.csv"
$originalSens=Import-Csv "$PSScriptRoot/02-model-sensitivities.csv"
$scenarioKeys=@('A','B','C','D','E','F','G')
$checks=foreach($i in 0..6){
    $start=$stages[0][$i]; $corrected=$stages[5][$i]; $case=$cases[$i]; $old=$original[$i]
    if ($start.ID -ne $old.ID -or (Price $start.Value) -ne (Price ([decimal]$old.Value))){throw "Original valuation mismatch $($start.ID)"}
    $beforeSensitivity=@((Replay $case ($r-[decimal]0.01) 0).Value,(Replay $case ($r+[decimal]0.01) 0).Value,(Replay $case $r 0 -CashFunded).Value,(Replay $case $r 0 -Frozen).Value)
    $sensRow=$originalSens[$i]
    $published=@($sensRow.Minus100,$sensRow.Plus100,$sensRow.NoNewBorrowing,$sensRow.HoldRatios)
    for($j=0;$j -lt 4;$j++) { if ((Price $beforeSensitivity[$j]) -ne (Price ([decimal]$published[$j]))){throw "Baseline sensitivity mismatch $($case.ID), $j"} }
    $gap5=$null; $gap10=$null
    if ($start.ID -ne 'G') {
        $gap5=$start.Rows[4].Sales/[decimal]$case.Research5-1
        $gap10=$start.Rows[9].Sales/[decimal]$case.Research10-1
        foreach($period in $start.Rows){
            $prior=$oldRows[($i*10)+$period.P-1]
            foreach($mapping in @(@('Sales','Revenue'),@('EBIT','EBIT'),@('CommonNI','CommonNI'),@('DA','DA'),@('Capex','Capex'),@('WCI','WCI'),@('Borrow','DebtChange'),@('OwnerCF','OCF'),@('Assets','NetOpAssets'),@('Equity','OpEquity'))){
                if ([math]::Abs([decimal]$period.($mapping[0])-[decimal]$prior.($mapping[1])) -gt [decimal]'0.000000001'){throw "Independent schedule mismatch $($case.ID) $($period.P) $($mapping[0])"}
            }
        }
    }
    [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Published=(Price ([decimal]$old.Value)); Recomputed=(Price $start.Value)
        InterestCorrection=(Price $stages[1][$i].Value); TerminalCorrection=(Price $stages[2][$i].Value); RepurchaseCorrection=(Price $stages[4][$i].Value); FairValue=(Price $corrected.Value)
        P5Gap=$gap5; P10Gap=$gap10; Raw=$corrected.Raw; ExplicitPV=$corrected.PV; TerminalPV=$corrected.TerminalPV; R=$corrected.R
        TerminalInvestment=$corrected.P11Investment; P11NOPAT=$corrected.P11NOPAT; TerminalBorrow=$corrected.P11Borrow; TerminalCF=$corrected.P11CF; P11NI=$corrected.P11NI
        TerminalDebtSteady=$corrected.SteadyDebt; TerminalTransition=$corrected.Transition
        Minus100=(Price (Replay $case ($r-[decimal]0.01) 5).Value); Plus100=(Price (Replay $case ($r+[decimal]0.01) 5).Value)
        NoBorrow=(Price (Replay $case $r 5 -CashFunded).Value); Frozen=(Price (Replay $case $r 5 -Frozen).Value); FrozenWCOnlyOld=(Price (Replay $case $r 2 -Frozen).Value); FrozenWCFixed=(Price (Replay $case $r 3 -Frozen).Value)
    }
}
function PrintedWeight($field) {
    $total=[decimal]0
    foreach($entry in $checks){$total+=$entry.Probability*[decimal]$entry.$field}
    return $total
}
$first=$stages[0][0].Rows[0]
'Rate {0:P2}; days {1}/{2}; shares {3}; cash {4:N6}; equity cash bridge {5:N6}; L {6:P6}; P1 {7:N6}; FY27 sales {8:N6}; P1 NI {9:N6}' -f $r,($dec31-$dec16).Days,($dec31-$sep30).Days,$shareCount,$cashOnDate,$netCashBridge,$L,$first.Sales,(($first.Sales-([decimal]13.916*$fractionStub))/$fractionFY27),$first.CommonNI
'Revised shares {0:N9}; total repurchased {1:N9}; estimated incremental spend {2:N6}; revised cash {3:N6}; revised equity cash bridge {4:N6}' -f $revisedShares,($dated.AShares+$dated.Dilution-$revisedShares),$laterCashCost,$revisedCash,$revisedNetCashBridge
$checks | Format-Table ID,Published,Recomputed,InterestCorrection,TerminalCorrection,RepurchaseCorrection,FairValue,Minus100,Plus100,NoBorrow,Frozen -AutoSize
'Printed weights: original {0}; interest stage {1}; terminal stage {2}; repurchase stage {3}; final {4}' -f (PrintedWeight Published),(PrintedWeight InterestCorrection),(PrintedWeight TerminalCorrection),(PrintedWeight RepurchaseCorrection),(PrintedWeight FairValue)
$jsonLines=@('[')
for($i=0;$i -lt $checks.Count;$i++){
    $entry=$checks[$i]
    $comma=','
    if($i -eq ($checks.Count-1)){$comma=''}
    $jsonLines+=('  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}{3}' -f $entry.Name,$entry.Probability,$entry.FairValue,$comma)
}
$jsonLines+=']'
$json=$jsonLines -join [Environment]::NewLine
$parsed=ConvertFrom-Json -InputObject $json
$decodedWeight=[decimal]0
for($i=0;$i -lt $parsed.Count;$i++){
    $keys=($parsed[$i].PSObject.Properties.Name -join ',')
    if($keys -ne 'name,probability,fair_value' -or $parsed[$i].name -ne $checks[$i].Name -or [decimal]$parsed[$i].probability -ne $checks[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $checks[$i].FairValue){throw 'JSON value or shape mismatch.'}
    $decodedWeight+=([decimal]$parsed[$i].probability)*([decimal]$parsed[$i].fair_value)
}
if($parsed.Count -ne 7 -or $decodedWeight -ne (PrintedWeight FairValue)){throw 'JSON probability-weighted value mismatch.'}
$json
if($Export){
    $checks | Export-Csv "$PSScriptRoot/03-refute-values.csv" -NoTypeInformation -Encoding UTF8
    $stages[5] | ForEach-Object {$_.Rows} | Export-Csv "$PSScriptRoot/03-refute-periods.csv" -NoTypeInformation -Encoding UTF8
    $json | Set-Content -LiteralPath "$PSScriptRoot/03-refute-outcomes.json" -Encoding ASCII
}
