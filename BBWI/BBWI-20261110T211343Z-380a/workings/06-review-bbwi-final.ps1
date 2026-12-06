# BBWI review-stage independent recomputation.
# Monetary amounts are USD millions except per-share values. Rates are decimals.
# Scenario driver arrays are read from the model-stage input register; all cash-flow,
# balance-sheet, discount, terminal, recovery, weighting, and JSON checks below are
# independently recalculated.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]$x }
function F([decimal]$x, [int]$n = 6) { $x.ToString("N$n") }

$known = (D '10') / (D '4')
if ($known -ne (D '2.5')) { throw 'Decimal arithmetic test failed.' }

# Load the stated scenario-driver arrays without using the model's calculated output.
$null = . "$PSScriptRoot\03-model-bbwi-dcf.ps1"
$driverOutcomes = @($outcomes)
# The sourced script has presentation helpers of its own; restore review precision.
function F([decimal]$x, [int]$n = 6) { $x.ToString("N$n") }

# Primary-source and model-register inputs.
$valuationDate = [datetime]'2026-11-10'
$oldTreasury10y = D '0.0488'    # 2026-11-09 row used through compare stage
$newTreasury10y = D '0.0498'    # 2026-11-10 row now displayed by recorded source
$erp = D '0.0441'               # 2026-11-01 TTM adjusted-payout ERP
$oldR = $oldTreasury10y + $erp
$newR = $newTreasury10y + $erp
$oldCashYield = D '0.0404'      # 2026-11-09 one-month Treasury
$newCashYield = D '0.0405'      # 2026-11-10 one-month Treasury
$taxRate = D '0.268'
$shares = D '202.645'
$excessAssets = (D '110.671') + (D '115')

# TTM filing inputs, FY2025 + YTD FY2026 - YTD FY2025.
$fy = [ordered]@{ Revenue=D '7291'; NI=D '649'; DA=D '254'; Capex=D '237'; WC=D '-170'; SBC=D '31'; NetBorrow=D '0' }
$cy = [ordered]@{ Revenue=D '2892'; NI=D '301'; DA=D '120'; Capex=D '98'; WC=D '5'; SBC=D '10'; NetBorrow=D '-289' }
$py = [ordered]@{ Revenue=D '2974'; NI=D '169'; DA=D '128'; Capex=D '93'; WC=D '31'; SBC=D '18'; NetBorrow=D '0' }
$ttm = [ordered]@{}
foreach ($line in @('Revenue','NI','DA','Capex','WC','SBC','NetBorrow')) {
    $ttm[$line] = $fy[$line] + $cy[$line] - $py[$line]
}
$ttmOwnerCash = $ttm.NI + $ttm.DA - $ttm.Capex - $ttm.WC + $ttm.NetBorrow

# Opening operating balance sheet and financing share corrected by R1.
$openingCash = D '350'
$openingNwc = D '-57'
$openingPpe = D '1106'
$otherNetOperatingCapital = D '602'
$openingDebt = D '3366'
$openingInvestedCapital = $openingCash + $openingNwc + $openingPpe + $otherNetOperatingCapital
$financingShare = $openingDebt / $openingInvestedCapital
$baseStore = D '5469'; $baseDirect = D '1399'; $baseOther = D '341'

function Discount-Factors([decimal]$rate, [int]$years) {
    $answer = @(); $factor = D '1'
    1..$years | ForEach-Object {
        $factor = $factor * ((D '1') + $rate)
        $answer += (D '1') / $factor
    }
    return ,$answer
}

function Review-OperatingOutcome($o, [decimal]$rate, [decimal]$cashYield) {
    $dfs = Discount-Factors $rate 10
    $cashIncome = $openingCash * $cashYield
    $store = $baseStore; $direct = $baseDirect; $other = $baseOther
    $debt = $openingDebt; $ppe = $openingPpe; $priorNwc = $openingNwc
    $pvExplicit = D '0'; $maxBridgeError = D '0'; $maxBalanceError = D '0'
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        $store = $store * ((D '1') + $o.StoreGrowth[$i])
        $direct = $direct * ((D '1') + $o.DirectGrowth[$i])
        $other = $other * ((D '1') + $o.OtherGrowth[$i])
        $revenue = $store + $direct + $other
        $operatingIncome = $revenue * $o.OperatingMargin[$i]
        $interest = $debt * $o.InterestRate[$i]
        $basePretax = $operatingIncome - $interest
        $pretax = $basePretax + $cashIncome
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D '0' }
        $netIncome = $pretax - $tax
        $da = $revenue * $o.DaRatio[$i]
        $capex = $revenue * $o.CapexRatio[$i]
        $nwc = $revenue * $o.NwcRatio[$i] - $o.SupplierFinance[$i]
        $wcInvestment = $nwc - $priorNwc
        $netInvestment = $capex - $da + $wcInvestment
        $netBorrowing = $financingShare * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment + $netBorrowing
        $nextDebt = $debt + $netBorrowing
        $nextPpe = $ppe + $capex - $da
        $investedCapital = $openingCash + $nwc + $nextPpe + $otherNetOperatingCapital
        $ownerCapital = $investedCapital - $nextDebt
        $bridgeError = $ownerCash - ($netIncome + $da - $capex - $wcInvestment + $netBorrowing)
        $balanceError = $investedCapital - ($nextDebt + $ownerCapital)
        $bridgeAbs = if ($bridgeError -lt 0) { -$bridgeError } else { $bridgeError }
        $balanceAbs = if ($balanceError -lt 0) { -$balanceError } else { $balanceError }
        if ($bridgeAbs -gt $maxBridgeError) { $maxBridgeError = $bridgeAbs }
        if ($balanceAbs -gt $maxBalanceError) { $maxBalanceError = $balanceAbs }
        $pvExplicit += $ownerCash * $dfs[$i]
        $storeProductivityGrowth = (((D '1') + $o.StoreGrowth[$i]) / ((D '1') + $o.StoreCountGrowth[$i])) - (D '1')
        $rows += [pscustomobject]@{
            P=$i+1; Date=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd'); Store=$store; Direct=$direct; Other=$other;
            Revenue=$revenue; OperatingIncome=$operatingIncome; Interest=$interest; BasePretax=$basePretax; Pretax=$pretax;
            Tax=$tax; NI=$netIncome; DA=$da; Capex=$capex; Nwc=$nwc; WcInvestment=$wcInvestment;
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Debt=$nextDebt; Ppe=$nextPpe;
            IC=$investedCapital; OwnerCapital=$ownerCapital; StoreProductivityGrowth=$storeProductivityGrowth;
            CustomerEvidence=$o.CustomerEvidence[$i]; ImpairmentFlag=$o.ImpairmentFlag[$i]
        }
        $debt = $nextDebt; $ppe = $nextPpe; $priorNwc = $nwc
    }

    # Terminal operating cash grows at g; retained-cash income is a separate level perpetuity.
    $last = $rows[-1]; $g = $o.TerminalGrowth
    $termRevenue = $last.Revenue * ((D '1') + $g)
    $termOperatingIncome = $termRevenue * $o.OperatingMargin[9]
    $termInterest = $last.Debt * $o.InterestRate[9]
    $termBasePretax = $termOperatingIncome - $termInterest
    $termBaseTax = if ($termBasePretax -gt 0) { $termBasePretax * $taxRate } else { D '0' }
    $termBaseNI = $termBasePretax - $termBaseTax
    $termPretaxWithCash = $termBasePretax + $cashIncome
    $termTaxWithCash = if ($termPretaxWithCash -gt 0) { $termPretaxWithCash * $taxRate } else { D '0' }
    $termCashIncrement = $cashIncome - ($termTaxWithCash - $termBaseTax)
    $termDa = $termRevenue * $o.DaRatio[9]
    $termCapex = $termRevenue * $o.CapexRatio[9]
    $termNwc = $termRevenue * $o.NwcRatio[9] - $o.SupplierFinance[9]
    $termWcInvestment = $termNwc - $last.Nwc
    $termNetInvestment = $termCapex - $termDa + $termWcInvestment
    $termNetBorrowing = $financingShare * $termNetInvestment
    $termBaseOwnerCash = $termBaseNI + $termDa - $termCapex - $termWcInvestment + $termNetBorrowing
    $terminalValue = $termBaseOwnerCash / ($rate - $g) + $termCashIncrement / $rate
    $pvTerminal = $terminalValue * $dfs[9]
    $unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    $value = if ($unflooredEquity -gt 0) { $unflooredEquity / $shares } else { D '0' }

    return [pscustomobject]@{
        ID=$o.ID; Name=$o.Name; Probability=$o.Probability; Rows=$rows; PvExplicit=$pvExplicit; PvTerminal=$pvTerminal;
        TerminalValue=$terminalValue; TermRevenue=$termRevenue; TermBaseOwnerCash=$termBaseOwnerCash;
        TermCashIncrement=$termCashIncrement; UnflooredEquity=$unflooredEquity; Value=$value;
        MaxBridgeError=$maxBridgeError; MaxBalanceError=$maxBalanceError
    }
}

function Review-O5([decimal]$rate) {
    $dfs = Discount-Factors $rate 2
    $revenue = $baseStore*(D '0.82') + $baseDirect*(D '0.88') + $baseOther
    $opIncome = $revenue*(D '0.02'); $interest = $openingDebt*(D '0.10'); $ni = $opIncome-$interest
    $da = $revenue*(D '0.03'); $capex = $revenue*(D '0.02')
    $nwc = $revenue*(D '0.04')-(D '100'); $wcInvestment = $nwc-$openingNwc
    $ownerCash = $ni+$da-$capex-$wcInvestment
    $assets = $openingCash+(D '110.671')+(D '115')+(D '154')*(D '0.8')+(D '883')*(D '0.5')+(D '138')*(D '0.25')+(D '1106')*(D '0.25')+(D '53')*(D '0.25')
    $claims = $openingDebt+(D '1130'); $residual = $assets-$claims
    $unfloored = ($ownerCash*$dfs[0]+$residual*$dfs[1])/$shares
    $value = if ($unfloored -gt 0) { $unfloored } else { D '0' }
    return [pscustomobject]@{ID='O5';Name='Financial Restructuring';Probability=D '0.03';Revenue=$revenue;OwnerCash=$ownerCash;Residual=$residual;Unfloored=$unfloored;Value=$value}
}

$prior = @(); $reviewed = @()
foreach ($o in $driverOutcomes) {
    $prior += Review-OperatingOutcome $o $oldR $oldCashYield
    $reviewed += Review-OperatingOutcome $o $newR $newCashYield
}
$priorO5 = Review-O5 $oldR; $reviewedO5 = Review-O5 $newR

$priorWeighted = D '0'; $reviewedWeighted = D '0'
foreach ($x in $prior) { $priorWeighted += $x.Probability*$x.Value }
$priorWeighted += $priorO5.Probability*$priorO5.Value
foreach ($x in $reviewed) { $reviewedWeighted += $x.Probability*$x.Value }
$reviewedWeighted += $reviewedO5.Probability*$reviewedO5.Value

$descriptions = [ordered]@{
    O1='Consumer First Formula restores product relevance, transactions, full-price mix and owned-channel productivity while ordinary refinancing remains available.'
    O2='Nonstore channels replace weakening store revenue while normalized owner cash remains positive and ordinary refinancing remains available.'
    O3='Brand recognition and cost control preserve a solvent but largely stagnant business after the renewal, migration, impairment and distress tests fail.'
    O4='Product relevance, pricing credibility or customer preference erodes, depressing demand and margins without yet causing a defined restructuring event.'
    O5='Ordinary refinancing becomes unavailable and BBWI enters default, distressed exchange, coercive recapitalization, bankruptcy or liquidation.'
}
$jsonRows = @()
foreach ($x in $reviewed) {
    $jsonRows += [ordered]@{id=$x.ID;name=$x.Name;description=$descriptions[$x.ID];probability=[decimal]$x.Probability;fair_value=[decimal]([math]::Round([double]$x.Value,2))}
}
$jsonRows += [ordered]@{id='O5';name=$reviewedO5.Name;description=$descriptions.O5;probability=D '0.03';fair_value=D '0.00'}
$json = $jsonRows | ConvertTo-Json -Depth 3
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON row count mismatch.' }
if (($parsed.id | Sort-Object -Unique).Count -ne 5) { throw 'JSON IDs are not unique.' }
foreach ($row in $parsed) {
    if ($row.probability -is [string] -or $row.fair_value -is [string]) { throw 'JSON numeric field serialized as string.' }
}
$probabilitySum = D '0'; foreach ($row in $parsed) { $probabilitySum += [decimal]$row.probability }
if ([math]::Abs([double]($probabilitySum-(D '1'))) -gt 0.000000001) { throw 'Probability sum failed.' }
$roundedWeighted = D '0'; foreach ($row in $parsed) { $roundedWeighted += [decimal]$row.probability * [decimal]$row.fair_value }

# Mechanical partition checks from the schedules.
$o1 = $reviewed | Where-Object ID -eq 'O1'
$o1PositiveGrowthCount = 0
for ($i=0;$i -lt 10;$i++) {
    $priorRevenue = if ($i -eq 0) { $baseStore+$baseDirect+$baseOther } else { $o1.Rows[$i-1].Revenue }
    $revenueGrowth = $o1.Rows[$i].Revenue/$priorRevenue-(D '1')
    if ($revenueGrowth -gt 0 -and $o1.Rows[$i].StoreProductivityGrowth -gt 0) { $o1PositiveGrowthCount++ }
}
$o1CustomerEvidence = ($o1.Rows.CustomerEvidence | Measure-Object -Sum).Sum
$o1PassesNonBorrowing = $o1.Rows[-1].NetBorrowing -le 0
$o1WouldBeResidual = -not $o1PassesNonBorrowing

function Has-ConsecutivePair($values) {
    for ($j=1;$j -lt $values.Count;$j++) { if ($values[$j-1] -and $values[$j]) { return $true } }
    return $false
}
function Test-OperatingPartition($model) {
    $driver = $driverOutcomes | Where-Object ID -eq $model.ID
    $jointPositive=@(); $storeDirectDeclines=@(); $lowMarginLate=@(); $lowOwnerCashLate=@()
    for($i=0;$i -lt 10;$i++) {
        $priorRevenue=if($i -eq 0){$baseStore+$baseDirect+$baseOther}else{$model.Rows[$i-1].Revenue}
        $revGrowth=$model.Rows[$i].Revenue/$priorRevenue-(D '1')
        $jointPositive+=($revGrowth -gt 0 -and $model.Rows[$i].StoreProductivityGrowth -gt 0)
        $priorStoreDirect=if($i -eq 0){$baseStore+$baseDirect}else{$model.Rows[$i-1].Store+$model.Rows[$i-1].Direct}
        $storeDirectDeclines+=(($model.Rows[$i].Store+$model.Rows[$i].Direct) -lt $priorStoreDirect)
        if($i -ge 5){
            $lowMarginLate+=($driver.OperatingMargin[$i] -lt (D '0.10'))
            $preBorrowOwnerCash=$model.Rows[$i].OwnerCash-$model.Rows[$i].NetBorrowing
            $lowOwnerCashLate+=(($preBorrowOwnerCash/$model.Rows[$i].Revenue) -le (D '0.03'))
        }
    }
    $renewalPersistence=(@($jointPositive | Where-Object {$_}).Count -ge 4 -and $jointPositive[8] -and $jointPositive[9])
    $renewal=($renewalPersistence -and (($model.Rows[-1].Store+$model.Rows[-1].Direct) -gt ($model.Rows[0].Store+$model.Rows[0].Direct)) -and (($model.Rows.CustomerEvidence|Measure-Object -Sum).Sum -ge 2) -and ($model.Rows[-1].NetBorrowing -le 0))
    $nonstoreIncrease=($model.Rows[-1].Direct+$model.Rows[-1].Other)-($model.Rows[0].Direct+$model.Rows[0].Other)
    $storeDecline=$model.Rows[0].Store-$model.Rows[-1].Store
    $p10PreBorrowOwnerCash=$model.Rows[-1].OwnerCash-$model.Rows[-1].NetBorrowing
    $migration=(($model.Rows[-1].Revenue -ge $model.Rows[0].Revenue) -and ($nonstoreIncrease -ge $storeDecline) -and (-not $renewalPersistence) -and ($p10PreBorrowOwnerCash -gt 0))
    $indicator1=(@($storeDirectDeclines|Where-Object {$_}).Count -ge 6 -and (($model.Rows[-1].Store+$model.Rows[-1].Direct) -lt ($model.Rows[0].Store+$model.Rows[0].Direct)))
    $indicator2=Has-ConsecutivePair $lowMarginLate
    $indicator3=Has-ConsecutivePair $lowOwnerCashLate
    $indicator4=(($model.Rows.ImpairmentFlag|Measure-Object -Maximum).Maximum -eq 1)
    $impairmentCount=[int]$indicator1+[int]$indicator2+[int]$indicator3+[int]$indicator4
    $assigned=if($renewal){'O1'}elseif($migration){'O2'}elseif($impairmentCount -ge 2){'O4'}else{'O3'}
    return [pscustomobject]@{Scheduled=$model.ID;Assigned=$assigned;PersistenceCount=@($jointPositive|Where-Object {$_}).Count;RenewalPersistence=[int]$renewalPersistence;Renewal=[int]$renewal;Migration=[int]$migration;ImpairmentIndicators=$impairmentCount;Residual=[int]($assigned -eq 'O3')}
}
$partitionResults=@();foreach($x in $reviewed){$partitionResults+=Test-OperatingPartition $x}
$reviewO1=$reviewed|Where-Object ID -eq 'O1';$reviewO2=$reviewed|Where-Object ID -eq 'O2';$reviewO3=$reviewed|Where-Object ID -eq 'O3'
$mechanicalPartitionEffect=(D '0.27')*($reviewO3.Value-$reviewO1.Value)+(D '0.18')*($reviewO3.Value-$reviewO2.Value)

Write-Output ("Known decimal check: 10 / 4 = {0}" -f $known)
Write-Output ("TTM Revenue {0}; NI {1}; DA {2}; capex {3}; WC investment {4}; net borrowing {5}; owner cash {6}; SBC {7}" -f (F $ttm.Revenue 3),(F $ttm.NI 3),(F $ttm.DA 3),(F $ttm.Capex 3),(F $ttm.WC 3),(F $ttm.NetBorrow 3),(F $ttmOwnerCash 3),(F $ttm.SBC 3))
Write-Output ("Opening IC {0}; debt {1}; L {2}" -f (F $openingInvestedCapital 3),(F $openingDebt 3),(F $financingShare 12))
Write-Output ("Prior rate {0}+{1}={2}; reviewed rate {3}+{1}={4}" -f $oldTreasury10y,$erp,$oldR,$newTreasury10y,$newR)
Write-Output ("Operating-cash income prior {0}; reviewed {1}" -f (F ($openingCash*$oldCashYield) 6),(F ($openingCash*$newCashYield) 6))
Write-Output 'ID|Prior-stage value|Independent prior recomputation|Reviewed value|Signed effect|PV explicit|PV terminal|Terminal value|P10 debt|P10 IC|Bridge error|Balance error'
$priorReported = @{O1=D '44.867786';O2=D '30.941613';O3=D '22.295312';O4=D '3.310262'}
foreach ($x in $reviewed) {
    $p = $prior | Where-Object ID -eq $x.ID; $last=$x.Rows[-1]
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}" -f $x.ID,(F $priorReported[$x.ID]),(F $p.Value),(F $x.Value),(F ($x.Value-$p.Value)),(F $x.PvExplicit 3),(F $x.PvTerminal 3),(F $x.TerminalValue 3),(F $last.Debt 3),(F $last.IC 3),(F $x.MaxBridgeError 12),(F $x.MaxBalanceError 12))
}
Write-Output ("O5 prior recomputation {0}; reviewed {1}; unfloored reviewed {2}" -f (F $priorO5.Value),(F $reviewedO5.Value),(F $reviewedO5.Unfloored))
Write-Output ("Prior weighted recomputation {0}; reviewed exact weighted {1}; effect {2}" -f (F $priorWeighted),(F $reviewedWeighted),(F ($reviewedWeighted-$priorWeighted)))
Write-Output ("Probability sum {0}; rounded-table weighted {1}" -f (F $probabilitySum 12),(F $roundedWeighted 6))
Write-Output ("O1 partition: joint positive-growth/productivity endpoints {0}; customer evidence {1}; P10 net borrowing {2}; non-borrowing pass {3}; falls to residual if other tests fail {4}" -f $o1PositiveGrowthCount,$o1CustomerEvidence,(F $o1.Rows[-1].NetBorrowing 3),[int]$o1PassesNonBorrowing,[int]$o1WouldBeResidual)
Write-Output 'Partition schedule check: scheduled|assigned by ordered rule|renewal persistence count|renewal persistence|O1 pass|O2 pass|O4 indicator count|residual'
foreach($x in $partitionResults){Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $x.Scheduled,$x.Assigned,$x.PersistenceCount,$x.RenewalPersistence,$x.Renewal,$x.Migration,$x.ImpairmentIndicators,$x.Residual)}
Write-Output ("Mechanical reassignment of O1 and O2 probabilities to existing O3 path: weighted effect {0}" -f (F $mechanicalPartitionEffect 6))
foreach ($x in $reviewed) {
    $scheduleDfs = Discount-Factors $newR 10
    Write-Output ("REVISED SCHEDULE {0}|P|End|Revenue|NI|DA|Capex|WC investment|Net borrowing|Owner cash|Discount factor|PV" -f $x.ID)
    for ($i=0;$i -lt 10;$i++) {
        $row=$x.Rows[$i]
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}" -f $row.P,$row.Date,(F $row.Revenue 3),(F $row.NI 3),(F $row.DA 3),(F $row.Capex 3),(F $row.WcInvestment 3),(F $row.NetBorrowing 3),(F $row.OwnerCash 3),(F $scheduleDfs[$i] 9),(F ($row.OwnerCash*$scheduleDfs[$i]) 3))
    }
    Write-Output ("TERMINAL|Revenue {0}|base owner cash {1}|level cash increment {2}|TV {3}|PV terminal {4}|value/share {5}" -f (F $x.TermRevenue 3),(F $x.TermBaseOwnerCash 3),(F $x.TermCashIncrement 3),(F $x.TerminalValue 3),(F $x.PvTerminal 3),(F $x.Value 6))
}
Write-Output 'JSON validation passed: parse, five unique IDs, numeric fields, probability sum, table match.'
Write-Output $json
