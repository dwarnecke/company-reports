$ErrorActionPreference = 'Stop'

# Valuation as of December 1, 2026. Dollars, miles and shares are in millions,
# except prices per mile, miles per truck and per-share values.
$treasuryPar = [decimal]0.0493
$impliedPremium = [decimal]0.0462
$dilutedShares = [decimal]2172.45957575
$filedCash = [decimal]141
$filedShortInvestments = [decimal]893
$q4CashUse = [decimal]250
$cashReserve = [decimal]100
$filedPpe = [decimal]189
$q4Capex = [decimal](150 - 92)
$nineMonthsDepreciation = [decimal]18
$legacyCost = [decimal]617
$beginWcAssets = [decimal]27
$beginWcLiabilities = [decimal]100
$beginRou = [decimal]81
$beginLease = [decimal]80
$otherAssets = [decimal]42
$otherLiabilities = [decimal]8
$fundedDebt = [decimal]0
$filingInvestedCapital = [decimal](2007 - 141 - 893 - 17 - 211 + 23)
$openingFederalLoss = [decimal]2688 + 727 + [decimal]234 * 2 / 3
$openingResearchCredit = [decimal]248
$federalTaxRate = [decimal]0.21
$stateTaxRate = [decimal]0.04
$nolLimit = [decimal]0.80
$researchCreditLimit = [decimal]0.75
$creditThreshold = [decimal]0.025
$minimumTaxTrigger = [decimal]1000
$minimumTaxRate = [decimal]0.15
$terminalCreditExpiryYear = 2037
$lastTerminalTaxYear = 2136
$distressShares = [decimal]0.25
$distressYears = 2
$distressRealizations = [decimal[]]@(75,55,35)
$distressClaims = [decimal[]]@(50,95,35)

# Direct transcriptions, FY25 10-K Item 8 and Sep-26 10-Q Part I Item 1.
# Revenue, cost of revenue, R&D, SG&A, net income, D&A, capex, SBC, other asset
# cash movement, other liability cash movement, CFO, derivative income, other income.
$history = [ordered]@{
    FY25 = [decimal[]]@(3,17,745,142,-816,30,31,188,-9,67,-581,29,56)
    FY24 = [decimal[]]@(0,0,676,110,-748,21,34,144,-22,-3,-611,-24,62)
    FY23 = [decimal[]]@(0,0,716,119,-796,21,15,160,1,22,-598,-20,59)
    Sep26 = [decimal[]]@(6,21,609,143,-727,18,92,160,-2,2,-554,-4,44)
    Sep25 = [decimal[]]@(2,11,551,103,-610,17,23,140,-6,46,-435,12,41)
}

# Reuse only the original driver declarations. The audit uses no prior valuation,
# tax, balance-sheet, discounting or scenario functions and reads no schedule output.
function Import-DriverTable([string]$File, [string]$Name) {
    $tokens = $null
    $errors = $null
    $ast = [System.Management.Automation.Language.Parser]::ParseFile(
        (Join-Path $PSScriptRoot $File), [ref]$tokens, [ref]$errors)
    if ($errors.Count -gt 0) { throw "Invalid PowerShell in $File." }
    $assignment = $ast.Find({ param($node)
        $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and
        $node.Left.Extent.Text -eq ('$' + $Name)
    }, $false)
    if ($null -eq $assignment) { throw "Missing driver table $Name in $File." }
    & ([scriptblock]::Create($assignment.Extent.Text + [Environment]::NewLine + '$' + $Name))
}

$drivers = Import-DriverTable '03-model-dcf.ps1' 'cases'
$utilization = Import-DriverTable '04-reinforce-sensitivities.ps1' 'revisions'
foreach ($id in $utilization.Keys) { $drivers[$id].DMiles = $utilization[$id].DMiles }

$smallTest = [decimal]100
foreach ($period in 1..2) { $smallTest /= [decimal]1.10 }
if ([decimal]::Round($smallTest, 6) -ne [decimal]82.644628) { throw 'Known PV check failed.' }
$rate = $treasuryPar + $impliedPremium
$openingPpe = $filedPpe + $q4Capex * 2 / 3 - $nineMonthsDepreciation * 2 / 9
$openingCash = $filedCash + $filedShortInvestments - $q4CashUse * 2 / 3
$availableCash = $openingCash - $cashReserve
$lenderShare = $fundedDebt / $filingInvestedCapital
$normalRate = $federalTaxRate + $stateTaxRate

# Changes are cumulated in findings order to allocate their weighted effects.
# 0 reproduces Reinforce, 1 resets A's R, 2 models financial statement NOLs,
# 3 applies CAMT and credits in tax-return order, 4 values finite terminal tax.
function Update-CashTax($book, [decimal]$taxable, [decimal]$afsi, [int]$step) {
    $avg = [decimal]0
    if ($book.Afsi.Count -ge 3) {
        $avg = ($book.Afsi[-1] + $book.Afsi[-2] + $book.Afsi[-3]) / 3
    }
    $book.Afsi.Add($afsi)
    $tax = $regular = $credit = $used = $minimum = $minimumCredit = [decimal]0
    if ($step -ge 2) {
        if ($avg -gt $minimumTaxTrigger) { $book.Applicable = $true }
        $financialDeduction = [math]::Min($book.FinancialLoss, $nolLimit * [math]::Max([decimal]0,$afsi))
        $book.FinancialLoss = $book.FinancialLoss - $financialDeduction + [math]::Max([decimal]0,-$afsi)
        if ($book.Applicable) { $minimum = $minimumTaxRate * [math]::Max([decimal]0, $afsi - $financialDeduction) }
    } elseif ($avg -gt $minimumTaxTrigger) {
        $minimum = $minimumTaxRate * [math]::Max([decimal]0,$afsi)
    }
    if ($taxable -lt 0) {
        $book.Loss -= $taxable
        $book.PostValuationLoss -= $taxable
    } elseif ($taxable -gt 0) {
        $used = [math]::Min($book.Loss, $taxable * $nolLimit)
        # Oldest losses are used first. This identifies the least age-sensitive
        # portion of the remaining carryforward for use beyond the forecast.
        $preValuationLoss = $book.Loss - $book.PostValuationLoss
        $book.PostValuationLoss -= [math]::Max([decimal]0, $used - $preValuationLoss)
        $book.Loss -= $used
        $regular = ($taxable - $used) * $federalTaxRate
        $tax = $taxable * $stateTaxRate
    }
    $federalBeforeCredit = $regular
    if ($step -ge 3) { $federalBeforeCredit = [math]::Max($regular,$minimum) }
    $creditRoom = $federalBeforeCredit - ([decimal]1 - $researchCreditLimit) *
        [math]::Max([decimal]0,$federalBeforeCredit - $creditThreshold)
    $credit = [math]::Min($book.ResearchCredit,$creditRoom)
    $book.ResearchCredit -= $credit
    if ($step -ge 3) {
        $minimumCredit = [math]::Min($book.MinimumCredit,
            [math]::Max([decimal]0,$regular - $credit - $minimum))
        $book.MinimumCredit += [math]::Max([decimal]0,$minimum - $regular) - $minimumCredit
        $tax += $federalBeforeCredit - $credit - $minimumCredit
    } else {
        $tax += [math]::Max($regular - $credit,$minimum)
    }
    [pscustomobject]@{
        Total=$tax; Regular=$regular; Credit=$credit; NolUsed=$used
        TentativeMinimum=$minimum; MinimumCredit=$minimumCredit
    }
}

function Measure-Outcome([string]$Id, [decimal]$discount, [decimal]$loanShare, [bool]$freeze, [int]$step) {
    $d = $drivers[$Id]
    $rows = [System.Collections.Generic.List[object]]::new()
    $weights = [decimal]0
    foreach ($n in 1..10) {
        $i = $n - 1
        $portion = [decimal]1
        $stub = [decimal]0
        if ($n -eq 1) { $portion = [decimal]11/12; $stub = 1 }
        $tMiles = [decimal]$d.TTrucks[$i] * [decimal]$d.TMiles[$i] / 1000000 * $portion
        $dMiles = [decimal]$d.DTrucks[$i] * [decimal]$d.DMiles[$i] / 1000000 * $portion
        $freight = $tMiles * [decimal]$d.TPrice[$i] + $stub
        $driver = $dMiles * [decimal]$d.DPrice[$i]
        $weight = [decimal]0
        if ($n -le 8) { $weight = $freight + $driver }
        if ($n -eq 9) { $weight = ($freight + $driver) * 7 / 12 }
        $weights += $weight
        $rows.Add([pscustomobject]@{ P=$n; TMiles=$tMiles; DMiles=$dMiles; Freight=$freight; Driver=$driver; Sales=$freight+$driver; Weight=$weight })
    }

    $priorWc = $beginWcAssets - $beginWcLiabilities
    $pastSales = [decimal]0
    $ppe = $openingPpe
    $intangible = $legacyCost
    $debt = $fundedDebt
    $leaseNet = $beginRou - $beginLease
    $equity = $cashReserve + $priorWc + $ppe + $intangible + $leaseNet + $otherAssets - $otherLiabilities - $debt
    $taxBook = @{
        Loss=$openingFederalLoss; PostValuationLoss=[decimal]0; ResearchCredit=$openingResearchCredit
        FinancialLoss=[decimal]0; MinimumCredit=[decimal]0; Applicable=$false
        Afsi=[System.Collections.Generic.List[decimal]]::new()
    }
    $factor = [decimal]1
    $pvOperations = $runningCash = $peakFunding = [decimal]0
    foreach ($row in $rows) {
        $i = $row.P - 1
        $sales = $row.Sales
        $rd = [decimal]$d.RD[$i]
        $sga = [decimal]$d.SGA[$i]
        $sbc = [decimal]$d.SBC[$i]
        $cashCost = $row.TMiles * [decimal]$d.TCost[$i] + $row.DMiles * [decimal]$d.DCost[$i] + [decimal]$d.Support[$i]
        if ($i -eq 0) { $cashCost += [decimal]8/3; $rd += 54; $sga += [decimal]12.5; $sbc += 18 }
        $recurring = [decimal]$d.RecDa[$i]
        $capex = [decimal]$d.Capex[$i]
        $wcAssets = $sales * [decimal]$d.WcAssetRatio[$i] + [decimal]$d.WcAssetFloor[$i]
        $wcLiabilities = $sales * [decimal]$d.WcLiabilityRatio[$i] + [decimal]$d.WcLiabilityFloor[$i]
        $cashEbit = $sales - $cashCost - $rd - $sga - $sbc
        $freezeAdjustment = [decimal]0
        if ($freeze -and $row.P -gt $d.FadeYear) {
            $anchor = $rows[$d.FadeYear - 1]
            $multiple = $sales / $anchor.Sales
            $recurring = $multiple * $anchor.RecurringDa
            $capex = $multiple * $anchor.Capex
            $wcAssets = $multiple * $anchor.WcAssets
            $wcLiabilities = $multiple * $anchor.WcLiabilities
            $freezeAdjustment = $multiple * $anchor.NormalEbit - ($cashEbit - $recurring)
        }
        $grossProfit = $sales - $cashCost - $recurring * [decimal]$d.GrossDaShare[$i]
        $normalEbit = $cashEbit - $recurring + $freezeAdjustment
        $amort = $legacyCost * $row.Weight / $weights
        if ($row.P -eq 9) { $amort = $intangible }
        $ebit = $normalEbit - $amort
        $interest = $debt * [decimal]0
        $tax = Update-CashTax $taxBook ($normalEbit - $interest) ($ebit - $interest) $step
        $netIncome = $ebit - $interest - $tax.Total
        $wc = $wcAssets - $wcLiabilities
        $deltaWc = $wc - $priorWc
        $netInvestment = $capex + $deltaWc - $recurring - $amort
        $newBorrowing = $loanShare * $netInvestment
        $cash = $netIncome + $recurring + $amort - $capex - $deltaWc + $newBorrowing
        $runningCash += $cash
        $peakFunding = [math]::Max($peakFunding,-$runningCash)
        $ppe += $capex - $recurring
        $intangible -= $amort
        $debt += $newBorrowing
        $rou = [math]::Max($beginRou,[decimal]0.02 * $sales)
        $lease = $rou - $leaseNet
        $assets = $cashReserve + $wcAssets + $ppe + $intangible + $rou + $otherAssets
        $liabilities = $wcLiabilities + $lease + $otherLiabilities + $debt
        $equity += $netIncome - $cash
        if ([math]::Abs($assets - $liabilities - $equity) -gt [decimal]0.000001) { throw "Balance failure $Id P$($row.P)." }
        if ($ppe -lt 0 -or $debt -lt 0) { throw "Negative PP&E or funded debt in $Id P$($row.P)." }
        $factor *= ([decimal]1 + $discount)
        $pv = $cash / $factor
        $pvOperations += $pv
        $growth = [decimal]0
        if ($pastSales -gt 0) { $growth = $sales / $pastSales - 1 }
        $priorWc = $wc
        $pastSales = $sales
        $columns = [ordered]@{
            Growth=$growth; GrossProfit=$grossProfit; RD=$rd; SGA=$sga; SBC=$sbc; NormalEbit=$normalEbit; EBIT=$ebit
            Interest=$interest; Tax=$tax.Total; NI=$netIncome; RecurringDa=$recurring; Amort=$amort; Capex=$capex
            WcAssets=$wcAssets; WcLiabilities=$wcLiabilities; DeltaWc=$deltaWc; NewDebt=$newBorrowing; OCF=$cash; PV=$pv
            PPE=$ppe; ROU=$rou; Tech=$intangible; Assets=$assets; Liabilities=$liabilities; Equity=$equity
            NOL=$taxBook.Loss; PostValuationNOL=$taxBook.PostValuationLoss; RCredit=$taxBook.ResearchCredit
            FSNOL=$taxBook.FinancialLoss; TMT=$tax.TentativeMinimum; CAMTCredit=$taxBook.MinimumCredit
        }
        foreach ($column in $columns.Keys) { Add-Member -InputObject $row -NotePropertyName $column -NotePropertyValue $columns[$column] }
    }

    $end = $rows[9]
    $g = [decimal]$d.Growth
    $newReturn = $discount
    if ($step -eq 0 -and $d.ContainsKey('MoatReturn')) { $newReturn = [decimal]$d.MoatReturn }
    $terminalEbit = $end.NormalEbit * (1 + $g)
    $nopat = $terminalEbit * (1 - $normalRate)
    $terminalInvestment = $g / $newReturn * $nopat
    $terminalCash = $nopat - $terminalInvestment * (1 - $loanShare)
    $terminalValue = $terminalCash / ($discount - $g)
    $terminalPv = $terminalValue / $factor
    $taxPv = [decimal]0
    $taxYears = [System.Collections.Generic.List[object]]::new()
    if ($step -ge 4) {
        # Limit the finite shield to NOLs generated during the forecast, and
        # forecast CAMT credits. Credit-vintage and section 382 data are unavailable.
        $taxBook.Loss = $taxBook.PostValuationLoss
        $futureEbit = $terminalEbit
        for ($year = 2037; $year -le $lastTerminalTaxYear; $year++) {
            if ($year -ge $terminalCreditExpiryYear) { $taxBook.ResearchCredit = [decimal]0 }
            if ($taxBook.Loss -eq 0 -and $taxBook.MinimumCredit -eq 0 -and $taxBook.ResearchCredit -eq 0) { break }
            $factor *= (1 + $discount)
            $tax = Update-CashTax $taxBook $futureEbit $futureEbit $step
            $relief = $futureEbit * $normalRate - $tax.Total
            $taxPv += $relief / $factor
            $taxYears.Add([pscustomobject]@{Year=$year; Taxable=$futureEbit; Tax=$tax.Total; Relief=$relief; PV=$relief/$factor; NOL=$taxBook.Loss; MinimumCredit=$taxBook.MinimumCredit})
            $futureEbit *= (1 + $g)
        }
    }
    $raw = ($pvOperations + $terminalPv + $taxPv + $availableCash) / $dilutedShares
    [pscustomobject]@{
        Id=$Id; Rows=$rows; G=$g; R=$newReturn; P11Sales=$end.Sales*(1+$g); P11Nopat=$nopat
        P11Investment=$terminalInvestment; P11Cash=$terminalCash; TV=$terminalValue; TVPV=$terminalPv
        RatioP11Investment=($end.Capex-$end.RecurringDa)*(1+$g)+($end.WcAssets-$end.WcLiabilities)*$g
        ImpliedP11Capex=$terminalInvestment+$end.RecurringDa*(1+$g)-($end.WcAssets-$end.WcLiabilities)*$g
        OperatingPV=$pvOperations; TaxShieldPV=$taxPv; TaxYears=$taxYears; PeakFunding=$peakFunding
        Raw=$raw; Value=[math]::Max([decimal]0,$raw)
    }
}

$ttm = [decimal[]]::new($history.FY25.Count)
for ($j = 0; $j -lt $ttm.Count; $j++) { $ttm[$j] = $history.FY25[$j] + $history.Sep26[$j] - $history.Sep25[$j] }
$history.TTM = $ttm
foreach ($label in $history.Keys) {
    $h = $history[$label]
    $ebit = $h[0] - $h[1] - $h[2] - $h[3]
    if ($ebit + $h[11] + $h[12] -ne $h[4]) { throw "Historical income bridge failed for $label." }
    $wc = -($h[8] + $h[9])
    [pscustomobject]@{ Period=$label; Sales=$h[0]; Gross=$h[0]-$h[1]; EBIT=$ebit; NI=$h[4]; DA=$h[5]; Capex=$h[6]; SBC=$h[7]; WC=$wc; CFO=$h[10]; NormalOwnerCash=$ebit+$h[5]-$h[6]-$wc } | ConvertTo-Csv -NoTypeInformation
}

$totalProbability = $distressShares
foreach ($d in $drivers.Values) { $totalProbability += $d.Probability }
if ($totalProbability -ne [decimal]1) { throw 'Probability sum differs from 100%.' }
$distress = [decimal]0
foreach ($asset in $distressRealizations) { $distress += $asset }
foreach ($claim in $distressClaims) { $distress -= $claim }
foreach ($period in 1..$distressYears) { $distress /= 1 + $rate }
"r=$rate, share count=$dilutedShares, minimum cash=$cashReserve, excess=$availableCash, L=$lenderShare, D raw=$($distress/$dilutedShares), probability sum=$totalProbability"

foreach ($step in 0..4) {
    $weighted = [math]::Max([decimal]0,$distress/$dilutedShares) * $distressShares
    foreach ($id in $drivers.Keys) {
        $result = Measure-Outcome $id $rate $lenderShare $false $step
        $weighted += $result.Value * $drivers[$id].Probability
        "Step $step $id value=$($result.Value) raw=$($result.Raw) taxPV=$($result.TaxShieldPV)"
        if ($step -ne 0 -and $step -ne 4) { continue }
        $result | Select-Object -Property * -ExcludeProperty Rows,TaxYears | ConvertTo-Csv -NoTypeInformation
        $result.Rows | ConvertTo-Csv -NoTypeInformation
        if ($result.TaxYears.Count -gt 0) { $result.TaxYears | ConvertTo-Csv -NoTypeInformation }
        foreach ($test in @('Minus','Plus','NoBorrow','Held')) {
            $testRate = $rate
            $testLoans = $lenderShare
            switch ($test) {
                Minus { $testRate -= [decimal]0.01 }
                Plus { $testRate += [decimal]0.01 }
                NoBorrow { $testLoans = [decimal]0 }
            }
            $testResult = Measure-Outcome $id $testRate $testLoans ($test -eq 'Held') $step
            "Step $step $id $test value=$($testResult.Value) raw=$($testResult.Raw)"
        }
    }
    "Step $step weighted value=$weighted"
}
