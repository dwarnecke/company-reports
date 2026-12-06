$ErrorActionPreference = 'Stop'

# ADNT compare-stage calculations. USD millions except per-share amounts.
# Consensus inputs are the post-FY2026 statutory series displayed by Simply
# Wall St on 2026-11-12: FY2027/FY2028/FY2029 revenue and earnings.
# Outside-method inputs are those displayed by ValueInvesting.io and the
# Simply Wall St community narrative. The refute-stage model is reused without
# changing its drivers or probabilities.

function D([string]$x) { [decimal]$x }
function R2([decimal]$x) { [math]::Round($x,2) }
if ((D '2') + (D '3') -ne (D '5')) { throw 'Decimal test failed' }

$null = . .\04-refute-audit.ps1

$valuationShares = D '76.1'
$fiscalRevenue = @((D '14901'),(D '15286'),(D '15435'))
$fiscalEarnings = @((D '140'),(D '237'),(D '385'))

function Rebase-Period([decimal[]]$series,[int]$i) {
    $series[$i]*$w1 + $series[$i+1]*$w2
}

Write-Output 'CONSENSUS AND MODEL COMPARISON'
$comparison=@()
foreach($p in 1,2) {
    $i=$p-1
    $consRev=Rebase-Period $fiscalRevenue $i
    $consNI=Rebase-Period $fiscalEarnings $i
    $weightedRev=D '0';$weightedNI=D '0'
    foreach($c in $configs) {
        $weightedRev += $c.Probability*$correct[$c.ID].Rows[$i].Revenue
        $weightedNI += $c.Probability*$correct[$c.ID].Rows[$i].NI
    }
    $o2=$correct.O2.Rows[$i]
    $comparison += [pscustomobject]@{Period=$p;Series='Consensus statutory';Revenue=R2 $consRev;NetIncome=R2 $consNI;EPS=R2 ($consNI/$valuationShares)}
    $comparison += [pscustomobject]@{Period=$p;Series='Model probability-weighted';Revenue=R2 $weightedRev;NetIncome=R2 $weightedNI;EPS=R2 ($weightedNI/$valuationShares)}
    $comparison += [pscustomobject]@{Period=$p;Series='O2 Managed stagnation';Revenue=R2 $o2.Revenue;NetIncome=R2 $o2.NI;EPS=R2 ($o2.NI/$valuationShares)}
}
$comparison | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

Write-Output 'NET-INCOME GAP DECOMPOSITION VERSUS O2'
$gapRows=@()
foreach($p in 1,2) {
    $i=$p-1
    $consRev=Rebase-Period $fiscalRevenue $i
    $consNI=Rebase-Period $fiscalEarnings $i
    $o2=$correct.O2.Rows[$i]
    $gap=$consNI-$o2.NI
    $scale=($consRev-$o2.Revenue)*($o2.NI/$o2.Revenue)
    # The basis adjustment is not numerically supportable because no FY2027+
    # GAAP/non-GAAP reconciliation exists. Margin is therefore shown as the
    # exact residual formula that makes basis + scale + margin equal the gap.
    $gapRows += [pscustomobject]@{Period=$p;Gap=R2 $gap;Scale=R2 $scale;
        MarginBeforeUnknownBasis=R2 ($gap-$scale);ResidualFormula="$(R2 ($gap-$scale)) minus basis"}
}
$gapRows | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

function Weighted-Value($scenarioConfigs) {
    $v=D '0'
    foreach($c in $scenarioConfigs) { $v += $c.Probability*(Build $c $true $true).PerShare }
    $v
}

function Copy-WithGrowth($c,[decimal]$growth) {
    $x=$c.PSObject.Copy();$x.G=$growth;$x
}

function Value-Horizon5($c) {
    $built=Build $c $true $true
    $pv=D '0'; foreach($row in $built.Rows | Select-Object -First 5){$pv += $row.PV}
    $pvTV=D '0'
    if($c.DefaultPeriod -eq 0) {
        $last=$built.Rows[4];$g=$c.G
        $te=$last.EBITDA*((D '1')+$g);$td=$last.DA*((D '1')+$g);$ts=$last.SBC*((D '1')+$g)
        $tc=$last.Capex*((D '1')+$g);$tw=$last.WC*((D '1')+$g);$to=$last.Other*((D '1')+$g)
        $tEBIT=$te-$td-$ts;$tInterest=$last.Debt*$c.InterestRate[5];$pretax=$tEBIT-$tInterest
        $tax=$c.TaxFloor[5];if($pretax -gt 0 -and $pretax*$c.TaxRate[5] -gt $tax){$tax=$pretax*$c.TaxRate[5]}
        $nci=$last.NCI*((D '1')+$g);$ni=$pretax-$tax-$nci
        $netInv=$tc-$td+$tw+$to;$borrow=$L*$netInv
        $terminalOCF=$ni+$td-$tc-$tw-$to+$borrow
        $pvTV=($terminalOCF/($r-$g))/$last.DF
    }
    $unfloored=$pv+$pvTV+$excessCash
    if($unfloored -lt 0){D '0'}else{$unfloored/$valuationShares}
}

function Weighted-Horizon5($scenarioConfigs) {
    $v=D '0';foreach($c in $scenarioConfigs){$v += $c.Probability*(Value-Horizon5 $c)};$v
}

$baseRate=D '.0951'
$baseWeighted=D '0';foreach($c in $configs){$baseWeighted += $c.Probability*$correct[$c.ID].PerShare}

$r=D '.054'
$rateOnly=Weighted-Value $configs
$growthConfigs=@($configs | ForEach-Object { Copy-WithGrowth $_ (D '.035') })
$rateAndGrowth=Weighted-Value $growthConfigs
$rateGrowthHorizon5=Weighted-Horizon5 $growthConfigs

$r=D '.0951'
$growthOnlyConfigs=@($configs | ForEach-Object { Copy-WithGrowth $_ (D '.035') })
$growthOnly=Weighted-Value $growthOnlyConfigs
$horizonOnly=Weighted-Horizon5 $configs

$r=D '.1356'
$highOutsideRate=Weighted-Value $configs
$r=$baseRate

Write-Output 'OUTSIDE-METHOD DIAGNOSTIC BRIDGES'
@(
    [pscustomobject]@{Step='Corrected model';Value=R2 $baseWeighted;Effect=D '0'}
    [pscustomobject]@{Step='ValueInvesting rate only: 9.51% to 5.40%';Value=R2 $rateOnly;Effect=R2 ($rateOnly-$baseWeighted)}
    [pscustomobject]@{Step='ValueInvesting growth only: outcome g to 3.50%';Value=R2 $growthOnly;Effect=R2 ($growthOnly-$baseWeighted)}
    [pscustomobject]@{Step='ValueInvesting horizon only: 10 years to 5';Value=R2 $horizonOnly;Effect=R2 ($horizonOnly-$baseWeighted)}
    [pscustomobject]@{Step='ValueInvesting sequential: rate then growth';Value=R2 $rateAndGrowth;Effect=R2 ($rateAndGrowth-$rateOnly)}
    [pscustomobject]@{Step='ValueInvesting sequential: then 5-year horizon';Value=R2 $rateGrowthHorizon5;Effect=R2 ($rateGrowthHorizon5-$rateAndGrowth)}
    [pscustomobject]@{Step='Simply Wall St narrative rate only: 9.51% to 13.56%';Value=R2 $highOutsideRate;Effect=R2 ($highOutsideRate-$baseWeighted)}
) | Format-Table -AutoSize | Out-String -Width 220 | Write-Output

Write-Output 'VALUEINVESTING METHOD BY OUTCOME'
$r=D '.054'
$outsideOutcomeRows=@(foreach($c in $configs) {
    $rateValue=(Build $c $true $true).PerShare
    $gc=Copy-WithGrowth $c (D '.035')
    $rateGrowthValue=(Build $gc $true $true).PerShare
    $fullMethodValue=Value-Horizon5 $gc
    [pscustomobject]@{Outcome=$c.ID;CorrectedModel=R2 $correct[$c.ID].PerShare;RateOnly=R2 $rateValue;
        RateAndGrowth=R2 $rateGrowthValue;RateGrowthHorizon5=R2 $fullMethodValue;
        FullMethodEffect=R2 ($fullMethodValue-$correct[$c.ID].PerShare)}
})
$r=$baseRate
$outsideOutcomeRows | Format-Table -AutoSize | Out-String -Width 180 | Write-Output

Get-FileHash -Algorithm SHA256 $PSCommandPath | Format-List | Out-String | Write-Output
