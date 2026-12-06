# Independent refutation calculations for the JPM model stage.
# Amounts are USD millions except per-share values; percentages are decimals.
# The model file is dot-sourced only to obtain its stated driver arrays.  All
# income, reinvestment, balance-sheet, discounting and terminal formulas below
# are independently reimplemented from those drivers.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$modelNarrative = . .\03-model-dcf.ps1

# Recheck the basic arithmetic engine before the material calculations.
$known = [decimal]10 / [decimal]4
if ($known -ne [decimal]2.5) { throw 'Decimal arithmetic test failed.' }

# Filed baseline inputs: FY2025 + 9M26 - 9M25.
$baseline = [ordered]@{
    Revenue = @([decimal]182447,[decimal]157355,[decimal]136649)
    CommonNI = @([decimal]55681,[decimal]51837,[decimal]42991)
    DA = @([decimal]8821,[decimal]7584,[decimal]6509)
    CapexProxy = @([decimal]10132,[decimal]7562.5,[decimal]7388)
    WorkingCapitalInvestmentProxy = @([decimal]244341,[decimal]271541,[decimal]340743)
    LongTermNetBorrowing = @([decimal]12661,[decimal]34021,[decimal]6402)
}

"DECIMAL TEST: 10/4={0}" -f $known
"BASELINE RECOMPUTATION"
foreach ($name in $baseline.Keys) {
    $v = $baseline[$name]
    $ttm = $v[0] + $v[1] - $v[2]
    "{0}|FY2025={1:N1}|9M26={2:N1}|9M25={3:N1}|TTM={4:N1}" -f $name,$v[0],$v[1],$v[2],$ttm
}
$baselineOwnerCash = [decimal]64527 + [decimal]9896 - [decimal]10306.5 - [decimal]175139 + [decimal]40280
"TTM mechanical owner cash={0:N1}" -f $baselineOwnerCash

# Recheck the common hurdle and probabilities with full decimal arithmetic.
$auditRate = [decimal]0.0488 + [decimal]0.0441
$auditProbability = [decimal]0
foreach ($c in $configs) { $auditProbability += $c.Probability }
"RATE|Treasury={0:P4}|ERP={1:P4}|r={2:P4}" -f ([decimal]0.0488),([decimal]0.0441),$auditRate
"PROBABILITY TOTAL={0:N10}" -f $auditProbability

# Financing-classification sensitivity. Structured notes are client-driven,
# but the filing does not establish that the proceeds are matched funding for a
# specified operating asset. The refutation therefore does not apply this
# possible reclassification. Card securitization is already outside model debt;
# FHLB advances are shown separately and likewise not reclassified.
$structuredLong = [decimal]154004
$structuredShort = [decimal]14995
$filedFhlb = [decimal]15102
$auditDebt = $openingDebt - $structuredLong - $structuredShort
$auditInvestedCapital = $auditDebt + $openingTotalEquity
$auditL = $auditDebt / $auditInvestedCapital
$auditIcPerRwa = $auditInvestedCapital / $openingRwa
"FINANCING CLASSIFICATION"
"Reported model debt={0:N1}; less client structured notes={1:N1}; corrected debt={2:N1}; FHLB not reclassified={3:N1}" -f $openingDebt,($structuredLong+$structuredShort),$auditDebt,$filedFhlb
"Corrected IC={0:N1}; L={1:P8}; IC/RWA={2:P8}; owner funding/RWA={3:P8}" -f $auditInvestedCapital,$auditL,$auditIcPerRwa,($openingTotalEquity/$openingRwa)

function Get-PreferredClaim([int]$period) {
    $claim = [decimal]1452
    if ($period -gt 1) {
        2..$period | ForEach-Object { $claim = $claim * [decimal]1.02 }
    }
    return $claim
}

function Invoke-AuditPath {
    param($Config,[decimal]$DebtBase,[bool]$CorrectPreFade)

    $ic = $DebtBase + $openingTotalEquity
    $leverage = $DebtBase / $ic
    $icPerRwa = $ic / $openingRwa
    $assetPerRwa = $openingAssets / $openingRwa

    $dep=$openingCcbDeposits; $card=$openingCardLoans; $otherCcb=$openingOtherCcbRevenue
    $wholesale=$openingWholesaleLoans; $cib=$openingCibRevenue; $aum=$openingAum
    $corp=$openingCorpRevenue; $otherLoans=$openingOtherLoans; $rwa=$openingRwa
    $debt=$DebtBase; $commonEquity=$openingCommonEquity; $tce=$openingTce
    $priorRevenue=($openingCcbRevenue+$openingCibRevenue+$openingAwmRevenue+$openingCorpRevenue)*([decimal]1-$fteAdjustmentRate)
    $priorLoans=$openingTotalLoans
    $discount=[decimal]1; $pv=[decimal]0
    $rows=@()

    for($i=0;$i-lt 10;$i++) {
        $period=$i+1
        if($Config.ResolutionYear-gt 0 -and $period-gt $Config.ResolutionYear) {
            $discount *= ([decimal]1+$auditRate)
            $rows += [pscustomobject]@{Period=$period;Revenue=[decimal]0;Expense=[decimal]0;Provision=[decimal]0;OtherLoss=[decimal]0;TaxRate=[decimal]0;CommonNI=[decimal]0;Rwa=[decimal]0;NetInvestment=[decimal]0;NetBorrowing=[decimal]0;OwnerCash=[decimal]0;DebtEnd=[decimal]0;TotalLoans=[decimal]0;DebtRate=[decimal]0;BalanceError=[decimal]0;Discount=$discount}
            continue
        }
        $dep *= ([decimal]1+$Config.DepositGrowth[$i])
        $card *= ([decimal]1+$Config.CardGrowth[$i])
        $otherCcb *= ([decimal]1+$Config.OtherCcbGrowth[$i])
        $ccb=($dep*$Config.DepositMargin[$i])+($card*$Config.CardRate[$i])+$otherCcb
        $wholesale *= ([decimal]1+$Config.WholesaleLoanGrowth[$i])
        $cib *= ([decimal]1+([decimal]0.35*$Config.WholesaleLoanGrowth[$i])+([decimal]0.65*$Config.CibActivityGrowth[$i]))
        $aum *= ([decimal]1+$Config.AumGrowth[$i])
        $awm=$aum*$Config.AwmYield[$i]
        $corp *= ([decimal]1+$Config.CorpGrowth[$i])
        $revenue=($ccb+$cib+$awm+$corp)*([decimal]1-$fteAdjustmentRate)
        $otherLoans *= ([decimal]1+$Config.OtherLoanGrowth[$i])
        $totalLoans=$card+$wholesale+$otherLoans
        $averageLoans=($priorLoans+$totalLoans)/[decimal]2
        $expense=$revenue*$Config.ExpenseRatio[$i]
        $provision=$averageLoans*$Config.ProvisionRate[$i]
        $otherLoss=$revenue*$Config.OtherLossRatio[$i]
        $pretax=$revenue-$expense-$provision-$otherLoss
        $commonNi=$pretax*([decimal]1-$Config.TaxRate[$i])-(Get-PreferredClaim $period)

        $priorRwa=$rwa
        $rwa *= ([decimal]1+$Config.RwaGrowth[$i])
        $netInvestment=($rwa-$priorRwa)*$icPerRwa
        $borrowShare=if($Config.Id-eq'O5'){if($period-eq 1){[decimal]0.25}else{[decimal]0}}else{$leverage}
        $netBorrowing=$borrowShare*$netInvestment
        $ownerCash=$commonNi-$netInvestment+$netBorrowing
        $debtEnd=$debt+$netBorrowing
        $ownerInvestment=$netInvestment-$netBorrowing
        $commonEquityEnd=$commonEquity+$ownerInvestment
        $assets=$rwa*$assetPerRwa
        $operatingLiabilities=$assets-$debtEnd-$commonEquityEnd-$openingPreferredEquity
        $balanceError=$assets-$operatingLiabilities-$debtEnd-$commonEquityEnd-$openingPreferredEquity
        $discount *= ([decimal]1+$auditRate)
        $pv += $ownerCash/$discount
        $rows += [pscustomobject]@{Period=$period;Revenue=$revenue;Expense=$expense;Provision=$provision;OtherLoss=$otherLoss;TaxRate=$Config.TaxRate[$i];CommonNI=$commonNi;Rwa=$rwa;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;DebtEnd=$debtEnd;TotalLoans=$totalLoans;DebtRate=$Config.DebtRate[$i];BalanceError=$balanceError;Discount=$discount}
        $priorRevenue=$revenue; $priorLoans=$totalLoans; $debt=$debtEnd; $commonEquity=$commonEquityEnd; $tce+=$ownerInvestment
    }

    $terminal=$null
    if($Config.ResolutionYear-eq 0) {
        $p10=$rows[9]; $g=$Config.TerminalGrowth
        $revenue11=$p10.Revenue*([decimal]1+$g)
        $loans11=$p10.TotalLoans*([decimal]1+$g)
        $averageLoans11=($p10.TotalLoans+$loans11)/[decimal]2
        $expense11=$revenue11*$Config.ExpenseRatio[9]
        $provision11=$averageLoans11*$Config.ProvisionRate[9]
        $loss11=$revenue11*$Config.OtherLossRatio[9]
        $pretax11=$revenue11-$expense11-$provision11-$loss11
        $commonNi11=$pretax11*([decimal]1-$Config.TaxRate[9])-(Get-PreferredClaim 11)
        $rwa11=$p10.Rwa*([decimal]1+$g)
        $netInvestment11=($rwa11-$p10.Rwa)*$icPerRwa
        $netBorrow11=$leverage*$netInvestment11
        $ownerCash11=$commonNi11-$netInvestment11+$netBorrow11
        $tv=$ownerCash11/($auditRate-$g)
        $pvTerminal=$tv/$p10.Discount
        $pv += $pvTerminal

        # NOPAT diagnostic: add modeled corporate-debt interest back to bank net
        # revenue, then apply tax. This is the reproducible financing-neutral
        # return measure requested by the refutation stage.
        $interest10=($p10.DebtEnd-$p10.NetBorrowing)*$p10.DebtRate
        $nopat10=($p10.Revenue+$interest10-$p10.Expense-$p10.Provision-$p10.OtherLoss)*([decimal]1-$p10.TaxRate)
        $interest11=$p10.DebtEnd*$Config.DebtRate[9]
        $nopat11=($revenue11+$interest11-$expense11-$provision11-$loss11)*([decimal]1-$Config.TaxRate[9])
        $reinvestmentRateNopat=$netInvestment11/$nopat11
        $growthRonic=$g/$reinvestmentRateNopat
        $balanceRonic=($nopat11-$nopat10)/$netInvestment11
        $terminal=[pscustomobject]@{Revenue=$revenue11;CommonNI=$commonNi11;NetInvestment=$netInvestment11;NetBorrowing=$netBorrow11;OwnerCash=$ownerCash11;PV=$pvTerminal;Nopat=$nopat11;ReinvestmentRate=$reinvestmentRateNopat;GrowthRonic=$growthRonic;BalanceRonic=$balanceRonic}
    }

    $unfloored=$pv+$excessAssets
    $value=if($unfloored-gt 0){$unfloored/$shares}else{[decimal]0}
    $maxBalanceError=[decimal]0
    foreach($row in $rows){if([math]::Abs([double]$row.BalanceError)-gt [double]$maxBalanceError){$maxBalanceError=[decimal][math]::Abs([double]$row.BalanceError)}}
    return [pscustomobject]@{Id=$Config.Id;Value=$value;Unfloored=$unfloored;Rows=$rows;Terminal=$terminal;MaxBalanceError=$maxBalanceError;L=$leverage;IcPerRwa=$icPerRwa}
}

function Invoke-PreFadeSensitivity {
    param($Config,[bool]$HoldGrowthDrivers)
    if($Config.ResolutionYear-gt 0){return [decimal]0}
    # This sensitivity independently rebuilds the whole path. Through P6 it uses
    # scheduled assumptions. From P7 onward it holds P6 ratios; when requested,
    # it also holds P6 driver-growth rates. Terminal growth remains the stated g.
    $dep=$openingCcbDeposits; $card=$openingCardLoans; $otherCcb=$openingOtherCcbRevenue
    $wholesale=$openingWholesaleLoans; $cib=$openingCibRevenue; $aum=$openingAum; $corp=$openingCorpRevenue; $otherLoans=$openingOtherLoans
    $rwa=$openingRwa; $priorLoans=$openingTotalLoans; $discount=[decimal]1; $pv=[decimal]0; $rows=@()
    for($i=0;$i-lt 10;$i++) {
        $ratioIdx=if($i-gt 5){5}else{$i}
        $driverIdx=if($HoldGrowthDrivers-and$i-gt 5){5}else{$i}
        $dep*=([decimal]1+$Config.DepositGrowth[$driverIdx]); $card*=([decimal]1+$Config.CardGrowth[$driverIdx]); $otherCcb*=([decimal]1+$Config.OtherCcbGrowth[$driverIdx])
        $ccb=($dep*$Config.DepositMargin[$ratioIdx])+($card*$Config.CardRate[$ratioIdx])+$otherCcb
        $wholesale*=([decimal]1+$Config.WholesaleLoanGrowth[$driverIdx]); $cib*=([decimal]1+([decimal]0.35*$Config.WholesaleLoanGrowth[$driverIdx])+([decimal]0.65*$Config.CibActivityGrowth[$driverIdx]))
        $aum*=([decimal]1+$Config.AumGrowth[$driverIdx]); $awm=$aum*$Config.AwmYield[$ratioIdx]; $corp*=([decimal]1+$Config.CorpGrowth[$driverIdx])
        $revenue=($ccb+$cib+$awm+$corp)*([decimal]1-$fteAdjustmentRate)
        $otherLoans*=([decimal]1+$Config.OtherLoanGrowth[$driverIdx]); $loans=$card+$wholesale+$otherLoans; $avgLoans=($priorLoans+$loans)/[decimal]2
        $pretax=$revenue-($revenue*$Config.ExpenseRatio[$ratioIdx])-($avgLoans*$Config.ProvisionRate[$ratioIdx])-($revenue*$Config.OtherLossRatio[$ratioIdx])
        $ni=$pretax*([decimal]1-$Config.TaxRate[$ratioIdx])-(Get-PreferredClaim ($i+1))
        $priorRwa=$rwa; $rwa*=([decimal]1+$Config.RwaGrowth[$driverIdx]); $ownerInvestment=($rwa-$priorRwa)*($openingTotalEquity/$openingRwa)
        $ocf=$ni-$ownerInvestment; $discount*=([decimal]1+$auditRate); $pv+=$ocf/$discount
        $rows += [pscustomobject]@{Revenue=$revenue;Loans=$loans;Rwa=$rwa;Discount=$discount}
        $priorLoans=$loans
    }
    $p10=$rows[9];$g=$Config.TerminalGrowth;$rev11=$p10.Revenue*([decimal]1+$g);$loans11=$p10.Loans*([decimal]1+$g);$avg11=($p10.Loans+$loans11)/[decimal]2
    $pretax11=$rev11-($rev11*$Config.ExpenseRatio[5])-($avg11*$Config.ProvisionRate[5])-($rev11*$Config.OtherLossRatio[5])
    $ni11=$pretax11*([decimal]1-$Config.TaxRate[5])-(Get-PreferredClaim 11)
    $rwa11=$p10.Rwa*([decimal]1+$g);$ownerInvestment11=($rwa11-$p10.Rwa)*($openingTotalEquity/$openingRwa);$ocf11=$ni11-$ownerInvestment11
    $pv+=($ocf11/($auditRate-$g))/$p10.Discount
    if($pv-lt 0){return [decimal]0};return $pv/$shares
}

$modeled = @{}
foreach($result in $results){$modeled[$result.Config.Id]=$result.PerShare}
$originalAudit=@();$correctedAudit=@()
foreach($c in $configs){
    $originalAudit += Invoke-AuditPath $c $openingDebt $false
    $correctedAudit += Invoke-AuditPath $c $auditDebt $true
}

"INDEPENDENT RECOMPUTATION"
foreach($a in $originalAudit){
    "{0}|modeled={1:N8}|recomputed={2:N8}|difference={3:N8}|unfloored={4:N1}|max balance error={5:N8}" -f $a.Id,$modeled[$a.Id],$a.Value,($a.Value-$modeled[$a.Id]),$a.Unfloored,$a.MaxBalanceError
}

"UNAPPLIED STRUCTURED-NOTE CLASSIFICATION SENSITIVITY"
foreach($a in $correctedAudit){
    "{0}|value={1:N8}|unfloored={2:N1}|difference vs modeled={3:N8}" -f $a.Id,$a.Value,$a.Unfloored,($a.Value-$modeled[$a.Id])
}

"NOPAT TERMINAL DIAGNOSTICS (corrected debt classification)"
foreach($a in $correctedAudit){if($null-ne$a.Terminal){"{0}|NOPAT={1:N1}|net investment={2:N1}|reinvestment rate={3:P4}|g/rate RONIC={4:P4}|delta-NOPAT RONIC={5:P4}" -f $a.Id,$a.Terminal.Nopat,$a.Terminal.NetInvestment,$a.Terminal.ReinvestmentRate,$a.Terminal.GrowthRonic,$a.Terminal.BalanceRonic}}
"NOPAT TERMINAL DIAGNOSTICS (original debt classification, isolates formula correction)"
foreach($a in $originalAudit){if($null-ne$a.Terminal){"{0}|NOPAT={1:N1}|net investment={2:N1}|reinvestment rate={3:P4}|g/rate RONIC={4:P4}|delta-NOPAT RONIC={5:P4}" -f $a.Id,$a.Terminal.Nopat,$a.Terminal.NetInvestment,$a.Terminal.ReinvestmentRate,$a.Terminal.GrowthRonic,$a.Terminal.BalanceRonic}}

"PRE-FADE SENSITIVITY RECOMPUTATION"
$weightedReportedFade=[decimal]0;$weightedCorrectFade=[decimal]0
foreach($c in $configs){
    $heldRatios=Invoke-PreFadeSensitivity $c $false
    $heldGrowthAndRatios=Invoke-PreFadeSensitivity $c $true
    $reported=($results|Where-Object{$_.Config.Id-eq$c.Id}).PreFadePerShare
    $weightedReportedFade += $c.Probability*$reported
    $weightedCorrectFade += $c.Probability*$heldGrowthAndRatios
    "{0}|reported={1:N8}|P6 ratios incl provision rate={2:N8}|P6 growth and ratios={3:N8}" -f $c.Id,$reported,$heldRatios,$heldGrowthAndRatios
}
"PRE-FADE WEIGHTED|reported={0:N8}|corrected={1:N8}|change={2:N8}" -f $weightedReportedFade,$weightedCorrectFade,($weightedCorrectFade-$weightedReportedFade)

$weightedModeled=[decimal]0;$weightedRecomputed=[decimal]0;$weightedCorrected=[decimal]0
foreach($c in $configs){
    $weightedModeled += $c.Probability*$modeled[$c.Id]
    $weightedRecomputed += $c.Probability*(($originalAudit|Where-Object{$_.Id-eq$c.Id}).Value)
    $weightedCorrected += $c.Probability*(($correctedAudit|Where-Object{$_.Id-eq$c.Id}).Value)
}
"WEIGHTED|modeled={0:N8}|recomputed={1:N8}|corrected classification={2:N8}" -f $weightedModeled,$weightedRecomputed,$weightedCorrected

# O5 financing correction: the prior model had a judgmental 25% P1 lender
# share despite no cited lender evidence. Setting it to zero removes the P1
# borrowing receipt; later periods were already zero. The common-equity floor
# still binds.
$o5Audit=$originalAudit|Where-Object{$_.Id-eq'O5'}
$o5P1=$o5Audit.Rows[0]
$o5NoP1BorrowUnfloored=$o5Audit.Unfloored-($o5P1.NetBorrowing/$o5P1.Discount)
$o5NoP1BorrowValue=if($o5NoP1BorrowUnfloored-gt 0){$o5NoP1BorrowUnfloored/$shares}else{[decimal]0}
"O5 ZERO-BORROW CORRECTION|P1 borrowing removed={0:N1}|PV removed={1:N1}|unfloored before={2:N1}|unfloored after={3:N1}|reported value={4:N2}" -f $o5P1.NetBorrowing,($o5P1.NetBorrowing/$o5P1.Discount),$o5Audit.Unfloored,$o5NoP1BorrowUnfloored,$o5NoP1BorrowValue
