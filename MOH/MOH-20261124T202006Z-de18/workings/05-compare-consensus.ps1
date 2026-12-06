# Molina Healthcare compare-stage consensus rebasing and outside-method bridge
# Units: USD millions except per-share values and ratios.
# Arithmetic: [decimal]; discount factors are inherited from the refute engine,
# which builds them by repeated division and never calls [math]::Pow.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Corrected model inputs and schedules from the refute stage.
$null = . .\04-refute-recompute.ps1

# Current GAAP consensus as presented by Simply Wall St from S&P Global analyst
# submissions, last updated November 23, 2026. EPS is recomputed on the run's
# constant 52.5 million shares rather than copied from an adjusted EPS series.
$consensus = [ordered]@{
    FY2026=[pscustomobject]@{Revenue=44742d; NetIncome=161d}
    FY2027=[pscustomobject]@{Revenue=47629d; NetIncome=504d}
    FY2028=[pscustomobject]@{Revenue=50939d; NetIncome=678d}
}

[decimal]$firstStubDays = 37d
[decimal]$secondStubDays = 328d
[decimal]$yearDays = 365d

# GoodMoat disclosed conventions used only for a diagnostic bridge.
[decimal]$outsideDiscountRate = 0.08d
[int]$outsideExplicitYears = 5

function N2([decimal]$Value) { $Value.ToString('0.00') }
function R2([decimal]$Value) { [decimal]::Round($Value,2,[System.MidpointRounding]::AwayFromZero) }

function Get-RebasedPeriod($FirstFiscalYear,$SecondFiscalYear) {
    [decimal]$revenue = ($firstStubDays*[decimal]$FirstFiscalYear.Revenue + $secondStubDays*[decimal]$SecondFiscalYear.Revenue)/$yearDays
    [decimal]$netIncome = ($firstStubDays*[decimal]$FirstFiscalYear.NetIncome + $secondStubDays*[decimal]$SecondFiscalYear.NetIncome)/$yearDays
    [pscustomobject]@{Revenue=$revenue; NetIncome=$netIncome; Eps=$netIncome/$shares}
}

function Get-WeightedModelPeriod([int]$RowIndex) {
    [decimal]$revenue=0d
    [decimal]$netIncome=0d
    foreach ($o in $outcomes) {
        $revenue += [decimal]$o.Probability * [decimal]$corrected[$o.Id].Rows[$RowIndex].Revenue
        $netIncome += [decimal]$o.Probability * [decimal]$corrected[$o.Id].Rows[$RowIndex].NetIncome
    }
    # O6 contributes zero revenue and net income in the unconditional average.
    [pscustomobject]@{Revenue=$revenue; NetIncome=$netIncome; Eps=$netIncome/$shares}
}

function Get-NolAfterRows($Result,[int]$Count) {
    [decimal]$nol=0d
    [decimal]$openingPeriodDebt=$openingDebt
    for($i=0;$i -lt $Count;$i++) {
        $row=$Result.Rows[$i]
        [decimal]$ebt=[decimal]$row.OperatingIncome-$openingPeriodDebt*$debtRate
        if($ebt -lt 0d) {
            $nol += -$ebt
        } else {
            [decimal]$use = if($nol -lt $ebt){$nol}else{$ebt}
            $nol -= $use
        }
        $openingPeriodDebt=[decimal]$row.Debt
    }
    $nol
}

function Get-FiveYearValue($Result,[decimal]$Rate) {
    [decimal]$pv=0d
    for($i=0;$i -lt $outsideExplicitYears;$i++) { $pv += [decimal]$Result.Rows[$i].PresentValue }
    $p5=$Result.Rows[$outsideExplicitYears-1]
    [decimal]$margin=[decimal]$p5.OperatingIncome/[decimal]$p5.Revenue
    [decimal]$p6Revenue=[decimal]$p5.Revenue*(1d+$g)
    [decimal]$p6Oi=$p6Revenue*$margin
    [decimal]$p6Ebt=$p6Oi-([decimal]$p5.Debt*$debtRate)
    [decimal]$nol=Get-NolAfterRows $Result $outsideExplicitYears
    [decimal]$tax=0d
    if($p6Ebt -gt 0d) {
        [decimal]$taxable=$p6Ebt
        [decimal]$use=if($nol -lt $taxable){$nol}else{$taxable}
        $taxable -= $use
        $tax=$taxable*$taxRate
    }
    [decimal]$p6Ni=$p6Ebt-$tax
    [decimal]$p6Nopat=if($p6Oi -gt 0d){$p6Oi*(1d-$taxRate)}else{$p6Oi}
    [decimal]$investment=($g/$Rate)*$p6Nopat
    [decimal]$p6Ocf=$p6Ni-$investment+$L*$investment
    [decimal]$terminal=$p6Ocf/($Rate-$g)
    [decimal]$equity=$pv+$terminal*[decimal]$p5.DiscountFactor+$excessAssets
    [decimal]$unfloored=$equity/$shares
    if($unfloored -gt 0d){$unfloored}else{0d}
}

function Get-WeightedFiveYear($Set,[decimal]$Rate) {
    [decimal]$weighted=$capitalBreakProbability*$capitalBreakValue
    foreach($o in $outcomes) { $weighted += [decimal]$o.Probability*(Get-FiveYearValue $Set[$o.Id] $Rate) }
    $weighted
}

$consP1=Get-RebasedPeriod $consensus.FY2026 $consensus.FY2027
$consP2=Get-RebasedPeriod $consensus.FY2027 $consensus.FY2028
$weightedP1=Get-WeightedModelPeriod 0
$weightedP2=Get-WeightedModelPeriod 1
$o1P1=$corrected['O1'].Rows[0]
$o1P2=$corrected['O1'].Rows[1]

$atEight=Get-ResultSet $true $true $outsideDiscountRate $true $false
[decimal]$weightedBase=Get-Weighted $corrected
[decimal]$weightedEight=Get-Weighted $atEight
[decimal]$weightedFiveAtEight=Get-WeightedFiveYear $atEight $outsideDiscountRate

Write-Output ('CHECK|2-year DF 10%=' + ((1d/1.10d/1.10d).ToString('0.000000000000')))
Write-Output ('CONSENSUS|P1|revenue='+(N2 $consP1.Revenue)+'|NI='+(N2 $consP1.NetIncome)+'|EPS='+(N2 $consP1.Eps))
Write-Output ('CONSENSUS|P2|revenue='+(N2 $consP2.Revenue)+'|NI='+(N2 $consP2.NetIncome)+'|EPS='+(N2 $consP2.Eps))
Write-Output ('MODEL|P1|weighted revenue='+(N2 $weightedP1.Revenue)+'|weighted NI='+(N2 $weightedP1.NetIncome)+'|weighted EPS='+(N2 $weightedP1.Eps)+'|O1 revenue='+(N2 $o1P1.Revenue)+'|O1 NI='+(N2 $o1P1.NetIncome)+'|O1 EPS='+(N2 ([decimal]$o1P1.NetIncome/$shares)))
Write-Output ('MODEL|P2|weighted revenue='+(N2 $weightedP2.Revenue)+'|weighted NI='+(N2 $weightedP2.NetIncome)+'|weighted EPS='+(N2 $weightedP2.Eps)+'|O1 revenue='+(N2 $o1P2.Revenue)+'|O1 NI='+(N2 $o1P2.NetIncome)+'|O1 EPS='+(N2 ([decimal]$o1P2.NetIncome/$shares)))

foreach($item in @(
    [pscustomobject]@{Name='P1';Consensus=$consP1;O1=$o1P1},
    [pscustomobject]@{Name='P2';Consensus=$consP2;O1=$o1P2}
)) {
    [decimal]$gap=[decimal]$item.Consensus.NetIncome-[decimal]$item.O1.NetIncome
    [decimal]$basis=0d
    [decimal]$scale=([decimal]$item.Consensus.Revenue-[decimal]$item.O1.Revenue)*([decimal]$item.O1.NetIncome/[decimal]$item.O1.Revenue)
    [decimal]$margin=$gap-$basis-$scale
    # The displayed margin is the residual after rounding the other components,
    # so the published cents add exactly to the displayed total.
    [decimal]$displayGap=R2 $gap
    [decimal]$displayBasis=R2 $basis
    [decimal]$displayScale=R2 $scale
    [decimal]$displayMargin=$displayGap-$displayBasis-$displayScale
    Write-Output ('GAP|'+$item.Name+'|total='+(N2 $displayGap)+'|basis='+(N2 $displayBasis)+'|scale='+(N2 $displayScale)+'|margin='+(N2 $displayMargin)+'|check='+(N2 ($displayBasis+$displayScale+$displayMargin))+'|exact margin='+(N2 $margin))
}

Write-Output ('BRIDGE|base='+(N2 $weightedBase)+'|8% 10-year='+(N2 $weightedEight)+'|rate effect='+(N2 ($weightedEight-$weightedBase))+'|8% 5-year='+(N2 $weightedFiveAtEight)+'|horizon effect='+(N2 ($weightedFiveAtEight-$weightedEight)))
