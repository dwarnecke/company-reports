$ErrorActionPreference = 'Stop'

# USD billions except per share. Filed figures use the original statements' USD basis.
$date = [datetime]'2026-11-30'
$treasury = [decimal]0.0493
$equityPremium = [decimal]0.0462
$september = @{
    Cash=4.122; Securities=0.062; Restricted=2.282; Receivables=4.280; Prepaids=0.937
    Ppe=56.778; Cip=9.339; Land=0.133; Intangible=0.233; Indefinite=0.030; Goodwill=1.101
    OtherAssets=2.764; OperatingLeaseAsset=18.922; OperatingLeaseDebt=18.697
    Payable=2.928; Accrued=5.641; DeferredRevenue=10.002; OtherCurrent=2.015; CustomerCurrent=1.915
    OtherLong=0.319; DeferredTax=0.332; DebtBook=46.873; DebtFace=47.505; FinanceLeases=0.649
    CommonEquity=4.025; Strategic=0.356; StrategicVIE=0.098
    A=0.465847732; B=0.090277992; Options=0.023; Rsu=0.030; Warrants=0.004
    Accretion9m=0.204; PriorDeferredRevenue=8.185
}
$history = [ordered]@{
    Sales=[decimal[]]@(5.131,8.314,3.559); Ebit=[decimal[]]@(-0.046,0.014,0.044)
    Income=[decimal[]]@(-1.167,-2.075,-0.715); DA=[decimal[]]@(2.454,4.429,1.633)
    CashCapex=[decimal[]]@(10.309,23.558,6.249); SBC=[decimal[]]@(0.630,0.478,0.473)
    Acquisitions=[decimal[]]@(0.108,0,0.056)
    ReceivableCash=[decimal[]]@(-2.749,-1.134,-1.253); PrepaidCash=[decimal[]]@(-0.784,-1.053,-0.516)
    TradeCash=[decimal[]]@(0.253,0.613,0.333); DeferredCash=[decimal[]]@(4.174,3.492,1.402)
}
$expectedTtm = [decimal[]]@(9.886,-0.076,-2.527,5.250,27.618,0.635,0.052,-2.846)
$outcomeNames = [ordered]@{ W1='Workflow Adoption'; W2='Scarce Capacity'; W3='Competitive Compute'; W4='Delivery Retrenchment'; W5='Financial Restructuring' }
$reported = @{
    W1=[decimal[]]@(218.7379,215.5722,215.5654,202.2202,81.8026,80.5984)
    W2=[decimal[]]@(11.6629,11.6629,11.6602,0.0042,25.6068,23.9444)
    W3=[decimal[]]@(-111.2777,-111.2777,-111.2584,-116.3487,-168.3903,-169.6001)
    W4=[decimal[]]@(-120.6660,-120.6660,-120.6479,-124.4886,-210.2164,-211.2519)
    W5=[decimal[]]@(-36.6598)
}
$reportedStress = @{
    W1=[decimal[]]@(265.74,156.61,108.69,80.60); W2=[decimal[]]@(14.64,-10.24,-36.49,23.94)
    W3=[decimal[]]@(-118.66,-113.74,-124.60,-169.60); W4=[decimal[]]@(-126.81,-121.89,-128.84,-211.25)
}

function Check([decimal]$Actual, [decimal]$Expected, [string]$Label, [decimal]$Tolerance = 0.000000001) {
    if ([math]::Abs($Actual - $Expected) -gt $Tolerance) { throw "$Label ($Actual vs. $Expected)" }
}
function Cents([decimal]$Value) { [math]::Round($Value, 2) }
function Print-ReviewRow($Values) {
    ($Values | ForEach-Object { if ($_ -is [decimal]) { '{0:F6}' -f $_ } else { [string]$_ } }) -join ' | '
}

$known = [decimal]1
foreach ($year in 1,2) { $known *= 1 + [decimal]0.10 }
Check (121 / $known) 100 'Known two-year discount'

# Read only literal Model inputs. No Model, Refute or Compare valuation code runs here.
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$tokens = $null
$parseErrors = $null
$tree = [System.Management.Automation.Language.Parser]::ParseFile($modelPath,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Could not read Model drivers.' }
$drivers = @{}
foreach ($node in $tree.EndBlock.Statements) {
    if ($node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $node.Left.Extent.Text -in '$paths','$outlook','$bridge','$distress','$defaultProbability') {
        $literal = $node.Right.Expression
        if ($literal -is [System.Management.Automation.Language.ConvertExpressionAst]) { $literal = $literal.Child }
        $drivers[$node.Left.Extent.Text.TrimStart('$')] = $literal.SafeGetValue()
    }
}
if ($drivers.Count -ne 5) { throw 'Required Model driver sections are missing.' }
$pathDrivers = $drivers.paths
$q4 = $drivers.outlook
$bridge = $drivers.bridge
$distress = $drivers.distress
$goingConcerns = @('W1','W2','W3','W4')
$weights = [ordered]@{}
foreach ($id in $goingConcerns) { $weights[$id] = [decimal]$pathDrivers[$id].Probability }
$weights.W5 = [decimal]$drivers.defaultProbability

$rate = $treasury + $equityPremium
$federal = [decimal]0.21
$state = [decimal]0.03
$statutory = $federal + $state
$cashTaxFloor = [decimal]0.0015
$reserveMinimum = [decimal]1.5
$reserveRate = [decimal]0.025
$strategic = [decimal]$september.Strategic - [decimal]$september.StrategicVIE
$cashSeptember = [decimal]$september.Cash + [decimal]$september.Securities
$financingBook = [decimal]$september.DebtBook + [decimal]$september.FinanceLeases
$fundedCapital = $financingBook + [decimal]$september.CommonEquity - ($cashSeptember - $reserveMinimum + $strategic)
$leverage = $financingBook / $fundedCapital
$shares = [decimal]$september.A + [decimal]$september.B + [decimal]$september.Options + [decimal]$september.Rsu + [decimal]$september.Warrants
$leaseNet = [decimal]$september.OperatingLeaseAsset - [decimal]$september.OperatingLeaseDebt
$septemberWc = $reserveMinimum + [decimal]$september.Receivables + [decimal]$september.Prepaids -
    [decimal]$september.Payable - [decimal]$september.Accrued - [decimal]$september.DeferredRevenue - [decimal]$september.OtherCurrent
$septemberOther = [decimal]$september.OtherAssets + [decimal]$september.Goodwill - $strategic -
    [decimal]$september.OtherLong - [decimal]$september.DeferredTax
$openingLegacy = [decimal]$september.Ppe + [decimal]$september.Intangible
Check ($septemberWc + $septemberOther + $openingLegacy + [decimal]$september.Restricted + $leaseNet) $fundedCapital 'Filed operating balance'

$q4Sales = [decimal]$q4.FiscalRevenue - [decimal]$q4.NineMonthRevenue
$decemberSales = [decimal]$q4.DecemberArr / 12
$q4Ebit = [decimal]$q4.FullYearAdjEbit - [decimal]$q4.YtdAdjEbit - [decimal]$q4.Q4Sbc - [decimal]$q4.Q4AcquiredAmort - [decimal]$q4.Q4Transaction
$decemberCashCosts = [decimal]$q4.Site + [decimal]$q4.Engineering + [decimal]$q4.Sales + [decimal]$q4.General + [decimal]$q4.Q4Sbc/$q4Sales
$q4DaRatio = 1 - $decemberCashCosts - $q4Ebit/$q4Sales
$decemberCapex = ([decimal]$q4.FullYearCapex - [decimal]$q4.NineMonthDeployments + [decimal]$q4.Q4CipAllowance) / 3
$preSales = $q4Sales - $decemberSales
$preDa = $q4DaRatio * $preSales
$preIncome = $preSales * ($q4Ebit / $q4Sales - $cashTaxFloor) - [decimal]$q4.Q4Interest * 2 / 3
$preWc = [decimal]$bridge.ReceivablesPrepaids - [decimal]$bridge.TradeAccruals - [decimal]$bridge.DeferredRevenue
$cashStart = $cashSeptember + $preIncome + $preDa - 2*$decemberCapex - $preWc - [decimal]$bridge.Other + [decimal]$bridge.NetDebt
$excess = $cashStart - $reserveMinimum + $strategic * [decimal]0.50
$openingPpe = $openingLegacy + 2 * $decemberCapex - $preDa
$openingWc = $septemberWc + $preWc
$openingOther = $septemberOther + [decimal]$bridge.Other
$openingDebt = [decimal]$september.DebtFace + [decimal]$september.FinanceLeases + [decimal]$bridge.NetDebt
$openingDeferred = [decimal]$september.DeferredRevenue + [decimal]$bridge.DeferredRevenue
$openingEquity = $openingPpe + $openingWc + $openingOther + [decimal]$september.Restricted + $leaseNet - $openingDebt
$annualAccretion = [decimal]$september.Accretion9m / (([decimal]$september.DeferredRevenue + [decimal]$september.PriorDeferredRevenue) * [decimal]0.375)
Check ($q4Sales + [decimal]$q4.NineMonthRevenue) ([decimal]13.15) 'Fiscal revenue midpoint'
Check $openingDebt ([decimal]50.954) 'Opening face financing debt'
Check $shares ([decimal]0.613125724) 'Class A equivalents'
$historic = @{}
foreach ($field in $history.Keys) { $historic[$field] = $history[$field][0] + $history[$field][1] - $history[$field][2] }
$historic.WC = -($historic.ReceivableCash + $historic.PrepaidCash + $historic.TradeCash + $historic.DeferredCash)
$part = 0
foreach ($field in 'Sales','Ebit','Income','DA','CashCapex','SBC','Acquisitions','WC') {
    Check $historic[$field] $expectedTtm[$part++] "Trailing $field"
    Print-ReviewRow @('TTM', $field, $historic[$field])
}
Print-ReviewRow @('Opening', $rate,$leverage,$shares,$excess,$q4Sales,$decemberSales,$openingDebt,$annualAccretion)

$legacyRunoff = [decimal[]]@(0.13,0.16,0.17,0.17,0.15,0.13,0.06,0.02,0.01,0)
$otherCurrentRates = [decimal[]]@(0.060,0.040,0.025,0.015,0.010,0.008,0.006,0.005,0.005,0.005)
$vintages = @(@{ Life=6; Share=[decimal]0.70 },@{ Life=10; Share=[decimal]0.20 },@{ Life=4; Share=[decimal]0.10 })
$halfYearDa = [decimal]0
foreach ($vintage in $vintages) { $halfYearDa += $vintage.Share / (2 * $vintage.Life) }

function Review-Path([string]$ID, [decimal]$DiscountRate, [int]$Correction, [string]$Stress = 'Base') {
    $path = $pathDrivers[$ID]
    $g = [decimal]$path.G
    $ronic = $DiscountRate
    if ($Correction -eq 0 -and $ID -eq 'W1') { $ronic = [decimal]$path.PremiumReturn }
    $legacy = $openingPpe
    if ($Correction -ge 2) { $legacy -= [decimal]$september.Land + [decimal]$september.Indefinite }
    $accretionRate = [decimal]0
    if ($Correction -ge 3) { $accretionRate = $annualAccretion }
    $debt = $openingDebt
    $ppe = $openingPpe
    $equity = $openingEquity
    $wcPrior = $openingWc
    $otherBalance = $openingOther
    $advancePrior = $openingDeferred
    $taxLoss = [decimal]4.3
    $credit = [decimal]0.0315
    $unusedInterest = [decimal]0
    $factor = [decimal]1
    $present = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($i = 0; $i -lt 10; $i++) {
        $compute = [decimal]$path.GW[$i] * [decimal]$path.Price[$i]
        $workflow = [decimal]$path.Workflow[$i]
        $sales = $compute + $workflow
        $costRatio = [decimal]$path.Eng[$i] + [decimal]$path.Sales[$i] + [decimal]$path.General[$i] + [decimal]$path.Sbc[$i]
        $ebitda = $sales * (1 - $costRatio) - $compute * [decimal]$path.Site[$i] - $workflow * [decimal]0.16
        $capex = [decimal]0
        if ($i -lt $path.Capex.Count) { $capex = [decimal]$path.Capex[$i] }
        $otherInvestment = $sales * [decimal]$path.Other[$i]
        if ($i -eq 0) {
            $yearShare = [decimal]11 / 12
            $sales = $sales * $yearShare + $decemberSales
            $ebitda = $ebitda * $yearShare + $decemberSales * (1 - $decemberCashCosts)
            $capex = $capex * $yearShare + $decemberCapex
            $otherInvestment = $otherInvestment * $yearShare + [decimal]$q4.DecemberOther
        }
        $advances = $sales * [decimal]$path.Deposits[$i]
        $wc = [math]::Max($reserveMinimum, $sales * $reserveRate) + $sales *
            ([decimal]$path.AR[$i] - [decimal]$path.Trade[$i] - $otherCurrentRates[$i]) - $advances
        if ($Stress -eq 'Hold' -and $i -ge 5) {
            $anchor = $rows[4]
            $size = $sales / $anchor.Sales
            $ebitda = $size * $anchor.Ebitda
            $da = $size * $anchor.DA
            $capex = $size * $anchor.Capex
            $wc = $size * $anchor.WC
            $advances = $size * $anchor.Advances
        } else {
            $priorDa = $legacy * $legacyRunoff[$i]
            foreach ($previous in $rows) {
                $age = ($i + 1) - $previous.Period
                foreach ($vintage in $vintages) {
                    if ($age -gt $vintage.Life) { continue }
                    $depreciation = $previous.Capex * $vintage.Share / $vintage.Life
                    if ($age -eq $vintage.Life) { $depreciation /= 2 }
                    $priorDa += $depreciation
                }
            }
            if ($i -eq 9) {
                $earningsReinvestment = $g * (1 - $statutory) / $ronic
                $legacyDaWeight = 1 - $earningsReinvestment
                $capex = ($legacyDaWeight * $priorDa + $earningsReinvestment * $ebitda - ($wc - $wcPrior) - $otherInvestment) /
                    (1 - $legacyDaWeight * $halfYearDa)
            }
            $da = $priorDa + $capex * $halfYearDa
        }
        $ebit = $ebitda - $da
        $netPlant = $capex - $da
        $netInvestment = $netPlant + ($wc - $wcPrior) + $otherInvestment
        $draws = $leverage * $netInvestment
        if ($netInvestment -gt 0) {
            $eligible = [math]::Max([decimal]0, $netPlant) * [decimal]0.85 * [decimal]$path.Eligible
            if ($i -eq 0) { $eligible = [math]::Min($eligible, [decimal]$path.FirstCredit) }
            if ($Stress -eq 'NoDebt') { $eligible = [decimal]0 }
            $draws = [math]::Min($draws,$eligible)
        }
        $netBorrowing = [math]::Max(-$debt, $draws - [decimal]$path.Retirement[$i])
        $interest = $debt * [decimal]$path.Rate[$i]
        $advanceCost = $accretionRate * ($advances + $advancePrior) / 2
        $deduction = [math]::Min($interest + $unusedInterest, [decimal]0.30 * [math]::Max([decimal]0,$ebitda))
        $unusedInterest += $interest - $deduction
        $taxable = $ebit - $deduction
        $lossUsed = [math]::Min($taxLoss, [decimal]0.80 * [math]::Max([decimal]0,$taxable))
        $taxLoss += [decimal]0.50 * [math]::Max([decimal]0, -$taxable) - $lossUsed
        $fedTax = $federal * [math]::Max([decimal]0, $taxable - $lossUsed)
        $creditUsed = [math]::Min($fedTax,$credit)
        $credit -= $creditUsed
        $tax = [math]::Max($cashTaxFloor * $sales, $fedTax - $creditUsed + $state * [math]::Max([decimal]0,$ebit - $interest))
        $income = $ebit - $interest - $advanceCost - $tax
        $owner = $income - $netInvestment + $netBorrowing
        $factor *= 1 + $DiscountRate
        $present += $owner / $factor
        $ppe += $netPlant
        $otherBalance += $otherInvestment
        $debt += $netBorrowing
        $equity += $income - $owner
        Check ($ppe + $wc + $otherBalance + [decimal]$september.Restricted + $leaseNet) ($debt + $equity) "$ID annual operating balance"
        $rows.Add([pscustomobject]@{
            Period=$i+1; End=$date.AddYears($i+1); Sales=$sales; Ebitda=$ebitda; EBIT=$ebit; DA=$da; Capex=$capex
            WC=$wc; Advances=$advances; Other=$otherInvestment; Owner=$owner; Income=$income; Debt=$debt; Accretion=$advanceCost
        })
        $wcPrior = $wc
        $advancePrior = $advances
    }
    $exit = $rows[9]
    $terminalEbit = $exit.EBIT * (1 + $g)
    $terminalIncomeBeforeTax = $terminalEbit - $debt * [decimal]$path.Rate[9]
    $terminalTax = [math]::Max($cashTaxFloor * $exit.Sales * (1 + $g), $statutory * [math]::Max([decimal]0,$terminalIncomeBeforeTax))
    $terminalIncome = $terminalIncomeBeforeTax - $terminalTax - $accretionRate * $exit.Advances * (1 + $g/2)
    $terminalNopat = $terminalEbit * (1 - $statutory)
    $terminalInvestment = $g / $ronic * $terminalNopat
    if ($Stress -eq 'Hold' -and $Correction -le 3) {
        $terminalInvestment = ($exit.Capex - $exit.DA + $exit.Other) * (1 + $g) + $g * $exit.WC
    }
    $terminalBorrowing = $leverage * $terminalInvestment
    if ($Stress -eq 'NoDebt') { $terminalBorrowing = [math]::Min([decimal]0,$terminalBorrowing) }
    $terminalCash = $terminalIncome - $terminalInvestment + $terminalBorrowing
    $terminal = $terminalCash / ($DiscountRate - $g)
    $terminalPv = $terminal / $factor
    $raw = ($present + $terminalPv + $excess) / $shares
    return [pscustomobject]@{
        Rows=$rows; Return=$ronic; Investment=$terminalInvestment; Nopat=$terminalNopat; TerminalOwner=$terminalCash
        Discount=$factor; ExplicitPv=$present; TerminalPv=$terminalPv; Terminal=$terminal; Raw=$raw; Floor=[math]::Max([decimal]0,$raw)
    }
}

$terminalCases = [ordered]@{}
$changeAudit = @{}
$weightedSteps = [decimal[]]@(0,0,0,0)
foreach ($id in $goingConcerns) {
    $recomputedStages = @()
    foreach ($step in 0..3) {
        $stageCase = Review-Path $id $rate $step
        $recomputedStages += $stageCase
        Check $stageCase.Raw $reported[$id][$step] "$id stage $step before/after" ([decimal]0.00005)
        $weightedSteps[$step] += $weights[$id] * $stageCase.Floor
    }
    $base = Review-Path $id $rate 4
    $terminalCases[$id] = $base
    Check $base.Raw $stageCase.Raw "$id held-ratios change left base intact"
    Check $base.Investment (([decimal]$pathDrivers[$id].G / $base.Return) * $base.Nopat) "$id terminal reinvestment"
    if ($base.Rows[0].End -ne $date.AddYears(1) -or $base.Rows[9].End -ne $date.AddYears(10)) { throw "$id period timing" }
    $oldHeld = Review-Path $id $rate 3 'Hold'
    $held = Review-Path $id $rate 4 'Hold'
    Check $oldHeld.Raw $reported[$id][4] "$id R4 held before" ([decimal]0.00005)
    Check $held.Raw $reported[$id][5] "$id R4 held after" ([decimal]0.00005)
    $lower = Review-Path $id ($rate - [decimal]0.01) 4
    $higher = Review-Path $id ($rate + [decimal]0.01) 4
    $noDebt = Review-Path $id $rate 4 'NoDebt'
    $stresses = @($lower.Raw,$higher.Raw,$noDebt.Raw,$held.Raw)
    foreach ($i in 0..3) { Check (Cents $stresses[$i]) $reportedStress[$id][$i] "$id sensitivity $i" }
    foreach ($findingStep in 1..3) {
        if ($findingStep -eq 1 -and $id -ne 'W1') { continue }
        $changeAudit["R$findingStep/$id"] = @($recomputedStages[$findingStep-1],$recomputedStages[$findingStep])
    }
    $changeAudit["R4/$id"] = @($oldHeld,$held)
    Print-ReviewRow @($id, 'P1 sales / income / owner / accretion', $base.Rows[0].Sales,$base.Rows[0].Income,$base.Rows[0].Owner,$base.Rows[0].Accretion)
    Print-ReviewRow @($id, 'P11 NOPAT / investment / owner / terminal / explicit PV / TV PV / raw / floor', $base.Nopat,$base.Investment,$base.TerminalOwner,$base.Terminal,$base.ExplicitPv,$base.TerminalPv,$base.Raw,$base.Floor)
    Print-ReviewRow @($id, 'Held investment and raw before/after', $oldHeld.Investment,$held.Investment,$oldHeld.Raw,$held.Raw)
}

$recoveries = $cashStart + [decimal]$september.Restricted +
    ([decimal]$september.Ppe - [decimal]$september.Cip) * [decimal]$distress.WorkingGpuRecovery +
    ([decimal]$september.Cip + 2*$decemberCapex - $preDa) * [decimal]$distress.CipRecovery +
    ([decimal]$september.Receivables + [decimal]$bridge.ReceivablesPrepaids) * [decimal]$distress.ReceivableRecovery +
    [decimal]$september.Prepaids * [decimal]$distress.PrepaidRecovery +
    [decimal]$september.Intangible * [decimal]$distress.IntangibleRecovery +
    ([decimal]$september.OtherAssets - $strategic + [decimal]$bridge.Other) * [decimal]$distress.OtherRecovery + $strategic * [decimal]0.50
$dueBeforeCustomer = $openingDebt + [decimal]$september.Payable + [decimal]$september.Accrued + [decimal]$bridge.TradeAccruals +
    [decimal]$september.OtherLong + [decimal]$distress.LeaseRejection + $recoveries * [decimal]$distress.CostShare
$customerBefore = [decimal]$september.OtherCurrent + $openingDeferred * [decimal]$distress.CustomerCureShare
$customerAfter = [decimal]$september.CustomerCurrent + $openingDeferred * [decimal]$distress.CustomerCureShare
$separateCurrent = [decimal]$september.OtherCurrent - [decimal]$september.CustomerCurrent
$claims = $dueBeforeCustomer + $customerAfter + $separateCurrent
Check ($dueBeforeCustomer + $customerBefore) $claims 'R5 ordering, customer and other current claims'
$workoutRaw = ($recoveries - $claims) / $shares
Check $workoutRaw $reported.W5[0] 'W5 immediate residual' ([decimal]0.00005)
$terminalCases.W5 = [pscustomobject]@{ Raw=$workoutRaw; Floor=[math]::Max([decimal]0,$workoutRaw) }
Print-ReviewRow @('W5', 'Recoveries / claims / customer before / customer after / other current / raw', $recoveries,$claims,$customerBefore,$customerAfter,$separateCurrent,$workoutRaw)
Print-ReviewRow @('R1 / R2 / R3 signed weighted effect', ($weightedSteps[1]-$weightedSteps[0]),($weightedSteps[2]-$weightedSteps[1]),($weightedSteps[3]-$weightedSteps[2]))

$comparePath = Join-Path (Split-Path $PSScriptRoot -Parent) '05-compare.md'
$refutePath = Join-Path (Split-Path $PSScriptRoot -Parent) '04-refute.md'
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$arrow = [char]0x2192
$minus = [string][char]0x2212
$refuteChanges = @(Get-Content -Encoding UTF8 $refutePath | Where-Object { $_ -match '^\| R[1-4] \| W[1-4] \|' })
if ($refuteChanges.Count -ne $changeAudit.Count) { throw 'Refute change log row count' }
foreach ($changeRow in $refuteChanges) {
    $cell = $changeRow.Trim('|').Split('|').Trim()
    $priorAndAfter = $changeAudit["$($cell[0])/$($cell[1])"]
    if ($null -eq $priorAndAfter) { throw "Unexpected Refute change $changeRow" }
    $weight = $weights[$cell[1]].ToString('F2',$culture)
    if ($cell[2] -ne "$weight $arrow $weight") { throw "Refute change probability $changeRow" }
    $prices = [regex]::Matches($cell[3], '(\u2212?)\$(\d+\.\d\d)')
    foreach ($index in 0..1) {
        $modelValue = $priorAndAfter[$index]
        Check ([decimal]::Parse($prices[$index].Groups[2].Value,$culture)) (Cents $modelValue.Floor) "Refute floored change $changeRow"
        if ($prices.Count -eq 4) {
            $sign = [decimal]1
            if ($prices[2+$index].Groups[1].Value -eq $minus) { $sign = [decimal]-1 }
            Check ($sign * [decimal]::Parse($prices[2+$index].Groups[2].Value,$culture)) (Cents $modelValue.Raw) "Refute unfloored change $changeRow"
        }
    }
}
$compareSignpost = @(Get-Content -Encoding UTF8 $comparePath | Where-Object { $_ -match '^\| C8 \| W1,' })
if ($compareSignpost.Count -ne 1) { throw 'Compare change log for W1' }
$signpostValue = (Cents $terminalCases.W1.Floor).ToString('F2',$culture)
$signpostWeight = $weights.W1.ToString('F2',$culture)
$signpostTransition = '| {0} {2} {0} | ${1} {2} ${1} |' -f $signpostWeight,$signpostValue,$arrow
if (!$compareSignpost[0].EndsWith($signpostTransition)) { throw 'Compare signpost changed an outcome' }

$tableRows = @(Get-Content -Encoding UTF8 $comparePath | Where-Object { $_ -match '^\| W[1-5] \| [^|]+ \| 0\.\d{2} \| \$[\d.]+ \|$' })
if ($tableRows.Count -ne 5) { throw 'Expected one row for each outcome in Compare.' }
$usedIds = @{}
$rowsForJson = @()
$probabilitySum = [decimal]0
$weightedPrinted = [decimal]0
foreach ($tableRow in $tableRows) {
    $cell = $tableRow.Trim('|').Split('|').Trim()
    $id = $cell[0]
    $p = [decimal]::Parse($cell[2],$culture)
    $price = [decimal]::Parse($cell[3].TrimStart('$'),$culture)
    if ($usedIds.ContainsKey($id) -or $cell[1] -ne $outcomeNames[$id]) { throw "Invalid or repeated $id" }
    $usedIds[$id] = $true
    if ($p -le 0 -or $p % [decimal]0.05 -ne 0) { throw "Invalid probability step $id" }
    Check $p $weights[$id] "$id weight"
    Check $price (Cents $terminalCases[$id].Floor) "$id displayed outcome"
    $probabilitySum += $p
    $weightedPrinted += $p * $price
    $rowsForJson += ('  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $cell[1],$p.ToString('F2',$culture),$price.ToString('F2',$culture))
}
Check $probabilitySum 1 'Probability total'
Check (Cents $weightedPrinted) (Cents $weightedSteps[3]) 'Weighted effect of displayed rounding'
$json = "[`n" + ($rowsForJson -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $tableRows.Count) { throw 'JSON outcome count' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $row = $parsed[$i]
    $id = "W$($i+1)"
    if (($row.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $row.name -cne $outcomeNames[$id]) { throw 'JSON schema or name' }
    Check ([decimal]$row.probability) $weights[$id] "$id JSON probability"
    Check ([decimal]$row.fair_value) (Cents $terminalCases[$id].Floor) "$id JSON fair value"
}
Print-ReviewRow @('Probability / printed weighted / unrounded weighted', $probabilitySum,$weightedPrinted,$weightedSteps[3])
$json
