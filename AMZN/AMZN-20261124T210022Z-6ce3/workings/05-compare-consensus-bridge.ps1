# Amazon compare-stage consensus rebasing and outside-method bridges.
# Monetary amounts are USD millions; per-share amounts are USD.
# All arithmetic is [decimal]. Discount factors use repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: consensus captured 2026-11-24. Period 1 ends 2027-11-24;
# period 2 ends 2028-11-24. Annual consensus is MarketScreener/Simply Wall St;
# quarterly consensus is Tradytics. EPS below is always recomputed at this
# run's constant diluted share count rather than copied from an aggregator.
[decimal]$CmpShares = [decimal]10945.138306
[decimal]$CmpQ4Weight = [decimal]37 / [decimal]92
[decimal]$CmpFiscalWeight = [decimal]328 / [decimal]365
[decimal]$CmpQ42026Revenue = [decimal]245190
[decimal]$CmpQ42026NetIncome = [decimal]26220
[decimal]$CmpFy2027Revenue = [decimal]960459
[decimal]$CmpFy2027NetIncome = [decimal]117522
[decimal]$CmpQ42027Revenue = [decimal]283530
[decimal]$CmpQ42027NetIncome = [decimal]34100
[decimal]$CmpFy2028Revenue = [decimal]1123363
[decimal]$CmpFy2028NetIncome = [decimal]158611

# Consensus income-statement inputs for the basis/scale/margin decomposition.
# "Interest paid" is displayed as a negative expense by MarketScreener.
[decimal]$CmpFy2027Ebit = [decimal]146578
[decimal]$CmpFy2027InterestPaid = [decimal]-5262
[decimal]$CmpFy2027Ebt = [decimal]145731
[decimal]$CmpFy2028Ebit = [decimal]197156
[decimal]$CmpFy2028InterestPaid = [decimal]-4932
[decimal]$CmpFy2028Ebt = [decimal]194087

# Outside-method bridge inputs. These are diagnostics only and never feed the
# corrected outcomes. Morningstar inputs are from its 2025-10-30 full report;
# Pierce from its 2026-10-16 automated DCF; Henry Fund from its May 2026 report;
# CMBI from its 2026-05-04 sell-side report.
[decimal]$CmpMorningstarWacc = [decimal]0.083
[decimal]$CmpMorningstarShares = [decimal]11000
[decimal]$CmpPierceWacc = [decimal]0.089
[decimal]$CmpPierceGrowth = [decimal]0.035
[int]$CmpPierceHorizon = 5
[decimal]$CmpHenryWacc = [decimal]0.0975
[decimal]$CmpHenryGrowth = [decimal]0.025
[int]$CmpHenryHorizon = 8
[decimal]$CmpHenryShares = [decimal]10731
[decimal]$CmpCmbiShares = [decimal]10960
[decimal]$CmpCmbiEbitda = [decimal]187907
[decimal]$CmpCmbiMultiple = [decimal]17.6
[decimal]$CmpCmbiNetCash = [decimal]35196

# Reuse the independently recomputed refute-stage model and its source drivers.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Get-CmpDiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$Compound = [decimal]1
    for ($i = 1; $i -le $Period; $i++) { $Compound *= ([decimal]1 + $Rate) }
    return ([decimal]1 / $Compound)
}

# Required small known calculation.
[decimal]$CmpKnownDf = Get-CmpDiscountFactor -Rate ([decimal]0.10) -Period 2
if ([math]::Abs($CmpKnownDf - ([decimal]1 / [decimal]1.21)) -gt [decimal]0.00000000000000000001) {
    throw 'Known discount-factor check failed.'
}

function Get-CmpWeightedValue {
    param(
        [decimal]$Rate,
        [decimal]$Growth,
        [int]$Horizon,
        [decimal]$ShareCount
    )
    if ($Horizon -lt 1 -or $Horizon -gt 10) { throw 'Bridge horizon must be from 1 to 10.' }
    [decimal]$Weighted = [decimal]0
    foreach ($Scenario in $Scenarios) {
        $Run = Invoke-IndependentValue -Scenario $Scenario -Rate $Rate -TerminalGrowth $Growth -OpeningDebt $CorrectedOpeningDebt -DebtShare $CorrectedDebtShare
        if ($Horizon -eq 10) {
            [decimal]$EquityValue = $Run.EquityValue
        }
        else {
            [decimal]$PvExplicit = [decimal]0
            foreach ($Row in $Run.Rows | Where-Object { $_.Period -le $Horizon }) {
                $PvExplicit += $Row.OwnerCashFlow * (Get-CmpDiscountFactor -Rate $Rate -Period $Row.Period)
            }
            $Last = $Run.Rows[$Horizon - 1]
            # Enter the model's steady state immediately after the shortened
            # horizon, holding the horizon-year margin and growing at g.
            [decimal]$OperatingIncomeNext = $Last.OperatingIncome * ([decimal]1 + $Growth)
            [decimal]$NopatNext = $OperatingIncomeNext * ([decimal]1 - $AccrualTaxRate)
            [decimal]$NetIncomeNext = ($OperatingIncomeNext - $Last.EndDebt * $DebtRate) * ([decimal]1 - $AccrualTaxRate)
            [decimal]$TerminalReturn = $Scenario.R + ($Rate - $DiscountRate)
            [decimal]$NetInvestmentNext = ($Growth / $TerminalReturn) * $NopatNext
            [decimal]$NetBorrowingNext = $CorrectedDebtShare * $NetInvestmentNext
            [decimal]$OwnerCashFlowNext = $NetIncomeNext - $NetInvestmentNext + $NetBorrowingNext
            [decimal]$TerminalValue = $OwnerCashFlowNext / ($Rate - $Growth)
            [decimal]$PvTerminal = $TerminalValue * (Get-CmpDiscountFactor -Rate $Rate -Period $Horizon)
            [decimal]$ExcessAssets = $LiquidExcessAssets + $NonmarketableInvestments * $Scenario.PrivateRecovery
            [decimal]$EquityValue = $PvExplicit + $PvTerminal + $ExcessAssets
        }
        [decimal]$PerShare = $EquityValue / $ShareCount
        if ($PerShare -lt [decimal]0) { $PerShare = [decimal]0 }
        $Weighted += $Scenario.Probability * $PerShare
    }
    return $Weighted
}

# Rebased consensus.
[decimal]$CmpP1ConsensusRevenue = $CmpQ42026Revenue * $CmpQ4Weight + $CmpFy2027Revenue * $CmpFiscalWeight
[decimal]$CmpP1ConsensusNetIncome = $CmpQ42026NetIncome * $CmpQ4Weight + $CmpFy2027NetIncome * $CmpFiscalWeight
[decimal]$CmpP2ConsensusRevenue = $CmpQ42027Revenue * $CmpQ4Weight + $CmpFy2028Revenue * $CmpFiscalWeight
[decimal]$CmpP2ConsensusNetIncome = $CmpQ42027NetIncome * $CmpQ4Weight + $CmpFy2028NetIncome * $CmpFiscalWeight

$CmpModelRows = @()
for ($PeriodIndex = 0; $PeriodIndex -lt 2; $PeriodIndex++) {
    [decimal]$WeightedRevenue = [decimal]0
    [decimal]$WeightedNetIncome = [decimal]0
    foreach ($Result in $Final) {
        $WeightedRevenue += $Result.Scenario.Probability * $Result.Rows[$PeriodIndex].Revenue
        $WeightedNetIncome += $Result.Scenario.Probability * $Result.Rows[$PeriodIndex].NetIncome
    }
    $CmpModelRows += [pscustomobject]@{
        Period = $PeriodIndex + 1
        WeightedRevenue = $WeightedRevenue
        WeightedNetIncome = $WeightedNetIncome
        IcRevenue = [decimal]$Final[0].Rows[$PeriodIndex].Revenue
        IcNetIncome = [decimal]$Final[0].Rows[$PeriodIndex].NetIncome
    }
}

# Gap decomposition against IC, the most likely outcome. The computable basis
# is implied non-operating pretax income (other than net interest), tax-effected
# at the consensus effective rate. No Q4 line-item forecast is disclosed, so its
# basis is set to zero as a labeled diagnostic judgment; the residual margin
# component necessarily absorbs any Q4 basis difference.
[decimal]$CmpP1Gap = $CmpP1ConsensusNetIncome - $CmpModelRows[0].IcNetIncome
[decimal]$CmpP2Gap = $CmpP2ConsensusNetIncome - $CmpModelRows[1].IcNetIncome
[decimal]$CmpFy2027TaxRate = [decimal]1 - $CmpFy2027NetIncome / $CmpFy2027Ebt
[decimal]$CmpFy2028TaxRate = [decimal]1 - $CmpFy2028NetIncome / $CmpFy2028Ebt
[decimal]$CmpFy2027NonOperatingPretax = $CmpFy2027Ebt - ($CmpFy2027Ebit + $CmpFy2027InterestPaid)
[decimal]$CmpFy2028NonOperatingPretax = $CmpFy2028Ebt - ($CmpFy2028Ebit + $CmpFy2028InterestPaid)
[decimal]$CmpP1Basis = $CmpFy2027NonOperatingPretax * ([decimal]1 - $CmpFy2027TaxRate) * $CmpFiscalWeight
[decimal]$CmpP2Basis = $CmpFy2028NonOperatingPretax * ([decimal]1 - $CmpFy2028TaxRate) * $CmpFiscalWeight
[decimal]$CmpP1IcMargin = $CmpModelRows[0].IcNetIncome / $CmpModelRows[0].IcRevenue
[decimal]$CmpP2IcMargin = $CmpModelRows[1].IcNetIncome / $CmpModelRows[1].IcRevenue
[decimal]$CmpP1Scale = ($CmpP1ConsensusRevenue - $CmpModelRows[0].IcRevenue) * $CmpP1IcMargin
[decimal]$CmpP2Scale = ($CmpP2ConsensusRevenue - $CmpModelRows[1].IcRevenue) * $CmpP2IcMargin
[decimal]$CmpP1Margin = $CmpP1Gap - $CmpP1Basis - $CmpP1Scale
[decimal]$CmpP2Margin = $CmpP2Gap - $CmpP2Basis - $CmpP2Scale

# Outside-method convention bridges.
[decimal]$CmpBase = Get-CmpWeightedValue -Rate $DiscountRate -Growth $CorrectedTerminalGrowth -Horizon 10 -ShareCount $CmpShares
if ([math]::Abs($CmpBase - $FinalWeighted) -gt [decimal]0.000001) { throw 'Base weighted bridge check failed.' }

[decimal]$CmpMsRate = Get-CmpWeightedValue -Rate $CmpMorningstarWacc -Growth $CorrectedTerminalGrowth -Horizon 10 -ShareCount $CmpShares
[decimal]$CmpMsShares = Get-CmpWeightedValue -Rate $CmpMorningstarWacc -Growth $CorrectedTerminalGrowth -Horizon 10 -ShareCount $CmpMorningstarShares

[decimal]$CmpPierceRate = Get-CmpWeightedValue -Rate $CmpPierceWacc -Growth $CorrectedTerminalGrowth -Horizon 10 -ShareCount $CmpShares
[decimal]$CmpPierceGrowthStep = Get-CmpWeightedValue -Rate $CmpPierceWacc -Growth $CmpPierceGrowth -Horizon 10 -ShareCount $CmpShares
[decimal]$CmpPierceHorizonStep = Get-CmpWeightedValue -Rate $CmpPierceWacc -Growth $CmpPierceGrowth -Horizon $CmpPierceHorizon -ShareCount $CmpShares

[decimal]$CmpHenryRate = Get-CmpWeightedValue -Rate $CmpHenryWacc -Growth $CorrectedTerminalGrowth -Horizon 10 -ShareCount $CmpShares
[decimal]$CmpHenryGrowthStep = Get-CmpWeightedValue -Rate $CmpHenryWacc -Growth $CmpHenryGrowth -Horizon 10 -ShareCount $CmpShares
[decimal]$CmpHenryHorizonStep = Get-CmpWeightedValue -Rate $CmpHenryWacc -Growth $CmpHenryGrowth -Horizon $CmpHenryHorizon -ShareCount $CmpShares
[decimal]$CmpHenryShareStep = Get-CmpWeightedValue -Rate $CmpHenryWacc -Growth $CmpHenryGrowth -Horizon $CmpHenryHorizon -ShareCount $CmpHenryShares

[decimal]$CmpCmbiShareStep = $CmpBase * $CmpShares / $CmpCmbiShares
[decimal]$CmpCmbiTarget = ($CmpCmbiEbitda * $CmpCmbiMultiple + $CmpCmbiNetCash) / $CmpCmbiShares

Write-Output ('Known check: DF(10%,2)={0:N12}; expected={1:N12}' -f $CmpKnownDf,([decimal]1/[decimal]1.21))
Write-Output 'CONSENSUS: period | series | revenue | net income | EPS'
Write-Output ('1 | Consensus rebased | {0:N3} | {1:N3} | {2:N6}' -f $CmpP1ConsensusRevenue,$CmpP1ConsensusNetIncome,($CmpP1ConsensusNetIncome/$CmpShares))
Write-Output ('1 | Probability-weighted model | {0:N3} | {1:N3} | {2:N6}' -f $CmpModelRows[0].WeightedRevenue,$CmpModelRows[0].WeightedNetIncome,($CmpModelRows[0].WeightedNetIncome/$CmpShares))
Write-Output ('1 | IC most likely | {0:N3} | {1:N3} | {2:N6}' -f $CmpModelRows[0].IcRevenue,$CmpModelRows[0].IcNetIncome,($CmpModelRows[0].IcNetIncome/$CmpShares))
Write-Output ('2 | Consensus rebased | {0:N3} | {1:N3} | {2:N6}' -f $CmpP2ConsensusRevenue,$CmpP2ConsensusNetIncome,($CmpP2ConsensusNetIncome/$CmpShares))
Write-Output ('2 | Probability-weighted model | {0:N3} | {1:N3} | {2:N6}' -f $CmpModelRows[1].WeightedRevenue,$CmpModelRows[1].WeightedNetIncome,($CmpModelRows[1].WeightedNetIncome/$CmpShares))
Write-Output ('2 | IC most likely | {0:N3} | {1:N3} | {2:N6}' -f $CmpModelRows[1].IcRevenue,$CmpModelRows[1].IcNetIncome,($CmpModelRows[1].IcNetIncome/$CmpShares))

Write-Output 'GAPS VS IC: period | gap | basis | scale | margin | add-check'
Write-Output ('1 | {0:N3} | {1:N3} | {2:N3} | {3:N3} | {4:N9}' -f $CmpP1Gap,$CmpP1Basis,$CmpP1Scale,$CmpP1Margin,($CmpP1Gap-$CmpP1Basis-$CmpP1Scale-$CmpP1Margin))
Write-Output ('2 | {0:N3} | {1:N3} | {2:N3} | {3:N3} | {4:N9}' -f $CmpP2Gap,$CmpP2Basis,$CmpP2Scale,$CmpP2Margin,($CmpP2Gap-$CmpP2Basis-$CmpP2Scale-$CmpP2Margin))

Write-Output 'BRIDGES: method | step | value | sequential effect'
Write-Output ('Base | corrected weighted value | {0:N6} | 0.000000' -f $CmpBase)
Write-Output ('Morningstar 2025 full report | r 9.33% -> WACC 8.30% | {0:N6} | {1:N6}' -f $CmpMsRate,($CmpMsRate-$CmpBase))
Write-Output ('Morningstar 2025 full report | shares 10,945.138306m -> 11,000m | {0:N6} | {1:N6}' -f $CmpMsShares,($CmpMsShares-$CmpMsRate))
Write-Output ('Pierce 2026 automated DCF | r 9.33% -> WACC 8.90% | {0:N6} | {1:N6}' -f $CmpPierceRate,($CmpPierceRate-$CmpBase))
Write-Output ('Pierce 2026 automated DCF | g 3.522% -> 3.50% | {0:N6} | {1:N6}' -f $CmpPierceGrowthStep,($CmpPierceGrowthStep-$CmpPierceRate))
Write-Output ('Pierce 2026 automated DCF | horizon 10 -> 5 | {0:N6} | {1:N6}' -f $CmpPierceHorizonStep,($CmpPierceHorizonStep-$CmpPierceGrowthStep))
Write-Output ('Henry Fund 2026 summary | r 9.33% -> WACC 9.75% | {0:N6} | {1:N6}' -f $CmpHenryRate,($CmpHenryRate-$CmpBase))
Write-Output ('Henry Fund 2026 summary | g 3.522% -> 2.50% | {0:N6} | {1:N6}' -f $CmpHenryGrowthStep,($CmpHenryGrowthStep-$CmpHenryRate))
Write-Output ('Henry Fund 2026 summary | horizon 10 -> 8 | {0:N6} | {1:N6}' -f $CmpHenryHorizonStep,($CmpHenryHorizonStep-$CmpHenryGrowthStep))
Write-Output ('Henry Fund 2026 appendix | shares 10,945.138306m -> 10,731m | {0:N6} | {1:N6}' -f $CmpHenryShareStep,($CmpHenryShareStep-$CmpHenryHorizonStep))
Write-Output ('CMBI 2026 multiple | shares 10,945.138306m -> 10,960m | {0:N6} | {1:N6}' -f $CmpCmbiShareStep,($CmpCmbiShareStep-$CmpBase))
Write-Output ('CMBI 2026 multiple | replace DCF with 17.6x FY26 EBITDA + net cash | {0:N6} | {1:N6}' -f $CmpCmbiTarget,($CmpCmbiTarget-$CmpCmbiShareStep))
