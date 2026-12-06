Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Compare-stage calculations for MELI.
# Amounts are USD millions except per-share values. Rates are decimals.
# Outside consensus inputs are the S&P Global-derived GAAP revenue and earnings
# series displayed by Simply Wall St on November 12, 2026.

function D([object]$x) { return [decimal]$x }
function DF([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    if ($period -gt 0) { 1..$period | ForEach-Object { $factor *= (1 + $rate) } }
    return $factor
}

[decimal]$known = (D 100) + (D 25) - (D 10)
if ($known -ne (D 115)) { throw 'Decimal arithmetic check failed.' }

# Reuse only the corrected outcome-driver arrays and schedules. Output is suppressed.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

$consensusFiscal = [ordered]@{
    '2026' = [pscustomobject]@{Revenue=D 41706; NetIncome=D 1884; Days=D 365}
    '2027' = [pscustomobject]@{Revenue=D 53947; NetIncome=D 2676; Days=D 365}
    '2028' = [pscustomobject]@{Revenue=D 66726; NetIncome=D 3689; Days=D 366}
}

# P1: Nov. 13, 2026-Nov. 12, 2027; P2: Nov. 13, 2027-Nov. 12, 2028.
[decimal]$p1PriorDays = D 49
[decimal]$p1CurrentDays = D 316
[decimal]$p2PriorDays = D 49
[decimal]$p2CurrentDays = D 317

function Rebase-Consensus([int]$period) {
    if ($period -eq 1) {
        $prior=$consensusFiscal['2026']; $current=$consensusFiscal['2027']
        [decimal]$priorDays=$p1PriorDays; [decimal]$currentDays=$p1CurrentDays
    } elseif ($period -eq 2) {
        $prior=$consensusFiscal['2027']; $current=$consensusFiscal['2028']
        [decimal]$priorDays=$p2PriorDays; [decimal]$currentDays=$p2CurrentDays
    } else { throw 'Only periods 1 and 2 are supported.' }
    [decimal]$revenue = $prior.Revenue*$priorDays/$prior.Days + $current.Revenue*$currentDays/$current.Days
    [decimal]$netIncome = $prior.NetIncome*$priorDays/$prior.Days + $current.NetIncome*$currentDays/$current.Days
    return [pscustomobject]@{Period=$period; Revenue=$revenue; NetIncome=$netIncome; EPS=$netIncome/$sharesMillions}
}

$consensus = @(
    Rebase-Consensus 1
    Rebase-Consensus 2
)

$modelComparison = @()
foreach ($period in 1..2) {
    [decimal]$weightedRevenue = 0
    [decimal]$weightedNetIncome = 0
    foreach ($id in $outcomes.Keys) {
        $row=$corrected[$id].Rows[$period-1]
        $weightedRevenue += $outcomes[$id].Probability*$row.Revenue
        $weightedNetIncome += $outcomes[$id].Probability*$row.NetIncome
    }
    $o3=$corrected['O3'].Rows[$period-1]
    $c=$consensus[$period-1]
    [decimal]$gap = $c.NetIncome-$o3.NetIncome
    [decimal]$scale = ($c.Revenue-$o3.Revenue)*($o3.NetIncome/$o3.Revenue)
    [decimal]$unallocated = $gap-$scale
    $modelComparison += [pscustomobject]@{
        Period=$period
        WeightedRevenue=$weightedRevenue; WeightedNetIncome=$weightedNetIncome; WeightedEPS=$weightedNetIncome/$sharesMillions
        ConditionalRevenue=$weightedRevenue/(D '0.97'); ConditionalNetIncome=$weightedNetIncome/(D '0.97'); ConditionalEPS=($weightedNetIncome/(D '0.97'))/$sharesMillions
        O3Revenue=$o3.Revenue; O3NetIncome=$o3.NetIncome; O3EPS=$o3.NetIncome/$sharesMillions
        ConsensusRevenue=$c.Revenue; ConsensusNetIncome=$c.NetIncome; ConsensusEPS=$c.EPS
        Gap=$gap; Scale=$scale; UnallocatedBasisAndMargin=$unallocated
    }
}

function Alternative-Value([string]$id,[decimal]$discountRate,[decimal]$growth,[decimal]$shareCount) {
    $c=$corrected[$id]
    $a=$outcomes[$id]
    $last=$c.Rows[-1]
    [int]$k=9
    [decimal]$tRevenue=$last.Revenue*(1+$growth)
    [decimal]$tOpIncome=$tRevenue*$a.OpMargin[$k]
    [decimal]$tInterest=$last.DebtClose*$interestBearingShare*$corporateInterestRate
    [decimal]$tPreTax=$tOpIncome-$tInterest
    [decimal]$tTax=if($tPreTax -gt 0){$tPreTax*$a.TaxRate[$k]}else{D 0}
    [decimal]$tNI=$tPreTax-$tTax
    [decimal]$tDA=$tRevenue*$a.DARatio[$k]
    [decimal]$tCapex=$tRevenue*$a.CapexRatio[$k]
    [decimal]$tWC=$tRevenue*$a.WCRatio[$k]
    [decimal]$tGrossLoan=$tRevenue*$a.GrossLoanInvestmentRatio[$k]
    [decimal]$tNetLoan=$tGrossLoan*$loanAssetConversion
    [decimal]$tLoanBook=$last.LoanBook+$tNetLoan
    [decimal]$tFunding=$tLoanBook*$a.FundingShare[$k]
    [decimal]$tFundingChange=$tFunding-$last.OperatingFunding
    [decimal]$tOtherReinvestment=$tNetLoan-$tFundingChange
    [decimal]$tNetInvestment=$tCapex-$tDA+$tWC+$tOtherReinvestment
    [decimal]$tNetBorrowing=$L*$tNetInvestment
    [decimal]$tOwnerCash=$tNI+$tDA-$tCapex-$tWC-$tOtherReinvestment+$tNetBorrowing
    [decimal]$pvExplicit=0
    foreach($row in $c.Rows){$pvExplicit += $row.OwnerCash/(DF $discountRate $row.Period)}
    [decimal]$pvTerminal=($tOwnerCash/($discountRate-$growth))/(DF $discountRate 10)
    [decimal]$equity=$pvExplicit+$pvTerminal+$excessAssets
    if($equity -lt 0){$equity=0}
    return $equity/$shareCount
}

function Weighted-Alternative([decimal]$discountRate,[decimal]$growth,[decimal]$shareCount) {
    [decimal]$value=0
    foreach($id in $outcomes.Keys){$value += $outcomes[$id].Probability*(Alternative-Value $id $discountRate $growth $shareCount)}
    # O6 remains at the common-equity floor of zero.
    return $value
}

[decimal]$centralWeighted=Weighted-Alternative $r $terminalGrowth $sharesMillions
[decimal]$deepViewsRateWeighted=Weighted-Alternative (D '0.0950') $terminalGrowth $sharesMillions
[decimal]$deepViewsGrowthWeighted=Weighted-Alternative $r (D '0.0250') $sharesMillions
[decimal]$academicRateWeighted=Weighted-Alternative (D '0.0850') $terminalGrowth $sharesMillions
[decimal]$academicGrowthWeighted=Weighted-Alternative $r (D '0.0350') $sharesMillions
[decimal]$goodMoatRateWeighted=Weighted-Alternative (D '0.1000') $terminalGrowth $sharesMillions
[decimal]$tgmRateWeighted=Weighted-Alternative (D '0.1060') $terminalGrowth $sharesMillions
[decimal]$morningstarRateWeighted=Weighted-Alternative (D '0.1190') $terminalGrowth $sharesMillions
[decimal]$studentRateWeighted=Weighted-Alternative (D '0.1361') $terminalGrowth $sharesMillions
[decimal]$roundedShareWeighted=Weighted-Alternative $r $terminalGrowth (D '50.7')

Write-Output "Decimal arithmetic check: $known (PASS)"
Write-Output 'Fiscal consensus inputs and EPS rebased to 50.696914m shares:'
foreach($year in $consensusFiscal.Keys){
    $x=$consensusFiscal[$year]
    Write-Output ("  FY{0}: revenue={1:N1}; net income={2:N1}; EPS={3:N2}" -f $year,$x.Revenue,$x.NetIncome,($x.NetIncome/$sharesMillions))
}
Write-Output 'November-to-November comparison:'
foreach($x in $modelComparison){
    Write-Output ("  P{0} consensus: revenue={1:N1}; NI={2:N1}; EPS={3:N2}" -f $x.Period,$x.ConsensusRevenue,$x.ConsensusNetIncome,$x.ConsensusEPS)
    Write-Output ("     weighted model (O6=0): revenue={0:N1}; NI={1:N1}; EPS={2:N2}" -f $x.WeightedRevenue,$x.WeightedNetIncome,$x.WeightedEPS)
    Write-Output ("     operating-conditional: revenue={0:N1}; NI={1:N1}; EPS={2:N2}" -f $x.ConditionalRevenue,$x.ConditionalNetIncome,$x.ConditionalEPS)
    Write-Output ("     O3: revenue={0:N1}; NI={1:N1}; EPS={2:N2}" -f $x.O3Revenue,$x.O3NetIncome,$x.O3EPS)
    Write-Output ("     consensus-O3 NI gap={0:N1}; scale={1:N1}; unallocated basis+margin={2:N1}" -f $x.Gap,$x.Scale,$x.UnallocatedBasisAndMargin)
}
Write-Output 'Outside-method convention bridges, one change at a time:'
Write-Output ("  Central corrected={0:N2}" -f $centralWeighted)
Write-Output ("  Rate 9.51% -> 9.50%: value={0:N2}; effect={1:N2}" -f $deepViewsRateWeighted,($deepViewsRateWeighted-$centralWeighted))
Write-Output ("  Terminal g 3.00% -> 2.50%: value={0:N2}; effect={1:N2}" -f $deepViewsGrowthWeighted,($deepViewsGrowthWeighted-$centralWeighted))
Write-Output ("  Rate 9.51% -> 8.50%: value={0:N2}; effect={1:N2}" -f $academicRateWeighted,($academicRateWeighted-$centralWeighted))
Write-Output ("  Terminal g 3.00% -> 3.50%: value={0:N2}; effect={1:N2}" -f $academicGrowthWeighted,($academicGrowthWeighted-$centralWeighted))
Write-Output ("  Rate 9.51% -> 10.00%: value={0:N2}; effect={1:N2}" -f $goodMoatRateWeighted,($goodMoatRateWeighted-$centralWeighted))
Write-Output ("  Rate 9.51% -> 10.60%: value={0:N2}; effect={1:N2}" -f $tgmRateWeighted,($tgmRateWeighted-$centralWeighted))
Write-Output ("  Rate 9.51% -> 11.90%: value={0:N2}; effect={1:N2}" -f $morningstarRateWeighted,($morningstarRateWeighted-$centralWeighted))
Write-Output ("  Rate 9.51% -> 13.61%: value={0:N2}; effect={1:N2}" -f $studentRateWeighted,($studentRateWeighted-$centralWeighted))
Write-Output ("  Shares 50.696914m -> 50.700000m: value={0:N2}; effect={1:N2}" -f $roundedShareWeighted,($roundedShareWeighted-$centralWeighted))
