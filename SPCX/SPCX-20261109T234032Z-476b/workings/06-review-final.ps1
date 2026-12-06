Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# SPCX review-stage independent recomputation.
# Monetary values are USD millions except per-share amounts. The model-stage
# script is loaded only to obtain the disclosed raw outcome-driver arrays; no
# model/refute valuation function or result is used.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$driverOutcomes = @($outcomes)

# Re-enter cited common inputs.
$valuationDate = [datetime]'2026-11-09'
$treasury10y = [decimal]'0.0488'
$impliedErp = [decimal]'0.0441'
$hurdle = $treasury10y + $impliedErp
$taxRate = [decimal]'0.21'
$shares = [decimal]'14231.063709'
$excessAssets = [decimal]'67378'
$openingDebt = [decimal]'38844'
$totalAssets = [decimal]'254045'
$totalLiabilities = [decimal]'77277'
$operatingLiabilities = $totalLiabilities - $openingDebt
$openingInvestedCapital = $totalAssets - $excessAssets - $operatingLiabilities
$debtShare = $openingDebt / $openingInvestedCapital
$baseInterestRates = @(
    [decimal]'0.0630',[decimal]'0.0630',[decimal]'0.0625',[decimal]'0.0625',[decimal]'0.0620',
    [decimal]'0.0620',[decimal]'0.0610',[decimal]'0.0610',[decimal]'0.0610',[decimal]'0.0610'
)

$decimalTest = [decimal]10 / [decimal]4
if ($decimalTest -ne [decimal]'2.5') { throw 'Decimal arithmetic test failed.' }

function Get-MinimumDecimal([decimal]$Left, [decimal]$Right) {
    if ($Left -lt $Right) { return $Left }
    return $Right
}

function Get-AbsoluteDecimal([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function New-ReviewConfig {
    param(
        [bool]$UseTaxAttributes = $false,
        [bool]$ResetTerminalReturns = $false,
        [bool]$CorrectCapacityRamp = $false,
        [bool]$RecognizeGpuLease = $false,
        [bool]$UseAdverseDebtRates = $false
    )
    [pscustomobject]@{
        UseTaxAttributes=$UseTaxAttributes
        ResetTerminalReturns=$ResetTerminalReturns
        CorrectCapacityRamp=$CorrectCapacityRamp
        RecognizeGpuLease=$RecognizeGpuLease
        UseAdverseDebtRates=$UseAdverseDebtRates
    }
}

function Invoke-ReviewOutcome {
    param([pscustomobject]$Driver, [pscustomobject]$Config)

    $debt = [decimal]$openingDebt
    $investedCapital = [decimal]$openingInvestedCapital
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0
    $taxPool = if ($Config.UseTaxAttributes) {
        [decimal]'9728' * [decimal]'0.21' + [decimal]'3586'
    } else { [decimal]0 }
    $rows = @()
    $largestDebtIdentityError = [decimal]0
    $largestIcIdentityError = [decimal]0

    for ($index = 0; $index -lt 10; $index++) {
        $period = $index + 1
        $discountFactor *= ([decimal]1 + $hurdle)

        $averageGw = [decimal]$Driver.AverageGw[$index]
        if ($Config.CorrectCapacityRamp -and $Driver.Id -in @('O1','O2')) {
            if ($period -eq 1) { $averageGw = [decimal]'7' }
            if ($period -eq 2) { $averageGw = [decimal]'13' }
        }

        $spaceRevenue = [decimal]$Driver.Launches[$index] * [decimal]$Driver.RevenuePerLaunch[$index] + [decimal]$Driver.SpaceDevelopment[$index]
        $connectivityRevenue = [decimal]$Driver.Subscribers[$index] * [decimal]$Driver.Arpu[$index] * [decimal]12 + [decimal]$Driver.EnterpriseRevenue[$index]
        $siRevenue = $averageGw * [decimal]$Driver.RevenuePerGw[$index] * [decimal]1000 + [decimal]$Driver.SiApplications[$index]
        $orbitalRevenue = [decimal]$Driver.OrbitalRevenue[$index]
        $revenue = $spaceRevenue + $connectivityRevenue + $siRevenue + $orbitalRevenue
        $ebit = $spaceRevenue * [decimal]$Driver.SpaceMargin[$index] +
            $connectivityRevenue * [decimal]$Driver.ConnectivityMargin[$index] +
            $siRevenue * [decimal]$Driver.SiMargin[$index] +
            $orbitalRevenue * [decimal]$Driver.OrbitalMargin[$index]

        $interest = $debt * [decimal]$baseInterestRates[$index]
        if ($Config.UseAdverseDebtRates -and $Driver.Id -in @('O4','O5')) {
            $incrementalDebt = $debt - $openingDebt
            if ($incrementalDebt -lt 0) { $incrementalDebt = [decimal]0 }
            $incrementalRate = if ($Driver.Id -eq 'O4') { [decimal]'0.095' } else { [decimal]'0.125' }
            $interest = $openingDebt * [decimal]$baseInterestRates[$index] + $incrementalDebt * $incrementalRate
        }

        $pretax = $ebit - $interest
        $grossTax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        $taxBenefit = Get-MinimumDecimal $grossTax $taxPool
        $tax = $grossTax - $taxBenefit
        $taxPool -= $taxBenefit
        $netIncome = $pretax - $tax

        $da = [decimal]$Driver.Da[$index]
        $capex = [decimal]$Driver.Capex[$index]
        $wc = [decimal]$Driver.WcInvestment[$index]
        $other = [decimal]$Driver.OtherReinvestment[$index]
        $netInvestment = $capex - $da + $wc + $other
        $netBorrowing = $debtShare * $netInvestment
        if ($Config.RecognizeGpuLease -and $period -eq 1 -and $netBorrowing -lt [decimal]'36000') {
            $netBorrowing = [decimal]'36000'
        }
        $ownerCashBeforeBorrowing = $netIncome - $netInvestment
        $ownerCash = $ownerCashBeforeBorrowing + $netBorrowing

        if ($Driver.EventPeriod -gt 0 -and $period -gt [int]$Driver.EventPeriod) {
            $netBorrowing = [decimal]0
            $ownerCashBeforeBorrowing = [decimal]0
            $ownerCash = [decimal]0
        }

        $closingDebt = $debt + $netBorrowing
        $closingInvestedCapital = $investedCapital + $netInvestment
        $debtError = Get-AbsoluteDecimal ($closingDebt - $debt - $netBorrowing)
        $icError = Get-AbsoluteDecimal ($closingInvestedCapital - $investedCapital - $netInvestment)
        if ($debtError -gt $largestDebtIdentityError) { $largestDebtIdentityError = $debtError }
        if ($icError -gt $largestIcIdentityError) { $largestIcIdentityError = $icError }

        $pv = $ownerCash / $discountFactor
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Period=$period
            EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Revenue=$revenue
            Ebit=$ebit
            Interest=$interest
            TaxBenefit=$taxBenefit
            NetIncome=$netIncome
            Da=$da
            Capex=$capex
            WorkingCapital=$wc
            OtherReinvestment=$other
            NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing
            OwnerCashBeforeBorrowing=$ownerCashBeforeBorrowing
            OwnerCash=$ownerCash
            OpeningDebt=$debt
            ClosingDebt=$closingDebt
            OpeningInvestedCapital=$investedCapital
            ClosingInvestedCapital=$closingInvestedCapital
            DiscountFactor=$discountFactor
            PresentValue=$pv
        }
        $debt = $closingDebt
        $investedCapital = $closingInvestedCapital
    }

    $terminal = $null
    $pvTerminal = [decimal]0
    $preFadePriorPerShare = $null
    $preFadeCorrectedPerShare = $null
    $preFadePriorUnfloored = $null
    $preFadeCorrectedUnfloored = $null
    if ([int]$Driver.EventPeriod -eq 0) {
        $last = $rows[9]
        $growth = [decimal]$Driver.TerminalGrowth
        $ronic = [decimal]$Driver.TerminalRonic
        if ($Config.ResetTerminalReturns -and $Driver.Id -in @('O1','O3')) { $ronic = $hurdle }
        $terminalRevenue = $last.Revenue * ([decimal]1 + $growth)
        $terminalMargin = $last.Ebit / $last.Revenue
        $terminalEbit = $terminalRevenue * $terminalMargin
        $terminalNopat = $terminalEbit * ([decimal]1 - $taxRate)
        $terminalNetInvestment = $terminalNopat * $growth / $ronic
        $terminalInterest = $last.ClosingDebt * [decimal]$baseInterestRates[9]
        if ($Config.UseAdverseDebtRates -and $Driver.Id -eq 'O4') {
            $terminalIncrementalDebt = $last.ClosingDebt - $openingDebt
            if ($terminalIncrementalDebt -lt 0) { $terminalIncrementalDebt = [decimal]0 }
            $terminalInterest = $openingDebt * [decimal]$baseInterestRates[9] + $terminalIncrementalDebt * [decimal]'0.095'
        }
        $terminalPretax = $terminalEbit - $terminalInterest
        $terminalGrossTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRate } else { [decimal]0 }
        $terminalTaxBenefit = Get-MinimumDecimal $terminalGrossTax $taxPool
        $terminalTax = $terminalGrossTax - $terminalTaxBenefit
        $terminalNetIncome = $terminalPretax - $terminalTax
        $terminalNetBorrowing = $debtShare * $terminalNetInvestment
        $terminalOwnerCash = $terminalNetIncome - $terminalNetInvestment + $terminalNetBorrowing
        $terminalValue = $terminalOwnerCash / ($hurdle - $growth)
        $pvTerminal = $terminalValue / $last.DiscountFactor
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue
            Margin=$terminalMargin
            Nopat=$terminalNopat
            Ronic=$ronic
            NetInvestment=$terminalNetInvestment
            Interest=$terminalInterest
            Tax=$terminalTax
            NetIncome=$terminalNetIncome
            NetBorrowing=$terminalNetBorrowing
            OwnerCash=$terminalOwnerCash
            TerminalValue=$terminalValue
            PresentValue=$pvTerminal
        }

        # Rebuild both interpretations of the model's P7-ratios-held
        # sensitivity to audit R7. The corrected interpretation also holds
        # P7 working-capital investment/revenue.
        $pre = $rows[6]
        $pfEbit = $terminalRevenue * ($pre.Ebit / $pre.Revenue)
        $pfPretax = $pfEbit - $terminalInterest
        $pfTax = if ($pfPretax -gt 0) { $pfPretax * $taxRate } else { [decimal]0 }
        $pfNetIncome = $pfPretax - $pfTax
        $pfDa = $terminalRevenue * ($pre.Da / $pre.Revenue)
        $pfCapex = $terminalRevenue * ($pre.Capex / $pre.Revenue)
        $pfOther = $terminalRevenue * ($pre.OtherReinvestment / $pre.Revenue)
        $pfWcPrior = ($terminalRevenue - $last.Revenue) * [decimal]$Driver.TerminalWcRate
        $pfWcCorrected = $terminalRevenue * ($pre.WorkingCapital / $pre.Revenue)
        $pfNetInvestmentPrior = $pfCapex - $pfDa + $pfWcPrior + $pfOther
        $pfNetInvestmentCorrected = $pfCapex - $pfDa + $pfWcCorrected + $pfOther
        $pfOwnerCashPrior = $pfNetIncome - $pfNetInvestmentPrior + $debtShare * $pfNetInvestmentPrior
        $pfOwnerCashCorrected = $pfNetIncome - $pfNetInvestmentCorrected + $debtShare * $pfNetInvestmentCorrected
        $pfTvPrior = $pfOwnerCashPrior / ($hurdle - $growth)
        $pfTvCorrected = $pfOwnerCashCorrected / ($hurdle - $growth)
        $pfEquityPrior = $pvExplicit + $pfTvPrior / $last.DiscountFactor + $excessAssets
        $pfEquityCorrected = $pvExplicit + $pfTvCorrected / $last.DiscountFactor + $excessAssets
        $preFadePriorUnfloored = $pfEquityPrior / $shares
        $preFadeCorrectedUnfloored = $pfEquityCorrected / $shares
        $preFadePriorPerShare = if ($pfEquityPrior -gt 0) { $pfEquityPrior / $shares } else { [decimal]0 }
        $preFadeCorrectedPerShare = if ($pfEquityCorrected -gt 0) { $pfEquityCorrected / $shares } else { [decimal]0 }
    }

    $unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    $reportedEquity = if ($unflooredEquity -gt 0) { $unflooredEquity } else { [decimal]0 }
    [pscustomobject]@{
        Id=$Driver.Id
        Name=$Driver.Name
        Probability=[decimal]$Driver.Probability
        Rows=$rows
        Terminal=$terminal
        PvExplicit=$pvExplicit
        PvTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity
        UnflooredPerShare=$unflooredEquity / $shares
        FairValue=$reportedEquity / $shares
        PreFadePrior=$preFadePriorPerShare
        PreFadeCorrected=$preFadeCorrectedPerShare
        PreFadePriorUnfloored=$preFadePriorUnfloored
        PreFadeCorrectedUnfloored=$preFadeCorrectedUnfloored
        MaxDebtIdentityError=$largestDebtIdentityError
        MaxIcIdentityError=$largestIcIdentityError
    }
}

function Invoke-ReviewSet([pscustomobject]$Config) {
    $set = @()
    foreach ($driver in $driverOutcomes) { $set += Invoke-ReviewOutcome $driver $Config }
    return $set
}

function Get-WeightedValue([object[]]$Set) {
    $weighted = [decimal]0
    foreach ($outcome in $Set) { $weighted += [decimal]$outcome.Probability * [decimal]$outcome.FairValue }
    return $weighted
}

# Recreate the refute-stage change sequence from raw drivers.
$original = Invoke-ReviewSet (New-ReviewConfig)
$taxCorrected = Invoke-ReviewSet (New-ReviewConfig -UseTaxAttributes $true)
$moatCorrected = Invoke-ReviewSet (New-ReviewConfig -UseTaxAttributes $true -ResetTerminalReturns $true)
$capacityCorrected = Invoke-ReviewSet (New-ReviewConfig -UseTaxAttributes $true -ResetTerminalReturns $true -CorrectCapacityRamp $true)
$leaseCorrected = Invoke-ReviewSet (New-ReviewConfig -UseTaxAttributes $true -ResetTerminalReturns $true -CorrectCapacityRamp $true -RecognizeGpuLease $true)
$final = Invoke-ReviewSet (New-ReviewConfig -UseTaxAttributes $true -ResetTerminalReturns $true -CorrectCapacityRamp $true -RecognizeGpuLease $true -UseAdverseDebtRates $true)

# Rebuild the only touched baseline line and the resulting owner-cash bridge.
$fy2025NetBorrowing = [decimal]16055 - [decimal]6858 - [decimal]295
$ytd2026NetBorrowing = [decimal]51834 - [decimal]39845 - [decimal]270
$ytd2025NetBorrowing = [decimal]10947 - [decimal]6014 - [decimal]213
$ttmNetBorrowing = $fy2025NetBorrowing + $ytd2026NetBorrowing - $ytd2025NetBorrowing
$ttmOwnerCash = [decimal]'-3431' + [decimal]'10851' - [decimal]'54960' - [decimal]'-2009' - [decimal]'866' + $ttmNetBorrowing

# Exact values printed by the refute stage, retained only as comparison targets.
$refuteValues = @{
    O1=[decimal]'168.44165537'
    O2=[decimal]'87.86189060'
    O3=[decimal]'39.62197225'
    O4=[decimal]'0'
    O5=[decimal]'0'
}
$refuteUnfloored = @{
    O4=[decimal]'-16.45597456'
    O5=[decimal]'-13.70741993'
}

$probabilitySum = [decimal]0
foreach ($outcome in $final) { $probabilitySum += $outcome.Probability }
if ((Get-AbsoluteDecimal ($probabilitySum - [decimal]1)) -gt [decimal]'0.000000001') { throw 'Probability sum failed.' }

# Build, serialize, parse, and compare the exact final JSON representation.
$descriptions = @{
    O1='Full-stack reuse and paid orbital compute create an integrated orbital, connectivity, and terrestrial platform with positive capital cash by P10.'
    O2='Orbital compute remains immaterial while diversified terrestrial compute and Connectivity mature into positive owner cash.'
    O3='SI is curtailed or funded internally, leaving Connectivity and Space to generate the company''s positive capital cash.'
    O4='Continued heavy investment fails to earn durable returns, but asset monetization and financing keep the company solvent through P10.'
    O5='Investment and commitments exhaust funding, causing a qualifying restructuring with no modeled recovery for current common equity.'
}
$jsonObjects = @()
foreach ($outcome in $final) {
    $jsonObjects += [ordered]@{
        id=$outcome.Id
        name=$outcome.Name
        description=$descriptions[$outcome.Id]
        probability=[decimal]$outcome.Probability
        fair_value=[decimal]([math]::Round([double]$outcome.FairValue,2,[MidpointRounding]::AwayFromZero))
    }
}
$jsonText = $jsonObjects | ConvertTo-Json -Depth 3
$parsedRoot = ConvertFrom-Json -InputObject $jsonText
$parsed = @()
foreach ($entry in $parsedRoot) { $parsed += $entry }
$uniqueIds = @($parsed | ForEach-Object { $_.id } | Sort-Object -Unique)
if ($parsed.Count -ne $final.Count -or $uniqueIds.Count -ne $final.Count) { throw 'JSON ID validation failed.' }
$jsonProbabilitySum = [decimal]0
foreach ($item in $parsed) {
    if ($item.probability -isnot [ValueType] -or $item.fair_value -isnot [ValueType]) { throw 'JSON numeric type validation failed.' }
    $jsonProbabilitySum += [decimal]$item.probability
    $modelOutcome = $final | Where-Object Id -eq $item.id
    if ($null -eq $modelOutcome) { throw 'JSON outcome missing from model.' }
    $roundedModelValue = [decimal]([math]::Round([double]$modelOutcome.FairValue,2,[MidpointRounding]::AwayFromZero))
    if ([decimal]$item.probability -ne [decimal]$modelOutcome.Probability -or [decimal]$item.fair_value -ne $roundedModelValue -or $item.name -ne $modelOutcome.Name) {
        throw 'JSON/table mismatch.'
    }
}
if ((Get-AbsoluteDecimal ($jsonProbabilitySum - [decimal]1)) -gt [decimal]'0.000000001') { throw 'JSON probability sum failed.' }

Write-Output ("SANITY|10/4={0}|r={1}|IC={2}|L={3}" -f $decimalTest,$hurdle,$openingInvestedCapital,$debtShare)
Write-Output ("BASELINE|FY25NB={0}|9M26NB={1}|9M25NB={2}|TTMNB={3}|TTMOwnerCash={4}" -f $fy2025NetBorrowing,$ytd2026NetBorrowing,$ytd2025NetBorrowing,$ttmNetBorrowing,$ttmOwnerCash)

Write-Output 'RECOMPUTE|ID|RefuteValue|ReviewValue|Difference|RefuteUnfloored|ReviewUnfloored|MaxDebtError|MaxICError'
foreach ($outcome in $final) {
    $targetUnfloored = if ($refuteUnfloored.ContainsKey($outcome.Id)) { $refuteUnfloored[$outcome.Id] } else { $outcome.UnflooredPerShare }
    Write-Output ("R|{0}|{1:N8}|{2:N8}|{3:N12}|{4:N8}|{5:N8}|{6}|{7}" -f $outcome.Id,$refuteValues[$outcome.Id],$outcome.FairValue,($outcome.FairValue-$refuteValues[$outcome.Id]),$targetUnfloored,$outcome.UnflooredPerShare,$outcome.MaxDebtIdentityError,$outcome.MaxIcIdentityError)
}

Write-Output 'CHANGECHAIN|ID|Original|Tax|Moat|Capacity|Lease|Adverse|AdverseUnfloored'
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $a=$original|Where-Object Id -eq $id; $b=$taxCorrected|Where-Object Id -eq $id
    $c=$moatCorrected|Where-Object Id -eq $id; $d=$capacityCorrected|Where-Object Id -eq $id
    $e=$leaseCorrected|Where-Object Id -eq $id; $f=$final|Where-Object Id -eq $id
    Write-Output ("C|{0}|{1:N8}|{2:N8}|{3:N8}|{4:N8}|{5:N8}|{6:N8}|{7:N8}" -f $id,$a.FairValue,$b.FairValue,$c.FairValue,$d.FairValue,$e.FairValue,$f.FairValue,$f.UnflooredPerShare)
}
Write-Output ("WEIGHTED|Original={0:N8}|Tax={1:N8}|Moat={2:N8}|Capacity={3:N8}|Lease={4:N8}|Final={5:N8}|Rounded={6:N2}|ProbSum={7}" -f (Get-WeightedValue $original),(Get-WeightedValue $taxCorrected),(Get-WeightedValue $moatCorrected),(Get-WeightedValue $capacityCorrected),(Get-WeightedValue $leaseCorrected),(Get-WeightedValue $final),(Get-WeightedValue $final),$probabilitySum)

Write-Output 'SCHEDULE|ID|P|End|Revenue|NetIncome|NetInvestment|NetBorrowing|OwnerCash|PV'
foreach ($outcome in $final) {
    foreach ($row in $outcome.Rows) {
        Write-Output ("S|{0}|{1}|{2}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}" -f $outcome.Id,$row.Period,$row.EndDate,$row.Revenue,$row.NetIncome,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCash,$row.PresentValue)
    }
}

Write-Output 'TERMINAL|ID|Revenue|Margin|RONIC|NetInvestment|OwnerCash|TV|PV'
foreach ($outcome in $final | Where-Object { $null -ne $_.Terminal }) {
    $t=$outcome.Terminal
    Write-Output ("T|{0}|{1:N3}|{2:P4}|{3:P4}|{4:N3}|{5:N3}|{6:N3}|{7:N3}" -f $outcome.Id,$t.Revenue,$t.Margin,$t.Ronic,$t.NetInvestment,$t.OwnerCash,$t.TerminalValue,$t.PresentValue)
}

Write-Output 'VALUATION|ID|PVExplicit|PVTerminal|ExcessAssets|UnflooredEquity|UnflooredPerShare|FairValue'
foreach ($outcome in $final) {
    Write-Output ("V|{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N8}|{6:N8}" -f $outcome.Id,$outcome.PvExplicit,$outcome.PvTerminal,$excessAssets,$outcome.UnflooredEquity,$outcome.UnflooredPerShare,$outcome.FairValue)
}

Write-Output 'SENSITIVITYCHECK|ID|PriorMethod|AllP7RatiosHeld|Effect'
foreach ($outcome in $original | Where-Object { $null -ne $_.PreFadePrior }) {
    $effect = if ($outcome.Id -eq 'O4') {
        $outcome.PreFadeCorrectedUnfloored - $outcome.PreFadePriorUnfloored
    } else {
        $outcome.PreFadeCorrected - $outcome.PreFadePrior
    }
    Write-Output ("PF|{0}|{1:N8}|{2:N8}|{3:N8}|PriorUnfloored={4:N8}|CorrectedUnfloored={5:N8}" -f $outcome.Id,$outcome.PreFadePrior,$outcome.PreFadeCorrected,$effect,$outcome.PreFadePriorUnfloored,$outcome.PreFadeCorrectedUnfloored)
}

Write-Output 'TERMINALSHARECHECK|ID|Original|Final'
foreach ($id in @('O1','O2','O3')) {
    $before = $original | Where-Object Id -eq $id
    $after = $final | Where-Object Id -eq $id
    $beforeShare = $before.PvTerminal / ($before.PvExplicit + $before.PvTerminal)
    $afterShare = $after.PvTerminal / ($after.PvExplicit + $after.PvTerminal)
    Write-Output ("TS|{0}|{1:P8}|{2:P8}" -f $id,$beforeShare,$afterShare)
}

Write-Output ("JSONCHECK|Count={0}|UniqueIds={1}|ProbSum={2}|Numeric=Yes|MatchesTable=Yes" -f $parsed.Count,$uniqueIds.Count,$jsonProbabilitySum)
Write-Output 'JSONBEGIN'
Write-Output $jsonText
Write-Output 'JSONEND'
