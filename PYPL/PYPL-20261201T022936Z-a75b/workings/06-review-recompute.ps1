$ErrorActionPreference = 'Stop'

# USD millions and million shares. Filed balances are September 2026 unless noted.
$valuationDay = [datetime]'2026-11-30'
$treasury = .0493d
$erp = .0441d
$shareInputs = 830658298d,858d,849d
$septemberCapital = @{ Equity=19483d; Debt=2533d+10939d+5d+6d; Portfolio=13337d; Listed=126d; Private=1602d }
$reserves = 3500d + 2000d
$openingTrade = 716d + 1824d - 152d - 4281d + 5d
$openingCredit = 3687d + 5618d + 38424d - 40924d
$openingFixed = 1705d + 154d
$otherCapital = 10968d + 3461d - 3310d + 6d
$fy25AndInterimSales = 33172d,25619d,24496d
$softwareComp = 134d,90d,101d
$sbcAddBack9m = 767d
$awardTaxes9m = 238d
$debtMaturity = 1250d
$q4CashCapex = 1000d - 600d
$q4Buybacks = 6000d - 4553d
$q4TradeInvestment = 120d
$q4CreditInvestment = 180d
$netQ4AssetTax = .195d
$tax = .205d
$cashYield = .03d
$q4December = .36d
$fyDecember = .095d
$annualFraction = 1d - $fyDecember
$q4TPV = 137000d,232000d,138000d
$q4TakeBp = 320d,137d,20d
$q4CostBp = 98d,121d,10d
$q4Overhead = 2490d
$q4Loss = 390d
$q4DA = 240d
$q4OtherSales = 280d + 350d + 250d
$ytdTPV = 1437541d
$ytdMix = .276d,.450d,.274d
$fy26Float = 844d + 280d
$fy26CreditSales = 1050d + 350d
$fy26Services = 2575d - 844d - 1050d + 250d
$signingPayment = 6d
$saleMultiple = (24250d - 1550d) * .90d / (233.2d + 1627.8d)
$saleCost = 450d
$recoveryAssets = 13337d*.85d + 1728d*.40d + 38424d*.99d + 3687d*.72d + 5618d*.55d + 716d*.65d + 1824d*.20d + 1705d*.35d + 154d*.10d + 3461d*.15d
$seniorClaimsAndCosts = 62139d + 600d
$visa = @{ EBIT=28110d; Tax=4589d; Pretax=28093d; Equity25=37909d; Equity26=36111d; Debt25=25171d; Debt26=22071d }
$names = [ordered]@{ A='Checkout Holds'; B='Merchant Services'; C='Venmo Finance'; D='Commodity Processing'; E='Strategic Sale'; F='Financial Distress' }
$weights = [ordered]@{ A=.30d; B=.35d; C=.10d; D=.20d; E=.04d; F=.01d }

function Sum-Dollar([decimal[]]$Values) {
    $sum = 0d
    foreach ($value in $Values) { $sum += $value }
    $sum
}

function Check-Close([decimal]$First, [decimal]$Second, [string]$Label, [decimal]$Tolerance = .00000001d) {
    if ([math]::Abs($First - $Second) -gt $Tolerance) { throw "$Label ($First versus $Second)." }
}

function Dot-Product([decimal[]]$Left, [decimal[]]$Right) {
    Sum-Dollar @(for ($k=0; $k -lt $Left.Count; $k++) { $Left[$k] * $Right[$k] })
}

Check-Close (121d / (1.1d * 1.1d)) 100d 'Two-period discount control'
Check-Close (Sum-Dollar @($weights.Values)) 1d 'Outcome probabilities' .000000001d
foreach ($p in $weights.Values) {
    $step = .05d
    if ($p -lt .10d) { $step = .01d }
    if ($p -lt 0d -or $p -gt 1d -or $p % $step -ne 0d) { throw 'Invalid probability increment.' }
}

# Read the scenario assumption literals only. Earlier values are loaded after the rebuild for comparison.
$tokens = $null
$errors = $null
$tree = [System.Management.Automation.Language.Parser]::ParseFile((Join-Path $PSScriptRoot '03-model-dcf.ps1'), [ref]$tokens, [ref]$errors)
if ($errors.Count) { throw 'Published driver assumptions did not parse.' }
$assignment = $tree.Find({ param($node) $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and $node.Left.Extent.Text -eq '$cases' }, $false)
$cases = $assignment.Find({ param($node) $node -is [System.Management.Automation.Language.HashtableAst] }, $false).SafeGetValue()

$valuationRate = $treasury + $erp
$shares = $shareInputs[0] / 1000000d + $shareInputs[1] - $shareInputs[2]
$ttmSales = $fy25AndInterimSales[0] + $fy25AndInterimSales[1] - $fy25AndInterimSales[2]
$ttmSoftware = $softwareComp[0] + $softwareComp[1] - $softwareComp[2]
$softwareIntensity = $ttmSoftware / $ttmSales
$sepInvested = $reserves + $openingTrade + $openingCredit + $openingFixed + $otherCapital
Check-Close $sepInvested ($septemberCapital.Equity + $septemberCapital.Debt - $septemberCapital.Portfolio + $reserves - $septemberCapital.Listed - $septemberCapital.Private) 'Opening capital'
$borrowFraction = $septemberCapital.Debt / $sepInvested
$firstDebt = $septemberCapital.Debt - $debtMaturity
$q4Sales = (Dot-Product $q4TPV $q4TakeBp) / 10000d + $q4OtherSales
$q4Ebit = $q4Sales - (Dot-Product $q4TPV $q4CostBp) / 10000d - $q4Loss - $q4Overhead
$q4Income = ($q4Ebit + ($reserves*$cashYield - $firstDebt*.042d)/4d) * (1d-$netQ4AssetTax)
$fy26Sales = $fy25AndInterimSales[1] + $q4Sales
$elapsedQ4 = 1d - $q4December
$cashUntilDate = $elapsedQ4 * ($q4Income + $q4DA - $q4CashCapex - $q4TradeInvestment - $q4CreditInvestment + ($sbcAddBack9m - $awardTaxes9m)/3d)
$valuationPortfolio = $septemberCapital.Portfolio - $debtMaturity - $elapsedQ4*$q4Buybacks + $cashUntilDate
$excessAssets = $valuationPortfolio - $reserves + $septemberCapital.Listed + .80d*$septemberCapital.Private
$fy26Credit = $openingCredit + $q4CreditInvestment
$startTrade = $openingTrade + $elapsedQ4*$q4TradeInvestment
$startCredit = $openingCredit + $elapsedQ4*$q4CreditInvestment
$startFixedCash = $openingFixed + $elapsedQ4*($q4CashCapex - $q4DA)
$visaReturn = $visa.EBIT * (1d - $visa.Tax/$visa.Pretax) / (($visa.Equity25 + $visa.Equity26 + $visa.Debt25 + $visa.Debt26)/2d)

function Get-Interpolated([decimal[]]$Milestones, [int]$Period) {
    if ($Period -le 5) { return $Milestones[0] + ($Milestones[1] - $Milestones[0]) * ($Period - 1d)/4d }
    $Milestones[1] + ($Milestones[2] - $Milestones[1]) * ($Period - 5d)/5d
}

function New-FiscalSchedule($case) {
    $tpv = @(for ($k=0; $k -lt 3; $k++) { $ytdTPV * $ytdMix[$k] + $q4TPV[$k] })
    $credit = $fy26Credit
    $service = $fy26Services
    $float = $fy26Float
    [pscustomobject]@{ Sales=$q4Sales; EBIT=$q4Ebit; CashCapex=$q4CashCapex; DA=$q4DA; Credit=$credit }
    for ($j=0; $j -lt 10; $j++) {
        $period = $j + 1
        $growth = $case.Brand[$j],$case.Psp[$j],$case.Other[$j]
        $takes = @(for ($k=0; $k -lt 3; $k++) {
            $tpv[$k] *= 1d + $growth[$k]/100d
            Get-Interpolated @($case.Take1[$k],$case.Take5[$k],$case.Take10[$k]) $period
        })
        $direct = @(for ($k=0; $k -lt 3; $k++) { Get-Interpolated @($case.Cost1[$k],$case.Cost5[$k],$case.Cost10[$k]) $period })
        $nextCredit = $credit * (1d+$case.Loan[$j]/100d)
        $creditSales = ($credit+$nextCredit)/(2d*$fy26Credit) * $fy26CreditSales * (Get-Interpolated $case.CreditYieldFactor $period)
        $float *= 1d + $case.Float[$j]/100d
        $service *= 1d + $case.Service[$j]/100d
        $sales = (Dot-Product $tpv $takes)/10000d + $creditSales + $float + $service
        $directExpense = ((Dot-Product $tpv $direct) + (Sum-Dollar $tpv)*(Get-Interpolated $case.Loss $period))/10000d
        $overheadRatio = Get-Interpolated @((Sum-Dollar $case.Op1),(Sum-Dollar $case.Op5),(Sum-Dollar $case.Op10)) $period
        [pscustomobject]@{
            Sales=$sales; EBIT=$sales*(1d-$overheadRatio/100d)-$directExpense; Credit=$nextCredit
            CashCapex=$sales*(Get-Interpolated $case.Capex $period)/100d; DA=$sales*(Get-Interpolated $case.DA $period)/100d
        }
        $credit = $nextCredit
    }
}

function Get-ScenarioValue([string]$Id, [decimal]$Rate, [bool]$EconomicSoftware, [bool]$NoVenmoPremium, [bool]$IncludeSigning, [bool]$NoBorrow, [bool]$HoldFadeRatios) {
    $stepDiscount = 1d/(1d+$Rate)
    if ($Id -eq 'F') {
        $raw = ($recoveryAssets-$seniorClaimsAndCosts)*$stepDiscount*$stepDiscount*$stepDiscount/$shares
        return [pscustomobject]@{ Value=[math]::Max(0d,$raw); Raw=$raw }
    }
    $horizon = 10
    $case = $cases[$Id]
    if ($Id -eq 'E') { $case = $cases.B; $horizon = 2 }
    $sf = 0d
    if ($EconomicSoftware) { $sf = $softwareIntensity }
    $fiscal = @(New-FiscalSchedule $case)
    $debt = $firstDebt
    $cash = $reserves
    $trade = $startTrade
    $loan = $startCredit
    $fixed = $startFixedCash + $elapsedQ4*$q4Sales*$sf
    $equity = $cash+$trade+$loan+$fixed+$otherCapital-$debt
    $borrowing = $borrowFraction
    if ($NoBorrow) { $borrowing = 0d }
    $discount = 1d
    $pv = 0d
    $oldSales = $fy26Sales
    $rows = @(for ($n=1; $n -le $horizon; $n++) {
        $old = $fiscal[$n-1]
        $current = $fiscal[$n]
        $leftWeight = $fyDecember
        $incomeTax = $tax
        if ($n -eq 1) {
            $leftWeight = $q4December
            $incomeTax = ($netQ4AssetTax + 11d*$tax)/12d
        }
        $sales = $old.Sales*$leftWeight + $current.Sales*$annualFraction
        $ebit = $old.EBIT*$leftWeight + $current.EBIT*$annualFraction
        $da = $old.DA*$leftWeight + $current.DA*$annualFraction
        $capex = $old.CashCapex*$leftWeight + $current.CashCapex*$annualFraction + $sales*$sf
        $tradeFactor = Get-Interpolated @(1d,((1d+$case.WcFactor)/2d),$case.WcFactor) $n
        $nextTrade = $startTrade*$tradeFactor*$sales/$fy26Sales
        $nextCash = $reserves*$sales/$fy26Sales
        $nextLoan = $old.Credit*$fyDecember + $current.Credit*$annualFraction
        if ($n -eq 5) { $anchor = @{ EBIT=$ebit/$sales; DA=$da/$sales; Capex=$capex/$sales; Cash=$nextCash/$sales; Trade=$nextTrade/$sales } }
        if ($HoldFadeRatios -and $n -gt 5) {
            $ebit=$sales*$anchor.EBIT; $da=$sales*$anchor.DA; $capex=$sales*$anchor.Capex
            $nextCash=$sales*$anchor.Cash; $nextTrade=$sales*$anchor.Trade
        }
        $debtRate = (Get-Interpolated $case.DebtRate $n)/100d
        $netIncome = ($ebit + $cash*$cashYield - $debt*$debtRate)*(1d-$incomeTax)
        if ($IncludeSigning -and $n -eq 1) { $netIncome -= $signingPayment }
        $netInvestment = $capex-$da + ($nextCash-$cash) + ($nextTrade-$trade) + ($nextLoan-$loan)
        $ownerCF = $netIncome - (1d-$borrowing)*$netInvestment
        $debt += $borrowing*$netInvestment
        $equity += $netIncome-$ownerCF
        $fixed += $capex-$da
        $cash = $nextCash; $trade = $nextTrade; $loan = $nextLoan
        Check-Close ($debt+$equity) ($cash+$trade+$loan+$fixed+$otherCapital) "$Id P$n balance sheet"
        $discount *= $stepDiscount
        $pv += $discount*$ownerCF
        [pscustomobject]@{ End=$valuationDay.AddYears($n); Revenue=$sales; Growth=$sales/$oldSales-1d; EBIT=$ebit; DA=$da; OwnerCF=$ownerCF; Debt=$debt }
        $oldSales = $sales
    })
    $last = $rows[-1]
    if ($Id -eq 'E') {
        $proceeds = ($last.EBIT+$last.DA)*$saleMultiple - $debt - $saleCost
        $raw = ($pv+$proceeds*$discount+$excessAssets)/$shares
        return [pscustomobject]@{ Value=[math]::Max(0d,$raw); Periods=$rows; PV=$pv; PVExit=$proceeds*$discount }
    }
    $g = $case.G
    if ($g -ge $Rate -or [math]::Abs($last.Growth-$g) -gt .02d) { throw "$Id invalid terminal growth." }
    $ronic = $case.R
    if ($ronic -eq 0d -or ($Id -eq 'C' -and $NoVenmoPremium)) { $ronic = $Rate }
    $nopat = $last.EBIT*(1d+$g)*(1d-$tax)
    $netInvestment11 = $g/$ronic*$nopat
    $fcfe11 = $nopat + ($cash*$cashYield-$debt*$debtRate)*(1d-$tax) - (1d-$borrowing)*$netInvestment11
    $pvTerminal = $discount*$fcfe11/($Rate-$g)
    $raw = ($pv+$pvTerminal+$excessAssets)/$shares
    [pscustomobject]@{ Value=[math]::Max(0d,$raw); Periods=$rows; PV=$pv; PVExit=$pvTerminal; NOPAT11=$nopat; Investment11=$netInvestment11 }
}

$runs = @(for ($version=0; $version -le 3; $version++) {
    $values = [ordered]@{}
    foreach ($id in $names.Keys) {
        $values[$id] = Get-ScenarioValue $id $valuationRate ($version -ge 1) ($version -ge 2) ($version -ge 3) $false $false
    }
    $weighted = Sum-Dollar @(foreach ($id in $values.Keys) { $weights[$id] * $values[$id].Value })
    [pscustomobject]@{ Weighted=$weighted; Outcomes=$values }
})
$final = $runs[-1].Outcomes
$sensitivities = [ordered]@{}
foreach ($id in 'A','B','C','D','E') {
    $grid = [ordered]@{
        Lower=(Get-ScenarioValue $id ($valuationRate-.01d) $true $true $true $false $false).Value
        Higher=(Get-ScenarioValue $id ($valuationRate+.01d) $true $true $true $false $false).Value
        NoBorrow=(Get-ScenarioValue $id $valuationRate $true $true $true $true $false).Value
        HoldRatios=$null
    }
    if ($id -ne 'E') { $grid.HoldRatios = (Get-ScenarioValue $id $valuationRate $true $true $true $false $true).Value }
    $sensitivities[$id] = $grid
}

$refute = & (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | ConvertFrom-Json
$printedDocuments = @{}
foreach ($stage in '04-refute','05-compare') {
    $report = Get-Content (Join-Path $PSScriptRoot "..\$stage.md") -Raw -Encoding UTF8
    $printedDocuments[$stage] = $report
    $table = [regex]::Matches($report, '(?m)^\| ([A-F]) \| ([A-Za-z ]+) \| (\d\.\d{2}) \| \$(\d+\.\d{2}) \|\r?$')
    if ($table.Count -ne $names.Count) { throw "$stage outcome table is incomplete." }
    $publishedIds = @{}
    foreach ($row in $table) {
        $id = $row.Groups[1].Value
        if ($publishedIds.ContainsKey($id) -or $names[$id] -ne $row.Groups[2].Value) { throw "$stage mismatched outcome $id." }
        $publishedIds[$id] = $true
        Check-Close ([decimal]$row.Groups[3].Value) $weights[$id] "$stage $id probability"
        Check-Close ([decimal]$row.Groups[4].Value) ([decimal]::Round($final[$id].Value,2)) "$stage $id published value"
    }
}

$history = @(@('R1','A','B','C','D','E'), @('R2','C'), @('R3','A','B','C','D','E'))
for ($i=0; $i -lt $history.Count; $i++) {
    $set = $history[$i]
    foreach ($id in $set[1..($set.Count-1)]) {
        $p = $weights[$id].ToString('F2',[cultureinfo]::InvariantCulture)
        $oldValue = $runs[$i].Outcomes[$id].Value.ToString('F2',[cultureinfo]::InvariantCulture)
        $newValue = $runs[$i+1].Outcomes[$id].Value.ToString('F2',[cultureinfo]::InvariantCulture)
        $arrow = [char]0x2192
        $line = '| {0} | {1} | {2} {3} {2} | ${4} {3} ${5} |' -f $set[0],$id,$p,$arrow,$oldValue,$newValue
        if (!$printedDocuments['04-refute'].Contains($line)) { throw "Missing Refute log row: $line" }
    }
}
foreach ($id in 'B','D') {
    $p = $weights[$id].ToString('F2',[cultureinfo]::InvariantCulture)
    $value = $final[$id].Value.ToString('F2',[cultureinfo]::InvariantCulture)
    $line = '| C5 | {0} | {1} {2} {1} | ${3} {2} ${3} |' -f $id,$p,([char]0x2192),$value
    if (!$printedDocuments['05-compare'].Contains($line)) { throw "Missing Compare log row: $line" }
}
foreach ($id in $names.Keys) {
    Check-Close $final[$id].Value $refute.Corrected.$id.Value "$id rebuilt and Refute value"
    if ($id -eq 'F') { continue }
    Check-Close $final[$id].PV $refute.Corrected.$id.PV "$id interim cash flow PV"
    $expectedTerminal = $refute.Corrected.$id.TerminalPV
    if ($id -eq 'E') { $expectedTerminal = $refute.Corrected.E.ProceedsPV }
    Check-Close $final[$id].PVExit $expectedTerminal "$id discounted terminal or sale value"
    if ($id -ne 'E') { Check-Close $final[$id].Investment11 $refute.Corrected.$id.RequiredInvestment "$id period-11 investment" }
    $old = $refute.CorrectedSensitivities.$id
    $new = $sensitivities[$id]
    Check-Close $new.Lower $old.Minus100 "$id rate minus 100bp"
    Check-Close $new.Higher $old.Plus100 "$id rate plus 100bp"
    Check-Close $new.NoBorrow $old.NoNewBorrowing "$id zero incremental debt"
    if ($id -ne 'E') { Check-Close $new.HoldRatios $old.HoldRatios "$id hold period-five ratios" }
}

$r1Effect = $runs[1].Weighted - $runs[0].Weighted
$r2Effect = $runs[2].Weighted - $runs[1].Weighted
$r3Effect = $runs[3].Weighted - $runs[2].Weighted
Check-Close $r1Effect $refute.WeightedSoftwareEffect 'R1 weighted effect'
Check-Close $r2Effect $refute.WeightedVenmoEffect 'R2 weighted effect'
Check-Close $r3Effect $refute.WeightedTransitionEffect 'R3 weighted effect'
Check-Close $visaReturn $refute.HistoricalReturns.VisaReportedDebt 'R4 Visa return benchmark'

$jsonLines = @(foreach ($id in $names.Keys) {
    $probability = $weights[$id].ToString('F2',[cultureinfo]::InvariantCulture)
    $fairValue = $final[$id].Value.ToString('F2',[cultureinfo]::InvariantCulture)
    '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $names[$id],$probability,$fairValue
})
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $names.Count) { throw 'Review JSON length mismatch.' }
$ids = @($names.Keys)
for ($i=0; $i -lt $ids.Count; $i++) {
    $id = $ids[$i]
    $one = $parsed[$i]
    if (($one.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $one.name -ne $names[$id]) { throw 'Review JSON schema mismatch.' }
    Check-Close ([decimal]$one.probability) $weights[$id] 'JSON probability'
    Check-Close ([decimal]$one.fair_value) ([decimal]::Round($final[$id].Value,2)) 'JSON price'
}
$printedWeighted = Sum-Dollar @(foreach ($one in $parsed) { [decimal]$one.probability * [decimal]$one.fair_value })
Check-Close ([decimal]::Round($printedWeighted,2)) ([decimal]::Round($runs[-1].Weighted,2)) 'Printed weighted value'
$expectedTableSum = '| | **Probability-weighted fair value** | **1.00** | **${0}** |' -f $printedWeighted.ToString('F2',[cultureinfo]::InvariantCulture)
foreach ($stage in '04-refute','05-compare') {
    if (!$printedDocuments[$stage].Contains($expectedTableSum)) { throw "$stage printed weighted value mismatch." }
    $idsToCheck = @('A','B','C','D','E')
    if ($stage -eq '05-compare') { $idsToCheck = @('B','D') }
    foreach ($id in $idsToCheck) {
        $grid = $sensitivities[$id]
        $holdText = 'Sale closes before period 5'
        if ($id -ne 'E') { $holdText = '${0:F2}' -f $grid.HoldRatios }
        $line = '| {0} | ${1:F2} | ${2:F2} | ${3:F2} | {4} |' -f $id,$grid.Lower,$grid.Higher,$grid.NoBorrow,$holdText
        if (!$printedDocuments[$stage].Contains($line)) { throw "$stage sensitivity row mismatch: $line" }
    }
}

[pscustomobject]@{
    Rate=$valuationRate; Shares=$shares; DebtShare=$borrowFraction; ExcessAssets=$excessAssets
    TtmSoftware=$ttmSoftware; TtmSales=$ttmSales; SoftwareIntensity=$softwareIntensity; VisaReturn=$visaReturn
    WeightedModel=$runs[0].Weighted; WeightedAfterR1=$runs[1].Weighted; WeightedAfterR2=$runs[2].Weighted
    WeightedFinal=$runs[3].Weighted; WeightedFromPrinted=$printedWeighted; R1=$r1Effect; R2=$r2Effect; R3=$r3Effect
    Sensitivities=$sensitivities; Final=$final; OutcomeJson=$json
} | ConvertTo-Json -Depth 7
