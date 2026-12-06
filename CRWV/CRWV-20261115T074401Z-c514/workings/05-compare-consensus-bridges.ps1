# CRWV compare-stage consensus rebasing and outside-method diagnostics
# Monetary amounts are USD billions except per-share values; shares are billions.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Import the independently corrected refute-stage functions and inputs while
# suppressing that script's report output.  Its final state includes finance
# leases in debt and the corrected company-defined period-1 CapEx input.
$null = . .\04-refute-recompute.ps1

function F([decimal]$Value, [int]$Digits = 6) { return $Value.ToString("N$Digits", [Globalization.CultureInfo]::InvariantCulture) }

Write-Output ('Known decimal test: 100 / 4 = {0}' -f ((Dec '100') / (Dec '4')))
Write-Output ('Corrected constants: r={0:P6}; g={1:P6}; debt={2:N3}; IC={3:N3}; L={4:P6}; shares={5:N9}' -f $R,$G,$OpeningDebt,$OpeningInvestedCapital,$L,$Shares)

# The model records SBC as an expense within its EBITDA and net-income path.
$SbcRatios = @{
    O1 = (DecArray '0.045,0.040')
    O2 = (DecArray '0.050,0.045')
    O3 = (DecArray '0.060,0.060')
    O4 = (DecArray '0.050,0.050')
}

function Get-FirstTwoPeriods {
    param($Outcome)
    $inputs = Get-OperatingInputs $Outcome
    [decimal]$debt = $OpeningDebt
    [decimal]$nol = $OpeningFederalNol
    $rows = @()
    for ($i = 0; $i -lt 2; $i++) {
        [decimal]$revenue = $inputs.Revenue[$i]
        [decimal]$da = $revenue * $inputs.DaRatio[$i]
        [decimal]$ebit = $revenue * ($Outcome.EbitdaRatio[$i] - $inputs.DaRatio[$i])
        [decimal]$interest = $debt * $Outcome.InterestRate[$i]
        [decimal]$pretax = $ebit - $interest
        $taxResult = Get-TaxAndNol -Pretax $pretax -Nol $nol
        $nol = $taxResult.Nol
        [decimal]$netIncome = $pretax - $taxResult.Tax
        [decimal]$other = $revenue * $Outcome.OtherRatio[$i]
        [decimal]$netInvestment = $inputs.Capex[$i] - $da + $inputs.Wc[$i] + $other
        [decimal]$netBorrowing = $L * $netInvestment
        $rows += [pscustomobject]@{
            ID=$Outcome.ID; Period=($i+1); Revenue=$revenue; NetIncome=$netIncome
            EPS=($netIncome/$Shares); SBC=($revenue*$SbcRatios[$Outcome.ID][$i])
            NetMargin=($netIncome/$revenue); OpeningDebt=$debt; NetBorrowing=$netBorrowing
        }
        $debt += $netBorrowing
    }
    return $rows
}

$P12 = @()
foreach ($outcome in $Outcomes) { $P12 += Get-FirstTwoPeriods $outcome }
Write-Output 'Corrected model periods 1 and 2:'
$P12 | ForEach-Object {
    Write-Output ('{0} P{1}: revenue={2}; NI={3}; EPS={4}; SBC={5}; net margin={6:P4}; opening debt={7}; net borrowing={8}' -f $_.ID,$_.Period,(F $_.Revenue),(F $_.NetIncome),(F $_.EPS),(F $_.SBC),$_.NetMargin,(F $_.OpeningDebt),(F $_.NetBorrowing))
}

# Current outside consensus used for rebasing. QDD's historical Q3 EPS of
# -$0.95 matches the company's adjusted net loss divided by diluted shares,
# rather than filed GAAP diluted EPS of -$1.27. Accordingly, these EPS inputs
# are treated as an adjusted/non-GAAP series, not GAAP common net income.
[decimal]$QddFy26Revenue = Dec '13.066'
[decimal]$QddFy27Revenue = Dec '27.019'
[decimal]$QddFy28Revenue = Dec '44.283'
[decimal]$QddFy26Eps = Dec '-3.74'
[decimal]$QddFy27Eps = Dec '-1.91'
[decimal]$QddFy28Eps = Dec '1.53'
[decimal]$Filed9m26Revenue = Dec '8.314'
[decimal]$Adjusted9m26NetIncome = Dec '-1.685'
[decimal]$HalfQ4 = Dec '0.5'
[decimal]$Fy27InP1 = (Dec '319') / (Dec '365')
[decimal]$Fy27InP2 = (Dec '46') / (Dec '365')
[decimal]$Fy28InP2 = (Dec '320') / (Dec '366')

[decimal]$QddFy26AdjustedNiRebased = $QddFy26Eps * $Shares
[decimal]$QddFy27AdjustedNiRebased = $QddFy27Eps * $Shares
[decimal]$QddFy28AdjustedNiRebased = $QddFy28Eps * $Shares
[decimal]$ConsensusP1Revenue = $HalfQ4 * ($QddFy26Revenue-$Filed9m26Revenue) + $Fy27InP1*$QddFy27Revenue
[decimal]$ConsensusP1Ni = $HalfQ4 * ($QddFy26AdjustedNiRebased-$Adjusted9m26NetIncome) + $Fy27InP1*$QddFy27AdjustedNiRebased
[decimal]$ConsensusP2Revenue = $Fy27InP2*$QddFy27Revenue + $Fy28InP2*$QddFy28Revenue
[decimal]$ConsensusP2Ni = $Fy27InP2*$QddFy27AdjustedNiRebased + $Fy28InP2*$QddFy28AdjustedNiRebased
Write-Output ('Consensus annual NI on run shares: FY26={0}; FY27={1}; FY28={2}' -f (F $QddFy26AdjustedNiRebased),(F $QddFy27AdjustedNiRebased),(F $QddFy28AdjustedNiRebased))
Write-Output ('Consensus P1 rebased: revenue={0}; adjusted NI={1}; EPS={2}' -f (F $ConsensusP1Revenue),(F $ConsensusP1Ni),(F ($ConsensusP1Ni/$Shares)))
Write-Output ('Consensus P2 rebased: revenue={0}; adjusted NI={1}; EPS={2}' -f (F $ConsensusP2Revenue),(F $ConsensusP2Ni),(F ($ConsensusP2Ni/$Shares)))

# Probability-weighted operating statements. O5 is a claim-recovery mechanism,
# not a continuing income-statement path, so both its zero contribution to the
# unconditional weighted series and the solvent-conditional normalization are shown.
foreach ($p in 1,2) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNi = 0
    foreach ($outcome in $Outcomes) {
        $row = $P12 | Where-Object { $_.ID -eq $outcome.ID -and $_.Period -eq $p }
        $weightedRevenue += $outcome.Probability * $row.Revenue
        $weightedNi += $outcome.Probability * $row.NetIncome
    }
    Write-Output ('Model P{0} probability-weighted O1-O4 contribution: revenue={1}; NI={2}; EPS={3}' -f $p,(F $weightedRevenue),(F $weightedNi),(F ($weightedNi/$Shares)))
    Write-Output ('Model P{0} solvent-conditional (divided by 0.91): revenue={1}; NI={2}; EPS={3}' -f $p,(F ($weightedRevenue/(Dec '0.91'))),(F ($weightedNi/(Dec '0.91'))),(F (($weightedNi/(Dec '0.91'))/$Shares)))
}

# Highest-probability outcome (O2) gap bridge. Gap = consensus adjusted NI -
# model GAAP NI. Basis quantifies only SBC, the named and modeled exclusion;
# acquisition amortization, gains and other analyst adjustments remain in the
# margin residual because forward consensus does not disclose them.
$O2P1 = $P12 | Where-Object { $_.ID -eq 'O2' -and $_.Period -eq 1 }
$O2P2 = $P12 | Where-Object { $_.ID -eq 'O2' -and $_.Period -eq 2 }
foreach ($p in 1,2) {
    $model = $(if ($p -eq 1) { $O2P1 } else { $O2P2 })
    [decimal]$consRevenue = $(if ($p -eq 1) { $ConsensusP1Revenue } else { $ConsensusP2Revenue })
    [decimal]$consNi = $(if ($p -eq 1) { $ConsensusP1Ni } else { $ConsensusP2Ni })
    [decimal]$gap = $consNi - $model.NetIncome
    [decimal]$basis = $model.SBC
    [decimal]$scale = ($consRevenue - $model.Revenue) * $model.NetMargin
    [decimal]$margin = $gap - $basis - $scale
    Write-Output ('O2 gap P{0}: gap={1}; basis-SBC={2}; scale={3}; margin-residual={4}; check={5}' -f $p,(F $gap),(F $basis),(F $scale),(F $margin),(F ($basis+$scale+$margin)))
}

function Get-WeightedValue {
    [decimal]$weighted = 0
    foreach ($outcome in $Outcomes) {
        $result = Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $true
        $weighted += $outcome.Probability * $result.CorrectedFloored
    }
    return $weighted
}

function Get-WeightedHorizonValue {
    param([int]$Horizon)
    [decimal]$weighted = 0
    foreach ($outcome in $Outcomes) {
        $inputs = Get-OperatingInputs $outcome
        [decimal]$debt=$OpeningDebt; [decimal]$nol=$OpeningFederalNol; [decimal]$df=1; [decimal]$pv=0
        for ($i=0; $i -lt $Horizon; $i++) {
            [decimal]$rev=$inputs.Revenue[$i]; [decimal]$da=$rev*$inputs.DaRatio[$i]
            [decimal]$ebit=$rev*($outcome.EbitdaRatio[$i]-$inputs.DaRatio[$i])
            [decimal]$pretax=$ebit-$debt*$outcome.InterestRate[$i]
            $taxResult=Get-TaxAndNol -Pretax $pretax -Nol $nol; $nol=$taxResult.Nol
            [decimal]$ni=$pretax-$taxResult.Tax
            [decimal]$netInv=$inputs.Capex[$i]-$da+$inputs.Wc[$i]+$rev*$outcome.OtherRatio[$i]
            [decimal]$netBorrow=$L*$netInv
            [decimal]$ownerCash=$ni-$netInv+$netBorrow
            $debt += $netBorrow; $df *= ((Dec '1')+$R); $pv += $ownerCash/$df
        }
        [int]$j=$Horizon-1
        [decimal]$terminalPv=Get-TerminalPresentValue -Revenue10 $inputs.Revenue[$j] -EbitdaRatio10 $outcome.EbitdaRatio[$j] -DaRatio10 $inputs.DaRatio[$j] -Debt10 $debt -Nol10 $nol -InterestRate $outcome.InterestRate[$j] -DiscountFactor10 $df -AllowNetBorrowing $true
        [decimal]$unfloored=($pv+$terminalPv+$ExcessAssets)/$Shares
        [decimal]$floored=$(if($unfloored -gt 0){$unfloored}else{Dec '0'})
        $weighted += $outcome.Probability*$floored
    }
    return $weighted
}

# Save corrected common state before applying one-at-a-time outside conventions.
[decimal]$BaseR=$R; [decimal]$BaseG=$G; [decimal]$BaseShares=$Shares
[decimal]$BaseDebt=$OpeningDebt; [decimal]$BaseIc=$OpeningInvestedCapital; [decimal]$BaseL=$L
[decimal]$BaseWeighted=Get-WeightedValue
Write-Output ('Bridge base weighted={0}' -f (F $BaseWeighted))

foreach ($rateText in '0.095','0.121','0.12','0.14') {
    $R=Dec $rateText
    [decimal]$value=Get-WeightedValue
    Write-Output ('Rate-only r={0:P3}: weighted={1}; effect={2}' -f $R,(F $value),(F ($value-$BaseWeighted)))
    $R=$BaseR
}

$G=Dec '0.03'
[decimal]$G3Value=Get-WeightedValue
Write-Output ('Terminal-growth-only g=3.0%: weighted={0}; effect={1}' -f (F $G3Value),(F ($G3Value-$BaseWeighted)))
$G=$BaseG

[decimal]$Horizon5Value=Get-WeightedHorizonValue -Horizon 5
Write-Output ('Explicit-horizon-only 5 years: weighted={0}; effect={1}' -f (F $Horizon5Value),(F ($Horizon5Value-$BaseWeighted)))

$OpeningDebt=Dec '46.873'; $OpeningInvestedCapital=$OpeningDebt+$OpeningEquity-$ExcessAssets; $L=$OpeningDebt/$OpeningInvestedCapital
[decimal]$NoFinanceLeaseValue=Get-WeightedValue
Write-Output ('Debt-convention-only exclude finance leases: weighted={0}; effect={1}' -f (F $NoFinanceLeaseValue),(F ($NoFinanceLeaseValue-$BaseWeighted)))
$OpeningDebt=$BaseDebt; $OpeningInvestedCapital=$BaseIc; $L=$BaseL

$Shares=Dec '0.575'
[decimal]$Shares575Value=Get-WeightedValue
Write-Output ('Share-count-only 575m: weighted={0}; effect={1}' -f (F $Shares575Value),(F ($Shares575Value-$BaseWeighted)))
$Shares=$BaseShares

# Exact per-outcome effects for the two factual convention disagreements that
# appear in the compare ledger.
$BaseOutcomeValues = @{}
foreach ($outcome in $Outcomes) {
    $BaseOutcomeValues[$outcome.ID] = (Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $true).CorrectedFloored
}

foreach ($rateText in '0.095','0.121','0.14') {
    $R=Dec $rateText
    foreach ($outcome in $Outcomes) {
        [decimal]$v=(Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $true).CorrectedFloored
        Write-Output ('Rate convention r={0} {1}: base={2}; outside={3}; effect={4}' -f $rateText,$outcome.ID,(F $BaseOutcomeValues[$outcome.ID]),(F $v),(F ($v-$BaseOutcomeValues[$outcome.ID])))
    }
    $R=$BaseR
}

$G=Dec '0.03'
foreach ($outcome in $Outcomes) {
    [decimal]$v=(Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $true).CorrectedFloored
    Write-Output ('Terminal growth convention {0}: base={1}; g3={2}; effect={3}' -f $outcome.ID,(F $BaseOutcomeValues[$outcome.ID]),(F $v),(F ($v-$BaseOutcomeValues[$outcome.ID])))
}
$G=$BaseG

function Get-HorizonOutcomeValue {
    param($Outcome,[int]$Horizon)
    $inputs = Get-OperatingInputs $Outcome
    [decimal]$debt=$OpeningDebt; [decimal]$nol=$OpeningFederalNol; [decimal]$df=1; [decimal]$pv=0
    for ($i=0; $i -lt $Horizon; $i++) {
        [decimal]$rev=$inputs.Revenue[$i]; [decimal]$da=$rev*$inputs.DaRatio[$i]
        [decimal]$ebit=$rev*($Outcome.EbitdaRatio[$i]-$inputs.DaRatio[$i])
        [decimal]$pretax=$ebit-$debt*$Outcome.InterestRate[$i]
        $taxResult=Get-TaxAndNol -Pretax $pretax -Nol $nol; $nol=$taxResult.Nol
        [decimal]$ni=$pretax-$taxResult.Tax
        [decimal]$netInv=$inputs.Capex[$i]-$da+$inputs.Wc[$i]+$rev*$Outcome.OtherRatio[$i]
        [decimal]$netBorrow=$L*$netInv
        $debt += $netBorrow; $df *= ((Dec '1')+$R); $pv += ($ni-$netInv+$netBorrow)/$df
    }
    [int]$j=$Horizon-1
    [decimal]$terminalPv=Get-TerminalPresentValue -Revenue10 $inputs.Revenue[$j] -EbitdaRatio10 $Outcome.EbitdaRatio[$j] -DaRatio10 $inputs.DaRatio[$j] -Debt10 $debt -Nol10 $nol -InterestRate $Outcome.InterestRate[$j] -DiscountFactor10 $df -AllowNetBorrowing $true
    [decimal]$unfloored=($pv+$terminalPv+$ExcessAssets)/$Shares
    return $(if($unfloored -gt 0){$unfloored}else{Dec '0'})
}
foreach ($outcome in $Outcomes) {
    [decimal]$v=Get-HorizonOutcomeValue -Outcome $outcome -Horizon 5
    Write-Output ('Horizon convention {0}: base={1}; five-year={2}; effect={3}' -f $outcome.ID,(F $BaseOutcomeValues[$outcome.ID]),(F $v),(F ($v-$BaseOutcomeValues[$outcome.ID])))
}

$Shares=Dec '0.575'
foreach ($outcome in $Outcomes) {
    [decimal]$v=(Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $true).CorrectedFloored
    Write-Output ('Share convention {0}: base={1}; 575m={2}; effect={3}' -f $outcome.ID,(F $BaseOutcomeValues[$outcome.ID]),(F $v),(F ($v-$BaseOutcomeValues[$outcome.ID])))
}
$Shares=$BaseShares

$OpeningDebt=Dec '46.873'; $OpeningInvestedCapital=$OpeningDebt+$OpeningEquity-$ExcessAssets; $L=$OpeningDebt/$OpeningInvestedCapital
foreach ($outcome in $Outcomes) {
    [decimal]$v=(Recompute-Outcome -Outcome $outcome -AllowNetBorrowing $true).CorrectedFloored
    Write-Output ('Lease convention {0}: base={1}; lease-excluded={2}; effect={3}' -f $outcome.ID,(F $BaseOutcomeValues[$outcome.ID]),(F $v),(F ($v-$BaseOutcomeValues[$outcome.ID])))
}
$OpeningDebt=$BaseDebt; $OpeningInvestedCapital=$BaseIc; $L=$BaseL

Write-Output ('Final state restored: r={0:P6}; g={1:P6}; debt={2:N3}; IC={3:N3}; L={4:P6}; shares={5:N9}' -f $R,$G,$OpeningDebt,$OpeningInvestedCapital,$L,$Shares)
