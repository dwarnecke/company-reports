# SAP refute-stage independent recomputation
# Valuation date: 2026-11-09. Amounts are EUR millions except EUR/ADS.
# The model-stage file is dot-sourced only to load its disclosed driver arrays;
# this file uses a separate calculation engine and does not use modeled schedules.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]1 + [decimal]2 * [decimal]3
if ($known -ne [decimal]7) { throw "Decimal arithmetic test failed" }

function Dec([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function Fmt([decimal]$x,[int]$n=2) { $x.ToString("N$n") }
function Pct([decimal]$x,[int]$n=4) { (([decimal]100*$x).ToString("N$n") + '%') }

# Retain the published model results, and load only the stated input arrays.
. .\03-model-dcf.ps1 > $null
$published = @{}
foreach ($item in $results) { $published[$item.Config.Id] = $item }

# Independently re-derived filing baseline: FY2025 + Q1-Q3 2026 - Q1-Q3 2025.
$baseline = [ordered]@{
    Revenue = @((Dec '36800'),(Dec '29703'),(Dec '27116'))
    NetIncomeOwners = @((Dec '7161'),(Dec '6360'),(Dec '5481'))
    DA = @((Dec '1311'),(Dec '954'),(Dec '986'))
    Capex = @((Dec '739'),(Dec '521'),(Dec '559'))
    WorkingCapitalInvestment = @((Dec '675'),(Dec '-610'),(Dec '-130'))
    SBC = @((Dec '1695'),(Dec '1227'),(Dec '1379'))
    BorrowingProceeds = @((Dec '2'),(Dec '4663'),(Dec '2'))
    BorrowingRepayments = @((Dec '3191'),(Dec '2278'),(Dec '2106'))
    BusinessCombinations = @((Dec '702'),(Dec '1829'),(Dec '700'))
}

function Ttm($a) { [decimal]$a[0] + [decimal]$a[1] - [decimal]$a[2] }

$ttm = @{}
foreach ($line in $baseline.Keys) { $ttm[$line] = Ttm $baseline[$line] }
$ttmNetBorrowing = $ttm.BorrowingProceeds-$ttm.BorrowingRepayments
$ttmOwnerCashBeforeOther = $ttm.NetIncomeOwners+$ttm.DA-$ttm.Capex-$ttm.WorkingCapitalInvestment+$ttmNetBorrowing
$ttmOwnerCashAfterAcquisitions = $ttmOwnerCashBeforeOther-$ttm.BusinessCombinations

# Correct perimeter: operating equity plus debt, less only assets separately valued.
# The EUR4bn minimum operating cash remains in operating capital; the separately
# valued EUR6.574bn equity-security portfolio is removed.
$openingEquity = Dec '46461'
$openingDebtAudit = Dec '8550'
$excessLiquidityAudit = Dec '6763'
$equitySecuritiesAudit = Dec '6574'
$excessAssetsAudit = $excessLiquidityAudit+$equitySecuritiesAudit
$openingOperatingCapital = $openingEquity+$openingDebtAudit-$excessLiquidityAudit-$equitySecuritiesAudit
$auditLCorrect = $openingDebtAudit/$openingOperatingCapital
$auditLOriginal = $openingDebtAudit/(Dec '44248')
$auditL = $auditLCorrect
$auditShares = Dec '1157'
$auditROriginal = (Dec '0.0486')+(Dec '0.0420')
$auditRCorrect = (Dec '0.0486')+(Dec '0.0441')
$auditR = $auditRCorrect
$auditNci = Dec '0.01'
$auditInterestRates = @((Dec '0.0323'),(Dec '0.0350'),(Dec '0.0400'),(Dec '0.0450'),(Dec '0.0450'),(Dec '0.0450'),(Dec '0.0450'),(Dec '0.0450'),(Dec '0.0450'),(Dec '0.0450'))

function Rate($array,[int]$i,[bool]$holdP5) {
    $j = if ($holdP5 -and $i -ge 5) {4} else {$i}
    [decimal]$array[$j]
}

function Pv-Cash($rows,[decimal]$rate,[decimal]$terminalCash,[decimal]$g,[bool]$terminal) {
    $factor=[decimal]1; $explicit=[decimal]0
    foreach ($row in $rows) {
        $factor *= ([decimal]1+$rate)
        $explicit += [decimal]$row.OwnerCash/$factor
    }
    $tv=[decimal]0; $pvtv=[decimal]0
    if ($terminal) {
        $tv=$terminalCash/($rate-$g)
        $pvtv=$tv/$factor
    }
    [pscustomobject]@{Explicit=$explicit;TerminalValue=$tv;PvTerminal=$pvtv;Total=$explicit+$pvtv}
}

function Audit-Outcome($cfg,[bool]$holdP5=$false,[bool]$zeroBorrowing=$false) {
    $cloud=Dec '24521'; $software=Dec '10745'; $services=Dec '4121'
    $priorRevenue=$cloud+$software+$services; $priorRecurring=$cloud+$software
    $debt=$openingDebtAudit; $capital=$openingOperatingCapital; $rows=@()
    $rawErosion=0; $rawCost=0; $rawAi=0
    for ($i=0; $i -lt 10; $i++) {
        $period=$i+1
        if ($cfg.DefaultPeriod -gt 0 -and $period -gt $cfg.DefaultPeriod) {
            $rows += [pscustomobject]@{Period=$period;Revenue=[decimal]0;RecurringGrowth=(Dec '-1');EBIT=[decimal]0;Tax=[decimal]0;NetIncome=[decimal]0;DA=[decimal]0;Capex=[decimal]0;WC=[decimal]0;Other=[decimal]0;NetInvestment=[decimal]0;NetBorrowing=[decimal]0;OwnerCash=[decimal]0;OwnerCashMargin=[decimal]0;Debt=$debt;Capital=$capital;OwnerCapital=$capital-$debt;Distress=1;Erosion=0;Cost=0;AI=0}
            continue
        }
        $cloud *= ([decimal]1+(Rate $cfg.CloudGrowth $i $holdP5))
        $software *= ([decimal]1+(Rate $cfg.SoftwareGrowth $i $holdP5))
        $services *= ([decimal]1+(Rate $cfg.ServicesGrowth $i $holdP5))
        $revenue=$cloud+$software+$services; $recurring=$cloud+$software
        $recurringGrowth=$recurring/$priorRecurring-[decimal]1
        $margin=Rate $cfg.OperatingMargin $i $holdP5
        $taxRate=Rate $cfg.TaxRate $i $holdP5
        $ebit=$revenue*$margin
        $interest=$debt*$auditInterestRates[$i]
        $pbt=$ebit-$interest
        $tax=if($pbt -gt 0){$pbt*$taxRate}else{[decimal]0}
        $netIncome=($pbt-$tax)*([decimal]1-$auditNci)
        $da=$revenue*(Rate $cfg.DaRatio $i $holdP5)
        $capex=$revenue*(Rate $cfg.CapexRatio $i $holdP5)
        $wc=($revenue-$priorRevenue)*(Rate $cfg.WcOnGrowth $i $holdP5)
        $other=$revenue*(Rate $cfg.OtherReinvestRatio $i $holdP5)
        $netInvestment=$capex-$da+$wc+$other
        $netBorrowing=if($zeroBorrowing -or ($cfg.Id -eq 'O5' -and $period -eq $cfg.DefaultPeriod)){[decimal]0}else{$auditL*$netInvestment}
        $ownerCash=$netIncome+$da-$capex-$wc-$other+$netBorrowing
        $ownerCashMargin=if($revenue -ne 0){$ownerCash/$revenue}else{[decimal]0}
        $endDebt=$debt+$netBorrowing; $endCapital=$capital+$netInvestment
        $external=[int]$cfg.ExternalInterface[$i]; $costCause=[int]$cfg.CostCause[$i]; $retention=[int]$cfg.RetentionProof[$i]
        if($i -ge 1){
            $prior=$rows[$rows.Count-1]
            if($external -eq 1 -and [int]$cfg.ExternalInterface[$i-1] -eq 1 -and $recurringGrowth -le 0 -and $prior.RecurringGrowth -le 0){$rawErosion=1}
            if($period -ge 4 -and $costCause -eq 1 -and [int]$cfg.CostCause[$i-1] -eq 1 -and $ownerCashMargin -le (Dec '0.16') -and $prior.OwnerCashMargin -le (Dec '0.16')){$rawCost=1}
            $paid=Rate $cfg.PaidAiShare $i $holdP5
            if($paid -ge (Dec '0.10') -and (Rate $cfg.PaidAiShare ($i-1) $holdP5) -ge (Dec '0.10') -and $retention -eq 1 -and [int]$cfg.RetentionProof[$i-1] -eq 1 -and $ownerCashMargin -ge (Dec '0.21') -and $prior.OwnerCashMargin -ge (Dec '0.21')){$rawAi=1}
        }
        $distress=if($cfg.DefaultPeriod -gt 0 -and $period -ge $cfg.DefaultPeriod){1}else{0}
        $rows += [pscustomobject]@{Period=$period;Revenue=$revenue;RecurringGrowth=$recurringGrowth;EBIT=$ebit;Tax=$tax;NetIncome=$netIncome;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;OwnerCashMargin=$ownerCashMargin;Debt=$endDebt;Capital=$endCapital;OwnerCapital=$endCapital-$endDebt;Distress=$distress;Erosion=$rawErosion;Cost=$rawCost;AI=$rawAi}
        $debt=$endDebt; $capital=$endCapital; $priorRevenue=$revenue; $priorRecurring=$recurring
    }

    if($cfg.DefaultPeriod -gt 0){
        $pv=Pv-Cash $rows $auditR 0 0 $false
        $equity=if($pv.Total -gt 0){$pv.Total}else{[decimal]0}
        return [pscustomobject]@{Id=$cfg.Id;Rows=$rows;Terminal=$null;PV=$pv;PerShare=$equity/$auditShares;BalanceError=[decimal]0;Assignment='O5'}
    }

    $last=$rows[9]; $g=[decimal]$cfg.TerminalGrowth
    $terminalRevenue=$last.Revenue*([decimal]1+$g)
    $terminalMargin=Rate $cfg.OperatingMargin 9 $holdP5
    $terminalTaxRate=Rate $cfg.TaxRate 9 $holdP5
    $terminalEbit=$terminalRevenue*$terminalMargin
    $terminalInterest=$last.Debt*$auditInterestRates[9]
    $terminalPbt=$terminalEbit-$terminalInterest
    $terminalTax=if($terminalPbt -gt 0){$terminalPbt*$terminalTaxRate}else{[decimal]0}
    $terminalNetIncome=($terminalPbt-$terminalTax)*([decimal]1-$auditNci)
    $terminalDa=$terminalRevenue*(Rate $cfg.DaRatio 9 $holdP5)
    $terminalCapex=$terminalRevenue*(Rate $cfg.CapexRatio 9 $holdP5)
    $terminalWc=($terminalRevenue-$last.Revenue)*(Rate $cfg.WcOnGrowth 9 $holdP5)
    $terminalOther=$terminalRevenue*(Rate $cfg.OtherReinvestRatio 9 $holdP5)
    $terminalNetInvestment=$terminalCapex-$terminalDa+$terminalWc+$terminalOther
    $terminalBorrow=if($zeroBorrowing){[decimal]0}else{$auditL*$terminalNetInvestment}
    $terminalCash=$terminalNetIncome+$terminalDa-$terminalCapex-$terminalWc-$terminalOther+$terminalBorrow
    $terminalNopat=$terminalEbit*([decimal]1-$terminalTaxRate)
    $reinvestmentRate=if($terminalNopat -ne 0){$terminalNetInvestment/$terminalNopat}else{[decimal]0}
    $incrementalReturn=if($reinvestmentRate -ne 0){$g/$reinvestmentRate}else{[decimal]0}
    # Terminal year begins with P10 ending operating capital.
    $balanceRoic=$terminalNopat/$last.Capital
    $pv=Pv-Cash $rows $auditR $terminalCash $g $true
    $equity=$pv.Total+$excessAssetsAudit
    $maxBalanceError=[decimal]0
    foreach($row in $rows){
        $err=$row.Capital-($row.OwnerCapital+$row.Debt); if($err -lt 0){$err=-$err}; if($err -gt $maxBalanceError){$maxBalanceError=$err}
    }
    $assignment=if($rows[-1].Erosion -eq 1){'O4'}elseif($rows[-1].Cost -eq 1){'O3'}elseif($rows[-1].AI -eq 1){'O1'}else{'O2'}
    [pscustomobject]@{Id=$cfg.Id;Rows=$rows;Terminal=[pscustomobject]@{Revenue=$terminalRevenue;EBIT=$terminalEbit;NetInvestment=$terminalNetInvestment;NetBorrowing=$terminalBorrow;OwnerCash=$terminalCash;ReinvestmentRate=$reinvestmentRate;IncrementalReturn=$incrementalReturn;BalanceRoic=$balanceRoic};PV=$pv;PerShare=$equity/$auditShares;BalanceError=$maxBalanceError;Assignment=$assignment}
}

function Run-All([decimal]$rate,[decimal]$leverage) {
    $script:auditR=$rate; $script:auditL=$leverage
    $set=@()
    foreach($cfg in $configs){$set += Audit-Outcome $cfg $false $false}
    return $set
}

# Sequential audit states isolate each applied finding.
$auditOriginal=@(Run-All $auditROriginal $auditLOriginal)
$auditRate=@(Run-All $auditRCorrect $auditLOriginal)
$audit=@(Run-All $auditRCorrect $auditLCorrect)
$auditRateDown=@(Run-All ($auditRCorrect-(Dec '0.01')) $auditLCorrect)
$auditRateUp=@(Run-All ($auditRCorrect+(Dec '0.01')) $auditLCorrect)
$auditR=$auditRCorrect; $auditL=$auditLCorrect
$auditPreFade=@{}; $auditZero=@{}
foreach($cfg in $configs){
    $auditZero[$cfg.Id]=Audit-Outcome $cfg $false $true
    if($cfg.Id -ne 'O5'){$auditPreFade[$cfg.Id]=Audit-Outcome $cfg $true $false}
}

$probabilitySum=[decimal]0; $oldWeighted=[decimal]0; $rateWeighted=[decimal]0; $newWeighted=[decimal]0
foreach($cfg in $configs){
    $probabilitySum += [decimal]$cfg.Probability
    $oldWeighted += [decimal]$cfg.Probability*[decimal]$published[$cfg.Id].PerShare
    $rateOnly=(($auditRate | Where-Object Id -eq $cfg.Id)[0]).PerShare
    $rateWeighted += [decimal]$cfg.Probability*$rateOnly
    $new=(($audit | Where-Object Id -eq $cfg.Id)[0]).PerShare
    $newWeighted += [decimal]$cfg.Probability*$new
}
if([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 1e-9){throw "Probability sum failed"}

Write-Output "Known decimal test: $known"
Write-Output "BASELINE"
foreach($line in $baseline.Keys){$a=$baseline[$line]; Write-Output ("{0} | {1} | {2} | {3} | {4}" -f $line,$a[0],$a[1],$a[2],$ttm[$line])}
Write-Output ("Owner cash before other reinvestment {0}; after business combinations {1}" -f $ttmOwnerCashBeforeOther,$ttmOwnerCashAfterAcquisitions)
Write-Output ("CAPITAL | published 44248 | corrected {0}+{1}-{2}-{3}={4} | L original {5} | corrected {1}/{4}={6}" -f $openingEquity,$openingDebtAudit,$excessLiquidityAudit,$equitySecuritiesAudit,$openingOperatingCapital,(Fmt $auditLOriginal 10),(Fmt $auditLCorrect 10))
Write-Output ("RATE | modeled {0}+{1}={2} | corrected {0}+{3}={4}; probability {5}" -f (Pct (Dec '0.0486')),(Pct (Dec '0.0420')),(Pct $auditROriginal),(Pct (Dec '0.0441')),(Pct $auditRCorrect),(Fmt $probabilitySum 10))
Write-Output "VALUES"
foreach($x in $audit){
    $old=$published[$x.Id].PerShare; $delta=$x.PerShare-$old
    $independentOld=(($auditOriginal | Where-Object Id -eq $x.Id)[0]).PerShare
    $rateOnly=(($auditRate | Where-Object Id -eq $x.Id)[0]).PerShare
    $rateDown=(($auditRateDown | Where-Object Id -eq $x.Id)[0]).PerShare
    $rateUp=(($auditRateUp | Where-Object Id -eq $x.Id)[0]).PerShare
    $prefade=if($x.Id -eq 'O5'){'n/a'}else{Fmt $auditPreFade[$x.Id].PerShare}
    $terminalRoic=if($null -eq $x.Terminal){'n/a'}else{Pct $x.Terminal.BalanceRoic}
    $terminalReturn=if($null -eq $x.Terminal){'n/a'}else{Pct $x.Terminal.IncrementalReturn}
    Write-Output ("{0} | modeled {1} | independent-original {2} | rate-corrected {3} | final {4} | rate effect {5} | L effect {6} | total {7} | PV explicit {8} | PV terminal {9} | zero-borrow {10} | hold-P5 {11} | r-100bp {12} | r+100bp {13} | terminal ROIC {14} | incremental return {15} | balance error {16} | final assignment {17}" -f $x.Id,(Fmt $old 6),(Fmt $independentOld 6),(Fmt $rateOnly 6),(Fmt $x.PerShare 6),(Fmt ($rateOnly-$old) 6),(Fmt ($x.PerShare-$rateOnly) 6),(Fmt $delta 6),(Fmt $x.PV.Explicit),(Fmt $x.PV.PvTerminal),(Fmt $auditZero[$x.Id].PerShare),$prefade,(Fmt $rateDown),(Fmt $rateUp),$terminalRoic,$terminalReturn,(Fmt $x.BalanceError 10),$x.Assignment)
    foreach($row in $x.Rows){ Write-Output ("{0} P{1} | NI {2} + DA {3} - capex {4} - WC {5} - other {6} + borrow {7} = OCF {8} | debt {9} | capital {10} | owner capital {11} | D/E/C/A {12}/{13}/{14}/{15}" -f $x.Id,$row.Period,(Fmt $row.NetIncome),(Fmt $row.DA),(Fmt $row.Capex),(Fmt $row.WC),(Fmt $row.Other),(Fmt $row.NetBorrowing),(Fmt $row.OwnerCash),(Fmt $row.Debt),(Fmt $row.Capital),(Fmt $row.OwnerCapital),$row.Distress,$row.Erosion,$row.Cost,$row.AI) }
}
Write-Output ("WEIGHTED | modeled {0} | rate-corrected {1} | final {2} | rate effect {3} | L effect {4} | total {5}" -f (Fmt $oldWeighted 6),(Fmt $rateWeighted 6),(Fmt $newWeighted 6),(Fmt ($rateWeighted-$oldWeighted) 6),(Fmt ($newWeighted-$rateWeighted) 6),(Fmt ($newWeighted-$oldWeighted) 6))
Write-Output ("VALUATION_EFFECTS | excess securities 8pct sensitivity per share {0} | weighted non-distress {1} | max DTL330 per share {2} | weighted {3}" -f (Fmt ((Dec '526')/$auditShares)),(Fmt ((Dec '0.99')*(Dec '526')/$auditShares)),(Fmt ((Dec '330')/$auditShares)),(Fmt ((Dec '0.99')*(Dec '330')/$auditShares)))
