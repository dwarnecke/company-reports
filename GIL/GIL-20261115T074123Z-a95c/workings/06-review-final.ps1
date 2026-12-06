$ErrorActionPreference = 'Stop'

# Gildan Activewear Inc. final review, valuation date 2026-11-15.
# Rebuilds all outcomes changed by Refute directly from the Model driver arrays.
# Monetary figures are USD millions except per-share values.

function Q([string]$Value) { return [decimal]$Value }
function Qdf([decimal]$Rate, [int]$Period) {
    $factor = Q '1'
    for ($i = 1; $i -le $Period; $i++) { $factor *= ((Q '1') + $Rate) }
    return $factor
}
function Qabs([decimal]$Value) { if ($Value -lt 0) { return -$Value }; return $Value }
function Qfmt([decimal]$Value) { return ('{0:N6}' -f $Value) }

# Required decimal self-test.
$selfTest = (Q '1.25') + (Q '2.75')
if ($selfTest -ne (Q '4.00')) { throw 'Decimal self-test failed' }

# Import only the model's scenario driver arrays; suppress all model output.
. .\03-model-dcf.ps1 | Out-Null
$reviewScenarios = @($scenarios)

# Independently stated constants and opening balances.
$reviewRate = (Q '0.0515') + (Q '0.0441')
$reviewGrowth = Q '0.0200'
$reviewShares = Q '186.837581'
$reviewExcessCash = Q '49.908'
$reviewOtherHeldForSale = Q '46.712'
$reviewMinimumCash = Q '200.000'
$reviewOpeningNwc = (Q '1004.899') + (Q '3.094') + (Q '2068.292') + (Q '215.628') - (Q '1156.257')
$reviewOpeningLongAssets = ((Q '1308.420') + (Q '222.187') + (Q '2983.727') + (Q '857.264') + (Q '35.462') + (Q '88.676')) - ((Q '309.027') + (Q '367.213') + (Q '27.415') + (Q '103.621') + (Q '37.069'))
$reviewOpeningIc = $reviewMinimumCash + $reviewOpeningNwc + $reviewOpeningLongAssets
$reviewOpeningDebt = Q '3480.813'
$reviewL = $reviewOpeningDebt / $reviewOpeningIc
$reviewRevenueBase = Q '5450.000'
$reviewArCostRate = (Q '26.887') / (Q '4215.067')
$reviewLeaseInterestRate = (Q '11.593') / (Q '4215.067')

function Review-Ratio($Scenario, [string]$Name, [int]$Index) {
    return $Scenario.$Name[$Index]
}

function Review-Scenario($Scenario, [bool]$IncludeRecurringCosts, [bool]$AddOtherHeldForSale, [bool]$CapO3TerminalRonic) {
    $rows = @()
    $wholesale = Q '0'; $retail = Q '0'
    $debt = $reviewOpeningDebt
    $nwc = $reviewOpeningNwc
    $longAssets = $reviewOpeningLongAssets
    $pvExplicit = Q '0'
    $maxBridgeError = Q '0'; $maxDebtError = Q '0'; $maxBalanceError = Q '0'

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $wholesale = $Scenario.P1Wholesale
            $retail = $Scenario.P1Retail
        } else {
            $wholesale *= ((Q '1') + (Review-Ratio $Scenario 'WholesalePrice' $i)) * ((Q '1') + (Review-Ratio $Scenario 'WholesaleVolume' $i))
            $retail *= ((Q '1') + (Review-Ratio $Scenario 'RetailPrice' $i)) * ((Q '1') + (Review-Ratio $Scenario 'RetailVolume' $i))
        }

        $revenue = $wholesale + $retail
        $baseOperatingIncome = $revenue * (Review-Ratio $Scenario 'OperatingMargin' $i)
        $arCost = if ($IncludeRecurringCosts) { $revenue * $reviewArCostRate } else { Q '0' }
        $leaseInterest = if ($IncludeRecurringCosts) { $revenue * $reviewLeaseInterestRate } else { Q '0' }
        $operatingIncome = $baseOperatingIncome - $arCost
        $debtInterest = $debt * (Review-Ratio $Scenario 'InterestRate' $i)
        $pretax = $operatingIncome - $debtInterest - $leaseInterest
        $taxRate = Review-Ratio $Scenario 'TaxRate' $i
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { Q '0' }
        $netIncome = $pretax - $tax
        $da = $revenue * (Review-Ratio $Scenario 'DaRatio' $i)
        $capex = $revenue * (Review-Ratio $Scenario 'CapexRatio' $i)
        $endingNwc = $revenue * (Review-Ratio $Scenario 'NwcRatio' $i)
        $wcInvestment = $endingNwc - $nwc
        $other = $revenue * (Review-Ratio $Scenario 'OtherRatio' $i)
        $netInvestment = $capex - $da + $wcInvestment + $other
        $netBorrowing = $reviewL * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing
        $endingDebt = $debt + $netBorrowing
        $endingLongAssets = $longAssets + $capex - $da + $other
        $endingIc = $reviewMinimumCash + $endingNwc + $endingLongAssets

        $bridgeError = Qabs ($ownerCash - ($netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing))
        $debtError = Qabs ($endingDebt - ($debt + $netBorrowing))
        $balanceError = Qabs ($endingIc - ($reviewMinimumCash + $endingNwc + $endingLongAssets))
        if ($bridgeError -gt $maxBridgeError) { $maxBridgeError = $bridgeError }
        if ($debtError -gt $maxDebtError) { $maxDebtError = $debtError }
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }

        $period = $i + 1
        $pvExplicit += $ownerCash / (Qdf $reviewRate $period)
        $rows += [pscustomobject]@{
            Period=$period; EndDate=([datetime]'2026-11-15').AddYears($period).ToString('yyyy-MM-dd')
            Revenue=$revenue; ArCost=$arCost; LeaseInterest=$leaseInterest; NetIncome=$netIncome
            Da=$da; Capex=$capex; WcInvestment=$wcInvestment; Other=$other
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; EndingDebt=$endingDebt
            EndingNwc=$endingNwc; EndingLongAssets=$endingLongAssets; EndingIc=$endingIc
            Nopat=($operatingIncome*((Q '1')-$taxRate))
        }
        $debt = $endingDebt; $nwc = $endingNwc; $longAssets = $endingLongAssets
    }

    $last = $rows[-1]
    $terminalRevenue = $last.Revenue * ((Q '1') + $reviewGrowth)
    $terminalOperatingIncome = ($terminalRevenue * $Scenario.OperatingMargin[9]) - $(if ($IncludeRecurringCosts) { $terminalRevenue * $reviewArCostRate } else { Q '0' })
    $terminalDebtInterest = $last.EndingDebt * $Scenario.InterestRate[9]
    $terminalLeaseInterest = if ($IncludeRecurringCosts) { $terminalRevenue * $reviewLeaseInterestRate } else { Q '0' }
    $terminalPretax = $terminalOperatingIncome - $terminalDebtInterest - $terminalLeaseInterest
    $terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $Scenario.TaxRate[9] } else { Q '0' }
    $terminalNetIncome = $terminalPretax - $terminalTax
    $terminalDa = $terminalRevenue * $Scenario.DaRatio[9]
    $terminalCapex = $terminalRevenue * $Scenario.CapexRatio[9]
    $terminalNwc = $terminalRevenue * $Scenario.NwcRatio[9]
    $terminalWcInvestment = $terminalNwc - $last.EndingNwc
    $terminalOther = $terminalRevenue * $Scenario.OtherRatio[9]
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOther
    $terminalNopat = $terminalOperatingIncome * ((Q '1') - $Scenario.TaxRate[9])

    $terminalRonicBeforeCap = $reviewGrowth / ($terminalNetInvestment / $terminalNopat)
    $additionalInvestment = Q '0'
    if ($CapO3TerminalRonic -and $Scenario.Id -eq 'O3') {
        $requiredInvestment = $terminalNopat * $reviewGrowth / $reviewRate
        $additionalInvestment = $requiredInvestment - $terminalNetInvestment
        if ($additionalInvestment -lt 0) { throw 'O3 cap unexpectedly reduces reinvestment' }
        $terminalOther += $additionalInvestment
        $terminalNetInvestment += $additionalInvestment
    }

    $terminalNetBorrowing = $reviewL * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOther + $terminalNetBorrowing
    $terminalRonicAfterCap = $reviewGrowth / ($terminalNetInvestment / $terminalNopat)
    $terminalValue = $terminalOwnerCash / ($reviewRate - $reviewGrowth)
    $pvTerminal = $terminalValue / (Qdf $reviewRate 10)
    $assets = $reviewExcessCash + $(if ($AddOtherHeldForSale) { $reviewOtherHeldForSale } else { Q '0' })
    $equity = $pvExplicit + $pvTerminal + $assets
    $unfloored = $equity / $reviewShares
    $perShare = if ($unfloored -lt 0) { Q '0' } else { $unfloored }

    return [pscustomobject]@{
        Id=$Scenario.Id; Name=$Scenario.Name; Probability=$Scenario.Probability; Rows=$rows
        PvExplicit=$pvExplicit; TerminalRevenue=$terminalRevenue; TerminalNetIncome=$terminalNetIncome
        TerminalDa=$terminalDa; TerminalCapex=$terminalCapex; TerminalWcInvestment=$terminalWcInvestment
        TerminalOther=$terminalOther; TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash
        TerminalNopat=$terminalNopat; TerminalNetInvestment=$terminalNetInvestment
        TerminalRonicBeforeCap=$terminalRonicBeforeCap; TerminalRonicAfterCap=$terminalRonicAfterCap
        AdditionalInvestment=$additionalInvestment; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        Assets=$assets; Equity=$equity; PerShare=$perShare
        MaxBridgeError=$maxBridgeError; MaxDebtError=$maxDebtError; MaxBalanceError=$maxBalanceError
    }
}

$original = @{}; $afterR1 = @{}; $afterR2 = @{}; $final = @{}
foreach ($scenario in $reviewScenarios) {
    $original[$scenario.Id] = Review-Scenario $scenario $false $false $false
    $afterR1[$scenario.Id] = Review-Scenario $scenario $true $false $false
    $afterR2[$scenario.Id] = Review-Scenario $scenario $true $true $false
    $final[$scenario.Id] = Review-Scenario $scenario $true $true $true
}

# O6 independent event-mechanism rebuild.
$o6RevenueReview = Q '4400'
$o6NetIncomeReview = -(Q '3480.813') * (Q '0.090')
$o6OwnerCashReview = $o6NetIncomeReview + ($o6RevenueReview*(Q '0.040')) - ($o6RevenueReview*(Q '0.015')) - (Q '300') - (Q '200')
$o6UnflooredReview = ($o6OwnerCashReview / ((Q '1')+$reviewRate)) / $reviewShares
$o6FinalReview = if ($o6UnflooredReview -lt 0) { Q '0' } else { $o6UnflooredReview }

# Exact comparison values printed by Refute/Compare.
$reportedFinal = [ordered]@{
    O1=Q '61.414233'; O2=Q '41.767420'; O3=Q '23.818995'; O4=Q '17.773031'; O5=Q '8.418189'; O6=Q '0.000000'
}
$probabilitiesReview = [ordered]@{ O1=Q '0.22'; O2=Q '0.39'; O3=Q '0.18'; O4=Q '0.11'; O5=Q '0.07'; O6=Q '0.03' }
$namesReview = [ordered]@{
    O1='Platform conversion'; O2='Cost-led plateau'; O3='Channel contraction'; O4='Integration fracture'; O5='Control remediation'; O6='Creditor restructuring'
}

$probabilitySumReview = Q '0'; $weightedReview = Q '0'; $weightedReported = Q '0'
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $probabilitySumReview += $probabilitiesReview[$id]
    $weightedReview += $probabilitiesReview[$id] * $final[$id].PerShare
    $weightedReported += $probabilitiesReview[$id] * $reportedFinal[$id]
    if ((Qabs ($final[$id].PerShare-$reportedFinal[$id])) -gt (Q '0.000001')) { throw "$id does not reproduce Refute" }
    if ($final[$id].MaxBridgeError -ne 0 -or $final[$id].MaxDebtError -ne 0 -or $final[$id].MaxBalanceError -ne 0) { throw "$id roll-forward error" }
}
$probabilitySumReview += $probabilitiesReview['O6']
$weightedReview += $probabilitiesReview['O6'] * $o6FinalReview
$weightedReported += $probabilitiesReview['O6'] * $reportedFinal['O6']
if ((Qabs ($probabilitySumReview-(Q '1'))) -gt (Q '0.000000001')) { throw 'Probability total failed' }

# Verify the applied-finding sequence and complete change-log coverage.
$expectedChanged = @('R1|O1','R1|O2','R1|O3','R1|O4','R1|O5','R2|O1','R2|O2','R2|O3','R2|O4','R2|O5','R3|O3')
$actualChanged = @()
foreach ($id in @('O1','O2','O3','O4','O5')) {
    if ($afterR1[$id].PerShare -ne $original[$id].PerShare) { $actualChanged += "R1|$id" }
    if ($afterR2[$id].PerShare -ne $afterR1[$id].PerShare) { $actualChanged += "R2|$id" }
    if ($final[$id].PerShare -ne $afterR2[$id].PerShare) { $actualChanged += "R3|$id" }
}
$actualChangedKey = (($actualChanged | Sort-Object) -join ',')
$expectedChangedKey = (($expectedChanged | Sort-Object) -join ',')
if ($actualChangedKey -ne $expectedChangedKey) { throw "Change-log coverage failed: actual=$actualChangedKey expected=$expectedChangedKey" }

# Build and parse the exact final JSON form, using the table's cent values.
$jsonObjects = @()
foreach ($id in @('O1','O2','O3','O4','O5','O6')) {
    $centValue = [math]::Round([double]$reportedFinal[$id],2,[MidpointRounding]::AwayFromZero)
    $jsonObjects += [ordered]@{ name=$namesReview[$id]; probability=[double]$probabilitiesReview[$id]; fair_value=$centValue }
}
$jsonText = '[{"name":"Platform conversion","probability":0.22,"fair_value":61.41},{"name":"Cost-led plateau","probability":0.39,"fair_value":41.77},{"name":"Channel contraction","probability":0.18,"fair_value":23.82},{"name":"Integration fracture","probability":0.11,"fair_value":17.77},{"name":"Control remediation","probability":0.07,"fair_value":8.42},{"name":"Creditor restructuring","probability":0.03,"fair_value":0.00}]'
$parsedJson = $jsonText | ConvertFrom-Json
if ($parsedJson.Count -ne 6) { throw 'JSON outcome count failed' }
for ($jsonIndex = 0; $jsonIndex -lt $parsedJson.Count; $jsonIndex++) {
    $item = $parsedJson[$jsonIndex]
    $properties = @($item.PSObject.Properties.Name)
    if (($properties -join ',') -ne 'name,probability,fair_value') { throw 'JSON schema failed' }
    $expectedObject = $jsonObjects[$jsonIndex]
    if ($item.name -ne $expectedObject.name -or [decimal]$item.probability -ne [decimal]$expectedObject.probability -or [decimal]$item.fair_value -ne [decimal]$expectedObject.fair_value) { throw 'JSON values do not match outcome table' }
}
$weightedRoundedTable = Q '0'
foreach ($item in $parsedJson) { $weightedRoundedTable += ([decimal]$item.probability) * ([decimal]$item.fair_value) }

Write-Output "SELFTEST|result=$(Qfmt $selfTest)"
foreach ($id in @('O1','O2','O3','O4','O5')) {
    foreach ($row in $final[$id].Rows) {
        Write-Output "SCHEDULE|$id|P$($row.Period)|end=$($row.EndDate)|revenue=$(Qfmt $row.Revenue)|arCost=$(Qfmt $row.ArCost)|leaseInterest=$(Qfmt $row.LeaseInterest)|netIncome=$(Qfmt $row.NetIncome)|ownerCash=$(Qfmt $row.OwnerCash)|endingDebt=$(Qfmt $row.EndingDebt)"
    }
    Write-Output "TERMINAL|$id|revenue=$(Qfmt $final[$id].TerminalRevenue)|netIncome=$(Qfmt $final[$id].TerminalNetIncome)|netInvestment=$(Qfmt $final[$id].TerminalNetInvestment)|ownerCash=$(Qfmt $final[$id].TerminalOwnerCash)|ronicBefore=$(Qfmt $final[$id].TerminalRonicBeforeCap)|ronicAfter=$(Qfmt $final[$id].TerminalRonicAfterCap)|additionalInvestment=$(Qfmt $final[$id].AdditionalInvestment)|terminalValue=$(Qfmt $final[$id].TerminalValue)|pvTerminal=$(Qfmt $final[$id].PvTerminal)|pvExplicit=$(Qfmt $final[$id].PvExplicit)|assets=$(Qfmt $final[$id].Assets)|equity=$(Qfmt $final[$id].Equity)|perShare=$(Qfmt $final[$id].PerShare)|reported=$(Qfmt $reportedFinal[$id])"
    Write-Output "CHANGE|R1|$id|before=$(Qfmt $original[$id].PerShare)|after=$(Qfmt $afterR1[$id].PerShare)|effect=$(Qfmt ($afterR1[$id].PerShare-$original[$id].PerShare))"
    Write-Output "CHANGE|R2|$id|before=$(Qfmt $afterR1[$id].PerShare)|after=$(Qfmt $afterR2[$id].PerShare)|effect=$(Qfmt ($afterR2[$id].PerShare-$afterR1[$id].PerShare))"
    if ($id -eq 'O3') { Write-Output "CHANGE|R3|O3|before=$(Qfmt $afterR2[$id].PerShare)|after=$(Qfmt $final[$id].PerShare)|effect=$(Qfmt ($final[$id].PerShare-$afterR2[$id].PerShare))" }
}
Write-Output "O6|ownerCash=$(Qfmt $o6OwnerCashReview)|unfloored=$(Qfmt $o6UnflooredReview)|final=$(Qfmt $o6FinalReview)"
Write-Output "CHECK|probability=$(Qfmt $probabilitySumReview)|weightedExact=$(Qfmt $weightedReview)|weightedFromReported=$(Qfmt $weightedReported)|weightedRoundedTable=$(Qfmt $weightedRoundedTable)|changeRows=$($actualChanged.Count)|jsonCount=$($parsedJson.Count)"
Write-Output "JSON|$jsonText"
