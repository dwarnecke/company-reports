$ErrorActionPreference = 'Stop'

# Stage 05 comparison diagnostics for Broadcom. Currency is USD millions except
# per-share values. Shares are millions. Rates are decimals.
[decimal]$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic smoke test failed.' }

# Reuse the complete, checked model rather than retyping any outcome inputs.
$modelNoise = . .\03-model-dcf.ps1

function F2([decimal]$Value) { return ('{0:N2}' -f $Value) }
function F3([decimal]$Value) { return ('{0:N3}' -f $Value) }

function Get-WeightedModelPoint([int]$RowIndex) {
    [decimal]$revenue = 0
    [decimal]$netIncome = 0
    foreach ($outcome in $outcomes) {
        $row = $results[$outcome.Id].Base.Rows[$RowIndex]
        $revenue += $outcome.Probability * $row.Revenue
        $netIncome += $outcome.Probability * $row.NetIncome
    }
    return [pscustomobject]@{
        Revenue = $revenue
        NetIncome = $netIncome
        Eps = $netIncome / $shares
    }
}

function Get-WeightedValueAt([decimal]$Rate, [decimal]$Growth) {
    [decimal]$savedGrowth = $script:g
    $script:g = $Growth
    [decimal]$value = 0
    foreach ($outcome in $outcomes) {
        $model = Invoke-Model $outcome $Rate $false $false
        $value += $outcome.Probability * $model.PerShare
    }
    $script:g = $savedGrowth
    return $value
}

function Get-HorizonFiveOutcomeValue($Outcome, [decimal]$Rate, [decimal]$Growth) {
    $model = $results[$Outcome.Id].Base
    [decimal]$pv = 0

    for ($i = 0; $i -lt 5; $i++) {
        [decimal]$receipt = if ($Outcome.RestructureYear -gt 0 -and ($i + 1) -ge $Outcome.RestructureYear) {
            [decimal]0
        } else {
            $model.Rows[$i].OwnerCash
        }
        $pv += $receipt / (Get-DiscountFactor $Rate ($i + 1))
    }

    if ($Outcome.RestructureYear -eq 0) {
        $p5 = $model.Rows[4]
        [decimal]$revenue6 = $p5.Revenue * ([decimal]1 + $Growth)
        [decimal]$ebit6 = $revenue6 * $p5.EbitRate
        [decimal]$interest6 = $p5.Debt * $interestRates[5]
        [decimal]$pretax6 = $ebit6 - $interest6
        [decimal]$tax6 = if ($pretax6 -gt 0) { $pretax6 * $p5.TaxRate } else { [decimal]0 }
        [decimal]$netIncome6 = $pretax6 - $tax6
        [decimal]$capex6 = $revenue6 * $p5.CapexRate
        [decimal]$depreciation6 = ($p5.Ppe * [decimal]'0.20') + ($capex6 * [decimal]'0.05')
        if ($depreciation6 -gt ($p5.Ppe + $capex6)) { $depreciation6 = $p5.Ppe + $capex6 }
        [decimal]$nwc6 = $revenue6 * $p5.NwcRate
        [decimal]$wcInvestment6 = $nwc6 - $p5.Nwc
        [decimal]$netInvestment6 = $capex6 - $depreciation6 + $wcInvestment6
        [decimal]$netBorrowing6 = $L * $netInvestment6
        [decimal]$ownerCash6 = $netIncome6 + $depreciation6 - $capex6 - $wcInvestment6 + $netBorrowing6
        [decimal]$terminalValue5 = $ownerCash6 / ($Rate - $Growth)
        $pv += $terminalValue5 / (Get-DiscountFactor $Rate 5)
    }

    [decimal]$equity = $pv + $excessAssets
    if ($equity -lt 0) { $equity = 0 }
    return $equity / $shares
}

function Get-HorizonFiveValue([decimal]$Rate, [decimal]$Growth) {
    [decimal]$weighted = 0
    foreach ($outcome in $outcomes) {
        $weighted += $outcome.Probability * (Get-HorizonFiveOutcomeValue $outcome $Rate $Growth)
    }
    return $weighted
}

# Consensus inputs from Tenet's 9 November 2026 table. Revenue is in millions;
# EPS is adjusted Street EPS. Rebase both onto our dates, then multiply rebased
# EPS by the model's constant diluted share count to obtain comparable adjusted
# net income rather than accepting the aggregators' changing inferred shares.
[decimal]$fy27Revenue = '174300'
[decimal]$fy28Revenue = '281900'
[decimal]$fy29Revenue = '416500'
[decimal]$fy27Eps = '19.32'
[decimal]$fy28Eps = '30.63'
[decimal]$fy29Eps = '47.33'
[decimal]$fiscalDays = '364'
[decimal]$p1Fy27Days = '356'
[decimal]$p1Fy28Days = '9'
[decimal]$p2Fy28Days = '355'
[decimal]$p2Fy29Days = '11'

[decimal]$consensusP1Revenue = ($fy27Revenue * $p1Fy27Days / $fiscalDays) + ($fy28Revenue * $p1Fy28Days / $fiscalDays)
[decimal]$consensusP1Eps = ($fy27Eps * $p1Fy27Days / $fiscalDays) + ($fy28Eps * $p1Fy28Days / $fiscalDays)
[decimal]$consensusP1NetIncome = $consensusP1Eps * $shares
[decimal]$consensusP2Revenue = ($fy28Revenue * $p2Fy28Days / $fiscalDays) + ($fy29Revenue * $p2Fy29Days / $fiscalDays)
[decimal]$consensusP2Eps = ($fy28Eps * $p2Fy28Days / $fiscalDays) + ($fy29Eps * $p2Fy29Days / $fiscalDays)
[decimal]$consensusP2NetIncome = $consensusP2Eps * $shares

$weightedP1 = Get-WeightedModelPoint 0
$weightedP2 = Get-WeightedModelPoint 1
$o1P1 = $results['O1'].Base.Rows[0]
$o1P2 = $results['O1'].Base.Rows[1]

# Gap decomposition: consensus adjusted NI less O1 GAAP NI. Basis is the two
# identifiable adjustments in both the company reconciliation and our schedule,
# after the model tax rate. Scale uses O1's GAAP net margin as required. Margin
# is the exact residual, including any Street adjustments not publicly itemized.
[decimal]$p1Gap = $consensusP1NetIncome - $o1P1.NetIncome
[decimal]$p1Basis = ($o1P1.Sbc + $amortizationSchedule[0]) * ([decimal]1 - $o1P1.TaxRate)
[decimal]$p1Scale = ($consensusP1Revenue - $o1P1.Revenue) * ($o1P1.NetIncome / $o1P1.Revenue)
[decimal]$p1Margin = $p1Gap - $p1Basis - $p1Scale
[decimal]$p2Gap = $consensusP2NetIncome - $o1P2.NetIncome
[decimal]$p2Basis = ($o1P2.Sbc + $amortizationSchedule[1]) * ([decimal]1 - $o1P2.TaxRate)
[decimal]$p2Scale = ($consensusP2Revenue - $o1P2.Revenue) * ($o1P2.NetIncome / $o1P2.Revenue)
[decimal]$p2Margin = $p2Gap - $p2Basis - $p2Scale

if ([math]::Abs([double](($p1Basis + $p1Scale + $p1Margin) - $p1Gap)) -gt 0.000000001) { throw 'P1 gap does not add.' }
if ([math]::Abs([double](($p2Basis + $p2Scale + $p2Margin) - $p2Gap)) -gt 0.000000001) { throw 'P2 gap does not add.' }

# Convention diagnostics. Each changes one convention from the corrected base;
# they are not combined and are not applied to the valuation.
[decimal]$baseValue = $weightedValue
[decimal]$rate114 = Get-WeightedValueAt ([decimal]'0.114') ([decimal]'0.030')
[decimal]$rate085 = Get-WeightedValueAt ([decimal]'0.085') ([decimal]'0.030')
[decimal]$rate100 = Get-WeightedValueAt ([decimal]'0.100') ([decimal]'0.030')
[decimal]$growth025 = Get-WeightedValueAt $r ([decimal]'0.025')
[decimal]$horizonFive = Get-HorizonFiveValue $r ([decimal]'0.030')
[decimal]$mchShares = '4960'
[decimal]$mchShareValue = $baseValue * $shares / $mchShares
[decimal]$equityNoteShares = '4853'
[decimal]$equityNoteShareValue = $baseValue * $shares / $equityNoteShares

Write-Output ('Known arithmetic check: 2 + 3 = {0}' -f $known)
Write-Output ('Probability sum={0:N12}; corrected base weighted value=${1:N9}' -f $probabilitySum,$baseValue)
Write-Output ('Consensus day weights: P1={0}/364 FY27 + {1}/364 FY28; P2={2}/364 FY28 + {3}/364 FY29' -f $p1Fy27Days,$p1Fy28Days,$p2Fy28Days,$p2Fy29Days)
Write-Output ''
Write-Output 'Period | Series | Revenue | Net income | EPS'
Write-Output ('P1 | Consensus adjusted, rebased | {0:N3} | {1:N3} | {2:N6}' -f $consensusP1Revenue,$consensusP1NetIncome,$consensusP1Eps)
Write-Output ('P1 | Probability-weighted model GAAP | {0:N3} | {1:N3} | {2:N6}' -f $weightedP1.Revenue,$weightedP1.NetIncome,$weightedP1.Eps)
Write-Output ('P1 | O1 GAAP | {0:N3} | {1:N3} | {2:N6}' -f $o1P1.Revenue,$o1P1.NetIncome,($o1P1.NetIncome/$shares))
Write-Output ('P2 | Consensus adjusted, rebased | {0:N3} | {1:N3} | {2:N6}' -f $consensusP2Revenue,$consensusP2NetIncome,$consensusP2Eps)
Write-Output ('P2 | Probability-weighted model GAAP | {0:N3} | {1:N3} | {2:N6}' -f $weightedP2.Revenue,$weightedP2.NetIncome,$weightedP2.Eps)
Write-Output ('P2 | O1 GAAP | {0:N3} | {1:N3} | {2:N6}' -f $o1P2.Revenue,$o1P2.NetIncome,($o1P2.NetIncome/$shares))
Write-Output ''
Write-Output 'Period | NI gap | Basis | Scale | Margin residual | Add check'
Write-Output ('P1 | {0:N3} | {1:N3} | {2:N3} | {3:N3} | {4:N3}' -f $p1Gap,$p1Basis,$p1Scale,$p1Margin,($p1Basis+$p1Scale+$p1Margin))
Write-Output ('P2 | {0:N3} | {1:N3} | {2:N3} | {3:N3} | {4:N3}' -f $p2Gap,$p2Basis,$p2Scale,$p2Margin,($p2Basis+$p2Scale+$p2Margin))
Write-Output ('Basis detail P1: SBC={0:N3}; amortization={1:N3}; tax={2:P4}' -f $o1P1.Sbc,$amortizationSchedule[0],$o1P1.TaxRate)
Write-Output ('Basis detail P2: SBC={0:N3}; amortization={1:N3}; tax={2:P4}' -f $o1P2.Sbc,$amortizationSchedule[1],$o1P2.TaxRate)
Write-Output ''
Write-Output 'Convention | Diagnostic value | Effect from base'
Write-Output ('Rate 11.4% | {0:N9} | {1:N9}' -f $rate114,($rate114-$baseValue))
Write-Output ('Rate 8.5% | {0:N9} | {1:N9}' -f $rate085,($rate085-$baseValue))
Write-Output ('Rate 10.0% | {0:N9} | {1:N9}' -f $rate100,($rate100-$baseValue))
Write-Output ('Terminal g 2.5% | {0:N9} | {1:N9}' -f $growth025,($growth025-$baseValue))
Write-Output ('Explicit horizon 5 years | {0:N9} | {1:N9}' -f $horizonFive,($horizonFive-$baseValue))
Write-Output ('Shares 4,853m | {0:N9} | {1:N9}' -f $equityNoteShareValue,($equityNoteShareValue-$baseValue))
Write-Output ('Shares 4,960m | {0:N9} | {1:N9}' -f $mchShareValue,($mchShareValue-$baseValue))
Write-Output ''
Write-Output 'ID | rate11.4 effect | rate8.5 effect | rate10 effect | g2.5 effect | horizon5 effect | shares4853 effect | shares4960 effect'
foreach ($outcome in $outcomes) {
    [decimal]$base = $results[$outcome.Id].Base.PerShare
    [decimal]$savedGrowth = $script:g
    $script:g = [decimal]'0.030'
    [decimal]$v114 = (Invoke-Model $outcome ([decimal]'0.114') $false $false).PerShare
    [decimal]$v085 = (Invoke-Model $outcome ([decimal]'0.085') $false $false).PerShare
    [decimal]$v100 = (Invoke-Model $outcome ([decimal]'0.100') $false $false).PerShare
    $script:g = [decimal]'0.025'
    [decimal]$v025 = (Invoke-Model $outcome $r $false $false).PerShare
    $script:g = $savedGrowth
    [decimal]$vH5 = Get-HorizonFiveOutcomeValue $outcome $r ([decimal]'0.030')
    [decimal]$v4853 = $base * $shares / $equityNoteShares
    [decimal]$v4960 = $base * $shares / $mchShares
    Write-Output ('{0} | {1:N3} | {2:N3} | {3:N3} | {4:N3} | {5:N3} | {6:N3} | {7:N3}' -f $outcome.Id,($v114-$base),($v085-$base),($v100-$base),($v025-$base),($vH5-$base),($v4853-$base),($v4960-$base))
}
