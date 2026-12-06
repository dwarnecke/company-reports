$ErrorActionPreference = 'Stop'

# Review-stage independent recomputation. Monetary inputs are USD millions except per-share data.
# Product-driver arrays are imported from the disclosed model-stage input file; no modeled cash-flow
# rows or values are consumed.
. .\03-model-dcf.ps1 | Out-Null

[decimal]$Q_Treasury = 0.0498
[decimal]$Q_ERP = 0.0441
[decimal]$Q_Rate = $Q_Treasury + $Q_ERP
[decimal]$Q_Shares = 545.37809
[decimal]$Q_Excess = 563.679
[decimal]$Q_OpeningDebt = 2236.000
[decimal]$Q_OpeningNWC = 100.449 + 121.519 - 858.953
[decimal]$Q_OpeningCapitalAssets = 90.734 + 809.503
[decimal]$Q_Goodwill = 1597.647
[decimal]$Q_MinimumCash = 600.000
[decimal]$Q_OpeningIC = $Q_MinimumCash + $Q_OpeningCapitalAssets + $Q_Goodwill + $Q_OpeningNWC
[decimal]$Q_L = $Q_OpeningDebt / $Q_OpeningIC
[decimal]$Q_TaxRate = 0.27
[decimal[]]$Q_DebtRate = @(0.0324,0.0490,0.0575,0.0575,0.0575,0.0575,0.0575,0.0575,0.0575,0.0575)

function Q-Min([decimal]$A,[decimal]$B) { if ($A -lt $B) { return $A }; return $B }

function Q-DF([decimal]$Rate,[int]$Period) {
    [decimal]$factor = 1
    if ($Period -gt 0) { 1..$Period | ForEach-Object { $factor *= (1 + $Rate) } }
    return $factor
}

function Q-Tax([decimal]$Pretax,[decimal]$Pre2018NOL,[decimal]$Post2017NOL) {
    [decimal]$preUsed = 0
    [decimal]$postUsed = 0
    [decimal]$tax = 0
    if ($Pretax -gt 0) {
        $preUsed = Q-Min $Pre2018NOL $Pretax
        [decimal]$afterPre = $Pretax - $preUsed
        $postUsed = Q-Min $Post2017NOL ($afterPre * [decimal]0.80)
        $tax = ($Pretax - $preUsed - $postUsed) * $Q_TaxRate
    }
    return [pscustomobject]@{Tax=$tax;Pre=($Pre2018NOL-$preUsed);Post=($Post2017NOL-$postUsed)}
}

function Q-TaxOriginal([decimal]$Pretax,[decimal]$NOL) {
    [decimal]$used = 0
    [decimal]$tax = 0
    if ($Pretax -gt 0) {
        $used = Q-Min $NOL ($Pretax*[decimal]0.80)
        $tax = ($Pretax-$used)*$Q_TaxRate
    }
    return [pscustomobject]@{Tax=$tax;ClosingNOL=($NOL-$used)}
}

function Q-Simulate($Outcome,[string]$Finance='Policy',[string]$RatioMode='Faded',[string]$TaxMode='Corrected') {
    [decimal]$debt = $Q_OpeningDebt
    [decimal]$nwc = $Q_OpeningNWC
    [decimal]$capitalAssets = $Q_OpeningCapitalAssets
    [decimal]$preNOL = 600
    [decimal]$postNOL = 3700
    [decimal]$oldNOL = 4300
    [decimal]$pv = 0
    [decimal]$maxBalanceError = 0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [int]$ri = $i
        if ($RatioMode -eq 'HoldP5' -and $i -gt 4) { $ri = 4 }

        [decimal]$sports = $Outcome.SportsVolume[$i] * $Outcome.SportsNRM[$i] * 1000
        [decimal]$igaming = $Outcome.IGIndex[$i] * $Outcome.IGRevPerIndex
        [decimal]$otherRevenue = $Outcome.OtherIndex[$i] * $Outcome.OtherRevPerIndex
        [decimal]$predictions = $Outcome.PredCustomers[$i] * $Outcome.PredRevPerCustomer[$i]
        [decimal]$revenue = $sports + $igaming + $otherRevenue + $predictions
        [decimal]$adjEBITDA = $revenue * $Outcome.AdjEBITDAMargin[$ri]
        [decimal]$sbc = $revenue * $Outcome.SBCRatio[$ri]
        [decimal]$da = $revenue * $Outcome.DARatio[$ri]
        [decimal]$ebit = $adjEBITDA - $sbc - $da
        [decimal]$interest = $debt * $Q_DebtRate[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = 0
        if ($TaxMode -eq 'Original') {
            $oldTaxStep = Q-TaxOriginal $pretax $oldNOL
            $oldNOL = $oldTaxStep.ClosingNOL
            $tax = $oldTaxStep.Tax
        } else {
            $taxStep = Q-Tax $pretax $preNOL $postNOL
            $preNOL = $taxStep.Pre
            $postNOL = $taxStep.Post
            $tax = $taxStep.Tax
        }
        [decimal]$ni = $pretax - $tax
        [decimal]$capex = $revenue * $Outcome.CapexRatio[$ri]
        [decimal]$newNWC = $revenue * $Outcome.NWCRatio[$ri]
        [decimal]$wcInvestment = $newNWC - $nwc
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherReinvestRatio[$ri]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$borrowing = 0
        if ($Finance -eq 'Policy') { $borrowing = $Q_L * $netInvestment }
        [decimal]$ocf = $ni + $da - $capex - $wcInvestment - $otherReinvestment + $borrowing
        [decimal]$df = Q-DF $Q_Rate ($i+1)
        $pv += $ocf / $df

        $debt += $borrowing
        $capitalAssets += $capex + $otherReinvestment - $da
        $nwc = $newNWC
        [decimal]$ic = $Q_MinimumCash + $Q_Goodwill + $capitalAssets + $nwc
        [decimal]$cumulativeInvestment = ($capitalAssets-$Q_OpeningCapitalAssets)+($nwc-$Q_OpeningNWC)
        [decimal]$balanceError = ($ic-$Q_OpeningIC)-$cumulativeInvestment
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }

        $rows += [pscustomobject]@{
            P=($i+1); Revenue=$revenue; EBIT=$ebit; Interest=$interest; Pretax=$pretax; Tax=$tax; NI=$ni
            PreNOL=$preNOL; PostNOL=$postNOL; OldNOL=$oldNOL; DA=$da; Capex=$capex; NWC=$nwc; WC=$wcInvestment
            Other=$otherReinvestment; NetInvestment=$netInvestment; Borrow=$borrowing; OCF=$ocf; DF=$df; Debt=$debt
            SustainableOCF=($ocf-$borrowing); CoreShare=(($sports+$igaming+$otherRevenue)/$revenue)
        }
    }

    [int]$ti = 9
    if ($RatioMode -eq 'HoldP5') { $ti = 4 }
    $p10 = $rows[9]
    [decimal]$rev11 = $p10.Revenue * (1 + $Outcome.G)
    [decimal]$adj11 = $rev11 * $Outcome.AdjEBITDAMargin[$ti]
    [decimal]$sbc11 = $rev11 * $Outcome.SBCRatio[$ti]
    [decimal]$da11 = $rev11 * $Outcome.DARatio[$ti]
    [decimal]$ebit11 = $adj11 - $sbc11 - $da11
    [decimal]$interest11 = $p10.Debt * $Q_DebtRate[9]
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$terminalTax = 0
    if ($TaxMode -eq 'Original') {
        $tax11 = Q-TaxOriginal $pretax11 $p10.OldNOL
        $terminalTax = $tax11.Tax
    } else {
        $tax11 = Q-Tax $pretax11 $p10.PreNOL $p10.PostNOL
        $terminalTax = $tax11.Tax
    }
    [decimal]$ni11 = $pretax11 - $terminalTax
    [decimal]$capex11 = $rev11 * $Outcome.CapexRatio[$ti]
    [decimal]$nwc11 = $rev11 * $Outcome.NWCRatio[$ti]
    [decimal]$wc11 = $nwc11 - $p10.NWC
    [decimal]$other11 = $rev11 * $Outcome.OtherReinvestRatio[$ti]
    [decimal]$netInvestment11 = $capex11 - $da11 + $wc11 + $other11
    [decimal]$borrow11 = 0
    if ($Finance -eq 'Policy') { $borrow11 = $Q_L * $netInvestment11 }
    [decimal]$ocf11 = $ni11 + $da11 - $capex11 - $wc11 - $other11 + $borrow11
    [decimal]$tv = $ocf11 / ($Q_Rate - $Outcome.G)
    [decimal]$pvTV = $tv / (Q-DF $Q_Rate 10)
    [decimal]$unfloored = ($pv + $pvTV + $Q_Excess) / $Q_Shares
    [decimal]$value = $unfloored
    if ($value -lt 0) { $value = 0 }

    return [pscustomobject]@{
        Id=$Outcome.Id; Probability=$Outcome.Probability; Rows=$rows; PV=$pv; Value=$value; Unfloored=$unfloored
        Terminal=[pscustomobject]@{Revenue=$rev11;NI=$ni11;DA=$da11;Capex=$capex11;WC=$wc11;Other=$other11;NetInvestment=$netInvestment11;Borrow=$borrow11;OCF=$ocf11}
        MaxBalanceError=$maxBalanceError
    }
}

function Q-OldNoBorrow($Corrected,$Outcome) {
    [decimal]$pv = 0
    foreach ($row in $Corrected.Rows) { $pv += ($row.OCF-$row.Borrow)/$row.DF }
    [decimal]$term = $Corrected.Terminal.OCF-$Corrected.Terminal.Borrow
    [decimal]$value = ($pv+$term/($Q_Rate-$Outcome.G)/(Q-DF $Q_Rate 10)+$Q_Excess)/$Q_Shares
    if ($value -lt 0) { $value = 0 }
    return $value
}

function Q-OldPreFade($Corrected,$Outcome) {
    $p10 = $Corrected.Rows[9]
    [decimal]$rev11 = $p10.Revenue*(1+$Outcome.G)
    [int]$i = 4
    [decimal]$ebit = $rev11*($Outcome.AdjEBITDAMargin[$i]-$Outcome.SBCRatio[$i]-$Outcome.DARatio[$i])
    [decimal]$pretax = $ebit-$p10.Debt*$Q_DebtRate[9]
    $tax = Q-Tax $pretax $p10.PreNOL $p10.PostNOL
    [decimal]$ni = $pretax-$tax.Tax
    [decimal]$da = $rev11*$Outcome.DARatio[$i]
    [decimal]$capex = $rev11*$Outcome.CapexRatio[$i]
    [decimal]$nwc = $rev11*$Outcome.NWCRatio[$i]
    [decimal]$wc = $nwc-$p10.NWC
    [decimal]$other = $rev11*$Outcome.OtherReinvestRatio[$i]
    [decimal]$netInvestment = $capex-$da+$wc+$other
    [decimal]$ocf = $ni-$netInvestment+$Q_L*$netInvestment
    [decimal]$value = ($Corrected.PV+$ocf/($Q_Rate-$Outcome.G)/(Q-DF $Q_Rate 10)+$Q_Excess)/$Q_Shares
    if ($value -lt 0) { $value = 0 }
    return $value
}

$operatingAudit = @()
foreach ($o in $outcomes) {
    $main = Q-Simulate $o 'Policy' 'Faded'
    $originalTax = Q-Simulate $o 'Policy' 'Faded' 'Original'
    $zeroBorrowing = Q-Simulate $o 'Zero' 'Faded'
    $holdP5 = Q-Simulate $o 'Policy' 'HoldP5'
    $operatingAudit += [pscustomobject]@{
        Id=$o.Id; Probability=$o.Probability; Main=$main; OriginalTax=$originalTax; ZeroBorrowing=$zeroBorrowing; HoldP5=$holdP5
        OldNoBorrow=(Q-OldNoBorrow $main $o); OldPreFade=(Q-OldPreFade $main $o)
    }
}

# O5 is independently recomputed from the stated P1 drivers and owner-cash bridge.
[decimal]$q5Revenue1 = 60*[decimal]0.066*1000 + 100*18 + 100*[decimal]3.5 + 2*200
[decimal]$q5Adj1 = $q5Revenue1 * [decimal]-0.02
[decimal]$q5SBC1 = $q5Revenue1 * [decimal]0.055
[decimal]$q5DA1 = $q5Revenue1 * [decimal]0.045
[decimal]$q5EBIT1 = $q5Adj1-$q5SBC1-$q5DA1
[decimal]$q5Interest1 = $Q_OpeningDebt*[decimal]0.0324
[decimal]$q5NI1 = $q5EBIT1-$q5Interest1
[decimal]$q5Capex1 = $q5Revenue1*[decimal]0.030
[decimal]$q5NWC1 = $q5Revenue1*[decimal]-0.050
[decimal]$q5WC1 = $q5NWC1-$Q_OpeningNWC
[decimal]$q5Other1 = $q5Revenue1*[decimal]0.010
[decimal]$q5NetInvestment1 = $q5Capex1-$q5DA1+$q5WC1+$q5Other1
[decimal]$q5Borrow1 = $Q_L*$q5NetInvestment1
[decimal]$q5OCF1 = $q5NI1+$q5DA1-$q5Capex1-$q5WC1-$q5Other1+$q5Borrow1
[decimal]$q5Stub = 126/[decimal]366
[decimal]$q5OCF2 = ($q5NI1+$q5DA1-$q5Capex1-$q5WC1-$q5Other1)*$q5Stub
[decimal]$q5EventYears = 1+$q5Stub
[decimal]$q5EventDF = [decimal][math]::Pow([double](1+$Q_Rate),[double]$q5EventYears)
[decimal]$q5Unfloored = ($q5OCF1/(Q-DF $Q_Rate 1)+$q5OCF2/$q5EventDF+$Q_Excess)/$Q_Shares
[decimal]$q5Value = $q5Unfloored
if ($q5Value -lt 0) { $q5Value = 0 }
[decimal]$q5OldStub = 125/[decimal]366
[decimal]$q5ManualOCF2 = -900*$q5OldStub
[decimal]$q5BridgeOCF2 = ($q5NI1+$q5DA1-$q5Capex1-$q5WC1-$q5Other1)*$q5OldStub
[decimal]$q5OldUnfloored = ($q5OCF1/(Q-DF $Q_Rate 1)+$q5ManualOCF2/(Q-DF $Q_Rate 2)+$Q_Excess)/$Q_Shares
[decimal]$q5BridgeUnfloored = ($q5OCF1/(Q-DF $Q_Rate 1)+$q5BridgeOCF2/(Q-DF $Q_Rate 2)+$Q_Excess)/$Q_Shares

$expected = @{
    O1=[decimal]61.279893; O2=[decimal]30.893726; O3=[decimal]19.440338; O4=[decimal]0; O5=[decimal]0
}
$names = @{O1='Exchange Flywheel';O2='Core Harvest';O3='Costly Coexistence';O4='Platform Erosion';O5='Financial Restructuring'}
$probabilities = @{O1=[decimal]0.23;O2=[decimal]0.34;O3=[decimal]0.27;O4=[decimal]0.13;O5=[decimal]0.03}
$values = @{}
foreach ($a in $operatingAudit) { $values[$a.Id]=$a.Main.Value }
$values['O5']=$q5Value

[decimal]$probabilitySum = 0
[decimal]$weightedExact = 0
[decimal]$weightedRoundedTable = 0
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $probabilitySum += $probabilities[$id]
    $weightedExact += $probabilities[$id]*$values[$id]
    [decimal]$rounded = [math]::Round($values[$id],2,[MidpointRounding]::AwayFromZero)
    $weightedRoundedTable += $probabilities[$id]*$rounded
}

# Verify the applied sensitivity corrections reproduce, even though neither changes a main value.
[decimal]$oldNBW=0;[decimal]$correctNBW=0;[decimal]$oldPFW=0;[decimal]$correctPFW=0
foreach ($a in $operatingAudit) {
    $oldNBW += $a.Probability*$a.OldNoBorrow
    $correctNBW += $a.Probability*$a.ZeroBorrowing.Value
    $oldPFW += $a.Probability*$a.OldPreFade
    $correctPFW += $a.Probability*$a.HoldP5.Value
}

$jsonText = @'
[
  {"id":"O1","name":"Exchange Flywheel","description":"Broad lawful Predictions access and repaid cohorts combine with the scaled sportsbook and iGaming core to produce positive sustainable owner cash.","probability":0.23,"fair_value":61.28},
  {"id":"O2","name":"Core Harvest","description":"DraftKings withdraws materially from sports Predictions while the licensed sportsbook and iGaming core compounds with positive sustainable owner cash.","probability":0.34,"fair_value":30.89},
  {"id":"O3","name":"Costly Coexistence","description":"Sports Predictions remains active under fragmented legal access, taxes, restrictions and continuing promotion while consolidated owner cash stays positive.","probability":0.27,"fair_value":19.44},
  {"id":"O4","name":"Platform Erosion","description":"Predictions losses and competitive spending erode the core, leaving the solvent business without sustainable terminal owner cash.","probability":0.13,"fair_value":0.00},
  {"id":"O5","name":"Financial Restructuring","description":"Negative owner cash and unavailable ordinary refinancing trigger a distressed exchange, restructuring, bankruptcy or liquidation with zero common recovery.","probability":0.03,"fair_value":0.00}
]
'@
$json = $jsonText | ConvertFrom-Json
$jsonIds = @($json | ForEach-Object {$_.id})
[decimal]$jsonProbability = 0
[bool]$jsonNumeric = $true
[bool]$jsonMatch = $true
foreach ($item in $json) {
    if (($item.probability -is [string]) -or ($item.fair_value -is [string])) { $jsonNumeric=$false }
    $jsonProbability += [decimal]$item.probability
    if ($item.name -ne $names[$item.id]) { $jsonMatch=$false }
    if ([decimal]$item.probability -ne $probabilities[$item.id]) { $jsonMatch=$false }
    [decimal]$tableValue = [math]::Round($values[$item.id],2,[MidpointRounding]::AwayFromZero)
    if ([decimal]$item.fair_value -ne $tableValue) { $jsonMatch=$false }
}
[bool]$jsonUnique = (($jsonIds | Sort-Object -Unique).Count -eq $jsonIds.Count)

$refuteReport = Get-Content -Raw ..\04-refute.md
$compareReport = Get-Content -Raw ..\05-compare.md
[bool]$changeLogCoverage = ($refuteReport -match '\| R1 \| O1 \|' -and $refuteReport -match '\| R1 \| O2 \|' -and $refuteReport -match '\| R1 \| O3 \|' -and $refuteReport -match '\| R2 \| O5 \|' -and $refuteReport -match '\| R3 \| O5 \|')
[bool]$compareChangedNone = ($compareReport -match 'No Compare-stage discrepancy was adopted')

Write-Output ('KNOWN_DECIMAL_TEST={0:N2}' -f ([decimal]1.25+[decimal]2.75))
Write-Output ('CONSTANTS|r={0:N4}|IC={1:N3}|L={2:N9}|shares={3:N5}|excess={4:N3}' -f $Q_Rate,$Q_OpeningIC,$Q_L,$Q_Shares,$Q_Excess)
Write-Output 'OUTCOME|REFUTE_VALUE|REVIEW_VALUE|DIFFERENCE|UNFLOORED|MAX_BALANCE_ERROR'
foreach ($a in $operatingAudit) {
    Write-Output ('{0}|{1:N6}|{2:N6}|{3:N9}|{4:N6}|{5:N12}' -f $a.Id,$expected[$a.Id],$a.Main.Value,($a.Main.Value-$expected[$a.Id]),$a.Main.Unfloored,$a.Main.MaxBalanceError)
}
Write-Output ('O5|{0:N6}|{1:N6}|{2:N9}|{3:N6}|P2OCF={4:N6}|eventYears={5:N9}|eventDF={6:N9}' -f $expected.O5,$q5Value,($q5Value-$expected.O5),$q5Unfloored,$q5OCF2,$q5EventYears,$q5EventDF)
Write-Output 'APPLIED_EFFECT|OUTCOME|BEFORE|AFTER|EFFECT'
foreach ($a in $operatingAudit) {
    Write-Output ('R1|{0}|{1:N6}|{2:N6}|{3:N6}' -f $a.Id,$a.OriginalTax.Value,$a.Main.Value,($a.Main.Value-$a.OriginalTax.Value))
}
Write-Output ('R2|O5 unfloored|{0:N6}|{1:N6}|{2:N6}' -f $q5OldUnfloored,$q5BridgeUnfloored,($q5BridgeUnfloored-$q5OldUnfloored))
Write-Output ('R3|O5 unfloored|{0:N6}|{1:N6}|{2:N6}' -f $q5BridgeUnfloored,$q5Unfloored,($q5Unfloored-$q5BridgeUnfloored))
Write-Output ('WEIGHTED|exact={0:N9}|roundedTable={1:N9}|exactRounded={2:N2}|tableRounded={3:N2}|probability={4:N9}' -f $weightedExact,$weightedRoundedTable,([math]::Round($weightedExact,2)),([math]::Round($weightedRoundedTable,2)),$probabilitySum)
Write-Output ('SENSITIVITIES|oldNB={0:N6}|correctNB={1:N6}|effect={2:N6}|oldPF={3:N6}|correctPF={4:N6}|effect={5:N6}' -f $oldNBW,$correctNBW,($correctNBW-$oldNBW),$oldPFW,$correctPFW,($correctPFW-$oldPFW))
Write-Output ('CHANGE_LOG|refuteCoverage={0}|compareChangedNone={1}' -f $changeLogCoverage,$compareChangedNone)
Write-Output ('JSON|parsed={0}|count={1}|unique={2}|numeric={3}|probability={4:N9}|matchesTable={5}' -f ($null-ne$json),$json.Count,$jsonUnique,$jsonNumeric,$jsonProbability,$jsonMatch)

# Partition-path controls at the relevant period ends. O5 has precedence, O4 is the solvent residual.
foreach ($a in $operatingAudit) {
    $o = $outcomes | Where-Object {$_.Id -eq $a.Id}
    [bool]$terminalPositive = (@($a.Main.Rows | Where-Object {$_.P -ge 8 -and $_.SustainableOCF -gt 0}).Count -ge 2)
    [bool]$o1Test = ($o.Access[4]-ge60 -and $o.CohortPayback[4]-ge100 -and $o.PredDirectOCF[4]-gt0 -and $terminalPositive)
    [bool]$o2Test = (-not $o1Test -and $o.SpendCeased4Q[4]-eq1 -and $a.Main.Rows[4].CoreShare-gt[decimal]0.5 -and $terminalPositive)
    [bool]$o3Test = (-not $o1Test -and -not $o2Test -and $o.PredActive[4]-eq1 -and $terminalPositive)
    [string]$assigned = if($o1Test){'O1'}elseif($o2Test){'O2'}elseif($o3Test){'O3'}else{'O4'}
    Write-Output ('PARTITION|schedule={0}|assigned={1}|O1={2}|O2={3}|O3={4}|terminalPositive={5}' -f $a.Id,$assigned,$o1Test,$o2Test,$o3Test,$terminalPositive)
}
