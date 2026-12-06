$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# AMD Compare-stage diagnostics. USD millions except EPS and per-share values.
# Import the independently rebuilt, Refute-corrected schedules and constants.
$importOutput = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')
$importOutput = $null

# Filed November 3 Q3 earnings slides estimate 1,668m Q4 diluted weighted-average
# shares, including expected Taalas and World Labs acquisition shares. This is
# stronger valuation-date evidence than Research's 1,665.087251m constructed count.
$CompareShares = [decimal]'1668'

function C-Pow([decimal]$Base, [int]$Exponent) {
    $result = [decimal]1
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $result *= $Base } }
    return $result
}

function C-Round([decimal]$Value, [int]$Digits = 2) {
    return [math]::Round([double]$Value, $Digits)
}

if ((C-Pow ([decimal]'1.1') 2) -ne [decimal]'1.21') { throw 'Decimal power test failed' }
"KNOWN TEST|1.1^2|$(C-Pow ([decimal]'1.1') 2)"

# QDD Research fiscal consensus as of November 9, 2026. EPS is adjusted/normalized.
# Fiscal 2026 actual through Q3 comes from AMD; adjusted EPS is 1.37 + 1.66 + 2.09.
$consensus = [ordered]@{
    FY2026Revenue = [decimal]'52147'
    FY2027Revenue = [decimal]'96103'
    FY2028Revenue = [decimal]'136759'
    FY2026EPS = [decimal]'8.06'
    FY2027EPS = [decimal]'17.78'
    FY2028EPS = [decimal]'26.53'
    NineMonth2026Revenue = [decimal]'35166'
    NineMonth2026AdjustedEPS = [decimal]'5.12'
}

# Exact calendar rebase to this run's periods. Fiscal calendars are 91-day Q4 2026,
# 364-day FY2027 and 371-day FY2028. P1 contains 46/91 of Q4 2026 and
# 319/364 of FY2027; P2 contains 45/364 of FY2027 and 321/371 of FY2028.
$p1Q426Fraction = [decimal]46 / [decimal]91
$p1FY27Fraction = [decimal]319 / [decimal]364
$p2FY27Fraction = [decimal]45 / [decimal]364
$p2FY28Fraction = [decimal]321 / [decimal]371

$q42026Revenue = $consensus.FY2026Revenue - $consensus.NineMonth2026Revenue
$q42026AdjustedEPS = $consensus.FY2026EPS - $consensus.NineMonth2026AdjustedEPS
$consensusP1Revenue = $q42026Revenue*$p1Q426Fraction + $consensus.FY2027Revenue*$p1FY27Fraction
$consensusP2Revenue = $consensus.FY2027Revenue*$p2FY27Fraction + $consensus.FY2028Revenue*$p2FY28Fraction
$consensusP1EPS = $q42026AdjustedEPS*$p1Q426Fraction + $consensus.FY2027EPS*$p1FY27Fraction
$consensusP2EPS = $consensus.FY2027EPS*$p2FY27Fraction + $consensus.FY2028EPS*$p2FY28Fraction
$consensusP1NetIncome = $consensusP1EPS*$CompareShares
$consensusP2NetIncome = $consensusP2EPS*$CompareShares

function C-WeightedModelPeriod([int]$Index) {
    $revenue=[decimal]0; $netIncome=[decimal]0
    foreach($result in $RefuteResults) {
        $revenue += $result.Probability*$result.Model.Rows[$Index].Revenue
        $netIncome += $result.Probability*$result.Model.Rows[$Index].NetIncome
    }
    return [pscustomobject]@{Revenue=$revenue;NetIncome=$netIncome;EPS=$netIncome/$CompareShares}
}

$weightedP1 = C-WeightedModelPeriod 0
$weightedP2 = C-WeightedModelPeriod 1
$o2Result = $RefuteResults | Where-Object ID -eq 'O2'
$o2P1 = $o2Result.Model.Rows[0]
$o2P2 = $o2Result.Model.Rows[1]

"CONSENSUS REBASE|P1 Q4-26 fraction=$p1Q426Fraction|FY27 fraction=$p1FY27Fraction"
"CONSENSUS REBASE|P2 FY27 fraction=$p2FY27Fraction|FY28 fraction=$p2FY28Fraction"
"CONSENSUS|P1|Revenue=$(C-Round $consensusP1Revenue 1)|NetIncome=$(C-Round $consensusP1NetIncome 1)|EPS=$(C-Round $consensusP1EPS 3)"
"CONSENSUS|P2|Revenue=$(C-Round $consensusP2Revenue 1)|NetIncome=$(C-Round $consensusP2NetIncome 1)|EPS=$(C-Round $consensusP2EPS 3)"
"MODEL WEIGHTED|P1|Revenue=$(C-Round $weightedP1.Revenue 1)|NetIncome=$(C-Round $weightedP1.NetIncome 1)|EPS=$(C-Round $weightedP1.EPS 3)"
"MODEL WEIGHTED|P2|Revenue=$(C-Round $weightedP2.Revenue 1)|NetIncome=$(C-Round $weightedP2.NetIncome 1)|EPS=$(C-Round $weightedP2.EPS 3)"
"MODEL O2|P1|Revenue=$(C-Round $o2P1.Revenue 1)|NetIncome=$(C-Round $o2P1.NetIncome 1)|EPS=$(C-Round ($o2P1.NetIncome/$CompareShares) 3)"
"MODEL O2|P2|Revenue=$(C-Round $o2P2.Revenue 1)|NetIncome=$(C-Round $o2P2.NetIncome 1)|EPS=$(C-Round ($o2P2.NetIncome/$CompareShares) 3)"

# Split the adjusted-consensus versus O2 GAAP net-income gap. The identifiable
# basis items are modeled SBC and the filed acquired-intangible amortization
# schedule, tax-effected at O2's forecast rate. The residual includes all other
# definition differences and operating-margin disagreement.
$amortizationP1 = ([decimal]'2153'-[decimal]'1629')*$p1Q426Fraction + [decimal]'2036'*$p1FY27Fraction
$amortizationP2 = [decimal]'2036'*$p2FY27Fraction + [decimal]'1923'*$p2FY28Fraction
$o2SBCP1 = $o2P1.Revenue*$o2Result.Model.Outcome.SBCRatio[0]
$o2SBCP2 = $o2P2.Revenue*$o2Result.Model.Outcome.SBCRatio[1]
$basisP1 = ($o2SBCP1+$amortizationP1)*([decimal]1-$o2Result.Model.Outcome.TaxRate[0])
$basisP2 = ($o2SBCP2+$amortizationP2)*([decimal]1-$o2Result.Model.Outcome.TaxRate[1])
$gapP1 = $consensusP1NetIncome-$o2P1.NetIncome
$gapP2 = $consensusP2NetIncome-$o2P2.NetIncome
$scaleP1 = ($consensusP1Revenue-$o2P1.Revenue)*($o2P1.NetIncome/$o2P1.Revenue)
$scaleP2 = ($consensusP2Revenue-$o2P2.Revenue)*($o2P2.NetIncome/$o2P2.Revenue)
$marginP1 = $gapP1-$basisP1-$scaleP1
$marginP2 = $gapP2-$basisP2-$scaleP2

"GAP|P1|Total=$(C-Round $gapP1 1)|Basis=$(C-Round $basisP1 1)|Scale=$(C-Round $scaleP1 1)|MarginResidual=$(C-Round $marginP1 1)|Check=$(C-Round ($basisP1+$scaleP1+$marginP1) 1)|SBC=$(C-Round $o2SBCP1 1)|Amort=$(C-Round $amortizationP1 1)"
"GAP|P2|Total=$(C-Round $gapP2 1)|Basis=$(C-Round $basisP2 1)|Scale=$(C-Round $scaleP2 1)|MarginResidual=$(C-Round $marginP2 1)|Check=$(C-Round ($basisP2+$scaleP2+$marginP2) 1)|SBC=$(C-Round $o2SBCP2 1)|Amort=$(C-Round $amortizationP2 1)"

function C-Value([object]$Result, [decimal]$Rate, [decimal]$TerminalCash, [decimal]$Growth, [int]$Horizon = 10, [decimal]$ShareCount = $Shares) {
    $pv=[decimal]0
    for($i=0; $i -lt $Horizon; $i++) {
        $pv += $Result.Model.Rows[$i].OwnerCash/(C-Pow ([decimal]1+$Rate) ($i+1))
    }
    if ($Result.Model.Terminal -ne $null -and $TerminalCash -ne 0) {
        $pv += ($TerminalCash/($Rate-$Growth))/(C-Pow ([decimal]1+$Rate) $Horizon)
    }
    $unfloored=$pv+$ExcessAssets+$StubOwnerCash
    $equity=if($unfloored -gt 0){$unfloored}else{[decimal]0}
    return $equity/$ShareCount
}

function C-TerminalAtRow([object]$Result, [int]$Index, [decimal]$Growth, [decimal]$TerminalRONICCap) {
    if ($Result.Model.Terminal -eq $null) { return [decimal]0 }
    $row=$Result.Model.Rows[$Index]
    $outcome=$Result.Model.Outcome
    $revenue=$row.Revenue*([decimal]1+$Growth)
    $operatingIncome=$revenue*($row.OperatingIncome/$row.Revenue)
    $tax=$outcome.TaxRate[$Index]
    $nopat=$operatingIncome*([decimal]1-$tax)
    $interest=$row.Debt*$outcome.DebtRate[$Index]
    $netIncome=($operatingIncome-$interest)*([decimal]1-$tax)
    $originalNetInvestment=$Growth*$row.InvestedCapital
    $originalRONIC=if($originalNetInvestment -ne 0){$Growth*$nopat/$originalNetInvestment}else{[decimal]0}
    $netInvestment=if($originalRONIC -gt $TerminalRONICCap){$nopat*$Growth/$TerminalRONICCap}else{$originalNetInvestment}
    return $netIncome-(([decimal]1-$Leverage)*$netInvestment)
}

function C-WeightedBridge([scriptblock]$ValueExpression) {
    $weighted=[decimal]0
    foreach($result in $RefuteResults) { $weighted += $result.Probability*(& $ValueExpression $result) }
    return $weighted
}

$comparePerShare=@()
$baseWeighted=[decimal]0
foreach($result in $RefuteResults) {
    $newValue=($result.Corrected.PerShare*$Shares)/$CompareShares
    $comparePerShare += [pscustomobject]@{ID=$result.ID;Before=$result.Corrected.PerShare;After=$newValue;Effect=$newValue-$result.Corrected.PerShare;Probability=$result.Probability}
    $baseWeighted += $result.Probability*$newValue
    "SHARE CORRECTION|$($result.ID)|Before=$(C-Round $result.Corrected.PerShare 4)|After=$(C-Round $newValue 4)|Effect=$(C-Round ($newValue-$result.Corrected.PerShare) 4)"
}
"SHARE CORRECTION|W|Before=$(C-Round $RefuteWeightedCorrected 4)|After=$(C-Round $baseWeighted 4)|Effect=$(C-Round ($baseWeighted-$RefuteWeightedCorrected) 4)"

# Morningstar current note gives a fair value but not its current schedules. The
# latest detailed report available (October 2025) used 9.0% cost of equity/WACC
# and terminal marginal RONIC equal to WACC. Change those conventions separately.
$morningstarRate=[decimal]'0.09'
$morningstarRateOnly=C-WeightedBridge {
    param($result)
    $cash=if($result.Model.Terminal -eq $null){[decimal]0}else{$result.CapOnly.TerminalCash}
    $g=if($result.Model.Terminal -eq $null){[decimal]0}else{$result.Model.Terminal.Growth}
    C-Value $result $morningstarRate $cash $g 10 $CompareShares
}
$morningstarRONICOnly=C-WeightedBridge {
    param($result)
    if($result.Model.Terminal -eq $null){return (C-Value $result $Hurdle 0 0 10 $CompareShares)}
    $term=$result.Model.Terminal
    $netInvestment=$term.NOPAT*$term.Growth/$morningstarRate
    $cash=$term.NetIncome-(([decimal]1-$Leverage)*$netInvestment)
    C-Value $result $Hurdle $cash $term.Growth 10 $CompareShares
}

# WestPeak's January 2026 student report used 12.3% WACC, 3% perpetual growth,
# a five-year explicit forecast, and 1,628m shares. These are diagnostics only.
$westPeakRate=[decimal]'0.123'
$westPeakRateOnly=C-WeightedBridge {
    param($result)
    $cash=if($result.Model.Terminal -eq $null){[decimal]0}else{$result.CapOnly.TerminalCash}
    $g=if($result.Model.Terminal -eq $null){[decimal]0}else{$result.Model.Terminal.Growth}
    C-Value $result $westPeakRate $cash $g 10 $CompareShares
}
$westPeakGrowthOnly=C-WeightedBridge {
    param($result)
    if($result.Model.Terminal -eq $null){return (C-Value $result $Hurdle 0 0 10 $CompareShares)}
    $g=[decimal]'0.03'
    $cash=C-TerminalAtRow $result 9 $g $Hurdle
    C-Value $result $Hurdle $cash $g 10 $CompareShares
}
$westPeakHorizonOnly=C-WeightedBridge {
    param($result)
    if($result.Model.Terminal -eq $null){return (C-Value $result $Hurdle 0 0 5 $CompareShares)}
    $g=$result.Model.Terminal.Growth
    $cash=C-TerminalAtRow $result 4 $g $Hurdle
    C-Value $result $Hurdle $cash $g 5 $CompareShares
}
$westPeakSharesOnly=C-WeightedBridge {
    param($result)
    $cash=if($result.Model.Terminal -eq $null){[decimal]0}else{$result.CapOnly.TerminalCash}
    $g=if($result.Model.Terminal -eq $null){[decimal]0}else{$result.Model.Terminal.Growth}
    C-Value $result $Hurdle $cash $g 10 ([decimal]'1628')
}

"BRIDGE|Base corrected weighted|$(C-Round $baseWeighted 4)"
"BRIDGE|Morningstar rate 9.39% to 9.0% only|Value=$(C-Round $morningstarRateOnly 4)|Effect=$(C-Round ($morningstarRateOnly-$baseWeighted) 4)"
"BRIDGE|Morningstar terminal RONIC convention to 9.0% only|Value=$(C-Round $morningstarRONICOnly 4)|Effect=$(C-Round ($morningstarRONICOnly-$baseWeighted) 4)"
"BRIDGE|WestPeak rate 9.39% to 12.3% only|Value=$(C-Round $westPeakRateOnly 4)|Effect=$(C-Round ($westPeakRateOnly-$baseWeighted) 4)"
"BRIDGE|WestPeak terminal growth to 3.0% only|Value=$(C-Round $westPeakGrowthOnly 4)|Effect=$(C-Round ($westPeakGrowthOnly-$baseWeighted) 4)"
"BRIDGE|WestPeak explicit horizon 10 to 5 years only|Value=$(C-Round $westPeakHorizonOnly 4)|Effect=$(C-Round ($westPeakHorizonOnly-$baseWeighted) 4)"
"BRIDGE|WestPeak shares 1668m to 1628m only|Value=$(C-Round $westPeakSharesOnly 4)|Effect=$(C-Round ($westPeakSharesOnly-$baseWeighted) 4)"

# Expose results for exact reuse.
$CompareResults=[pscustomobject]@{
    ConsensusP1=[pscustomobject]@{Revenue=$consensusP1Revenue;NetIncome=$consensusP1NetIncome;EPS=$consensusP1EPS}
    ConsensusP2=[pscustomobject]@{Revenue=$consensusP2Revenue;NetIncome=$consensusP2NetIncome;EPS=$consensusP2EPS}
    WeightedP1=$weightedP1;WeightedP2=$weightedP2
    O2P1=[pscustomobject]@{Revenue=$o2P1.Revenue;NetIncome=$o2P1.NetIncome;EPS=$o2P1.NetIncome/$CompareShares}
    O2P2=[pscustomobject]@{Revenue=$o2P2.Revenue;NetIncome=$o2P2.NetIncome;EPS=$o2P2.NetIncome/$CompareShares}
    GapP1=[pscustomobject]@{Total=$gapP1;Basis=$basisP1;Scale=$scaleP1;Margin=$marginP1;SBC=$o2SBCP1;Amortization=$amortizationP1}
    GapP2=[pscustomobject]@{Total=$gapP2;Basis=$basisP2;Scale=$scaleP2;Margin=$marginP2;SBC=$o2SBCP2;Amortization=$amortizationP2}
    MorningstarRate=$morningstarRateOnly;MorningstarRONIC=$morningstarRONICOnly
    WestPeakRate=$westPeakRateOnly;WestPeakGrowth=$westPeakGrowthOnly;WestPeakHorizon=$westPeakHorizonOnly;WestPeakShares=$westPeakSharesOnly
    ShareCorrection=$comparePerShare;CorrectedWeighted=$baseWeighted
}
