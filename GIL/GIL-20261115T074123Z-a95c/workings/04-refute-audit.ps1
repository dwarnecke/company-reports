$ErrorActionPreference = 'Stop'

# Gildan Activewear Inc. refutation audit, valuation date 2026-11-15.
# Monetary figures are USD millions except per-share values.
# This script imports only the model's stated scenario-driver arrays, then
# independently rebuilds every schedule, bridge, balance sheet and valuation.

function D([string]$Value) { return [decimal]$Value }
function Df([decimal]$Rate, [int]$Period) {
    $factor = D '1'
    for ($i = 1; $i -le $Period; $i++) { $factor *= ((D '1') + $Rate) }
    return $factor
}
function N([decimal]$Value) { return ('{0:N6}' -f $Value) }
function AbsD([decimal]$Value) { if ($Value -lt 0) { return -$Value } return $Value }

# Required decimal self-test.
$selfTest = (D '1.25') + (D '2.75')
if ($selfTest -ne (D '4.00')) { throw 'Decimal self-test failed' }

# Import the stated driver arrays. Suppress the model's output; none of its
# schedule rows or valuation results are used as audit inputs.
. .\03-model-dcf.ps1 | Out-Null
$driverScenarios = @($scenarios)
$reportedResults = @{}
foreach ($x in $results) { $reportedResults[$x.Scenario.Id] = $x }
$reportedO6 = $o6
$reportedWeighted = $weightedValue

# Independently transcribed constants and opening balances.
$auditTreasury = D '0.0515'
$auditErp = D '0.0441'
$auditR = $auditTreasury + $auditErp
$auditG = D '0.0200'
$auditShares = D '186.837581'
$auditExcessCash = D '49.908'
$auditHeldForSaleOther = D '46.712'
$auditMinimumCash = D '200.000'
$auditOpeningNwc = (D '1004.899') + (D '3.094') + (D '2068.292') + (D '215.628') - (D '1156.257')
$auditOpeningLongAssets = ((D '1308.420') + (D '222.187') + (D '2983.727') + (D '857.264') + (D '35.462') + (D '88.676')) - ((D '309.027') + (D '367.213') + (D '27.415') + (D '103.621') + (D '37.069'))
$auditOpeningIc = $auditMinimumCash + $auditOpeningNwc + $auditOpeningLongAssets
$auditOpeningDebt = D '3480.813'
$auditL = $auditOpeningDebt / $auditOpeningIc

# Independent TTM re-derivation: FY2025 + 9M2026 - 9M2025.
$ttm = [ordered]@{}
$ttm.Revenue = (D '3619.236') + (D '4215.067') - (D '2540.743')
$ttm.NetIncomeTotal = (D '398.879') + (D '143.626') - (D '342.766')
$ttm.NetIncomeContinuing = (D '393.935') + (D '288.474') - (D '342.766')
$ttm.Da = (D '147.566') + (D '179.007') - (D '105.072')
$ttm.Capex = (D '113.807') + (D '78.495') - (D '81.885')
$ttm.WcInvestment = (D '11.177') + (D '-100.459') - (D '229.504')
$ttm.OwnerCashTotal = $ttm.NetIncomeTotal + $ttm.Da - $ttm.Capex - $ttm.WcInvestment
$ttm.OwnerCashContinuing = $ttm.NetIncomeContinuing + $ttm.Da - $ttm.Capex - $ttm.WcInvestment

# Recurring costs omitted from the model's path to net income. The receivables
# discount belongs in operating margin under the policy; lease interest remains
# below operating income. Rates use reported 9M2026 continuing revenue.
$nineMonthRevenue = D '4215.067'
$arDiscountReported = D '26.887'
$leaseInterestReported = D '11.593'
$arDiscountRate = $arDiscountReported / $nineMonthRevenue
$leaseInterestRate = $leaseInterestReported / $nineMonthRevenue

function Audit-Ratio($Scenario, [string]$Name, [int]$Index, [bool]$HoldPreFade) {
    $j = if ($HoldPreFade -and $Index -ge 5) { 4 } else { $Index }
    return $Scenario.$Name[$j]
}

function Audit-Scenario($Scenario, [bool]$CorrectFinanceCosts, [bool]$AddHeldForSale, [bool]$FixedReceivableCapacity, [bool]$HoldPreFade) {
    $rows = @()
    $wholesale = D '0'; $retail = D '0'
    $debt = $auditOpeningDebt
    $nwc = $auditOpeningNwc
    $longAssets = $auditOpeningLongAssets
    $pv = D '0'
    $balanceErrorMax = D '0'
    $bridgeErrorMax = D '0'
    $debtErrorMax = D '0'
    $capacity = D '1125.000'
    $reportedSoldReceivables = D '875.900'
    $revenueBase = D '5450.000'
    $priorCapacityShortfall = D '0'

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $wholesale = $Scenario.P1Wholesale
            $retail = $Scenario.P1Retail
        } else {
            $wp = Audit-Ratio $Scenario 'WholesalePrice' $i $HoldPreFade
            $wv = Audit-Ratio $Scenario 'WholesaleVolume' $i $HoldPreFade
            $rp = Audit-Ratio $Scenario 'RetailPrice' $i $HoldPreFade
            $rv = Audit-Ratio $Scenario 'RetailVolume' $i $HoldPreFade
            $wholesale = $wholesale * ((D '1') + $wp) * ((D '1') + $wv)
            $retail = $retail * ((D '1') + $rp) * ((D '1') + $rv)
        }
        $revenue = $wholesale + $retail
        $opMargin = Audit-Ratio $Scenario 'OperatingMargin' $i $HoldPreFade
        $daRatio = Audit-Ratio $Scenario 'DaRatio' $i $HoldPreFade
        $capexRatio = Audit-Ratio $Scenario 'CapexRatio' $i $HoldPreFade
        $nwcRatio = Audit-Ratio $Scenario 'NwcRatio' $i $HoldPreFade
        $otherRatio = Audit-Ratio $Scenario 'OtherRatio' $i $HoldPreFade
        $taxRate = Audit-Ratio $Scenario 'TaxRate' $i $HoldPreFade
        $interestRate = Audit-Ratio $Scenario 'InterestRate' $i $HoldPreFade

        $baseOperatingIncome = $revenue * $opMargin
        $arDiscount = if ($CorrectFinanceCosts) { $revenue * $arDiscountRate } else { D '0' }
        $leaseInterest = if ($CorrectFinanceCosts) { $revenue * $leaseInterestRate } else { D '0' }
        $operatingIncome = $baseOperatingIncome - $arDiscount
        $interest = $debt * $interestRate
        $pretax = $operatingIncome - $interest - $leaseInterest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { D '0' }
        $netIncome = $pretax - $tax
        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $baseEndingNwc = $revenue * $nwcRatio
        $desiredSoldReceivables = $reportedSoldReceivables * $revenue / $revenueBase
        $capacityShortfall = if ($FixedReceivableCapacity -and $desiredSoldReceivables -gt $capacity) { $desiredSoldReceivables - $capacity } else { D '0' }
        $endingNwc = $baseEndingNwc + $capacityShortfall
        $wcInvestment = $endingNwc - $nwc
        $other = $revenue * $otherRatio
        $netInvestment = $capex - $da + $wcInvestment + $other
        $netBorrowing = $auditL * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing
        $endingDebt = $debt + $netBorrowing
        $endingLongAssets = $longAssets + $capex - $da + $other
        $endingIc = $auditMinimumCash + $endingNwc + $endingLongAssets

        $balanceError = AbsD ($endingIc - ($auditMinimumCash + $endingNwc + $endingLongAssets))
        $bridgeError = AbsD ($ownerCash - ($netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing))
        $debtError = AbsD ($endingDebt - ($debt + $netBorrowing))
        if ($balanceError -gt $balanceErrorMax) { $balanceErrorMax = $balanceError }
        if ($bridgeError -gt $bridgeErrorMax) { $bridgeErrorMax = $bridgeError }
        if ($debtError -gt $debtErrorMax) { $debtErrorMax = $debtError }

        $df = Df $auditR ($i + 1)
        $pv += $ownerCash / $df
        $rows += [pscustomobject]@{
            Period=($i+1); Revenue=$revenue; OperatingIncome=$operatingIncome; TaxRate=$taxRate
            NetIncome=$netIncome; Da=$da; Capex=$capex; WcInvestment=$wcInvestment
            Other=$other; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; EndingNwc=$endingNwc; EndingLongAssets=$endingLongAssets
            EndingIc=$endingIc; EndingDebt=$endingDebt; Nopat=($operatingIncome*((D '1')-$taxRate))
            CapacityShortfall=$capacityShortfall
        }
        $debt = $endingDebt; $nwc = $endingNwc; $longAssets = $endingLongAssets; $priorCapacityShortfall = $capacityShortfall
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ((D '1') + $auditG)
    $j = if ($HoldPreFade) { 4 } else { 9 }
    $terminalOpMargin = $Scenario.OperatingMargin[$j]
    $terminalDaRatio = $Scenario.DaRatio[$j]
    $terminalCapexRatio = $Scenario.CapexRatio[$j]
    $terminalNwcRatio = $Scenario.NwcRatio[$j]
    $terminalOtherRatio = $Scenario.OtherRatio[$j]
    $terminalTaxRate = $Scenario.TaxRate[$j]
    $terminalInterestRate = $Scenario.InterestRate[$j]
    $terminalArDiscount = if ($CorrectFinanceCosts) { $terminalRevenue * $arDiscountRate } else { D '0' }
    $terminalLeaseInterest = if ($CorrectFinanceCosts) { $terminalRevenue * $leaseInterestRate } else { D '0' }
    $terminalOperatingIncome = ($terminalRevenue * $terminalOpMargin) - $terminalArDiscount
    $terminalInterest = $last.EndingDebt * $terminalInterestRate
    $terminalPretax = $terminalOperatingIncome - $terminalInterest - $terminalLeaseInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $terminalTaxRate } else { D '0' }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDa = $terminalRevenue * $terminalDaRatio
    $terminalCapex = $terminalRevenue * $terminalCapexRatio
    $terminalBaseNwc = $terminalRevenue * $terminalNwcRatio
    $terminalDesiredSold = $reportedSoldReceivables * $terminalRevenue / $revenueBase
    $terminalCapacityShortfall = if ($FixedReceivableCapacity -and $terminalDesiredSold -gt $capacity) { $terminalDesiredSold - $capacity } else { D '0' }
    $terminalNwc = $terminalBaseNwc + $terminalCapacityShortfall
    $terminalWcInvestment = $terminalNwc - $last.EndingNwc
    $terminalOther = $terminalRevenue * $terminalOtherRatio
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOther
    $terminalNetBorrowing = $auditL * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOther + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($auditR - $auditG)
    $pvTerminal = $terminalValue / (Df $auditR 10)
    $extraAsset = if ($AddHeldForSale) { $auditHeldForSaleOther } else { D '0' }
    $equity = $pv + $pvTerminal + $auditExcessCash + $extraAsset
    $unfloored = $equity / $auditShares
    $perShare = if ($unfloored -lt 0) { D '0' } else { $unfloored }
    $terminalNopat = $terminalOperatingIncome * ((D '1') - $terminalTaxRate)
    $reinvestmentRate = $terminalNetInvestment / $terminalNopat
    $ronic = $auditG / $reinvestmentRate
    $terminalLongAssets = $last.EndingLongAssets + $terminalCapex - $terminalDa + $terminalOther
    $terminalIc = $auditMinimumCash + $terminalNwc + $terminalLongAssets
    $bsRonic = ($terminalNopat - $last.Nopat) / ($terminalIc - $last.EndingIc)

    return [pscustomobject]@{
        Id=$Scenario.Id; Probability=$Scenario.Probability; Rows=$rows; PvExplicit=$pv; PvTerminal=$pvTerminal
        Equity=$equity; Unfloored=$unfloored; PerShare=$perShare; TerminalOwnerCash=$terminalOwnerCash
        TerminalRevenue=$terminalRevenue; TerminalOperatingIncome=$terminalOperatingIncome; TerminalDebtInterest=$terminalInterest
        TerminalLeaseInterest=$terminalLeaseInterest; TerminalNetIncome=$terminalNetIncome; TerminalDa=$terminalDa
        TerminalCapex=$terminalCapex; TerminalWcInvestment=$terminalWcInvestment; TerminalOther=$terminalOther
        TerminalNetBorrowing=$terminalNetBorrowing; TerminalNopat=$terminalNopat; TerminalNetInvestment=$terminalNetInvestment
        TerminalRonic=$ronic; TerminalBsRonic=$bsRonic; TerminalCapacityShortfall=$terminalCapacityShortfall
        BalanceErrorMax=$balanceErrorMax; BridgeErrorMax=$bridgeErrorMax; DebtErrorMax=$debtErrorMax
    }
}

$baseAudit = @{}
$financeAudit = @{}
$correctedAudit = @{}
$capacityAudit = @{}
$preFadeAudit = @{}
foreach ($s in $driverScenarios) {
    $baseAudit[$s.Id] = Audit-Scenario $s $false $false $false $false
    $financeAudit[$s.Id] = Audit-Scenario $s $true $false $false $false
    $correctedAudit[$s.Id] = Audit-Scenario $s $true $true $false $false
    $capacityAudit[$s.Id] = Audit-Scenario $s $false $false $true $false
    $preFadeAudit[$s.Id] = Audit-Scenario $s $false $false $false $true
}

# Independent restructuring path.
$auditO6Revenue = D '4400'
$auditO6Interest = $auditOpeningDebt * (D '0.090')
$auditO6Ni = -$auditO6Interest
$auditO6OwnerCash = $auditO6Ni + ($auditO6Revenue*(D '0.040')) - ($auditO6Revenue*(D '0.015')) - (D '300') - (D '200')
$auditO6Pv = $auditO6OwnerCash / ((D '1') + $auditR)
$auditO6Unfloored = $auditO6Pv / $auditShares
$auditO6PerShare = if ($auditO6Unfloored -lt 0) { D '0' } else { $auditO6Unfloored }

$probabilitySum = D '0'
$weightedBase = D '0'
$weightedFinance = D '0'
$weightedCorrected = D '0'
$weightedCapacity = D '0'
foreach ($s in $driverScenarios) {
    $probabilitySum += $s.Probability
    $weightedBase += $s.Probability * $baseAudit[$s.Id].PerShare
    $weightedFinance += $s.Probability * $financeAudit[$s.Id].PerShare
    $weightedCorrected += $s.Probability * $correctedAudit[$s.Id].PerShare
    $weightedCapacity += $s.Probability * $capacityAudit[$s.Id].PerShare
}
$probabilitySum += D '0.03'
$weightedBase += (D '0.03') * $auditO6PerShare
$weightedFinance += (D '0.03') * $auditO6PerShare
$weightedCorrected += (D '0.03') * $auditO6PerShare
$weightedCapacity += (D '0.03') * $auditO6PerShare
if ($probabilitySum -ne (D '1')) { throw "Probability error: $probabilitySum" }

# O3's stated mechanism is persistent lower utilization, which is the research
# moat's own end condition. With no surviving terminal moat, require terminal
# reinvestment equal to g/r times corrected terminal NOPAT. Debt still funds L.
$o3Corrected = $correctedAudit['O3']
$o3RequiredTerminalNetInvestment = $o3Corrected.TerminalNopat * $auditG / $auditR
$o3AdditionalTerminalNetInvestment = $o3RequiredTerminalNetInvestment - $o3Corrected.TerminalNetInvestment
$o3TerminalOwnerCashMoatCap = $o3Corrected.TerminalOwnerCash - (((D '1') - $auditL) * $o3AdditionalTerminalNetInvestment)
$o3MoatCapOther = $o3Corrected.TerminalOther + $o3AdditionalTerminalNetInvestment
$o3MoatCapNetBorrowing = $o3Corrected.TerminalNetBorrowing + ($auditL * $o3AdditionalTerminalNetInvestment)
$o3MoatCapPvEffect = ($o3TerminalOwnerCashMoatCap - $o3Corrected.TerminalOwnerCash) / ($auditR - $auditG) / (Df $auditR 10)
$o3MoatCapPerShareEffect = $o3MoatCapPvEffect / $auditShares
$o3FullyCorrectedPerShare = $o3Corrected.PerShare + $o3MoatCapPerShareEffect
$fullyCorrectedWeighted = $weightedCorrected + ((D '0.18') * $o3MoatCapPerShareEffect)

# Period-one timing check.
$q4Mid = (D '5450.000') - (D '4215.100')
$futureQ4 = $q4Mid * (D '42') / (D '91')

Write-Output "SELF_TEST|$selfTest"
Write-Output "RATE|treasury=$auditTreasury|erp=$auditErp|r=$auditR"
Write-Output "OPENING|nwc=$(N $auditOpeningNwc)|longAssets=$(N $auditOpeningLongAssets)|IC=$(N $auditOpeningIc)|debt=$(N $auditOpeningDebt)|L=$(N $auditL)"
Write-Output "TTM|revenue=$(N $ttm.Revenue)|NI_total=$(N $ttm.NetIncomeTotal)|NI_cont=$(N $ttm.NetIncomeContinuing)|DA=$(N $ttm.Da)|capex=$(N $ttm.Capex)|WCinv=$(N $ttm.WcInvestment)|ownerCash_total=$(N $ttm.OwnerCashTotal)|ownerCash_cont=$(N $ttm.OwnerCashContinuing)"
Write-Output "OMITTED_COSTS|arRate=$(N $arDiscountRate)|leaseRate=$(N $leaseInterestRate)|totalRate=$(N ($arDiscountRate+$leaseInterestRate))"
Write-Output "RECEIVABLE_FUNDING|sold=$(N (D '875.900'))|recognizedGross=$(N (D '1023.380'))|fundedShare=$(N ((D '875.900')/((D '875.900')+(D '1023.380'))))|capacity=$(N (D '1125.000'))|capacityUsed=$(N ((D '875.900')/(D '1125.000')))"
Write-Output "TIMING|q4Mid=$(N $q4Mid)|futureQ4=$(N $futureQ4)|days=42/91"
foreach ($s in $driverScenarios) {
    $id = $s.Id
    $reported = $reportedResults[$id].PerShare
    $base = $baseAudit[$id].PerShare
    $fin = $financeAudit[$id].PerShare
    $corr = $correctedAudit[$id].PerShare
    $cap = $capacityAudit[$id].PerShare
    Write-Output "AUDIT|$id|reported=$(N $reported)|recomputed=$(N $base)|financeOnly=$(N $fin)|financeEffect=$(N ($fin-$base))|corrected=$(N $corr)|heldForSaleEffect=$(N ($corr-$fin))|capacityEffect=$(N ($cap-$base))|terminalCapacityShortfall=$(N $capacityAudit[$id].TerminalCapacityShortfall)|ronic=$(N $baseAudit[$id].TerminalRonic)|bsRonic=$(N $baseAudit[$id].TerminalBsRonic)|balanceError=$(N $baseAudit[$id].BalanceErrorMax)|bridgeError=$(N $baseAudit[$id].BridgeErrorMax)|debtError=$(N $baseAudit[$id].DebtErrorMax)"
    Write-Output "PREFADE|$id|reported=$(N $reportedResults[$id].PreFadePerShare)|recomputed=$(N $preFadeAudit[$id].PerShare)"
    Write-Output "CORRECTED_COMPONENTS|$id|explicitPV=$(N $correctedAudit[$id].PvExplicit)|terminalPV=$(N $correctedAudit[$id].PvTerminal)|excessCash=$(N $auditExcessCash)|heldForSale=$(N $auditHeldForSaleOther)|equity=$(N $correctedAudit[$id].Equity)|terminalOCF=$(N $correctedAudit[$id].TerminalOwnerCash)|terminalRONIC=$(N $correctedAudit[$id].TerminalRonic)|terminalBSRONIC=$(N $correctedAudit[$id].TerminalBsRonic)"
    Write-Output "CORRECTED_TERMINAL_BRIDGE|$id|revenue=$(N $correctedAudit[$id].TerminalRevenue)|opIncome=$(N $correctedAudit[$id].TerminalOperatingIncome)|debtInterest=$(N $correctedAudit[$id].TerminalDebtInterest)|leaseInterest=$(N $correctedAudit[$id].TerminalLeaseInterest)|NI=$(N $correctedAudit[$id].TerminalNetIncome)|DA=$(N $correctedAudit[$id].TerminalDa)|capex=$(N $correctedAudit[$id].TerminalCapex)|WCinv=$(N $correctedAudit[$id].TerminalWcInvestment)|other=$(N $correctedAudit[$id].TerminalOther)|netBorrow=$(N $correctedAudit[$id].TerminalNetBorrowing)|OCF=$(N $correctedAudit[$id].TerminalOwnerCash)"
    $p1 = $baseAudit[$id].Rows[0]
    $runRevenue = (D '1466.649') * (D '4')
    $guideMid = D '5450.000'
    $revenueVsRun = ($p1.Revenue / $runRevenue) - (D '1')
    $revenueVsGuide = ($p1.Revenue / $guideMid) - (D '1')
    Write-Output "P1_AUDIT|$id|revenue=$(N $p1.Revenue)|vsRun=$(N $revenueVsRun)|vsGuide=$(N $revenueVsGuide)|opMargin=$(N ($s.OperatingMargin[0]))|capexRatio=$(N ($s.CapexRatio[0]))|daRatio=$(N ($s.DaRatio[0]))|taxRate=$(N ($s.TaxRate[0]))"
}
Write-Output "AUDIT|O6|reported=$(N $reportedO6.PerShare)|recomputed=$(N $auditO6PerShare)|unfloored=$(N $auditO6Unfloored)"
Write-Output "P1_AUDIT|O6|revenue=$(N $auditO6Revenue)|vsRun=$(N (($auditO6Revenue/((D '1466.649')*(D '4')))-(D '1')))|vsGuide=$(N (($auditO6Revenue/(D '5450'))-(D '1')))|opMargin=0.000000|capexRatio=0.015000|daRatio=0.040000|taxRate=0.000000"
Write-Output "TOTAL|probability=$(N $probabilitySum)|reportedWeighted=$(N $reportedWeighted)|recomputedWeighted=$(N $weightedBase)|financeWeighted=$(N $weightedFinance)|financeEffect=$(N ($weightedFinance-$weightedBase))|correctedWeighted=$(N $weightedCorrected)|heldForSaleEffect=$(N ($weightedCorrected-$weightedFinance))|capacityWeighted=$(N $weightedCapacity)|capacityEffect=$(N ($weightedCapacity-$weightedBase))"
Write-Output "MOAT_CAP|O3|requiredNetInv=$(N $o3RequiredTerminalNetInvestment)|modeledCorrectedNetInv=$(N $o3Corrected.TerminalNetInvestment)|additional=$(N $o3AdditionalTerminalNetInvestment)|otherAfter=$(N $o3MoatCapOther)|netBorrowAfter=$(N $o3MoatCapNetBorrowing)|ownerCashBefore=$(N $o3Corrected.TerminalOwnerCash)|ownerCashAfter=$(N $o3TerminalOwnerCashMoatCap)|pvEffect=$(N $o3MoatCapPvEffect)|effectPS=$(N $o3MoatCapPerShareEffect)|fullyCorrectedPS=$(N $o3FullyCorrectedPerShare)|weightedEffect=$(N ((D '0.18')*$o3MoatCapPerShareEffect))|fullyCorrectedWeighted=$(N $fullyCorrectedWeighted)"
Write-Output "EXCESS_CASH_BOUND|perOperatingOutcome=$(N (-$auditExcessCash/$auditShares))|weighted=$(N (-(D '0.97')*$auditExcessCash/$auditShares))"
