# AVGO stage 5 comparison calculations.
# Monetary amounts are USD billions except per-share values.
# Valuation date: 2026-11-24. All calculations use [decimal].

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ----------------------
# Run and model constants
# ----------------------
[decimal]$Shares = 4.887d
[decimal]$DebtShare = 0.4256704673d
[decimal]$OpeningDebt = 57.167d
[decimal]$WeightedFairValue = 301.257d
[decimal]$O2FairValue = 318.530d
[decimal]$O6Probability = 0.03d
[decimal[]]$TaxRates = @(0.16d,0.17d)
[decimal[]]$DandARatios = @(0.048d,0.035d)
[decimal[]]$SbcRatios = @(0.050d,0.040d)

# Current annual adjusted consensus from the cited aggregators.
[decimal]$ConsensusFy27Revenue = 174d
[decimal]$ConsensusFy28Revenue = 282d
[decimal]$ConsensusFy29Revenue = 389d
[decimal]$ConsensusFy27Eps = 19.32d
[decimal]$ConsensusFy28Eps = 30.71d
[decimal]$ConsensusFy29Eps = 43.79d
[decimal]$FiscalDays = 365d
[decimal]$StubDays = 23d
[decimal]$MainYearDays = $FiscalDays - $StubDays

# Separately identifiable adjustments excluded from Broadcom non-GAAP results.
[decimal]$P1AcquisitionAmortization = 6.980d
[decimal]$P2AcquisitionAmortization = 5.833d

# Outside-method bridge inputs.
[decimal]$MorningstarFairValue = 650d
[decimal]$MorningstarFy28Multiple = 26d
[decimal]$BtbFy28Multiple = 16d
[decimal]$BtbDiscountRate = 0.12d
[decimal]$BtbBaseFy28Eps = 23.49d
[decimal]$BtbCurrentBaseValueRounded = 336d
[decimal]$BtbWeightedValue = 348d

function New-TwoPeriodCase {
    param([string]$Id,[decimal]$Probability,[decimal[]]$Semi,[decimal[]]$Software,
          [decimal[]]$Margin,[decimal[]]$Capex,[decimal[]]$Nwc,[decimal[]]$Other,
          [decimal[]]$Interest,[decimal]$OtherDebtShare)
    [pscustomobject]@{Id=$Id;Probability=$Probability;Semi=$Semi;Software=$Software;Margin=$Margin;
        Capex=$Capex;Nwc=$Nwc;Other=$Other;Interest=$Interest;OtherDebtShare=$OtherDebtShare}
}

$Cases = @(
    (New-TwoPeriodCase 'O1' 0.20d @(132.2d,245d) @(35d,39d) @(0.52d,0.54d) @(0.04d,0.04d) @(0.125d,0.12d) @(0d,0d) @(0.05d,0.05d) $DebtShare),
    (New-TwoPeriodCase 'O2' 0.45d @(132.2d,205d) @(34.7d,38d) @(0.51d,0.52d) @(0.035d,0.035d) @(0.12d,0.115d) @(0d,0d) @(0.05d,0.05d) $DebtShare),
    (New-TwoPeriodCase 'O3' 0.15d @(125d,105d) @(34.7d,37d) @(0.49d,0.39d) @(0.035d,0.034d) @(0.115d,0.11d) @(0d,0d) @(0.05d,0.05d) $DebtShare),
    (New-TwoPeriodCase 'O4' 0.10d @(132.2d,205d) @(30d,27d) @(0.47d,0.40d) @(0.035d,0.035d) @(0.12d,0.11d) @(0d,0d) @(0.05d,0.05d) $DebtShare),
    (New-TwoPeriodCase 'O5' 0.07d @(100d,82d) @(34d,37d) @(0.42d,0.30d) @(0.03d,0.025d) @(0.14d,0.13d) @(5d,15d) @(0.05d,0.065d) 0d)
)

function Measure-TwoPeriods([pscustomobject]$Case) {
    [decimal]$Debt = $OpeningDebt
    [decimal]$PriorNwc = 12.70668d
    $Rows = @()
    for ($Index=0; $Index -lt 2; $Index++) {
        [decimal]$Revenue = $Case.Semi[$Index] + $Case.Software[$Index]
        [decimal]$Ebit = $Revenue*$Case.Margin[$Index]
        [decimal]$Interest = $Debt*$Case.Interest[$Index]
        [decimal]$Pretax = $Ebit-$Interest
        [decimal]$Tax = $Pretax*$TaxRates[$Index]
        [decimal]$NetIncome = $Pretax-$Tax
        [decimal]$DandA = $Revenue*$DandARatios[$Index]
        [decimal]$Capex = $Revenue*$Case.Capex[$Index]
        [decimal]$EndingNwc = $Revenue*$Case.Nwc[$Index]
        [decimal]$NwcInvestment = $EndingNwc-$PriorNwc
        [decimal]$OrdinaryInvestment = $Capex-$DandA+$NwcInvestment
        [decimal]$Borrowing = $OrdinaryInvestment*$DebtShare+$Case.Other[$Index]*$Case.OtherDebtShare
        $Debt += $Borrowing
        $Rows += [pscustomobject]@{Period=$Index+1;Revenue=$Revenue;NetIncome=$NetIncome;Eps=$NetIncome/$Shares;
            Sbc=$Revenue*$SbcRatios[$Index]}
        $PriorNwc = $EndingNwc
    }
    return $Rows
}

function F([decimal]$Value) { $Value.ToString('0.000') }

# Known check required by policy.
[decimal]$Known = 100d/1.10d
[decimal]$KnownDifference = $Known-90.90909090909090909090909091d
if ($KnownDifference -lt 0d) { $KnownDifference=-$KnownDifference }
if ($KnownDifference -gt 0.00000000000000000000000001d) { throw 'Known calculation failed.' }
Write-Output ('KNOWN | 100/1.10={0}' -f $Known.ToString('0.000000000000'))

$Results = @{}
foreach ($Case in $Cases) { $Results[$Case.Id] = Measure-TwoPeriods $Case }

[decimal[]]$WeightedRevenue = @(0d,0d)
[decimal[]]$WeightedNetIncome = @(0d,0d)
[decimal]$ProbabilitySum = $O6Probability
foreach ($Case in $Cases) {
    $ProbabilitySum += $Case.Probability
    for ($Index=0; $Index -lt 2; $Index++) {
        $WeightedRevenue[$Index] += $Case.Probability*$Results[$Case.Id][$Index].Revenue
        $WeightedNetIncome[$Index] += $Case.Probability*$Results[$Case.Id][$Index].NetIncome
    }
}
if ($ProbabilitySum -ne 1d) { throw ('Probability sum failed: {0}' -f $ProbabilitySum) }

[decimal]$ConsensusP1Revenue = ($MainYearDays/$FiscalDays)*$ConsensusFy27Revenue + ($StubDays/$FiscalDays)*$ConsensusFy28Revenue
[decimal]$ConsensusP2Revenue = ($MainYearDays/$FiscalDays)*$ConsensusFy28Revenue + ($StubDays/$FiscalDays)*$ConsensusFy29Revenue
[decimal]$ConsensusP1Eps = ($MainYearDays/$FiscalDays)*$ConsensusFy27Eps + ($StubDays/$FiscalDays)*$ConsensusFy28Eps
[decimal]$ConsensusP2Eps = ($MainYearDays/$FiscalDays)*$ConsensusFy28Eps + ($StubDays/$FiscalDays)*$ConsensusFy29Eps
[decimal]$ConsensusP1NetIncome = $ConsensusP1Eps*$Shares
[decimal]$ConsensusP2NetIncome = $ConsensusP2Eps*$Shares

for ($Index=0; $Index -lt 2; $Index++) {
    Write-Output ('MODEL P{0} | weighted revenue={1} | weighted NI={2} | weighted EPS={3} | O2 revenue={4} | O2 NI={5} | O2 EPS={6}' -f `
        ($Index+1),(F $WeightedRevenue[$Index]),(F $WeightedNetIncome[$Index]),(F ($WeightedNetIncome[$Index]/$Shares)), `
        (F $Results['O2'][$Index].Revenue),(F $Results['O2'][$Index].NetIncome),(F $Results['O2'][$Index].Eps))
}
Write-Output ('CONSENSUS P1 | revenue={0} | adjusted NI at run shares={1} | adjusted EPS={2}' -f (F $ConsensusP1Revenue),(F $ConsensusP1NetIncome),(F $ConsensusP1Eps))
Write-Output ('CONSENSUS P2 | revenue={0} | adjusted NI at run shares={1} | adjusted EPS={2}' -f (F $ConsensusP2Revenue),(F $ConsensusP2NetIncome),(F $ConsensusP2Eps))

# Net-income gap decomposition relative to modal O2.
[decimal]$P1Gap = $ConsensusP1NetIncome-$Results['O2'][0].NetIncome
[decimal]$P2Gap = $ConsensusP2NetIncome-$Results['O2'][1].NetIncome
[decimal]$P1Basis = ($Results['O2'][0].Sbc+$P1AcquisitionAmortization)*(1d-$TaxRates[0])
[decimal]$P2Basis = ($Results['O2'][1].Sbc+$P2AcquisitionAmortization)*(1d-$TaxRates[1])
[decimal]$P1Scale = ($ConsensusP1Revenue-$Results['O2'][0].Revenue)*($Results['O2'][0].NetIncome/$Results['O2'][0].Revenue)
[decimal]$P2Scale = ($ConsensusP2Revenue-$Results['O2'][1].Revenue)*($Results['O2'][1].NetIncome/$Results['O2'][1].Revenue)
[decimal]$P1MarginResidual = $P1Gap-$P1Basis-$P1Scale
[decimal]$P2MarginResidual = $P2Gap-$P2Basis-$P2Scale
Write-Output ('GAP P1 | total={0} | identified basis={1} | scale={2} | margin/residual={3} | check={4}' -f (F $P1Gap),(F $P1Basis),(F $P1Scale),(F $P1MarginResidual),(F ($P1Basis+$P1Scale+$P1MarginResidual)))
Write-Output ('GAP P2 | total={0} | identified basis={1} | scale={2} | margin/residual={3} | check={4}' -f (F $P2Gap),(F $P2Basis),(F $P2Scale),(F $P2MarginResidual),(F ($P2Basis+$P2Scale+$P2MarginResidual)))

# Morningstar bridge: replace DCF with its disclosed FY2028 adjusted-EPS multiple,
# then replace run GAAP-like earnings with the EPS implied by its $650 value.
[decimal]$WeightedP2Eps = $WeightedNetIncome[1]/$Shares
[decimal]$MorningstarAtRunEps = $WeightedP2Eps*$MorningstarFy28Multiple
[decimal]$MorningstarImpliedEps = $MorningstarFairValue/$MorningstarFy28Multiple
[decimal]$MorningstarMethodEffect = $MorningstarAtRunEps-$WeightedFairValue
[decimal]$MorningstarEarningsEffect = $MorningstarFairValue-$MorningstarAtRunEps
Write-Output ('BRIDGE MORNINGSTAR | start={0} | 26x run weighted P2 EPS={1} | method effect={2} | implied outside EPS={3} | earnings effect={4} | finish={5}' -f `
    (F $WeightedFairValue),(F $MorningstarAtRunEps),(F $MorningstarMethodEffect),(F $MorningstarImpliedEps),(F $MorningstarEarningsEffect),(F $MorningstarFairValue))

# Beating The Bull base bridge: select the modal O2 rather than probability-weighting,
# replace its DCF with 16x FY2028 EPS discounted one year at 12%, then use outside EPS.
[decimal]$BtbModalEffect = $O2FairValue-$WeightedFairValue
[decimal]$BtbAtRunEps = ($Results['O2'][1].Eps*$BtbFy28Multiple)/(1d+$BtbDiscountRate)
[decimal]$BtbMethodEffect = $BtbAtRunEps-$O2FairValue
[decimal]$BtbAtOutsideEps = ($BtbBaseFy28Eps*$BtbFy28Multiple)/(1d+$BtbDiscountRate)
[decimal]$BtbEarningsEffect = $BtbAtOutsideEps-$BtbAtRunEps
Write-Output ('BRIDGE BTB BASE | start={0} | select O2={1} effect={2} | 16x P2 EPS discounted 12%={3} effect={4} | outside EPS value={5} effect={6} | reported rounded={7}' -f `
    (F $WeightedFairValue),(F $O2FairValue),(F $BtbModalEffect),(F $BtbAtRunEps),(F $BtbMethodEffect),(F $BtbAtOutsideEps),(F $BtbEarningsEffect),(F $BtbCurrentBaseValueRounded))
Write-Output ('OUTSIDE WEIGHTED VALUE NOT MAPPABLE | BTB={0}' -f (F $BtbWeightedValue))
