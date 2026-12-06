[CmdletBinding()]
param([switch]$WriteSchedules)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

if (([decimal]'1.10' * [decimal]'1.10') -ne [decimal]'1.21' -or
    ([decimal]121 / [decimal]'1.21') -ne [decimal]100) {
    throw 'Decimal discounting check failed.'
}
$discountRate = $treasuryYield + $impliedPremium
$probabilitySum = [decimal]0
foreach ($probability in $probabilities.Values) { $probabilitySum += $probability }
if ($probabilitySum -ne [decimal]1) { throw 'Probabilities must sum to one.' }
$rowLookup = @{}
foreach ($line in $volumePlan) { $rowLookup["Volume/$($line.Id)/$($line.Year)"] = $line }
foreach ($line in $costPlan) { $rowLookup["Cost/$($line.Id)/$($line.Year)"] = $line }
$openingWC = $openingReceivables + $openingContractAssets + $openingInventory + $openingPrepaids -
    $openingPayables - $openingAdvances
$stub = $remainingQ4Days / $q4Days
$fy27Portion = ($fy27Days - $remainingQ4Days) / $fy27Days
$q4Corporate = $q4EngineContribution + $q4ComponentContribution - $q4ConsolidatedAdjusted

function Get-OperatingYear($Id, [int]$Year, $Inputs, [decimal]$Wage) {
    $planId = $Id
    if ($Year -eq 1) { $planId = 'X' }
    $p = $rowLookup["Volume/$planId/$Year"]
    $c = $rowLookup["Cost/$planId/$Year"]
    $progress = [decimal]($Year - 1) / [decimal]9
    $volumeFactor = [decimal]1 + ($Inputs.CommercialVolume - [decimal]1) * $progress
    $priceFactor = [decimal]1 + ($Inputs.CommercialPrice - [decimal]1) * $progress
    $otherFactor = [decimal]1 + ($Inputs.NoncommercialVolume - [decimal]1) * $progress
    switch ($Year) {
        3 {
            $volumeFactor *= $Inputs.RampVisitFactor
            $priceFactor *= $Inputs.RampScopeFactor
        }
        4 { $volumeFactor *= ($Inputs.RampVisitFactor + [decimal]1) / [decimal]2 }
        5 { $volumeFactor *= $Inputs.RecoveryFactor }
    }

    $leapFactor = [decimal]1 - $Inputs.LeapDelay * $leapDelayShape[$Year - 1]
    $visits = @(([decimal]$p.C * $volumeFactor), ([decimal]$p.L * $volumeFactor * $leapFactor), ([decimal]$p.O * $volumeFactor),
        ([decimal]$p.B * $otherFactor), ([decimal]$p.M * $otherFactor), ([decimal]$p.ShopOther * $otherFactor))
    $eventPrices = @(([decimal]$p.CP * $priceFactor), ([decimal]$p.LP * $priceFactor), ([decimal]$p.OP * $priceFactor),
        [decimal]$p.BP, [decimal]$p.MP, [decimal]$p.OtherP)

    $engineRevenue = [decimal]$p.Field
    $commercialRevenue = [decimal]$p.Field
    $materialShift = [decimal]$c.MaterialShift + $Inputs.MaterialsOffset * $progress
    $engineMaterial = [decimal]$p.Field * ($engineMaterials[6] + $materialShift)
    $engineLabor = [decimal]$p.Field * [decimal]'.16'
    for ($index = 0; $index -lt $visits.Count; $index++) {
        $eventRevenue = $visits[$index] * $eventPrices[$index]
        $engineRevenue += $eventRevenue
        if ($index -lt 3) { $commercialRevenue += $eventRevenue }
        $materialCost = $engineMaterials[$index] + $materialShift
        $hours = $engineHours[$index] * ([decimal]$c.HoursFactor + $Inputs.LaborHoursOffset * $progress)
        if ($Year -eq 3 -and $index -lt 3) {
            $scopeCut = [decimal]1 - $Inputs.RampScopeFactor
            # Less material and somewhat fewer paid hours on a lighter visit. The site's fixed costs stay.
            $materialCost -= $scopeCut * [decimal]'.10'
            $hours *= [decimal]1 - $scopeCut * [decimal]'.50'
        }
        $engineMaterial += $eventRevenue * $materialCost
        $engineLabor += $visits[$index] * $hours * $Wage / [decimal]1000000
    }
    $partCount = [decimal]$p.Parts * $otherFactor
    $componentRevenue = $partCount * [decimal]$p.PartP
    $componentMaterial = $componentRevenue * ($componentMaterials + $Inputs.ComponentCostOffset * $progress)
    $componentLabor = $partCount * $partHours * $Wage * ([decimal]$c.HoursFactor + $Inputs.LaborHoursOffset * $progress) / [decimal]1000000
    $engineSite = [decimal]$c.EngineSites + $engineRevenue * $Inputs.FixedCostOffset * $progress
    $componentSite = [decimal]$c.ComponentSites
    $engineOther = $engineRoyaltyWarranty * $engineRevenue
    $componentOther = $componentWarranty * $componentRevenue
    $revenue = $engineRevenue + $componentRevenue
    $corporate = $revenue * [decimal]$c.CorporateRate
    $sbc = $revenue * $Inputs.SBCRatio
    $recurring = $revenue * $Inputs.RecurringRatio
    $da = $revenue * ([decimal]$c.DA + $Inputs.DAOffset * $progress)
    $capex = $revenue * ([decimal]$c.Capex + $Inputs.CapexOffset * $progress)
    $license = $revenue * ([decimal]$c.Lic + $Inputs.LicenseOffset * $progress)
    if ($Year -eq 1) {
        $qe = $q4EngineRevenue / $engineRevenue
        $qc = $q4ComponentRevenue / $componentRevenue
        $q4EngineSite = $q4EngineRevenue - $q4EngineContribution - $qe * ($engineMaterial + $engineLabor + $engineOther)
        $q4ComponentSite = $q4ComponentRevenue - $q4ComponentContribution - $qc * ($componentMaterial + $componentLabor + $componentOther)
        $engineMaterial *= $fy27Portion + $stub * $qe
        $engineLabor *= $fy27Portion + $stub * $qe
        $engineOther *= $fy27Portion + $stub * $qe
        $componentMaterial *= $fy27Portion + $stub * $qc
        $componentLabor *= $fy27Portion + $stub * $qc
        $componentOther *= $fy27Portion + $stub * $qc
        $engineSite = $engineSite * $fy27Portion + $q4EngineSite * $stub
        $componentSite = $componentSite * $fy27Portion + $q4ComponentSite * $stub
        $corporate = $corporate * $fy27Portion + $q4Corporate * $stub
        $sbc = $sbc * $fy27Portion + $q4SBC * $stub
        $recurring = $recurring * $fy27Portion + $q4RecurringAdjustment * $stub
        $da = $da * $fy27Portion + $q4DA * $stub
        $capex = $capex * $fy27Portion + $q4PhysicalCapex * $stub
        $license = $license * $fy27Portion + $q4LicenseCapex * $stub
        $commercialRevenue *= $fy27Portion + $stub * $qe
        $engineRevenue = $engineRevenue * $fy27Portion + $q4EngineRevenue * $stub
        $componentRevenue = $componentRevenue * $fy27Portion + $q4ComponentRevenue * $stub
        $revenue = $engineRevenue + $componentRevenue
    }
    $commercialMix = $componentRepairCommercialShares[$Id]
    if ($Year -eq 1) { $commercialMix = [decimal]'.56' }
    $engineProfit = $engineRevenue - $engineMaterial - $engineLabor - $engineSite - $engineOther
    $componentProfit = $componentRevenue - $componentMaterial - $componentLabor - $componentSite - $componentOther
    $ebit = $engineProfit + $componentProfit - $corporate - $sbc - $recurring - $da
    [pscustomobject]@{
        Revenue = $revenue; Engine = $engineRevenue; Component = $componentRevenue
        Commercial = $commercialRevenue + $commercialMix * $componentRevenue
        C = $visits[0]; L = $visits[1]; O = $visits[2]; B = $visits[3]; M = $visits[4]; PartCount = $partCount
        EngineMaterial = $engineMaterial; EngineLabor = $engineLabor; EngineSite = $engineSite; EngineOther = $engineOther
        ComponentMaterial = $componentMaterial; ComponentLabor = $componentLabor; ComponentSite = $componentSite
        ComponentOther = $componentOther; EngineProfit = $engineProfit; ComponentProfit = $componentProfit
        Corp = $corporate; SBC = $sbc; Recurring = $recurring; DA = $da; Capex = $capex; License = $license
        EBIT = $ebit; WCRatio = [decimal]$c.WC + $Inputs.WCOffset * $progress
    }
}

function Get-EquityValue($Id, $Inputs, [decimal]$Rate, [bool]$NoBorrowing, [bool]$HoldRatios) {
    if ($Rate -le $Inputs.Growth) { throw 'Discount rate must exceed terminal growth.' }
    $cashAvailable = $septemberCash + $termIssue - $revolverRepayment - $repurchases
    $excess = [math]::Max([decimal]0, $cashAvailable - $Inputs.CashFloor)
    $operatingCash = $cashAvailable - $excess
    $reportedExcess = [math]::Max([decimal]0, $septemberCash - $Inputs.CashFloor)
    $debtShare = $septemberGrossDebt / ($septemberGrossDebt + $septemberEquity - $reportedExcess)
    if ($NoBorrowing) { $debtShare = [decimal]0 }
    $debt = $septemberGrossDebt + $termIssue - $revolverRepayment
    $factor = [decimal]1
    if ($Id -eq 'D') {
        for ($year = 1; $year -le $distressYear; $year++) { $factor *= [decimal]1 + $Rate }
        $residual = $Inputs.DistressProceeds - $distressPriorityClaims - $debt - $Inputs.DistressExtraDraw
        $unfloored = $residual / $factor / $shareCount
        return [pscustomobject]@{
            Id = $Id; Unfloored = $unfloored; PerShare = [math]::Max([decimal]0, $unfloored)
            Residual = $residual; Factor = $factor; Debt = $debt + $Inputs.DistressExtraDraw
        }
    }
    $equity = $septemberEquity - $repurchases - $excess
    $physical = $openingPhysical
    $intangible = $openingIntangible
    $wc = $openingWC
    $assets = $operatingCash + $openingReceivables + $openingContractAssets + $openingInventory + $openingPrepaids +
        $physical + $intangible + $goodwill + $leaseAsset + $otherAssets
    $liabilities = $openingPayables + $openingAdvances + $leaseLiability + $otherLiabilities + $debt - $debtCostOffset
    if ([math]::Abs($assets - $liabilities - $equity) -gt [decimal]'.000001') {
        throw "Opening balance does not reconcile: assets $assets, liabilities $liabilities, equity $equity."
    }
    $wage = $commercialWage
    $presentOperating = [decimal]0
    $lastRevenue = [decimal]6585
    $p1Revenue = [decimal]0
    $rows = @(
        for ($year = 1; $year -le 10; $year++) {
            $o = Get-OperatingYear $Id $year $Inputs $wage
            if ($year -eq 1) { $p1Revenue = $o.Revenue }
            $growth = $o.Revenue / $lastRevenue - [decimal]1
            $ebit = $o.EBIT
            if ($year -eq $preFadeYear) {
                $frozenMargin = $o.EBIT / $o.Revenue
                $frozenCapex = $o.Capex / $o.Revenue
                $frozenDA = $o.DA / $o.Revenue
                $frozenWC = $o.WCRatio
            }
            if ($HoldRatios -and $year -gt $preFadeYear) {
                $ebit = $o.Revenue * $frozenMargin
                $o.Capex = $o.Revenue * $frozenCapex
                $o.DA = $o.Revenue * $frozenDA
                $o.WCRatio = $frozenWC
            }

            $nextCash = $Inputs.CashFloor * ([decimal]1 + $cashSalesElasticity * ($o.Revenue / $p1Revenue - [decimal]1))
            if ($year -eq 1) { $nextCash = $Inputs.CashFloor }
            $receivableRatio = [decimal]'.130'
            $inventoryFactor = [decimal]'.178'
            $advanceRatio = [decimal]'.059'
            if ($year -eq 3) {
                $receivableRatio += [decimal]'.012'
                $inventoryFactor += [decimal]'.014'
                $advanceRatio -= [decimal]'.006'
            }
            $receivables = $o.Revenue * $receivableRatio
            $inventory = ($o.EngineMaterial + $o.ComponentMaterial) * $inventoryFactor
            $prepaids = $o.Revenue * [decimal]'.006'
            $payables = ($o.EngineMaterial + $o.ComponentMaterial) * [decimal]'.205' +
                ($o.EngineLabor + $o.ComponentLabor) * [decimal]'.095'
            $advances = $o.Revenue * $advanceRatio
            $nextWC = $o.Revenue * $o.WCRatio
            $contractAssets = $nextWC - $receivables - $inventory - $prepaids + $payables + $advances
            $wcInvestment = $nextWC - $wc + $nextCash - $operatingCash

            $interestRate = $Inputs.OpeningDebtRate
            if ($year -ge 5) {
                $interestRate = $Inputs.RefinanceRate
                if ($Id -eq 'B') { $interestRate -= [decimal]'.0025' }
                if ($Id -eq 'C') { $interestRate += [decimal]'.0075' }
            }
            $interest = $debt * $interestRate
            $pretax = $ebit - $interest
            $taxRate = $Inputs.LongTax
            if ($year -le 2) { $taxRate = $Inputs.ShortTax }
            $tax = [math]::Max([decimal]0, $pretax * $taxRate)
            $netIncome = $pretax - $tax
            $netInvestment = $o.Capex - $o.DA + $wcInvestment + $o.License
            $borrowing = $debtShare * $netInvestment
            $owner = $netIncome - $netInvestment + $borrowing

            $debt += $borrowing
            $equity += $netIncome - $owner
            $physical += $o.Capex - $o.DA * $physicalDAFraction
            $intangible += $o.License - $o.DA * ([decimal]1 - $physicalDAFraction)
            $operatingCash = $nextCash
            $wc = $nextWC
            $assets = $operatingCash + $receivables + $contractAssets + $inventory + $prepaids + $physical +
                $intangible + $leaseAsset + $goodwill + $otherAssets
            $liabilities = $payables + $advances + $leaseLiability + $otherLiabilities + $debt - $debtCostOffset
            $balanceError = $assets - $liabilities - $equity
            if ([math]::Abs($balanceError) -gt [decimal]'.000001') { throw "$Id P${year} balance error: $balanceError" }
            if ($contractAssets -lt 0 -or $physical -lt 0 -or $intangible -lt 0 -or $debt -lt 0) {
                throw "$Id P$year contains a negative asset or debt balance."
            }
            $factor *= [decimal]1 + $Rate
            $pv = $owner / $factor
            $presentOperating += $pv
            [pscustomobject][ordered]@{
                Year=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Revenue=$o.Revenue; Growth=$growth
                Engine=$o.Engine; Component=$o.Component; Commercial=$o.Commercial
                EngineMaterial=$o.EngineMaterial; EngineLabor=$o.EngineLabor; EngineSite=$o.EngineSite; EngineOther=$o.EngineOther
                ComponentMaterial=$o.ComponentMaterial; ComponentLabor=$o.ComponentLabor; ComponentSite=$o.ComponentSite
                ComponentOther=$o.ComponentOther; EngineContribution=$o.EngineProfit; ComponentContribution=$o.ComponentProfit
                Corporate=$o.Corp; SBC=$o.SBC; Recurring=$o.Recurring; EBIT=$ebit; Margin=$ebit/$o.Revenue
                Interest=$interest; PreTax=$pretax; Tax=$tax; NetIncome=$netIncome; DA=$o.DA; Capex=$o.Capex; License=$o.License
                WCInvestment=$wcInvestment; NetInvestment=$netInvestment; NewDebt=$borrowing; OwnerCF=$owner; Factor=$factor; PV=$pv
                OpCash=$operatingCash; Receivables=$receivables; ContractAssets=$contractAssets; Inventory=$inventory
                Prepaids=$prepaids; CurrentOpAssets=$receivables+$contractAssets+$inventory+$prepaids
                Payables=$payables; Advances=$advances; OpCurrentLiabilities=$payables+$advances; OpWC=$wc
                PPandE=$physical; Intangible=$intangible; GrossDebt=$debt; Equity=$equity; Assets=$assets
                Liabilities=$liabilities; BalanceError=$balanceError
                CFMVisits=$o.C; LEAPVisits=$o.L; OtherVisits=$o.O; BusinessJobs=$o.B; DefenseJobs=$o.M; Parts=$o.PartCount
            }
            $lastRevenue = $o.Revenue
            $wage *= [decimal]1 + $wageInflation
        }
    )
    $last = $rows[-1]
    $newReturn = $Rate
    if ($Id -eq 'B') { $newReturn = $Inputs.DirectReturn }
    $terminalRevenue = $last.Revenue * ([decimal]1 + $Inputs.Growth)
    $terminalEBIT = $terminalRevenue * $last.Margin
    $terminalInterest = $debt * $interestRate
    $terminalTax = [math]::Max([decimal]0, ($terminalEBIT - $terminalInterest) * $Inputs.LongTax)
    $terminalNI = $terminalEBIT - $terminalInterest - $terminalTax
    $terminalNopat = $terminalEBIT * ([decimal]1 - $Inputs.LongTax)
    $terminalInvestment = $Inputs.Growth / $newReturn * $terminalNopat
    $terminalBorrowing = $debtShare * $terminalInvestment
    $terminalOwnerCF = $terminalNI - $terminalInvestment + $terminalBorrowing
    $terminalValue = $terminalOwnerCF / ($Rate - $Inputs.Growth)
    $terminalPV = $terminalValue / $factor
    $unfloored = ($presentOperating + $terminalPV + $excess) / $shareCount
    [pscustomobject]@{
        Id=$Id; Rows=$rows; Rate=$Rate; Growth=$Inputs.Growth; NewReturn=$newReturn; ReinvestmentShare=$Inputs.Growth/$newReturn
        PVOperating=$presentOperating; PVTerminal=$terminalPV; TerminalValue=$terminalValue; TerminalRevenue=$terminalRevenue
        TerminalEBIT=$terminalEBIT; TerminalInterest=$terminalInterest; TerminalTax=$terminalTax
        TerminalNI=$terminalNI; TerminalNopat=$terminalNopat; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrowing
        TerminalCF=$terminalOwnerCF; Unfloored=$unfloored; PerShare=[math]::Max([decimal]0, $unfloored)
        Excess=$excess; L=$debtShare
    }
}

function Get-WeightedValue($Inputs) {
    $weightedValue = [decimal]0
    foreach ($id in $probabilities.Keys) {
        $result = Get-EquityValue $id $Inputs $discountRate $false $false
        $weightedValue += $probabilities[$id] * $result.PerShare
    }
    return $weightedValue
}

$base = @{}
$sensitivities = foreach ($id in $probabilities.Keys) {
    $base[$id] = Get-EquityValue $id $baseInputs $discountRate $false $false
    [pscustomobject][ordered]@{
        Id=$id; Probability=$probabilities[$id]; Base=$base[$id].PerShare; Unfloored=$base[$id].Unfloored
        Minus100BP=(Get-EquityValue $id $baseInputs ($discountRate - [decimal]'.01') $false $false).PerShare
        Plus100BP=(Get-EquityValue $id $baseInputs ($discountRate + [decimal]'.01') $false $false).PerShare
        NoBorrowing=(Get-EquityValue $id $baseInputs $discountRate $true $false).PerShare
        HoldRatios=(Get-EquityValue $id $baseInputs $discountRate $false $true).PerShare
    }
}

$screen = foreach ($range in $inputRanges) {
    $name = $range.Name
    $original = $baseInputs[$name]
    $baseInputs[$name] = [decimal]$range.Low
    $lowValue = Get-WeightedValue $baseInputs
    $baseInputs[$name] = [decimal]$range.High
    $highValue = Get-WeightedValue $baseInputs
    $baseInputs[$name] = $original
    [pscustomobject][ordered]@{
        Assumption=$name; Current=$original; Low=$range.Low; High=$range.High
        LowValue=$lowValue; HighValue=$highValue; Span=[math]::Abs($highValue-$lowValue)
    }
}
$weighted = [decimal]0
foreach ($id in $probabilities.Keys) { $weighted += $probabilities[$id] * $base[$id].PerShare }
$screen = $screen | Sort-Object -Property Span -Descending

function Format-Display([object]$Value) {
    if ($Value -is [decimal]) { return $Value.ToString('0.00', [cultureinfo]::InvariantCulture) }
    return [string]$Value
}

function ConvertTo-ModelTable($Rows, [string[]]$Columns) {
    '| ' + ($Columns -join ' | ') + ' |'
    '| ' + (($Columns | ForEach-Object { '---' }) -join ' | ') + ' |'
    foreach ($row in $Rows) {
        $cells = foreach ($column in $Columns) {
            if ($column -in 'Margin','Growth','NewReturn','ReinvestmentShare') {
                $row.$column.ToString('0.00%', [cultureinfo]::InvariantCulture)
            } else {
                Format-Display $row.$column
            }
        }
        '| ' + ($cells -join ' | ') + ' |'
    }
}

$operatingColumns = @('Year','Engine','Component','Revenue','EngineContribution','ComponentContribution','Corporate','SBC',
    'Recurring','DA','EBIT','Margin','Interest','Tax','NetIncome','Capex','WCInvestment','License','NewDebt','OwnerCF','PV')
$balanceColumns = @('Year','OpCash','CurrentOpAssets','OpCurrentLiabilities','OpWC','PPandE','Intangible','GrossDebt',
    'Liabilities','Equity','Assets','BalanceError')
$unitColumns = @('Year','CFMVisits','LEAPVisits','OtherVisits','BusinessJobs','DefenseJobs','Parts','Commercial')
$detailColumns = @('Year','EngineMaterial','EngineLabor','EngineSite','EngineOther','ComponentMaterial','ComponentLabor','ComponentSite','ComponentOther')
$terminalColumns = @('Id','NewReturn','ReinvestmentShare','TerminalRevenue','TerminalEBIT','TerminalInterest','TerminalTax',
    'TerminalNI','TerminalNopat','TerminalInvestment','TerminalBorrowing','TerminalCF','TerminalValue','PVOperating','PVTerminal')
$senColumns = @('Id','Probability','Base','Unfloored','Minus100BP','Plus100BP','NoBorrowing','HoldRatios')
$screenColumns = @('Assumption','Current','Low','High','LowValue','HighValue','Span')
$sizeAudit = foreach ($id in 'A','B','C') {
    $p5 = $base[$id].Rows[4].Revenue
    $p10 = $base[$id].Rows[9].Revenue
    $p5Gap = $p5 / [decimal]$researchSizes[$id][0] - [decimal]1
    $p10Gap = $p10 / [decimal]$researchSizes[$id][1] - [decimal]1
    if ([math]::Abs($p5Gap) -gt [decimal]'.25' -or [math]::Abs($p10Gap) -gt [decimal]'.25') {
        throw "Research size exception in $id. Document and authorize any deliberate size change in the inputs."
    }
    [pscustomobject]@{ Id=$id; P5=$p5; P5GapPct=$p5Gap*[decimal]100; P10=$p10; P10GapPct=$p10Gap*[decimal]100;
        P10GrowthPct=$base[$id].Rows[9].Growth*[decimal]100 }
}

$report = @(
    "Valuation date $($valuationDate.ToString('yyyy-MM-dd')); rate $discountRate; shares $shareCount; L $($base.A.L); excess $($base.A.Excess)"
    "Weighted value: $(Format-Display $weighted)"
    ''
    '## Sensitivities'
    ''
    ConvertTo-ModelTable $sensitivities $senColumns
    ''
    '## Terminal'
    ''
    ConvertTo-ModelTable @($base.A,$base.B,$base.C) $terminalColumns
    ''
    "D gross distributable estate $($baseInputs.DistressProceeds); secured debt $($base.D.Debt); other priority $distressPriorityClaims; residual $($base.D.Residual); discount divisor $($base.D.Factor)"
    ''
    '## One-at-a-time assumptions'
    ''
    ConvertTo-ModelTable $screen $screenColumns
    ''
    '## Revenue anchor check'
    ''
    ConvertTo-ModelTable $sizeAudit @('Id','P5','P5GapPct','P10','P10GapPct','P10GrowthPct')
    foreach ($id in 'A','B','C') {
        ''
        "## $id income and owner cash flow"
        ''
        ConvertTo-ModelTable $base[$id].Rows $operatingColumns
        ''
        "## $id operating balance sheet"
        ''
        ConvertTo-ModelTable $base[$id].Rows $balanceColumns
        ''
        "## $id physical schedule"
        ''
        ConvertTo-ModelTable $base[$id].Rows $unitColumns
        ''
        "## $id cost schedule"
        ''
        ConvertTo-ModelTable $base[$id].Rows $detailColumns
    }
)
if ($WriteSchedules) {
    $report | Set-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8
}
$report

