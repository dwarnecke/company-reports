[CmdletBinding()]
param([switch]$WriteTables)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
# All dollars in USD millions. Inputs from FY26 10-K, FY26 Q1 and year-end releases,
# the December debt filing and the Model's stated scenario judgments.
[decimal]$rate = [decimal]0.0484 + [decimal]0.0462
[decimal]$growth = 0.035
[decimal]$shareCount = [decimal]109.758673 + [decimal]0.5
[decimal]$stub = [decimal]76 / 92
[decimal]$oldDollarSales = 8989
[decimal]$normalizedSales = $oldDollarSales + 85
[decimal[]]$fiscalSegments = @(4185,2818,2071)
[decimal[]]$q1 = @(953,629,523)
[decimal[]]$histCogs = @(2276,847,1369)
[decimal[]]$histSga = @(801,637,344)
[decimal[]]$histEng = @(275,393,46)
[decimal[]]$otherSegment = @(0.0015,0.0035,0)
[decimal[]]$oldAmort = @(112,99,62,60,47,39,31,24,18,13)
[decimal[]]$factory = @(0,-0.003,0.022,0.012,0,-0.001,0,0,0,0)
[decimal[]]$utilization = @(0,-0.002,0.013,0.006,0,0,0,0,0,0)
[decimal]$historicalDebt = 709 + 2 + 2569
[decimal]$cashFloor = 400
[decimal]$creditorAdjustments = 277 + 36 + 145 + 85 + 21 + 2
[decimal]$bridge = 103 + 83 - $creditorAdjustments
[decimal]$capitalOpen = $historicalDebt + 3552 + 2 - 186 - (433 - $cashFloor) - 435 + $creditorAdjustments - 2
[decimal]$debtOpen = $historicalDebt + ([decimal]500 - [decimal]492.4) * [decimal]1.0733
[decimal]$l = $historicalDebt / $capitalOpen
[decimal]$arOpen = 1891 - 21
[decimal]$nonTradeWC = 242 - (493 - 26) - 403 - (522 - 87 - 21 - 33 - 85)
[decimal]$wcOpen = $cashFloor + $arOpen + 1316 - 1013 - 626 + $nonTradeWC
[decimal]$fixedOpen = 871
[decimal]$intangOpen = 3817 + 676
[decimal]$otherCapital = $capitalOpen - $wcOpen - $fixedOpen - $intangOpen
[decimal]$devicesContentA = 0.0025
[decimal]$devicesContentB = 0.004
[decimal]$commercialReserve = 0.008
[decimal]$laterCoreShift = -0.0075
[decimal]$continuingSaaSMix = 0.26
[decimal]$continuingServiceMix = 0.41
[decimal]$agiloxPrice = 220
[decimal]$agiloxFiscalSales = 45
[decimal]$agiloxAnnualization = 16
[decimal]$dealMultiple = 3.25
# Read only the prior Model's scenario input literals, never its output or calculation functions.
$parseErrors = $null
$tokens = $null
$tree = [System.Management.Automation.Language.Parser]::ParseFile(
    (Join-Path $PSScriptRoot '02-model-dcf.ps1'), [ref]$tokens, [ref]$parseErrors)
if ($parseErrors.Count) { throw $parseErrors[0] }
foreach ($inputName in @('scenarios','distress')) {
    $literal = $tree.Find({
        param($node)
        $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $node.Left.Extent.Text -eq ('$' + $inputName)
    }, $false)
    if (-not $literal) { throw "Missing Model forecast inputs $inputName" }
    . ([scriptblock]::Create($literal.Extent.Text))
}

function Assert-Close([decimal]$actual, [decimal]$expected, [string]$description) {
    if ([math]::Abs($actual - $expected) -gt [decimal]0.000000001) { throw "$description $actual vs $expected" }
}
Assert-Close (100 / ([decimal]1.1 * [decimal]1.1)) 82.64462809917 'Test discount'

function Delta-Check {
    param([string]$id, [int]$revision = 0, [decimal]$discount = $rate,
        [decimal]$debtFraction = $l, [switch]$hold, [decimal]$cycleShift = 0)
    if ($id -eq 'D') {
        [decimal]$discountFive = 1
        foreach ($yr in 1..5) { $discountFive /= 1 + $discount }
        [decimal]$residual = 650 * 6 + 200 - 300 - 6650 - 350
        return [pscustomobject]@{
            ID=$id; Value=0; PreFloor=$residual*$discountFive/$shareCount
            Name=$distress.Name; Prob=$distress.Prob; Rows=@()
        }
    }
    $inputCase = $scenarios[$id]
    [decimal[]]$cohorts = @($inputCase.Fiscal27[0],
        ($inputCase.Fiscal27[1] * (1 - $continuingSaaSMix)),
        ($inputCase.Fiscal27[1] * $continuingSaaSMix),
        ($inputCase.Fiscal27[2] * (1 - $continuingServiceMix)),
        ($inputCase.Fiscal27[2] * $continuingServiceMix))
    $categories = @('Devices','Control','Sites','Projects','Service')
    [int[]]$reportIndex = @(0,1,1,2,2)
    [decimal]$content = @{A=$devicesContentA; B=$devicesContentB; C=[decimal]0}[$id]
    [decimal[]]$quarterWeights = @(($q1[0]/$fiscalSegments[0]), ($q1[1]/$fiscalSegments[1]), ($q1[2]/$fiscalSegments[2]))
    [decimal]$priorSales = $normalizedSales
    [decimal]$debt = $debtOpen
    [decimal]$equityCapital = $capitalOpen - $debtOpen
    [decimal]$workingCapital = $wcOpen
    [decimal]$fixedAssets = $fixedOpen
    [decimal]$acquiredAssets = $intangOpen
    [decimal]$futureAcquiredDA = 0
    [decimal]$factor = 1
    [decimal]$pv = 0
    $rows = [System.Collections.Generic.List[object]]::new()
    foreach ($year in 1..10) {
        $i = $year - 1
        $j = [math]::Max(0,$year - 2)
        [decimal]$paidFee = [decimal]$inputCase.Fee / 100
        [decimal]$price = [decimal]$inputCase.Price[$j] / 100
        [decimal[]]$casePrices = @(($price+$content),$price,$paidFee,$price,$paidFee)
        [decimal]$dealSales = 0
        [decimal]$dealCost = $agiloxPrice
        if ($year -eq 1 -and $revision -eq 0) {
            # Reproduce the old additive, reported-segment calendarization for the baseline.
            [decimal[]]$blended = @($inputCase.Devices[0],
                ((1-$continuingSaaSMix)*[decimal]$inputCase.Control[0]+$continuingSaaSMix*[decimal]$inputCase.Sites[0]),
                ((1-$continuingServiceMix)*[decimal]$inputCase.Projects[0]+$continuingServiceMix*[decimal]$inputCase.Service[0]))
            foreach ($k in 0..4) {
                $s = $reportIndex[$k]
                $cohorts[$k] *= 1 + ($blended[$s]/100+$price)*$stub*$quarterWeights[$s]
            }
        }
        else {
            if ($year -gt 1) {
                $dealSales = $priorSales * [decimal]$inputCase.Deal
                if ($year -eq 3) { $dealSales /= 2 }
                $dealCost = $dealSales * $dealMultiple
            }
            foreach ($k in 0..4) {
                [decimal]$unit = [decimal]$inputCase[$categories[$k]][$j] / 100
                if ($k -in @(0,1,3)) {
                    if ($year -ge 5) { $unit += $laterCoreShift }
                    if ($year -eq 3) { $unit += $cycleShift }
                }
                [decimal]$inflation = (1+$unit)*(1+$casePrices[$k])-1
                if ($year -eq 1) { $inflation *= $stub * $quarterWeights[$reportIndex[$k]] }
                $cohorts[$k] *= 1 + $inflation
            }
        }
        if ($year -eq 1) { $cohorts[0] += $agiloxFiscalSales + $stub * [decimal]0.25 * 20 }
        if ($year -eq 2) { $cohorts[0] += $agiloxAnnualization }
        $cohorts[0] += $dealSales * [decimal]0.45
        $cohorts[2] += $dealSales * [decimal]0.55
        [decimal[]]$segment = @($cohorts[0],($cohorts[1]+$cohorts[2]),($cohorts[3]+$cohorts[4]))
        [decimal]$sales = $segment[0]+$segment[1]+$segment[2]
        [decimal]$transition = [decimal]$i/9
        [decimal]$cogs = 0
        [decimal]$sga = 0
        [decimal]$eng = 0
        [decimal]$other = 0
        foreach ($k in 0..2) {
            [decimal]$cycleCost = $factory[$i]
            if ($year -eq 3) { $cycleCost -= $cycleShift * [decimal]0.18 }
            $cogs += (1-$transition)*$segment[$k]*$histCogs[$k]/$fiscalSegments[$k] +
                $segment[$k]*($transition*[decimal]$inputCase.COGS[$k]+$cycleCost)
            $sga += (1-$transition)*$segment[$k]*$histSga[$k]/$fiscalSegments[$k] +
                $segment[$k]*($transition*([decimal]$inputCase.SGA[$k]+$commercialReserve)+$utilization[$i])
            $eng += (1-$transition)*$segment[$k]*$histEng[$k]/$fiscalSegments[$k] +
                $segment[$k]*$transition*[decimal]$inputCase.Eng[$k]
            $other += $segment[$k]*$otherSegment[$k]
        }
        [decimal]$acquiredAmort = $oldAmort[$i] + $futureAcquiredDA
        if ($revision -ge 2 -and $year -le 5) {
            $acquiredAmort += ($oldAmort[$i+1]-$oldAmort[$i])*$stub/4
        }
        $futureAcquiredDA += $dealCost/40
        [decimal]$ebit = $sales-$cogs-$sga-$eng+$other-$sales*[decimal]$inputCase.Corporate-$acquiredAmort
        [decimal]$cashCapex = $sales*[decimal]$inputCase.Capex[$i]/100
        [decimal]$daStep = @{A=[decimal]0.00036; B=[decimal]0.00086; C=[decimal]0.00026}[$id]
        [decimal]$da = $sales*([decimal]0.0205+$i*$daStep)+$acquiredAmort+11
        [decimal]$arRatio = (1-$transition)*$arOpen/$normalizedSales + $transition*[decimal]$inputCase.AR
        [decimal]$inventoryRatio = (1-$transition)*1316/4492 + $transition*[decimal]$inputCase.Inventory
        [decimal]$apRatio = (1-$transition)*1013/4492 + $transition*[decimal]$inputCase.AP
        [decimal]$depositRatio = (1-$transition)*626/$normalizedSales + $transition*[decimal]$inputCase.Deposits
        if ($year -eq 3) { $arRatio += 0.008; $inventoryRatio += 0.017; $depositRatio -= 0.007 }
        if ($year -eq 4) { $arRatio += 0.003; $inventoryRatio += 0.007; $depositRatio -= 0.002 }
        [decimal]$ar = $sales*$arRatio
        [decimal]$inventory = $cogs*$inventoryRatio
        [decimal]$ap = $cogs*$apRatio
        [decimal]$deposits = $sales*$depositRatio
        [decimal]$opCash = $cashFloor + [decimal]0.02*($sales-$normalizedSales)
        [decimal]$otherWC = $nonTradeWC*$sales/$normalizedSales
        [decimal]$endWC = $ar+$inventory-$ap-$deposits+$opCash+$otherWC
        if ($hold -and $year -ge 8) {
            $frozen = $rows[6]
            $ebit = $sales * $frozen.Ebit / $frozen.Sales
            $cashCapex = $sales * $frozen.Capex / $frozen.Sales
            $da = $sales * $frozen.DA / $frozen.Sales
            $otherWC += ($sales * $frozen.WC / $frozen.Sales) - $endWC
            $endWC = $sales * $frozen.WC / $frozen.Sales
        }
        [decimal]$credit = 0
        if ($year -le 4) { $credit = 3 }
        [decimal]$interestRate = ((6-[math]::Min($i,6))*[decimal]0.042+[math]::Min($i,6)*[decimal]$inputCase.MatureInterest)/6
        [decimal]$taxRate = ((4-[math]::Min($i,4))*[decimal]0.20+[math]::Min($i,4)*[decimal]$inputCase.MatureTax)/4
        [decimal]$interest = $debt*$interestRate
        [decimal]$tax = ($ebit-$interest)*$taxRate-$credit
        [decimal]$ni = $ebit-$interest-$tax
        [decimal]$wcChange = $endWC-$workingCapital
        [decimal]$netInvestment = $cashCapex+$dealCost+$wcChange-$da
        [decimal]$borrowing = $debtFraction*$netInvestment
        [decimal]$cash = $ni+$da-$cashCapex-$wcChange-$dealCost+$borrowing
        $factor /= 1+$discount
        [decimal]$present = $factor*$cash
        $pv += $present
        $debt += $borrowing
        [decimal]$softwareSpend = 11*$sales/$normalizedSales
        $fixedAssets += $cashCapex-($da-$acquiredAmort-11)-$softwareSpend
        $acquiredAssets += $dealCost+$softwareSpend-$acquiredAmort-11
        $equityCapital += $ni-$cash
        [decimal]$capital = $endWC+$fixedAssets+$acquiredAssets+$otherCapital
        Assert-Close $capital ($debt+$equityCapital) "$id P$year capital"
        Assert-Close $endWC ($ar+$inventory-$ap-$deposits+$opCash+$otherWC) "$id P$year working capital"
        $rows.Add([pscustomobject]@{
            Period=$year; Sales=$sales; Growth=$sales/$priorSales-1; Devices=$segment[0]; Control=$cohorts[1]
            PaidSoftware=$cohorts[2]; Projects=$cohorts[3]; FieldService=$cohorts[4]
            Cogs=$cogs; Sga=$sga; Eng=$eng; AcqAmort=$acquiredAmort
            Ebit=$ebit; Interest=$interest; Tax=$tax; NI=$ni; NOPAT=$ebit*(1-$taxRate)
            DA=$da; Capex=$cashCapex; ChangeWC=$wcChange; Deals=$dealCost; NetInvestment=$netInvestment
            Borrow=$borrowing; CF=$cash; PV=$present; WC=$endWC; Assets=$fixedAssets; Intangibles=$acquiredAssets
            Capital=$capital; Debt=$debt; Equity=$equityCapital; TaxRate=$taxRate; InterestRate=$interestRate
        })
        $workingCapital = $endWC
        $priorSales = $sales
    }
    $last = $rows[9]
    [decimal]$return = [decimal]0.15
    if ($id -eq 'C') { $return = $discount }
    [decimal]$termNOPAT = $last.NOPAT*(1+$growth)
    [decimal]$termNI = $termNOPAT-$last.Debt*$last.InterestRate*(1-$last.TaxRate)
    [decimal]$termI = ($growth / $return) * $termNOPAT
    [decimal]$termBorrow = $debtFraction*$termI
    [decimal]$termCF = $termNI-$termI+$termBorrow
    [decimal]$termValue = $termCF/($discount-$growth)
    [decimal]$termPV = $factor*$termValue
    [decimal]$beforeFloor = ($pv+$termPV+$bridge)/$shareCount
    [pscustomobject]@{
        ID=$id; Name=$inputCase.Name; Prob=$inputCase.Prob; Value=[math]::Max([decimal]0,$beforeFloor)
        PreFloor=$beforeFloor; Rows=$rows; R=$return; TerminalNI=$termNI; TerminalNOPAT=$termNOPAT
        TerminalInvestment=$termI; TerminalBorrow=$termBorrow; TerminalCF=$termCF; TerminalValue=$termValue
        TerminalPV=$termPV; ExplicitPV=$pv; ReinvestRate=$growth/$return
    }
}
function Get-Weighted($cases,[switch]$printed) {
    [decimal]$sum=0
    foreach ($item in $cases) {
        [decimal]$value=$item.Value
        if ($printed) { $value=[decimal]::Round($value,2) }
        $sum += $item.Prob*$value
    }
    $sum
}
$ids = @('A','B','C','D')
$baseline = @(foreach ($id in $ids) { Delta-Check -id $id })
$firstFix = @(foreach ($id in $ids) { Delta-Check -id $id -revision 1 })
$final = @(foreach ($id in $ids) { Delta-Check -id $id -revision 2 })
[decimal]$probTotal=0
[decimal]$rareProbability=0
foreach ($item in $final) { if ($item.Prob -lt [decimal]0.10) { $rareProbability += $item.Prob } }
foreach ($item in $final) {
    $probTotal += $item.Prob
    [decimal]$gridProbability = $item.Prob
    # Research assigned the separately sized 1% distress tail out of the 15% erosion bucket.
    if ($item.ID -eq 'C') { $gridProbability += $rareProbability }
    if ($item.Prob -ge 0.1 -and ($gridProbability % [decimal]0.05)) { throw 'Probability step' }
    if ($item.Prob % [decimal]0.01) { throw 'Probability precision' }
}
Assert-Close $probTotal 1 'Probability sum'
$published = @(239.00,351.53,136.72,0)
for ($i=0; $i -lt 4; $i++) { Assert-Close ([decimal]::Round($baseline[$i].Value,2)) ([decimal]$published[$i]) 'Original value replication' }
'Original weighted {0:F8}, after F1 {1:F8}, after F2 {2:F8}, weighted from rounded outcome inputs {3:F8}' -f
    (Get-Weighted $baseline),(Get-Weighted $firstFix),(Get-Weighted $final),(Get-Weighted $final -printed)
$runs = foreach ($position in 0..3) {
    $o = $final[$position]
    $id = $o.ID
    $minus = Delta-Check -id $id -revision 2 -discount ($rate-[decimal]0.01)
    $plus = Delta-Check -id $id -revision 2 -discount ($rate+[decimal]0.01)
    $zero = Delta-Check -id $id -revision 2 -debtFraction 0
    $held = Delta-Check -id $id -revision 2 -hold
    if ($id -ne 'D') {
        $stressHalf = Delta-Check -id $id -revision 2 -cycleShift -0.10
        [decimal]$shock = -0.10 * ([decimal]-0.24-$o.Rows[2].Growth)/($stressHalf.Rows[2].Growth-$o.Rows[2].Growth)
        $tail = Delta-Check -id $id -revision 2 -cycleShift $shock
        Assert-Close $tail.Rows[2].Growth -0.24 'Exact severe sales stress'
        Assert-Close $o.TerminalInvestment ($growth/$o.R*$o.TerminalNOPAT) 'Terminal net investment'
        Assert-Close $zero.Rows[9].Debt $debtOpen 'No borrowing'
        Assert-Close ($held.Rows[9].Ebit/$held.Rows[9].Sales) ($held.Rows[6].Ebit/$held.Rows[6].Sales) 'Hold margin'
        Assert-Close ($held.Rows[9].Capex/$held.Rows[9].Sales) ($held.Rows[6].Capex/$held.Rows[6].Sales) 'Hold capex'
        Assert-Close ($held.Rows[9].DA/$held.Rows[9].Sales) ($held.Rows[6].DA/$held.Rows[6].Sales) 'Hold D&A'
        Assert-Close ($held.Rows[9].WC/$held.Rows[9].Sales) ($held.Rows[6].WC/$held.Rows[6].Sales) 'Hold WC'
        [pscustomobject]@{
            ID=$id; Prob=$o.Prob; Name=$o.Name; Old=$baseline[$position].Value; F1=$firstFix[$position].Value
            Final=$o.Value; Minus=$minus.Value; Plus=$plus.Value; NoBuy=$zero.Value; Freeze=$held.Value
            Stress=$tail.Value; StressUnits=$shock; OldP1=$baseline[$position].Rows[0].Sales
            P1=$o.Rows[0].Sales; P2=$o.Rows[1].Sales; P5=$o.Rows[4].Sales; P10=$o.Rows[9].Sales
            Gap5=$o.Rows[4].Sales/[decimal]$scenarios[$id].Target[0]-1; Gap10=$o.Rows[9].Sales/[decimal]$scenarios[$id].Target[1]-1
            P10Margin=$o.Rows[9].Ebit/$o.Rows[9].Sales; P10Growth=$o.Rows[9].Growth
            AddedMargin=($o.Rows[9].Ebit-$o.Rows[4].Ebit)/($o.Rows[9].Sales-$o.Rows[4].Sales)
        }
    }
    else {
        [pscustomobject]@{
            ID=$id; Prob=$o.Prob; Name=$o.Name; Old=$baseline[$position].Value; F1=$firstFix[$position].Value
            Final=$o.Value; Minus=$minus.Value; Plus=$plus.Value; NoBuy=$zero.Value; Freeze=$held.Value
            Stress=0; StressUnits=0; OldP1=0; P1=0; P2=0; P5=0; P10=0; Gap5=0; Gap10=0; P10Margin=0; P10Growth=0; AddedMargin=0
        }
    }
}
$runs | Format-Table ID,Prob,Old,F1,Final,Minus,Plus,NoBuy,Freeze,Stress -AutoSize | Out-String
$runs | Format-Table ID,OldP1,P1,P2,P5,P10,Gap5,Gap10,P10Margin,P10Growth,AddedMargin -AutoSize | Out-String
'Opening capital {0:F2}, L {1:G}, debt {2:F8}, NWC {3:F2}, other operating assets {4:F2}, cash/claims bridge {5:F2}' -f
    $capitalOpen,$l,$debtOpen,$wcOpen,$otherCapital,$bridge
'Distress unfloored per share {0:F2}' -f $final[3].PreFloor
if ($WriteTables) {
    $runs | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation -Encoding UTF8
    foreach ($item in $final[0..2]) {
        $item.Rows | Export-Csv (Join-Path $PSScriptRoot ('03-refute-schedule-'+$item.ID+'.csv')) -NoTypeInformation -Encoding UTF8
    }
    $final[0..2] | Select-Object ID,TerminalNI,TerminalNOPAT,TerminalInvestment,TerminalBorrow,TerminalCF,TerminalValue,TerminalPV,ExplicitPV,ReinvestRate |
        Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation -Encoding UTF8
}
