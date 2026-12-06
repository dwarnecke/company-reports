# USD millions except per-share figures. Read the verified revised assumptions from Stage 04.
$sourcePath = Join-Path $PSScriptRoot '04-refute-independent-dcf.ps1'
$comparisonRevision = 4
$providerRevenue = [decimal[]]@(31825, 33367)
$providerIncome = [decimal[]]@(1128, 1431)
$providerEps = [decimal[]]@(4.90, 6.44)
$simplyRate = [decimal]0.0924
$simplyGrowth = [decimal]0.0391
$slateRate = [decimal]0.0870
$slateGrowth = [decimal]0.0250
$slateFV = [decimal]71.78
$mchRate = [decimal]0.1000
$mchHorizon = 5
$mchTerminalMultiple = [decimal]15
$jpmBookMultiple = [decimal]1.05
$morningstarSeptemberFV = [decimal]120
$simplyFV = [decimal]55.24
$mchDcfFV = [decimal]54.90
$mchBlendFV = [decimal]73.07

. $sourcePath | Out-Null
$goingConcerns = @('A', 'B', 'C')
$opening = Get-Opening $comparisonRevision
$cases = @{}
foreach ($id in $goingConcerns) { $cases[$id] = Rebuild $id $comparisonRevision $rate 'Base' }
$distressBase = Rebuild-Recovery $comparisonRevision $rate

# Check normalization with a simple two-period known present value before bridging.
$knownFactor = [decimal]1 / [decimal]1.1
Assert-Tie ([decimal]100 * $knownFactor * $knownFactor) ([decimal]82.6446280991735537) 'Compare known value'

'Consensus and model'
foreach ($index in 0, 1) {
    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($id in $goingConcerns) {
        $weightedRevenue += $outcomes[$id].Probability * $cases[$id].Rows[$index].Revenue
        $weightedIncome += $outcomes[$id].Probability * $cases[$id].Rows[$index].Earnings
    }
    $likely = $cases.B.Rows[$index]
    $consensusEPS = $providerIncome[$index] / $shareMillions
    $gap = $providerIncome[$index] - $likely.Earnings
    $scale = ($providerRevenue[$index] - $likely.Revenue) * $likely.Earnings / $likely.Revenue
    $basisAndMargin = $gap - $scale
    Assert-Tie ($scale + $basisAndMargin) $gap 'Consensus gap'
    [pscustomobject]@{
        Period = $index + 1
        ProviderRevenue = $providerRevenue[$index]
        ProviderIncome = $providerIncome[$index]
        ProviderRawEPS = $providerEps[$index]
        ProviderRebasedEPS = $consensusEPS
        ImpliedPanelShares = $providerIncome[$index] / $providerEps[$index]
        WeightedRevenue = $weightedRevenue
        WeightedIncome = $weightedIncome
        WeightedEPS = $weightedIncome / $shareMillions
        MostLikelyRevenue = $likely.Revenue
        MostLikelyIncome = $likely.Earnings
        MostLikelyEPS = $likely.Earnings / $shareMillions
        Gap = $gap
        Scale = $scale
        UnallocatedBasisAndMargin = $basisAndMargin
    } | Format-List
}

function Get-DiagnosticValuation(
    [decimal]$discount,
    [ValidateSet('Company','Equity')][string]$cashBasis,
    [int]$horizon,
    [ValidateSet('Original','NoPremium','CashGrowth','ExitMultiple')][string]$terminalMethod,
    [decimal]$commonGrowth,
    [bool]$addExcess
) {
    # Outside methods do not model this run's separate default estate.
    $value = $distress.Probability * $distressBase.Price
    $oneYearFactor = [decimal]1 / (1 + $discount)
    foreach ($caseId in $goingConcerns) {
        $scenario = $outcomes[$caseId]
        $futureGrowth = $scenario.Growth
        if ($commonGrowth -ge 0) { $futureGrowth = $commonGrowth }
        $newReturn = $rate
        if ($scenario.Durable -and $terminalMethod -ne 'NoPremium') { $newReturn = $vantageR }
        if ($terminalMethod -eq 'NoPremium') { $newReturn = $discount }
        $factor = [decimal]1
        $presentValue = [decimal]0
        $endCash = [decimal]0
        $unleveredLosses = [decimal]0
        for ($year = 0; $year -lt $horizon; $year++) {
            $row = $cases[$caseId].Rows[$year]
            $endCash = $row.Owner
            if ($cashBasis -eq 'Company') {
                # Consolidated free cash flow to the firm. Apply the same tax rules before interest.
                $operatingIncome = $row.EBIT
                $claimDeduction = [decimal]0
                if ($operatingIncome -lt 0) {
                    $unleveredLosses -= $operatingIncome
                } else {
                    $limit = Floor-Zero ($operatingIncome * $nolLimit - $allowed[$year] / $federal)
                    $claimDeduction = [math]::Min($unleveredLosses, $limit)
                    $unleveredLosses -= $claimDeduction
                }
                $cashTax = Floor-Zero ($operatingIncome * $modelTax - $allowed[$year] - $claimDeduction * $federal)
                $endCash = $operatingIncome - $cashTax - $row.NetInvestment
            }
            $factor *= $oneYearFactor
            $presentValue += $endCash * $factor
        }
        if ($terminalMethod -eq 'ExitMultiple') {
            $endValue = $endCash * $mchTerminalMultiple
        } else {
            $terminalEbit = $row.EBIT * (1 + $futureGrowth)
            $terminalNopat = $terminalEbit * (1 - $modelTax)
            $newInvestment = $terminalNopat * $futureGrowth / $newReturn
            $steadyCash = $terminalNopat - $newInvestment
            if ($cashBasis -eq 'Equity') {
                $feeScale = [decimal]0.5 + $row.Price / 750
                $financialRevenue = $row.Units / 1000 * ([decimal]$scenario.LoanPct[$horizon-1] / 100) * [decimal]17.3 * $feeScale
                $minorityIncome = $financialRevenue * [decimal]0.009
                $steadyCash -= $row.Debt * $scenario.Interest * (1 - $modelTax) + $minorityIncome * (1 + $futureGrowth)
                $steadyCash += $opening.L * $newInvestment
            }
            if ($terminalMethod -eq 'CashGrowth') { $steadyCash = $endCash * (1 + $futureGrowth) }
            $endValue = $steadyCash / ($discount - $futureGrowth)
        }
        $totalEquity = $presentValue + $endValue * $factor
        if ($addExcess) { $totalEquity += $opening.Extra }
        if ($cashBasis -eq 'Company') { $totalEquity -= $opening.Debt + $b.Minority }
        $casePrice = Floor-Zero ($totalEquity / $shareMillions)
        $value += $casePrice * $scenario.Probability
    }
    $value
}

function Write-Diagnostic([string]$step,[decimal]$level,[decimal]$priorLevel) {
    '{0} | value {1:F8} | step {2:+0.00000000;-0.00000000;0.00000000}' -f $step,$level,($level-$priorLevel)
}

$baseValue = $distress.Probability * $distressBase.Price
foreach ($id in $goingConcerns) { $baseValue += $outcomes[$id].Probability * $cases[$id].Price }
$bridgeCheck = Get-DiagnosticValuation $rate Equity 10 Original -1 $true
Assert-Tie $bridgeCheck $baseValue 'The bridge must start at the unchanged Stage 04 DCF'

'Bridge diagnostics'
$msReturn = Get-DiagnosticValuation $rate Equity 10 NoPremium -1 $true
$msBasis = Get-DiagnosticValuation $rate Company 10 NoPremium -1 $true
Write-Diagnostic 'Morningstar remove terminal premium' $msReturn $baseValue
Write-Diagnostic 'Morningstar convert to firm cash flow at this run rate' $msBasis $msReturn
Write-Diagnostic 'Morningstar September published figure less partial bridge' $morningstarSeptemberFV $msBasis

$swsDiscount = Get-DiagnosticValuation $simplyRate Equity 10 Original -1 $true
$swsGrowth = Get-DiagnosticValuation $simplyRate Equity 10 Original $simplyGrowth $true
$swsTerminal = Get-DiagnosticValuation $simplyRate Equity 10 CashGrowth $simplyGrowth $true
$swsBalance = Get-DiagnosticValuation $simplyRate Equity 10 CashGrowth $simplyGrowth $false
Write-Diagnostic 'Simply Wall St change equity discount rate' $swsDiscount $baseValue
Write-Diagnostic 'Simply Wall St change terminal growth rate' $swsGrowth $swsDiscount
Write-Diagnostic 'Simply Wall St grow period 10 equity cash flow' $swsTerminal $swsGrowth
Write-Diagnostic 'Simply Wall St remove separate excess assets' $swsBalance $swsTerminal
Write-Diagnostic 'Simply Wall St published figure less partial bridge' $simplyFV $swsBalance

$mchBasis = Get-DiagnosticValuation $rate Company 10 Original -1 $true
$mchDiscount = Get-DiagnosticValuation $mchRate Company 10 Original -1 $true
$mchLength = Get-DiagnosticValuation $mchRate Company $mchHorizon Original -1 $true
$mchMultiple = Get-DiagnosticValuation $mchRate Company $mchHorizon ExitMultiple -1 $true
Write-Diagnostic 'MCH convert to firm cash flow at this run rate' $mchBasis $baseValue
Write-Diagnostic 'MCH adopt published WACC in the diagnostic' $mchDiscount $mchBasis
Write-Diagnostic 'MCH shorten horizon to year 5' $mchLength $mchDiscount
Write-Diagnostic 'MCH replace perpetuity with 15 times year 5 cash flow' $mchMultiple $mchLength
Write-Diagnostic 'MCH published DCF less partial bridge' $mchDcfFV $mchMultiple
Write-Diagnostic 'MCH published blended estimate less partial bridge' $mchBlendFV $mchMultiple

$slateBasis = $mchBasis
$slateDiscount = Get-DiagnosticValuation $slateRate Company 10 Original -1 $true
$slateReturn = Get-DiagnosticValuation $slateRate Company 10 NoPremium -1 $true
$slateTerminalGrowth = Get-DiagnosticValuation $slateRate Company 10 NoPremium $slateGrowth $true
Write-Diagnostic 'Slate Finch convert to firm cash flow at this run rate' $slateBasis $baseValue
Write-Diagnostic 'Slate Finch change to the displayed blended rate' $slateDiscount $slateBasis
Write-Diagnostic 'Slate Finch set marginal returns equal to that rate' $slateReturn $slateDiscount
Write-Diagnostic 'Slate Finch use 2.5 percent year-11 growth' $slateTerminalGrowth $slateReturn
Write-Diagnostic 'Slate Finch published DCF less partial bridge' $slateFV $slateTerminalGrowth

$openingBook = $opening.Common + $opening.Extra
$bookValueDiagnostic = $jpmBookMultiple * $openingBook / $shareMillions
Write-Diagnostic 'JPMorgan December target convention using our FY2026 book' $bookValueDiagnostic $baseValue

'Supporting calculations'
$swsImpliedShares = [decimal]13100 / $simplyFV
$netConsolidatedDebt = $b.HomeDebt + $b.Warehouse - $b.Cash
$simpleEbitda = foreach ($id in $goingConcerns) {
    $first = $cases[$id].Rows[0]
    $da = $first.Revenue * [decimal]$outcomes[$id].DAPct[0] / 100
    [pscustomobject]@{
        ID = $id
        SimpleEBITDA_P1 = $first.EBIT + $da
        SimpleEBITDAMargin_P1 = ($first.EBIT + $da) / $first.Revenue
    }
}
[pscustomobject]@{
    Shares = $shareMillions
    OperatingCashCutoffOpeningDebt = $opening.Debt
    GrossConsolidatedDebtAugust = $b.HomeDebt + $b.Warehouse
    NetConsolidatedDebtAugust = $netConsolidatedDebt
    EquityOpeningBookInclExcess = $openingBook
    SimplyImpliedSharesFromRoundedEquity = $swsImpliedShares
    BaseWeighted = $baseValue
} | Format-List
$simpleEbitda | Format-Table -AutoSize

