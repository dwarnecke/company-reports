$ErrorActionPreference = 'Stop'

# All amounts in USD millions except fair value per share and rates.
# MarketScreener projected income statement, annual and quarterly panels.
$street = @{
    FY27Revenue=150d; FY28Revenue=803.5d; FY27NI=-1018d; FY28NI=-772.9d
    Q426Revenue=3.161d; Q427Revenue=70.6d; Q426NI=-253.8d; Q427NI=-272.2d
    Q127Revenue=12.29d; Q227Revenue=26.4d; Q327Revenue=47.09d
    Q127NI=-237.4d; Q227NI=-265.8d; Q327NI=-268.6d
    Q128Revenue=100d; Q228Revenue=122d; Q328Revenue=197.9d
    Q128NI=-217d; Q228NI=-200d; Q328NI=-155d
    FY27EBIT=-1024d; FY28EBIT=-771.1d; Q426EBIT=-251.5d; Q427EBIT=-276.2d
    Q128EBIT=-232d; Q228EBIT=-215d; Q328EBIT=-170d
    DecemberDays=31d; Q4Days=92d
}
$outside = @{
    SWSRate=0.0861d; SWSFinalFCFE=10100d; SWSTerminal=223600d; SWSBasicShares=2020.447857d
    AlphaRate=0.0939d; AlphaYears=5; AlphaGrowth=0d; AlphaCashConversion=1.10d
    CCBaseRate=0.145d; CCBasicPlusNew=3370d; CCYears=9; CCBaseGrowth=0.025d
    CCHighRate=0.125d; CCHighGrowth=0.03d; CCLowRate=0.175d
}

# Load Refute's independent driver and valuation functions without its report.
$refuteText = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '05-refute-rebuild.ps1')
$reportStart = $refuteText.IndexOf('$probability = [decimal]$distress.Probability',[StringComparison]::Ordinal)
if ($reportStart -lt 0) { throw 'Refute report boundary missing.' }
$compareRoot = $PSScriptRoot
$refuteDefinitions = $refuteText.Substring(0,$reportStart).Replace('$PSScriptRoot','$compareRoot')
. ([scriptblock]::Create($refuteDefinitions))
if ((81d/9d) -ne 9d -or ((Factor 0.10d 2)*121d) -ne 100d) { throw 'Decimal checks failed.' }

$results=@{}
$goingProbability=0d
$refuteValue=0d
foreach ($id in $cases.Keys) {
    $results[$id] = ComputeCase $id $rate $debtShare $false $true $true $true
    $p = [decimal]$cases[$id].Probability
    $goingProbability += $p
    $refuteValue += $p*$results[$id].Value
}
$distressBase = DistressValue $rate
$refuteValue += [decimal]$distress.Probability*$distressBase.Value
if (($goingProbability+[decimal]$distress.Probability) -ne 1d) { throw 'Probability check failed.' }
Write-Output "Refute weighted price $(RoundValue $refuteValue 6)."

# Quarterly panels can differ from annual panels. Use the annual series as the
# anchor and the quarter figures only to time December.
$w=$street.DecemberDays/$street.Q4Days
$q428Revenue=$street.FY28Revenue-$street.Q128Revenue-$street.Q228Revenue-$street.Q328Revenue
$q428NI=$street.FY28NI-$street.Q128NI-$street.Q228NI-$street.Q328NI
$q428EBIT=$street.FY28EBIT-$street.Q128EBIT-$street.Q228EBIT-$street.Q328EBIT
$quarters27Revenue=$street.Q127Revenue+$street.Q227Revenue+$street.Q327Revenue+$street.Q427Revenue
$quarters27NI=$street.Q127NI+$street.Q227NI+$street.Q327NI+$street.Q427NI
$calendar = @(
    @{
        Revenue=$street.FY27Revenue+$w*($street.Q426Revenue-$street.Q427Revenue)
        NI=$street.FY27NI+$w*($street.Q426NI-$street.Q427NI)
        EBIT=$street.FY27EBIT+$w*($street.Q426EBIT-$street.Q427EBIT)
    }
    @{
        Revenue=$street.FY28Revenue+$w*($street.Q427Revenue-$q428Revenue)
        NI=$street.FY28NI+$w*($street.Q427NI-$q428NI)
        EBIT=$street.FY28EBIT+$w*($street.Q427EBIT-$q428EBIT)
    }
)
Write-Output "Q4 2028 derived timing residuals revenue=$q428Revenue NI=$q428NI EBIT=$q428EBIT. FY2027 sum of quarterly estimates revenue=$quarters27Revenue NI=$quarters27NI."
$p1QuarterRevenue=$quarters27Revenue+$w*($street.Q426Revenue-$street.Q427Revenue)
$p1QuarterNI=$quarters27NI+$w*($street.Q426NI-$street.Q427NI)
Write-Output "P1 using only quarterly panels: revenue $(RoundValue $p1QuarterRevenue 2), net income $(RoundValue $p1QuarterNI 2)."
for ($i=0; $i -lt 2; $i++) {
    $estimate=$calendar[$i]
    $b=$results.B.Rows[$i]
    $weightedSales=0d
    $weightedNI=0d
    foreach ($id in $cases.Keys) {
        $weightedSales += [decimal]$cases[$id].Probability*$results[$id].Rows[$i].Sales
        $weightedNI += [decimal]$cases[$id].Probability*$results[$id].Rows[$i].NI
    }
    $scale=($estimate.Revenue-$b.Sales)*($b.NI/$b.Sales)
    $netGap=$estimate.NI-$b.NI
    $residual=$netGap-$scale
    $netEbitSplice=$estimate.NI-$estimate.EBIT
    Write-Output "P$($i+1) | consensus $(RoundValue $estimate.Revenue 2) / $(RoundValue $estimate.NI 2) / $(RoundValue ($estimate.NI/$inputs.Shares)) | EBIT panel $(RoundValue $estimate.EBIT 2) and net-minus-EBIT $(RoundValue $netEbitSplice 2)"
    Write-Output "P$($i+1) | model contribution $(RoundValue $weightedSales 2) / $(RoundValue $weightedNI 2) / $(RoundValue ($weightedNI/$inputs.Shares)) | conditional $(RoundValue ($weightedSales/$goingProbability) 2) / $(RoundValue ($weightedNI/$goingProbability) 2) / $(RoundValue ($weightedNI/$goingProbability/$inputs.Shares))"
    Write-Output "P$($i+1) | B $(RoundValue $b.Sales 2) / $(RoundValue $b.NI 2) / $(RoundValue ($b.NI/$inputs.Shares)) | net gap $(RoundValue $netGap 2) | B margin $(RoundValue (100d*$b.NI/$b.Sales) 2)% | scale $(RoundValue $scale 2) | combined basis and margin $(RoundValue $residual 2)"
}

# Use the rebuilt cash flows. A new discount rate leaves the terminal return
# fixed. For a shorter forecast, roll the same model tax ledger to the new date.
function MeasureDiagnostic($method) {
    $weighted=0d
    foreach ($id in $cases.Keys) {
        $c=$cases[$id]
        $rows=$results[$id].Rows
        $last=$rows[$method.Horizon-1]
        [decimal]$g=$c.G
        if ($null -ne $method.Growth) { $g=$method.Growth }
        $growth=1d+$g
        $cashPV=0d
        $ledger=NewTaxLedger
        for ($i=0; $i -lt $method.Horizon; $i++) {
            $row=$rows[$i]
            $thisCash=$row.CashFlow
            if ($null -ne $method.Conversion) { $thisCash=$row.NI*$method.Conversion }
            $cashPV += $thisCash*(Factor $method.Rate ($i+1))
            $impairment=0d
            if ($i -eq 0) { $impairment=[decimal]$c.Impairment }
            $null=CashTax $ledger ($i+1) $row.EBIT ([decimal]$c.TechAmort[$i]) $row.State $impairment
        }
        $state=0d
        if ($id -eq 'C') {
            $state=TexasFreightTax $last.Sales $last.Gross $last.RD $last.SG $last.SBC $true
        } else {
            $state=$inputs.State*(Larger 0 $last.EBIT)
        }
        $priorNormalized = $last.EBIT-$state-$inputs.Federal*(Larger 0 ($last.EBIT-$state))
        $nextNormalized = $priorNormalized*$growth
        $terminalCash = $nextNormalized*(1d-$g/$rate)
        if ($method.CarryFinalInvestment) {
            $terminalCash=($priorNormalized-$last.Investment)*$growth
        }
        if ($null -ne $method.Conversion) { $terminalCash=$nextNormalized*$method.Conversion }
        $cashPV += $terminalCash/($method.Rate-$g)*(Factor $method.Rate $method.Horizon)
        if ($last.EBIT -gt 0) {
            $rollingGrowth=$growth
            for ($p=$method.Horizon+1; $p -le 200; $p++) {
                if ($p -gt 11) { $ledger.Credits=0d }
                if ($ledger.Nols+$ledger.Old+$ledger.Credits+$ledger.AltCredit -le 0.000001d) { break }
                $op=$last.EBIT*$rollingGrowth
                $taxState=$state*$rollingGrowth
                $tax=CashTax $ledger $p $op 0d $taxState 0d
                $normal=$taxState+$inputs.Federal*(Larger 0 ($op-$taxState))
                $cashPV += ($normal-$tax)*(Factor $method.Rate $p)
                $rollingGrowth *= $growth
            }
        }
        $equity=$cashPV+$excess
        if (!$method.Unfloored) { $equity=Larger 0 $equity }
        $weighted += [decimal]$c.Probability*$equity/$method.Shares
    }
    $d=DistressValue $method.DRate
    $distressed=$d.Distribution*(Factor $method.DRate $distress.DistributionYear)
    if (!$method.Unfloored) { $distressed=Larger 0 $distressed }
    $weighted += [decimal]$distress.Probability*$distressed/$method.Shares
    return $weighted
}
function Get-StartingMethod {
    @{Rate=$rate; DRate=$rate; Horizon=10; Growth=$null; Shares=$inputs.Shares; CarryFinalInvestment=$false; Unfloored=$false; Conversion=$null}
}
function Run-Bridge([string]$name,$steps) {
    $method=Get-StartingMethod
    $priorValue=$refuteValue
    foreach ($step in $steps) {
        $method[$step.Key]=$step.Setting
        $value=MeasureDiagnostic $method
        Write-Output "$name $($step.Label) | value $(RoundValue $value 6) | signed step $(RoundValue ($value-$priorValue) 6)"
        $priorValue=$value
    }
}

$startCheck=MeasureDiagnostic (Get-StartingMethod)
if ([math]::Abs([decimal]($startCheck-$refuteValue)) -gt 0.000001d) { throw "Bridge did not start at the Refute value: $startCheck." }
$swsGrowth=($outside.SWSTerminal*$outside.SWSRate-$outside.SWSFinalFCFE)/($outside.SWSTerminal+$outside.SWSFinalFCFE)
Write-Output "SWS implied growth from its own published Gordon cash-flow inputs: $(RoundValue (100d*$swsGrowth) 3)%."
Run-Bridge 'Simply Wall St' @(
    @{Key='Rate';Setting=$outside.SWSRate;Label='8.61 percent going-concern discount'}
    @{Key='Shares';Setting=$outside.SWSBasicShares;Label='basic shares'}
    @{Key='Growth';Setting=$swsGrowth;Label='implied terminal growth'}
    @{Key='CarryFinalInvestment';Setting=$true;Label='grow normalized final-year FCFE'}
)
Run-Bridge 'Alpha Spread' @(
    @{Key='Rate';Setting=$outside.AlphaRate;Label='9.39 percent going-concern discount'}
    @{Key='Growth';Setting=$outside.AlphaGrowth;Label='zero terminal growth'}
    @{Key='Conversion';Setting=$outside.AlphaCashConversion;Label='110 percent net-to-cash conversion'}
    @{Key='Horizon';Setting=$outside.AlphaYears;Label='mature extrapolation from year 5'}
    @{Key='Unfloored';Setting=$true;Label='unfloored presentation'}
)
Run-Bridge 'Capital and Conviction base' @(
    @{Key='Shares';Setting=$outside.CCBasicPlusNew;Label='reported post-raise denominator only'}
    @{Key='Horizon';Setting=$outside.CCYears;Label='year 9 terminal'}
    @{Key='Growth';Setting=$outside.CCBaseGrowth;Label='2.5 percent growth in all going concerns'}
    @{Key='Rate';Setting=$outside.CCBaseRate;Label='14.5 percent going-concern discount'}
)
Run-Bridge 'Capital and Conviction high' @(
    @{Key='Horizon';Setting=$outside.CCYears;Label='year 9 terminal'}
    @{Key='Growth';Setting=$outside.CCHighGrowth;Label='3 percent growth'}
    @{Key='Rate';Setting=$outside.CCHighRate;Label='12.5 percent going-concern discount'}
)
Run-Bridge 'Capital and Conviction distressed' @(
    @{Key='DRate';Setting=$outside.CCLowRate;Label='17.5 percent only on D recoveries'}
)
if ($debtShare -ne 0d -or $balance.FundedDebt -ne 0d) { throw 'FCFF equivalence requires zero debt and net borrowing.' }
Write-Output 'Morningstar generic FCFF basis at zero debt | signed step 0.000000.'
Run-Bridge 'Morningstar generic lower horizon bound' @(
    @{Key='Horizon';Setting=5;Label='five explicit years with Model continuation formula'}
)
