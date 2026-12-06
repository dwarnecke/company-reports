$ErrorActionPreference='Stop'

# USD millions and one third of a quarter per December stub.
# MarketScreener December fiscal years 2026-28, projected income statement.
$annual=[ordered]@{
    Revenue=[decimal[]]@(9.115,150,803.5)
    EBIT=[decimal[]]@(-1004,-1024,-771.1)
    EBT=[decimal[]]@(-977.3,-1018,-773.1)
    NI=[decimal[]]@(-976.9,-1018,-772.9)
}
$q4_2026=[ordered]@{Revenue=[decimal]3.161; EBIT=[decimal]-251.5; EBT=[decimal]-253.8; NI=[decimal]-253.8}
$q4_2027=[ordered]@{Revenue=[decimal]70.6; EBIT=[decimal]-276.2; EBT=[decimal]-272.2; NI=[decimal]-272.2}
$firstThree_2028=[ordered]@{
    Revenue=[decimal[]]@(100,122,197.9)
    EBIT=[decimal[]]@(-232,-215,-170)
    EBT=[decimal[]]@(-217,-200,-155)
    NI=[decimal[]]@(-217,-200,-155)
}
$simplyRate=[decimal]0.0861
$simplyGrowth=[decimal]0.0391
$simplyEquity=[decimal]118200
$simplyValue=[decimal]58.49
$simplyLastCash=[decimal]10100
$simplyTerminal=[decimal]223600
$simplyTerminalPv=[decimal]98000
$simplyHorizon=10
$morningstarEndShort=6
$morningstarEndLong=11
$priorValue=[decimal]'1.4343086087733745091440776925'
$nominalBasisMonths=[decimal]3

if ([decimal]121/([decimal]1.1*[decimal]1.1) -ne 100) { throw 'Discount control failed.' }
if ([decimal]90+([decimal]30-[decimal]60)/$nominalBasisMonths -ne 80) {
    throw 'Rebase control failed.'
}

# Load the corrected drivers and valuation function without changing the Refute script.
$engine=Get-Content -LiteralPath (Join-Path $PSScriptRoot '05-refute-audit.ps1') -Raw
$marker='$stateDeductible=$Mode'
$split=$engine.IndexOf($marker)
if ($split -lt 0) { throw 'Missing corrected model entry point.' }
$engine=$engine.Substring(0,$split)
$changes=[ordered]@{
    '[bool]$frozen,[bool]$stateDeductible)'='[bool]$frozen,[bool]$stateDeductible,[decimal]$economicReturn,[decimal]$exitGrowth,[int]$horizon)'
    'foreach ($inputLine in $lines) {'='foreach ($inputLine in ($lines | Select-Object -First $horizon)) {'
    '$g/$discountRate*$ebit'='$g/$economicReturn*$ebit'
    '$end.Rev*(1+$g)'='$end.Rev*(1+$exitGrowth)'
    '$end.Ebit*(1+$g)'='$end.Ebit*(1+$exitGrowth)'
    '$nopat*$g/$discountRate'='$nopat*$exitGrowth/$economicReturn'
    '$end.DA*(1+$g)'='$end.DA*(1+$exitGrowth)'
    '$end.Capex*(1+$g)'='$end.Capex*(1+$exitGrowth)'
    '$end.EndNwc*$g'='$end.EndNwc*$exitGrowth'
    'if (!$frozen -and [Math]::Abs($endOther'='if (!$frozen -and $horizon -eq $case.Years -and $exitGrowth -eq $g -and [Math]::Abs($endOther'
    '$terminal=$terminalOwner/($discountRate-$g)'='$terminal=$terminalOwner/($discountRate-$exitGrowth)'
    '$tailBase*=1+$g'='$tailBase*=1+$exitGrowth'
    '($case.Years -eq $lastCredit -and $tailPeriod -lt $additionalCreditPeriods -and $taxCredits -gt 0)'='($horizon+$tailPeriod -lt $lastCredit+$additionalCreditPeriods -and $taxCredits -gt 0)'
    '$case.Years -eq $lastCredit -and $tailPeriod -le $additionalCreditPeriods'='$horizon+$tailPeriod -le $lastCredit+$additionalCreditPeriods'
    'P10=$rows[9].Rev'='P10=$rows[-1].Rev'
}
foreach ($anchor in $changes.Keys) {
    if (!$engine.Contains($anchor)) { throw "Missing bridge anchor $anchor" }
    $engine=$engine.Replace($anchor,$changes[$anchor])
}
. ([scriptblock]::Create($engine))

function Get-ComparisonRun([decimal]$usedRate,[decimal]$terminalGrowth,[decimal]$usedShares,[int]$maxYears,
    [bool]$continueLastCash=$false,[bool]$omitNetExcess=$false) {
    $valuation=@{}
    foreach ($case in $cases) {
        $horizon=[Math]::Min($case.Years,$maxYears)
        $result=Test-Scenario $case $usedRate $L $false $true $rate $terminalGrowth $horizon
        $valuation[$case.Id]=$result
    }
    $dRecovery=$cash-$distress.Burn+$distress.PPE+$distress.IP+
        $distress.Other+$distress.Restricted-$distress.Claims-$distress.Exit
    $distressDivisor=[decimal]1
    for ($year=1;$year -le $distress.P;$year++) { $distressDivisor*=(1+$usedRate) }
    $weighted=$distress.Probability*[Math]::Max([decimal]0,$dRecovery/$distressDivisor/$usedShares)
    foreach ($result in $valuation.Values) {
        $equity=$result.Equity
        if ($continueLastCash) {
            $last=$result.Rows[-1]
            $fullyTaxedCash=$last.Owner+$last.Tax-$last.Ebit*($state+$federal-$state*$federal)
            $divisor=[decimal]1
            foreach ($row in $result.Rows) { $divisor*=(1+$usedRate) }
            $cashTerminal=$fullyTaxedCash*(1+$terminalGrowth)/($usedRate-$terminalGrowth)/$divisor
            $equity+=$cashTerminal-$result.TerminalPV
        }
        if ($omitNetExcess) { $equity-=$excess-$balance.Earnout }
        $weighted+=$result.Probability*[Math]::Max([decimal]0,$equity/$usedShares)
    }
    [pscustomobject]@{Weighted=$weighted; Outcomes=$valuation}
}

$base=Get-ComparisonRun $rate $g $shares 20
if ([Math]::Abs($base.Weighted-$priorValue) -gt [decimal]0.00000001) {
    throw "Comparison baseline differs from Refute: $($base.Weighted)"
}

$q4_2028=[ordered]@{}
foreach ($metric in $annual.Keys) {
    $subtotal=[decimal]0
    foreach ($quarter in $firstThree_2028[$metric]) { $subtotal+=$quarter }
    $q4_2028[$metric]=$annual[$metric][2]-$subtotal
}
$anchorQuarters=@($q4_2026,$q4_2027,$q4_2028)

foreach ($year in 1,2) {
    $consensus=[ordered]@{}
    foreach ($metric in $annual.Keys) {
        $incoming=$anchorQuarters[$year-1][$metric]
        $outgoing=$anchorQuarters[$year][$metric]
        $consensus[$metric]=$annual[$metric][$year]+($incoming-$outgoing)/$nominalBasisMonths
    }
    $index=$year-1
    $b=$base.Outcomes.B.Rows[$index]
    $modelRev=[decimal]0; $modelNI=[decimal]0; $modelCash=[decimal]0
    foreach ($case in $base.Outcomes.Values) {
        $row=$case.Rows[$index]
        $modelRev+=$case.Probability*$row.Rev
        $modelNI+=$case.Probability*$row.NI
        $modelCash+=$case.Probability*$row.Owner
    }
    $basisNonop=$consensus.EBT-$consensus.EBIT
    $basisTax=$consensus.NI-$consensus.EBT+$b.Tax
    $basis=$basisNonop+$basisTax
    $scale=($consensus.Revenue-$b.Rev)*$b.NI/$b.Rev
    $gap=$consensus.NI-$b.NI
    $margin=$gap-$basis-$scale
    if ([Math]::Abs($basis+$scale+$margin-$gap) -gt [decimal]0.00000001) { throw 'Gap does not reconcile.' }
    [pscustomobject]@{
        Period=$year; ConsensusRevenue=$consensus.Revenue; ConsensusNI=$consensus.NI
        ConsensusEPS=$consensus.NI/$shares; ConsensusEBIT=$consensus.EBIT; ConsensusEBT=$consensus.EBT
        MostLikelyRevenue=$b.Rev; MostLikelyNI=$b.NI; MostLikelyEPS=$b.NI/$shares
        ModelWeightedRevenue=$modelRev; ModelWeightedNI=$modelNI; ModelWeightedEPS=$modelNI/$shares
        ModelWeightedOwnerCash=$modelCash; BNetMargin=$b.NI/$b.Rev; Gap=$gap; BasisNonOp=$basisNonop
        BasisTaxAndResidual=$basisTax; Basis=$basis; Scale=$scale; MarginResidual=$margin
    } | Format-List
}
$q4_2028 | Format-List

# DCF diagnostics retain cash flows, weights and R from Refute, except the named change.
$impliedShares=$simplyEquity/$simplyValue
$impliedGrowth=($simplyRate*$simplyTerminal-$simplyLastCash)/($simplyTerminal+$simplyLastCash)
$nextRate=Get-ComparisonRun $simplyRate $g $shares 20
$nextShares=Get-ComparisonRun $simplyRate $g $impliedShares 20
$nextHorizon=Get-ComparisonRun $simplyRate $g $impliedShares $simplyHorizon
$nextGrowth=Get-ComparisonRun $simplyRate $simplyGrowth $impliedShares $simplyHorizon
$nextCashTerminal=Get-ComparisonRun $simplyRate $simplyGrowth $impliedShares $simplyHorizon $true
$nextNoExcess=Get-ComparisonRun $simplyRate $simplyGrowth $impliedShares $simplyHorizon $true $true
$morningstarShort=Get-ComparisonRun $rate $g $shares $morningstarEndShort
$morningstarLong=Get-ComparisonRun $rate $g $shares $morningstarEndLong
[pscustomobject]@{
    Base=$base.Weighted; ImpliedExternalShares=$impliedShares; ImpliedExternalGrowth=$impliedGrowth
    RateOnly=$nextRate.Weighted; RateEffect=$nextRate.Weighted-$base.Weighted
    ThenShares=$nextShares.Weighted; SharesEffect=$nextShares.Weighted-$nextRate.Weighted
    ThenHorizon=$nextHorizon.Weighted; HorizonEffect=$nextHorizon.Weighted-$nextShares.Weighted
    ThenGrowth=$nextGrowth.Weighted; GrowthEffect=$nextGrowth.Weighted-$nextHorizon.Weighted
    ThenCashTerminal=$nextCashTerminal.Weighted; CashTerminalEffect=$nextCashTerminal.Weighted-$nextGrowth.Weighted
    ThenNoExcess=$nextNoExcess.Weighted; NoExcessEffect=$nextNoExcess.Weighted-$nextCashTerminal.Weighted
    MorningstarShortProxy=$morningstarShort.Weighted; ShortProxyEffect=$morningstarShort.Weighted-$base.Weighted
    MorningstarLongProxy=$morningstarLong.Weighted; LongProxyEffect=$morningstarLong.Weighted-$base.Weighted
    ModelAAnnualOwnerCashP10=$base.Outcomes.A.Rows[9].Owner
    OutsideP10CashMultiple=$simplyLastCash/$base.Outcomes.A.Rows[9].Owner
    OutsideTerminalShare=$simplyTerminalPv/$simplyEquity
} | Format-List
