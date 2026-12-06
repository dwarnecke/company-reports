$Known = [decimal]2 + [decimal]3
if ($Known -ne [decimal]5) { throw "Decimal arithmetic test failed" }

$Probabilities = @{ A=[decimal]0.25; B=[decimal]0.45; C=[decimal]0.18; D=[decimal]0.115; E=[decimal]0.005 }
$Before = @{ A=[decimal]506.9872037492949946960073652; B=[decimal]357.24567154556118113899469754; C=[decimal]296.51169323118210324723128722; D=[decimal]106.37436658150394603657137031; E=[decimal]0 }
$After = @{ A=[decimal]512.02895010110812501254736228; B=[decimal]360.45673590553466792204215504; C=[decimal]299.09187598335204184110949787; D=[decimal]106.96315272777997958212682725; E=[decimal]0 }
$Displayed = @{ A=[decimal]512.03; B=[decimal]360.46; C=[decimal]299.09; D=[decimal]106.96; E=[decimal]0 }

$ProbabilityTotal = [decimal]0
$BeforeWeighted = [decimal]0
$AfterWeighted = [decimal]0
$DisplayedWeighted = [decimal]0
foreach ($ID in @('A','B','C','D','E')) {
    $P = $Probabilities[$ID]
    $ProbabilityTotal = $ProbabilityTotal + $P
    $BeforeWeighted = $BeforeWeighted + $P * $Before[$ID]
    $AfterWeighted = $AfterWeighted + $P * $After[$ID]
    $DisplayedWeighted = $DisplayedWeighted + $P * $Displayed[$ID]
    Write-Output "OUTCOME|$ID|Probability=$P|Before=$($Before[$ID])|After=$($After[$ID])|Change=$($After[$ID]-$Before[$ID])|Displayed=$($Displayed[$ID])"
}

Write-Output "TEST|2+3=$Known"
Write-Output "RATE|Treasury=0.0498|ERP=0.0420|Hurdle=$([decimal]0.0498+[decimal]0.0420)|Low=$([decimal]0.0498+[decimal]0.0420-[decimal]0.01)|High=$([decimal]0.0498+[decimal]0.0420+[decimal]0.01)"
Write-Output "TOTAL|Probability=$ProbabilityTotal|BeforeWeighted=$BeforeWeighted|AfterWeighted=$AfterWeighted|DisplayedWeighted=$DisplayedWeighted|Change=$($AfterWeighted-$BeforeWeighted)"

# Unapplied assumption sensitivities retained from Refute. TerminalFull is the
# per-share effect of removing all terminal residual reinvestment; +/-25% is
# used as the uncertainty interval. P1RunRate replaces P1 D&A/capex with the
# reported Q3 annualized run rates while leaving the terminal unchanged.
$TerminalFull = @{ A=[decimal]37.637896559903162519552788963; B=[decimal]18.985988271733073069817883745; C=[decimal]12.736940598360541870599238554; D=[decimal]4.3338815809417491694989259135; E=[decimal]0 }
$P1RunRate = @{ A=[decimal]-0.1504203095997818529460029164; B=[decimal]-0.1868502283309790204563629977; C=[decimal]-0.1598215789497682187551280986; D=[decimal]-0.1584113885472702638837593213; E=[decimal]0 }
$TerminalWeighted = [decimal]0
$P1Weighted = [decimal]0
foreach ($ID in @('A','B','C','D','E')) {
    $TerminalWeighted = $TerminalWeighted + $Probabilities[$ID] * $TerminalFull[$ID]
    $P1Weighted = $P1Weighted + $Probabilities[$ID] * $P1RunRate[$ID]
}
Write-Output "LEFT_AS_IS|TerminalResidual25Down=$(-[decimal]0.25*$TerminalWeighted)|TerminalResidual25Up=$([decimal]0.25*$TerminalWeighted)|P1RunRate=$P1Weighted"
