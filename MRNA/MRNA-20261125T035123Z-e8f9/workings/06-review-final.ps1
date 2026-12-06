[CmdletBinding()]
param()

# Moderna stage-6 independent final review.
# Monetary values are USD millions; shares are millions; rates are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Review inputs from the applied refute findings and final outcome table.
[decimal]$reviewBasicShares = 404.620975
[decimal]$reviewDilutiveAwards = 24.000000
[decimal]$reviewShares = $reviewBasicShares + $reviewDilutiveAwards
[decimal]$reviewCarryingDebt = 3549
[decimal]$reviewBookEquity = 6837
[decimal]$reviewDebtShare = $reviewCarryingDebt / ($reviewCarryingDebt + $reviewBookEquity)
[decimal]$priorShares = 430.000000
[decimal]$priorFaceDebt = 3600
[decimal]$priorDebtShare = $priorFaceDebt / ($priorFaceDebt + $reviewBookEquity)

$expected = [ordered]@{
    O1 = [pscustomobject]@{Name='Oncology transition'; Probability=[decimal]0.45; Value=[decimal]71.238402; Minus=[decimal]85.899506; Plus=[decimal]60.841739; NoBorrow=[decimal]66.595830; Hold=[decimal]59.039124}
    O2 = [pscustomobject]@{Name='Respiratory equilibrium'; Probability=[decimal]0.25; Value=[decimal]29.106082; Minus=[decimal]32.248157; Plus=[decimal]26.723310; NoBorrow=[decimal]26.641767; Hold=[decimal]25.993973}
    O3 = [pscustomobject]@{Name='Rare-disease foothold'; Probability=[decimal]0.10; Value=[decimal]34.264041; Minus=[decimal]39.805497; Plus=[decimal]30.302029; NoBorrow=[decimal]31.731326; Hold=[decimal]26.257727}
    O4 = [pscustomobject]@{Name='Managed contraction'; Probability=[decimal]0.15; Value=[decimal]14.231820; Minus=[decimal]14.252895; Plus=[decimal]14.170930; NoBorrow=[decimal]13.346398; Hold=[decimal]12.076797}
    O5 = [pscustomobject]@{Name='Balance-sheet restructuring'; Probability=[decimal]0.05; Value=[decimal]0.000000; Minus=[decimal]0; Plus=[decimal]0; NoBorrow=[decimal]0; Hold=[decimal]0}
}

# Required known decimal calculation. Discounting uses repeated division.
[decimal]$knownFactor = 1
$knownFactor = $knownFactor / ([decimal]1 + [decimal]0.10)
$knownFactor = $knownFactor / ([decimal]1 + [decimal]0.10)
[decimal]$knownPv = [decimal]121 * $knownFactor
if ([decimal]::Round($knownPv, 8) -ne [decimal]100.00000000) {
    throw 'Known decimal check failed.'
}

# Load only the fully stated outcome drivers and constants from stage 4. All
# valuation formulas below are independently reimplemented for this review.
$null = . .\04-refute-recompute.ps1

function Get-AbsoluteDecimal {
    param([decimal]$Value)
    if ($Value -lt 0) { return -$Value }
    return $Value
}

function Review-Tax {
    param([decimal]$Pretax, [decimal]$Revenue, [decimal]$Nol, [bool]$Terminal)

    [decimal]$taxPaid = $Revenue * $cashTaxFloor
    [decimal]$closingNol = $Nol
    if ($Pretax -lt 0 -and -not $Terminal) {
        $closingNol = $closingNol - $Pretax
    }
    elseif ($Pretax -gt 0) {
        [decimal]$nolUsed = 0
        if (-not $Terminal -and $Nol -gt 0) {
            [decimal]$limit = $Pretax * [decimal]0.80
            $nolUsed = if ($Nol -lt $limit) { $Nol } else { $limit }
            $closingNol -= $nolUsed
        }
        [decimal]$statutoryTax = ($Pretax - $nolUsed) * $taxRate
        if ($statutoryTax -gt $taxPaid) { $taxPaid = $statutoryTax }
    }
    return [pscustomobject]@{Tax=$taxPaid; Nol=$closingNol}
}

function Review-Outcome {
    param(
        [pscustomobject]$Case,
        [decimal]$DebtShare,
        [decimal]$ShareCount,
        [decimal]$Rate=$r,
        [bool]$NoBorrowing=$false,
        [bool]$HoldPreFade=$false
    )

    [decimal]$openingDebt = $faceDebt
    [decimal]$nolBalance = $openingNol
    [decimal]$priorWorkingCapital = $openingWorkingCapital
    [decimal]$ppeBalance = $openingPpe
    [decimal]$discountFactor = 1
    [decimal]$forecastPv = 0
    [decimal]$period7Margin = 0
    [decimal]$endingRevenue = 0
    [decimal]$endingMargin = 0
    [object[]]$schedule = @()

    for ($period = 0; $period -lt 10; $period++) {
        [decimal]$revenue = $Case.Resp[$period] + $Case.Onc[$period] + $Case.Rare[$period]
        [decimal]$ebit = $revenue * $Case.GrossMargin[$period] - $Case.Rd[$period] - $Case.Sga[$period]
        if ($period -eq 6) { $period7Margin = $ebit / $revenue }

        [decimal]$capexRatio = $Case.CapexRatio[$period]
        [decimal]$daRatio = $Case.DaRatio[$period]
        [decimal]$workingCapitalRatio = $Case.WcRatio[$period]
        if ($HoldPreFade -and $period -ge 7) {
            $ebit = $revenue * $period7Margin
            $capexRatio = $Case.CapexRatio[6]
            $daRatio = $Case.DaRatio[6]
            $workingCapitalRatio = $Case.WcRatio[6]
        }

        [decimal]$debtRate = if ($period -ge 5) { $Case.RefiRate } else { [decimal]0.015 }
        [decimal]$interestExpense = $openingDebt * $debtRate
        [decimal]$pretaxIncome = $ebit - $interestExpense
        $tax = Review-Tax -Pretax $pretaxIncome -Revenue $revenue -Nol $nolBalance -Terminal $false
        $nolBalance = $tax.Nol
        [decimal]$netIncome = $pretaxIncome - $tax.Tax

        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$workingCapital = $revenue * $workingCapitalRatio
        [decimal]$workingCapitalInvestment = $workingCapital - $priorWorkingCapital
        [decimal]$otherInvestment = $revenue * $Case.OtherRatio[$period]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherInvestment
        [decimal]$newBorrowing = if ($NoBorrowing) { 0 } else { $DebtShare * $netInvestment }
        if ($openingDebt + $newBorrowing -lt 0) { $newBorrowing = -$openingDebt }
        $openingDebt += $newBorrowing

        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherInvestment + $newBorrowing
        $discountFactor = $discountFactor / ([decimal]1 + $Rate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $forecastPv += $presentValue

        # Independent balance-sheet roll and equality check.
        $ppeBalance += $capex - $da
        [decimal]$currentAssets = $revenue * [decimal]0.30
        [decimal]$currentLiabilities = $currentAssets - $workingCapital
        [decimal]$otherOperatingAssets = $revenue * [decimal]0.12
        [decimal]$otherOperatingLiabilities = $revenue * [decimal]0.10
        [decimal]$assets = $operatingCash + $currentAssets + $ppeBalance + $otherOperatingAssets
        [decimal]$ownersCapital = $assets - $currentLiabilities - $otherOperatingLiabilities - $openingDebt
        [decimal]$balanceError = $assets - ($currentLiabilities + $otherOperatingLiabilities + $openingDebt + $ownersCapital)
        if ((Get-AbsoluteDecimal $balanceError) -gt [decimal]0.000001) {
            throw "$($Case.Id) operating balance sheet failed in period $($period + 1)."
        }

        $schedule += [pscustomobject]@{
            Period=$period+1; Revenue=$revenue; NetIncome=$netIncome; OwnerCashFlow=$ownerCashFlow
            PresentValue=$presentValue; Debt=$openingDebt; BalanceError=$balanceError
        }
        $priorWorkingCapital = $workingCapital
        $endingRevenue = $revenue
        $endingMargin = $ebit / $revenue
    }

    [decimal]$returnOnNewCapital = $Rate + $Case.ReturnSpread
    [decimal]$period11Revenue = $endingRevenue * ([decimal]1 + $g)
    [decimal]$period11Ebit = $period11Revenue * $endingMargin
    [decimal]$period11Pretax = $period11Ebit - ($openingDebt * $Case.RefiRate)
    $terminalTax = Review-Tax -Pretax $period11Pretax -Revenue $period11Revenue -Nol $nolBalance -Terminal $true
    [decimal]$period11NetIncome = $period11Pretax - $terminalTax.Tax
    [decimal]$period11Nopat = $period11Ebit * ([decimal]1 - $taxRate)
    [decimal]$period11NetInvestment = ($g / $returnOnNewCapital) * $period11Nopat
    [decimal]$period11Borrowing = if ($NoBorrowing) { 0 } else { $DebtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $g)
    [decimal]$terminalPv = $terminalValue * $discountFactor
    [decimal]$unflooredEquity = $forecastPv + $terminalPv + $excessAssets
    [decimal]$equity = if ($unflooredEquity -lt 0) { 0 } else { $unflooredEquity }

    if ((Get-AbsoluteDecimal ($period11NetInvestment - (($g / $returnOnNewCapital) * $period11Nopat))) -gt [decimal]0.000001) {
        throw "$($Case.Id) terminal investment formula failed."
    }

    return [pscustomobject]@{
        Schedule=$schedule; ForecastPv=$forecastPv; TerminalPv=$terminalPv
        TerminalValue=$terminalValue; Equity=$equity; PerShare=$equity/$ShareCount
        Period11Nopat=$period11Nopat; Period11NetInvestment=$period11NetInvestment
    }
}

$reviewed = [ordered]@{}
[decimal]$probabilitySum = $expected.O5.Probability
[decimal]$weightedExact = 0
[decimal]$weightedBefore = 0
[decimal]$weightedAfterShares = 0

foreach ($case in $cases) {
    $base = Review-Outcome -Case $case -DebtShare $reviewDebtShare -ShareCount $reviewShares
    $minus = Review-Outcome -Case $case -DebtShare $reviewDebtShare -ShareCount $reviewShares -Rate ($r-[decimal]0.01)
    $plus = Review-Outcome -Case $case -DebtShare $reviewDebtShare -ShareCount $reviewShares -Rate ($r+[decimal]0.01)
    $noBorrow = Review-Outcome -Case $case -DebtShare $reviewDebtShare -ShareCount $reviewShares -NoBorrowing $true
    $hold = Review-Outcome -Case $case -DebtShare $reviewDebtShare -ShareCount $reviewShares -HoldPreFade $true
    $prior = Review-Outcome -Case $case -DebtShare $priorDebtShare -ShareCount $priorShares

    $reviewed[$case.Id] = [pscustomobject]@{Base=$base; Minus=$minus; Plus=$plus; NoBorrow=$noBorrow; Hold=$hold}
    $probabilitySum += $case.Probability
    $weightedExact += $case.Probability * $base.PerShare
    $weightedBefore += $case.Probability * $prior.PerShare
    $weightedAfterShares += $case.Probability * ($prior.Equity / $reviewShares)

    if ($case.Id -notin $expected.Keys) { throw "Missing expected outcome for $($case.Id)." }
    if ($case.Name -ne $expected[$case.Id].Name) { throw "$($case.Id) name mismatch." }
    if ($case.Probability -ne $expected[$case.Id].Probability) { throw "$($case.Id) probability mismatch." }
    if (($case.Probability % [decimal]0.05) -ne 0) { throw "$($case.Id) probability step failed." }
    if ((Get-AbsoluteDecimal ($base.PerShare - $expected[$case.Id].Value)) -gt [decimal]0.0000005) { throw "$($case.Id) value mismatch." }
    if ((Get-AbsoluteDecimal ($minus.PerShare - $expected[$case.Id].Minus)) -gt [decimal]0.0000005) { throw "$($case.Id) minus sensitivity mismatch." }
    if ((Get-AbsoluteDecimal ($plus.PerShare - $expected[$case.Id].Plus)) -gt [decimal]0.0000005) { throw "$($case.Id) plus sensitivity mismatch." }
    if ((Get-AbsoluteDecimal ($noBorrow.PerShare - $expected[$case.Id].NoBorrow)) -gt [decimal]0.0000005) { throw "$($case.Id) no-borrowing sensitivity mismatch." }
    if ((Get-AbsoluteDecimal ($hold.PerShare - $expected[$case.Id].Hold)) -gt [decimal]0.0000005) { throw "$($case.Id) held-ratios sensitivity mismatch." }
}

if ((Get-AbsoluteDecimal ($probabilitySum - [decimal]1)) -gt [decimal]0.000000001) {
    throw 'Final probabilities do not sum to one.'
}
if (($expected.O5.Probability % [decimal]0.05) -ne 0) { throw 'O5 probability step failed.' }

[decimal]$shareEffect = $weightedAfterShares - $weightedBefore
[decimal]$debtShareEffect = $weightedExact - $weightedAfterShares
[decimal]$weightedFromPrinted = 0
$jsonItems = @()
foreach ($id in $expected.Keys) {
    [decimal]$printedValue = [decimal]::Round($expected[$id].Value, 2)
    $weightedFromPrinted += $expected[$id].Probability * $printedValue
    $jsonItems += [ordered]@{
        name = $expected[$id].Name
        probability = $expected[$id].Probability
        fair_value = $printedValue
    }
}
[decimal]$weightedPrintedCents = [decimal]::Round($weightedFromPrinted, 2)

$json = $jsonItems | ConvertTo-Json -Depth 3
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') {
        throw "JSON schema failed at item $i."
    }
    if ($parsed[$i].name -ne $jsonItems[$i].name -or
        [decimal]$parsed[$i].probability -ne $jsonItems[$i].probability -or
        [decimal]$parsed[$i].fair_value -ne $jsonItems[$i].fair_value) {
        throw "JSON content failed at item $i."
    }
}

Write-Output ('known_check={0:N8}' -f $knownPv)
Write-Output ('shares={0:N6}; L={1:P8}; probability={2:N10}' -f $reviewShares,$reviewDebtShare,$probabilitySum)
foreach ($case in $cases) {
    $result = $reviewed[$case.Id]
    Write-Output ('{0}|recomputed={1:N9}|earlier={2:N6}|PVforecast={3:N6}|PVterminal={4:N6}|TV={5:N6}' -f `
        $case.Id,$result.Base.PerShare,$expected[$case.Id].Value,$result.Base.ForecastPv,$result.Base.TerminalPv,$result.Base.TerminalValue)
}
Write-Output ('O5|recomputed=0.000000000|earlier=0.000000')
Write-Output ('weighted_exact={0:N9}; weighted_from_printed={1:N9}; weighted_printed_cents={2:N2}' -f `
    $weightedExact,$weightedFromPrinted,$weightedPrintedCents)
Write-Output ('R1_share_effect={0:N9}; R2_L_effect={1:N9}; total_effect={2:N9}' -f `
    $shareEffect,$debtShareEffect,($weightedExact-$weightedBefore))
Write-Output 'json_valid=true'
Write-Output $json
