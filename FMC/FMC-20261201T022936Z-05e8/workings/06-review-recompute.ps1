# Rebuild FMC's valuation from the Model driver's declarations and the applied findings.
# Use only input assignments from Model. No earlier forecast or arithmetic is executed.
$sourceModel = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$inputNames = 'treasury','erp','valuationDate','shares','rateShock','opening','fourthQuarter','common','probabilities','scenarios','distress'
$modelAst = [System.Management.Automation.Language.Parser]::ParseFile($sourceModel, [ref]$null, [ref]$null)
$declarations = @($modelAst.EndBlock.Statements | Where-Object {
    $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and
    $_.Left -is [System.Management.Automation.Language.VariableExpressionAst] -and
    $_.Left.VariablePath.UserPath -in $inputNames
})
if ($declarations.Count -ne $inputNames.Count) { throw 'Cannot load the original driver declarations.' }
. ([scriptblock]::Create(($declarations.Extent.Text -join "`n")))

# September Form 10-Q balance sheet and Notes 9, 11 and 13, and FY2025 Form 10-K Note 10.
$filedCurrentDebt = [decimal] 222.8
$filedNoncurrentDebt = [decimal] 3954.9
$debtIssueCosts = [decimal] 43.7
$noteDiscount = [decimal] 1.3
$bondDiscount = [decimal] .1
$dividendPayable = [decimal] 12.6
$permitCarrying = [decimal] 28.3
$permitAnnual = [decimal] 1.5
$permitUndiscounted = [decimal] 75
$recordedOtherAssets = [decimal[]] @(472.6,21,388.6,435)
$recordedOtherLiabilities = [decimal[]] @(735.4,3.3,105,16.5,566,44.1,560.3)
$eventName = 'Creditor Restructuring'
$terminalCheckYears = 750

function Sum-Decimal([decimal[]] $Items) {
    [decimal] $sum = 0
    foreach ($item in $Items) { $sum += $item }
    $sum
}

function Check-Equal([decimal] $Actual, [decimal] $Expected, [string] $Context, [decimal] $Tolerance = .000000001) {
    if ([math]::Abs($Actual - $Expected) -gt $Tolerance) {
        throw "${Context}. Expected $Expected, got $Actual."
    }
}

function Get-DiscountSchedule([decimal] $DiscountRate, [int] $End) {
    [decimal] $step = 1 / (1 + $DiscountRate)
    [decimal] $factor = 1
    $factor
    for ($period = 1; $period -le $End; $period++) {
        $factor *= $step
        $factor
    }
}

Check-Equal (@(Get-DiscountSchedule .25 2)[2]) .64 'Known two-period discount'
$baseRate = $treasury + $erp
$baseFactors = @(Get-DiscountSchedule $baseRate $terminalCheckYears)
$permitYears = [int] ($permitUndiscounted / $permitAnnual)
$operatingCash = $opening.ForeignCash + $opening.DomesticOperatingCash
$excessCash = $opening.Cash - $operatingCash - $dividendPayable
$debtShare = $opening.Debt / ($opening.Debt + $opening.Common + $opening.Nci)
$faceDebt = $filedCurrentDebt + $filedNoncurrentDebt + $debtIssueCosts + $noteDiscount + $bondDiscount
$faceAdjustment = $faceDebt - $opening.Debt
$initialTrade = (Sum-Decimal $opening.TradeAssets) - (Sum-Decimal $opening.TradeLiabilities)
$priorOther = (Sum-Decimal $recordedOtherAssets) - (Sum-Decimal $recordedOtherLiabilities) +
    $opening.Environmental + $opening.Restructuring + $opening.Corteva
$decemberPart = $fourthQuarter.DecShare
$firstFiscalPart = 1 - $decemberPart * $fourthQuarter.NextYearQ4RevenueShare

Check-Equal ($filedCurrentDebt + $filedNoncurrentDebt) $opening.Debt 'Carrying debt from balance sheet'
Check-Equal $opening.OctoberDividend $dividendPayable 'October cash settlement'
Check-Equal (Sum-Decimal $common.EnvironmentalCash) $opening.Environmental 'Environmental estimate before the permit correction'

function Measure-OperatingCase(
    [string] $Id, [decimal] $DiscountRate, [int] $Revision,
    [switch] $NoBorrow, [switch] $Freeze
) {
    $driver = $scenarios[$Id]
    $factors = @(Get-DiscountSchedule $DiscountRate $terminalCheckYears)
    [decimal] $principal = $opening.Debt
    [decimal] $nwc = $initialTrade
    [decimal] $productive = $opening.ProductiveAssets
    [decimal] $held = $opening.IndiaNetAssets
    [decimal] $nonPermitReserve = $opening.Environmental
    [decimal] $permitReserve = 0
    if ($Revision -ge 2) {
        $permitReserve = $permitCarrying
        $nonPermitReserve -= $permitReserve
    }
    $permitShare = $permitReserve / $opening.Environmental
    [decimal] $projectReserve = $opening.Restructuring
    [decimal] $advance = $opening.Corteva
    [decimal] $otherOperating = $priorOther
    [decimal] $commonEquity = $opening.Common - $excessCash - $dividendPayable
    if ($Revision -ge 4) {
        $otherOperating += $dividendPayable
        $commonEquity += $dividendPayable
    }
    $initialNet = $operatingCash + $nwc + $productive + $held + $otherOperating -
        ($nonPermitReserve + $permitReserve + $projectReserve + $advance)
    $initialEquity = $commonEquity
    Check-Equal $initialNet ($principal + $commonEquity + $opening.Nci) "$Id opening balance"

    [decimal] $core = $decemberPart * ($fourthQuarter.Revenue - $fourthQuarter.NewActiveSales) +
        $firstFiscalPart * $driver.Fiscal27Legacy
    [decimal] $launch = $decemberPart * $fourthQuarter.NewActiveSales + $firstFiscalPart * $driver.Fiscal27New
    [decimal] $decemberOperatingProfit = $decemberPart * ($fourthQuarter.AdjustedEbitda - $fourthQuarter.Da)
    [decimal] $fiscalOperatingMargin = $driver.Fiscal27Gross - $driver.Fiscal27Sga - $driver.Fiscal27Research
    [decimal] $stubEbit = $decemberOperatingProfit + $firstFiscalPart * $fiscalOperatingMargin *
        ($driver.Fiscal27Legacy + $driver.Fiscal27New)

    $forecast = @(for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        $ratioYear = $period
        if ($Freeze) { $ratioYear = [math]::Min($period,$common.PreFadePeriod) }
        if ($period -eq 1) {
            $sales = $core + $launch
            $ebit = $stubEbit
            $da = $decemberPart * $fourthQuarter.Da + $firstFiscalPart * $fourthQuarter.NextYearDa
            $capex = $decemberPart * ($fourthQuarter.AnnualCapexGuidanceMid - $fourthQuarter.YtdCapex) +
                $firstFiscalPart * $driver.Fiscal27Capex
        } else {
            $core *= 1 + $driver.LegacyGrowth[$period - 2] / 100
            $launch *= 1 + $driver.NewGrowth[$period - 2] / 100
            $sales = $core + $launch
            $j = $ratioYear - 2
            $ebit = $sales * ($driver.Gross[$j] - $driver.Sga[$j] - $driver.Research[$j]) / 100
            $da = $sales * $driver.Da[$j] / 100
            $capex = $sales * $driver.Capex[$j] / 100
        }
        $ebitda = $ebit + $da
        $interest = $principal * $driver.Coupon[$i] / 100
        $preTaxIncome = $ebit - $interest
        $tax = [math]::Max([decimal] 0, $preTaxIncome * $driver.Tax[$i] / 100)
        $netCommon = $preTaxIncome - $tax - $sales * $common.NciRate
        $yearEndTrade = $sales * $driver.Wc[$ratioYear - 1] / 100
        $cleanup = $common.EnvironmentalCash[$i] * (1 - $permitShare)
        $fee = [decimal] 0
        if ($Revision -ge 2) { $fee = $permitAnnual }
        $otherUses = $cleanup + $fee + $driver.Restructuring[$i] + $driver.CortevaUse[$i] + $driver.Software[$i]
        $netInvestment = $capex - $da + ($yearEndTrade - $nwc) + $otherUses
        $beforeFinancing = $netCommon - $netInvestment
        $sweepPct = $common.DebtRepaymentShare
        $earlyThrough = 3
        if ($Id -eq 'C') { $earlyThrough = $common.SalePeriod }
        if ($period -le $earlyThrough) { $sweepPct = $driver.EarlyCashSweep }
        $sweep = [math]::Max([decimal] 0,$beforeFinancing) * $sweepPct
        $draw = [decimal] 0
        if (!$NoBorrow) {
            $draw = [math]::Max([decimal] 0,[math]::Min($driver.CreditLimit[$i],
                [math]::Min($common.IncrementalLeverageLimit * $ebitda - $principal,$debtShare * $netInvestment)))
        }
        $ownerCash = $beforeFinancing + $draw - $sweep
        $principal += $draw - $sweep
        if ($period -eq 1) {
            $principal -= $common.SaleProceeds
            $commonEquity += $common.SaleProceeds - $held - $common.DelawareBasis
            $productive -= $common.DelawareBasis
            $held = 0
        }
        $nwc = $yearEndTrade
        $productive += $capex + $driver.Software[$i] - $da
        $advance -= $driver.CortevaUse[$i]
        $nonPermitReserve -= $cleanup
        $projectPaidFromReserve = [math]::Min($projectReserve,$driver.Restructuring[$i])
        $projectReserve -= $projectPaidFromReserve
        $commonEquity += $netCommon - $ownerCash - $fee - ($driver.Restructuring[$i] - $projectPaidFromReserve)
        $netAssets = $operatingCash + $productive + $nwc + $otherOperating + $held -
            ($nonPermitReserve + $permitReserve + $advance + $projectReserve)
        Check-Equal $netAssets ($principal + $commonEquity + $opening.Nci) "$Id closing balance, period $period"
        [pscustomobject] @{
            Period = $period; Date = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Revenue = $sales; Ebit = $ebit; Ebitda = $ebitda; IncomeToCommon = $netCommon
            OwnerCash = $ownerCash; OwnerPv = $ownerCash * $factors[$period]
            Debt = $principal; NetAssets = $netAssets; CommonEquity = $commonEquity
            Environmental = $nonPermitReserve + $permitReserve; Restructuring = $projectReserve; Advance = $advance
        }
    })

    $growth = $driver.LongGrowth
    $matureTax = $driver.Tax[9] / 100
    $terminalNopat = $forecast[-1].Ebit * (1 + $growth) * (1 - $matureTax)
    $terminalInvestment = $terminalNopat * $growth / $DiscountRate
    $paidToMinority = $forecast[-1].Revenue * (1 + $growth) * $common.NciRate
    $couponAfterTax = $driver.Coupon[9] / 100 * (1 - $matureTax)
    [decimal] $firstDraw = 0
    if (!$NoBorrow) { $firstDraw = $debtShare * $terminalInvestment }
    $terminalCarry = $forecast[-1].Debt
    $permitTail = [decimal] 0
    $terminalCashAtStart = $terminalNopat - $paidToMinority - $terminalInvestment + $firstDraw
    $uncorrectedTerminal = ($terminalCashAtStart - $terminalCarry * $couponAfterTax) / ($DiscountRate - $growth)
    $terminal = $uncorrectedTerminal
    if ($Revision -ge 1) {
        # Sum the actual after-tax opening-debt interest stream and finite permit separately.
        $terminal = [decimal] 0
        [decimal] $grow = 1
        for ($t = 1; $t -le $terminalCheckYears; $t++) {
            $terminal += ($terminalCashAtStart * $grow - $terminalCarry * $couponAfterTax) * $factors[$t]
            $terminalCarry += $firstDraw * $grow
            $grow *= 1 + $growth
            if ($Revision -ge 2 -and $t -le ($permitYears - 10)) { $permitTail += $permitAnnual * $factors[$t] }
        }
        $terminal -= $permitTail
    }

    $ownersPeriods = 10
    [decimal] $closingEv = 0
    [decimal] $closingDebt = 0
    [decimal] $closingCash = 0
    $continuingPv = $terminal * $factors[10]
    if ($Id -eq 'C') {
        $ownersPeriods = $common.SalePeriod
        $close = $forecast[$ownersPeriods - 1]
        $closingEv = $common.SaleMultiple * $forecast[$ownersPeriods].Ebitda
        $closingDebt = $close.Debt
        if ($Revision -ge 3) { $closingDebt += $faceAdjustment }
        $closingCash = $closingEv - ($closingDebt + $close.Environmental + $close.Restructuring + $close.Advance + $opening.Nci)
        $continuingPv = $closingCash * $factors[$ownersPeriods]
    }
    $cashPv = Sum-Decimal $forecast[0..($ownersPeriods - 1)].OwnerPv
    $valueRaw = ($cashPv + $continuingPv + $excessCash) / $shares
    [pscustomobject] @{
        Id = $Id; Raw = $valueRaw; Value = [math]::Max([decimal] 0,$valueRaw)
        OpeningNetAssets = $initialNet; OpeningCommonEquity = $initialEquity
        CashPv = $cashPv; ContinuingPv = $continuingPv; ClosingEv = $closingEv
        ClosingDebt = $closingDebt; ClosingCash = $closingCash; Terminal = $terminal
        PermitTail = $permitTail; TerminalNopat = $terminalNopat; TerminalInvestment = $terminalInvestment
        TerminalBorrowing = $firstDraw; OpeningTerminalDebt = $forecast[-1].Debt; Forecast = $forecast
    }
}

function Measure-Distress([decimal] $DiscountRate, [int] $Revision) {
    $debtClaim = $opening.Debt
    if ($Revision -ge 3) { $debtClaim = $faceDebt }
    $pool = $distress.SustainableEbitda * $distress.EnterpriseMultiple +
        $distress.IndiaNetProceeds + $distress.DelawareNetProceeds + $excessCash
    $claims = $debtClaim + $distress.DipAndAdministration + $distress.CortevaClaim +
        $distress.EstateEnvironmentalClaim + $opening.Nci
    $raw = ($pool - $claims) * (@(Get-DiscountSchedule $DiscountRate $distress.EventPeriod)[$distress.EventPeriod]) / $shares
    [pscustomobject] @{ Id = 'D'; Pool = $pool; Claims = $claims; Residual = $pool - $claims; Raw = $raw; Value = [math]::Max([decimal] 0,$raw) }
}

$revisionNames = 'Model','R1','R2','R3','C1'
$reportFiles = '03-model.md','04-refute.md','05-compare.md'
$reportRows = @{}
$sensitivityRows = @{}
$loggedChanges = @{}
foreach ($file in $reportFiles) {
    $contents = Get-Content (Join-Path (Split-Path $PSScriptRoot -Parent) $file) -Encoding UTF8
    foreach ($line in $contents) {
        if ($line -match '^\|\s*([A-D])\s*\|\s*([A-Za-z ]+?)\s*\|\s*(\d\.\d{2})\s*\|\s*\$(\d+\.\d{2})\s*\|') {
            $reportRows["$file/$($Matches[1])"] = @{
                Name = $Matches[2]; Probability = [decimal] $Matches[3]; Value = [decimal] $Matches[4]
            }
        }
        if ($line -match '^\|\s*([RC]\d+)\s*\|\s*([A-D])\s*\|\s*(\d\.\d{2})\s*\D+\s*(\d\.\d{2})\s*\|\s*\$(\d+\.\d{2})\s*\D+\s*\$(\d+\.\d{2})') {
            $loggedChanges["$($Matches[1])/$($Matches[2])"] = [decimal[]] @($Matches[3],$Matches[4],$Matches[5],$Matches[6])
        }
        if ($line -match '^\|\s*([A-C])\s*\|\s*\$(\d+\.\d{2})\s*\|\s*\$(\d+\.\d{2})\s*\|\s*\$(\d+\.\d{2})\s*\|\s*\$(\d+\.\d{2})\s*\|') {
            $sensitivityRows["$file/$($Matches[1])"] = [decimal[]] @($Matches[2],$Matches[3],$Matches[4],$Matches[5])
        }
    }
}

$runs = @{}
for ($revision = 0; $revision -lt $revisionNames.Count; $revision++) {
    $key = $revisionNames[$revision]
    $runs[$key] = [ordered] @{}
    foreach ($id in $probabilities.Keys) {
        if ($id -eq 'D') { $runs[$key][$id] = Measure-Distress $baseRate $revision }
        else { $runs[$key][$id] = Measure-OperatingCase $id $baseRate $revision }
    }
}
$needsLog = @{
    R1 = @('A','B'); R2 = @('A','B','C'); R3 = @('C','D'); C1 = @('A','B','C')
}
$publishedEffects = @{ R1 = [decimal] -1.03944; R2 = [decimal] -.00114; R3 = [decimal] -.01209; C1 = [decimal] 0 }
$weights = @{}
for ($revision = 0; $revision -lt $revisionNames.Count; $revision++) {
    $key = $revisionNames[$revision]
    $weights[$key] = Sum-Decimal @(foreach ($id in $probabilities.Keys) {
        $probabilities[$id] * $runs[$key][$id].Value
    })
    if ($revision -eq 0) { continue }
    $priorKey = $revisionNames[$revision - 1]
    foreach ($id in $needsLog[$key]) {
        $change = $loggedChanges["$key/$id"]
        if ($null -eq $change) { throw "Missing documented change for $key/$id." }
        Check-Equal $change[0] $probabilities[$id] "$key $id prior probability"
        Check-Equal $change[1] $probabilities[$id] "$key $id probability"
        Check-Equal $change[2] ([math]::Round($runs[$priorKey][$id].Value,2)) "$key $id prior value"
        Check-Equal $change[3] ([math]::Round($runs[$key][$id].Value,2)) "$key $id reported value"
    }
    $effect = $weights[$key] - $weights[$priorKey]
    Check-Equal ([math]::Round($effect,5)) $publishedEffects[$key] "$key weighted effect"
    [pscustomobject] @{ Finding = $key; Before = $weights[$priorKey]; After = $weights[$key]; Effect = $effect }
}

$expectedProbabilities = [decimal[]] @(.25,.45,.05,.25)
Check-Equal (Sum-Decimal @($probabilities.Values)) 1 'Probability total'
$culture = [System.Globalization.CultureInfo]::InvariantCulture
$printedRows = @(for ($i = 0; $i -lt $probabilities.Count; $i++) {
    $id = @($probabilities.Keys)[$i]
    $probability = $probabilities[$id]
    Check-Equal $probability $expectedProbabilities[$i] "$id Weigh probability"
    if ($probability % [decimal] .05 -ne 0 -and ($probability -ge .10 -or $probability % [decimal] .01 -ne 0)) {
        throw "Probability increment invalid for $id."
    }
    $name = $eventName
    if ($id -ne 'D') { $name = $scenarios[$id].Name }
    $value = [math]::Round($runs.C1[$id].Value, 2)
    for ($j = 0; $j -lt $reportFiles.Count; $j++) {
        $peer = $reportRows["$($reportFiles[$j])/$id"]
        if ($null -eq $peer -or $peer.Name -cne $name) { throw "Missing or different $id name in $($reportFiles[$j])." }
        Check-Equal $peer.Probability $probability "$id probability in $($reportFiles[$j])"
        $stageKey = @('Model','R3','C1')[$j]
        Check-Equal $peer.Value ([math]::Round($runs[$stageKey][$id].Value,2)) "$id value in $($reportFiles[$j])"
    }
    [pscustomobject] @{ ID = $id; Name = $name; Probability = $probability; Value = $value }
})

foreach ($id in $scenarios.Keys) {
    $case = $runs.C1[$id]
    $low = Measure-OperatingCase $id ($baseRate - $rateShock) 4
    $high = Measure-OperatingCase $id ($baseRate + $rateShock) 4
    $noBorrow = Measure-OperatingCase $id $baseRate 4 -NoBorrow
    $freeze = Measure-OperatingCase $id $baseRate 4 -Freeze
    $recomputed = $low.Value,$high.Value,$noBorrow.Value,$freeze.Value
    foreach ($file in $reportFiles[1..2]) {
        $published = $sensitivityRows["$file/$id"]
        if ($null -eq $published) { throw "Missing sensitivity row for $id in $file." }
        for ($i = 0; $i -lt $recomputed.Count; $i++) {
            Check-Equal ([math]::Round($recomputed[$i],2)) $published[$i] "$id sensitivity $i in $file"
        }
    }
    [pscustomobject] @{
        ID = $id; P1End = $case.Forecast[0].Date; P1Revenue = $case.Forecast[0].Revenue
        P1OwnerCash = $case.Forecast[0].OwnerCash; P10End = $case.Forecast[-1].Date
        OpeningNetAssets = $case.OpeningNetAssets; OpeningCommonEquity = $case.OpeningCommonEquity
        CashPv = $case.CashPv; ContinuingPv = $case.ContinuingPv
        OpeningTerminalDebt = $case.OpeningTerminalDebt; Terminal = $case.Terminal
        TerminalNopat = $case.TerminalNopat; TerminalInvestment = $case.TerminalInvestment
        FirstTerminalBorrow = $case.TerminalBorrowing; PermitTail = $case.PermitTail
        ClosingEv = $case.ClosingEv; ClosingDebt = $case.ClosingDebt; ClosingCash = $case.ClosingCash
        UnroundedPerShare = $case.Value; Low = $low.Value; High = $high.Value
        NoBorrow = $noBorrow.Value; Freeze = $freeze.Value
    } | Format-List | Out-String
}

$weightedPrinted = Sum-Decimal @(foreach ($row in $printedRows) { $row.Probability * $row.Value })
Check-Equal ([math]::Round($weightedPrinted,2)) ([math]::Round($weights.C1,2)) 'Printed and unrounded weighted fair value to cents'
$jsonRows = @(foreach ($row in $printedRows) {
    $renderedName = ConvertTo-Json -InputObject $row.Name -Compress
    '  {"name": ' + $renderedName + ', "probability": ' + $row.Probability.ToString('0.00',$culture) +
        ', "fair_value": ' + $row.Value.ToString('0.00',$culture) + '}'
})
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $printedRows.Count) { throw 'JSON array count differs from the table.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $parsed[$i].name -cne $printedRows[$i].Name) { throw 'JSON keys or name differ from the table.' }
    Check-Equal $parsed[$i].probability $printedRows[$i].Probability 'JSON probability'
    Check-Equal $parsed[$i].fair_value $printedRows[$i].Value 'JSON fair value'
}
[pscustomobject] @{
    FaceDebt = $faceDebt; ExcessCash = $excessCash; Rate = $baseRate; Period2Factor = $baseFactors[2]
    Period10Factor = $baseFactors[10]; DistressOnDate = $valuationDate.AddYears($distress.EventPeriod).ToString('yyyy-MM-dd')
    DistressPool = $runs.C1.D.Pool; DistressClaims = $runs.C1.D.Claims; DistressRaw = $runs.C1.D.Raw
    WeightedUnrounded = $weights.C1; WeightedFromTable = $weightedPrinted
} | Format-List | Out-String
$printedRows | Format-Table -AutoSize | Out-String
$json
