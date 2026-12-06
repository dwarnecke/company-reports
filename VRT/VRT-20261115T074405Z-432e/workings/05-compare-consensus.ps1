$ErrorActionPreference = 'Stop'

# Vertiv Stage 05 (Compare): consensus date rebasing, model comparison,
# net-income gap decomposition and outside-method diagnostic.
# Monetary amounts are USD millions, shares are millions, rates are decimals.

$test = [decimal]100
1..2 | ForEach-Object { $test *= ([decimal]1 + [decimal]0.10) }
if ($test -ne [decimal]121) { throw "Decimal arithmetic test failed: $test" }

function D([string]$value) {
    return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture)
}

# Import the Refute-corrected model and its independent schedule functions.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

$shares = D '392.746774'
$taxRateCompare = D '0.235'

# MarketScreener consensus inputs, fiscal years ending December 31.
$consensus = [ordered]@{
    FY2026Revenue = D '14723'
    FY2027Revenue = D '19547'
    FY2028Revenue = D '23887'
    FY2026NetIncome = D '2489'
    FY2027NetIncome = D '3573'
    FY2028NetIncome = D '4661'
    FY2026NetInterest = D '54.05'
    FY2027NetInterest = D '79.56'
    FY2028NetInterest = D '69.88'
}

# Primary filed 9M2026 figures used to isolate Q4 from FY2026 consensus.
$actual9mRevenue = D '10236.6'
$actual9mNetIncome = D '1652.4'
$actual9mNetInterest = D '19.4'
$halfQ4 = (D '46') / (D '92')
$fy2027ToNov15 = (D '319') / (D '365')
$fy2027AfterNov15 = (D '46') / (D '365')
$fy2028ToNov15 = (D '320') / (D '366')

function Rebase-Period1([decimal]$fy2026, [decimal]$actual9m2026, [decimal]$fy2027) {
    return (($fy2026 - $actual9m2026) * $halfQ4) + ($fy2027 * $fy2027ToNov15)
}

function Rebase-Period2([decimal]$fy2027, [decimal]$fy2028) {
    return ($fy2027 * $fy2027AfterNov15) + ($fy2028 * $fy2028ToNov15)
}

$consensusPeriods = [ordered]@{
    P1 = [pscustomobject]@{
        Revenue = Rebase-Period1 $consensus.FY2026Revenue $actual9mRevenue $consensus.FY2027Revenue
        NetIncome = Rebase-Period1 $consensus.FY2026NetIncome $actual9mNetIncome $consensus.FY2027NetIncome
        NetInterest = Rebase-Period1 $consensus.FY2026NetInterest $actual9mNetInterest $consensus.FY2027NetInterest
    }
    P2 = [pscustomobject]@{
        Revenue = Rebase-Period2 $consensus.FY2027Revenue $consensus.FY2028Revenue
        NetIncome = Rebase-Period2 $consensus.FY2027NetIncome $consensus.FY2028NetIncome
        NetInterest = Rebase-Period2 $consensus.FY2027NetInterest $consensus.FY2028NetInterest
    }
}

$modelPeriods = [ordered]@{}
foreach ($periodNumber in 1..2) {
    $idx = $periodNumber - 1
    $weightedRevenue = [decimal]0
    $weightedNetIncome = [decimal]0
    foreach ($o in $outcomes) {
        $row = $auditResults[$o.ID].Gross.Rows[$idx]
        $weightedRevenue += [decimal]$o.Probability * [decimal]$row.Revenue
        $weightedNetIncome += [decimal]$o.Probability * [decimal]$row.NetIncome
    }
    $o2row = $auditResults['O2'].Gross.Rows[$idx]
    $modelPeriods["P$periodNumber"] = [pscustomobject]@{
        WeightedRevenue=$weightedRevenue
        WeightedNetIncome=$weightedNetIncome
        O2Revenue=[decimal]$o2row.Revenue
        O2NetIncome=[decimal]$o2row.NetIncome
        O2Interest=[decimal]$o2row.Interest
    }
}

Write-Output ("Decimal test: {0:N2}" -f $test)
Write-Output 'Consensus date rebasing and model comparison:'
foreach ($key in @('P1','P2')) {
    $c = $consensusPeriods[$key]
    $m = $modelPeriods[$key]
    Write-Output ("{0} consensus: revenue={1:N6}; net income={2:N6}; EPS={3:N8}; net interest={4:N6}" -f $key,$c.Revenue,$c.NetIncome,($c.NetIncome/$shares),$c.NetInterest)
    Write-Output ("{0} probability-weighted model: revenue={1:N6}; net income={2:N6}; EPS={3:N8}" -f $key,$m.WeightedRevenue,$m.WeightedNetIncome,($m.WeightedNetIncome/$shares))
    Write-Output ("{0} O2 model: revenue={1:N6}; net income={2:N6}; EPS={3:N8}; interest={4:N6}" -f $key,$m.O2Revenue,$m.O2NetIncome,($m.O2NetIncome/$shares),$m.O2Interest)
}

Write-Output ''
Write-Output 'Consensus minus O2 net-income gap decomposition:'
$o2TwoPeriodBasisPv = [decimal]0
$basisPeriod = 0
foreach ($key in @('P1','P2')) {
    $basisPeriod++
    $c = $consensusPeriods[$key]
    $m = $modelPeriods[$key]
    $gap = $c.NetIncome - $m.O2NetIncome
    $basis = ($m.O2Interest - $c.NetInterest) * ([decimal]1 - $taxRateCompare)
    $o2NetMargin = $m.O2NetIncome / $m.O2Revenue
    $scale = ($c.Revenue - $m.O2Revenue) * $o2NetMargin
    $margin = $gap - $basis - $scale
    $check = $gap - ($basis + $scale + $margin)
    $basisFactor = [decimal]1
    1..$basisPeriod | ForEach-Object { $basisFactor *= ([decimal]1 + $auditRate) }
    $o2TwoPeriodBasisPv += $basis / $basisFactor
    Write-Output ("{0}: gap={1:N6}; basis={2:N6}; scale={3:N6}; margin remainder={4:N6}; check={5:N12}; O2 net margin={6:P6}" -f $key,$gap,$basis,$scale,$margin,$check,$o2NetMargin)
}
Write-Output ("O2 two-period interest-basis PV/share diagnostic={0:N8}" -f ($o2TwoPeriodBasisPv/$shares))

# Recompute the one outside-method convention that is inferable from Morningstar's
# stated narrow-moat definition: end O1 excess returns after the explicit tenth year.
$o1 = $outcomes | Where-Object ID -eq 'O1'
$o1AtHurdleCorrected = Invoke-AuditDcf $o1 $grossDebt $grossOpeningIC $grossL ($auditExcessAssets + $estimatedPreValuationFcf) $auditRate $true $false $auditRate
$o1MoatEndEffect = $o1AtHurdleCorrected.PerShare - $auditResults['O1'].Corrected.PerShare
$weightedMoatEndEffect = (D '0.31') * $o1MoatEndEffect
$weightedCorrectedFromOutcomes = [decimal]0
foreach ($o in $outcomes) {
    $weightedCorrectedFromOutcomes += [decimal]$o.Probability * [decimal]$auditResults[$o.ID].Corrected.PerShare
}
Write-Output ''
Write-Output ("Corrected weighted value={0:N8}" -f $weightedCorrectedFromOutcomes)
Write-Output ("O1 terminal RONC=r after year 10: O1 value={0:N8}; O1 effect={1:N8}; weighted effect={2:N8}; diagnostic weighted value={3:N8}" -f $o1AtHurdleCorrected.PerShare,$o1MoatEndEffect,$weightedMoatEndEffect,($weightedCorrectedFromOutcomes+$weightedMoatEndEffect))
