$ErrorActionPreference='Stop'

# Altamira November 25, 2026 CDNS published card and its Sources and Method.
$reportedFcf=1.76d
$firstStageGrowth=0.146d
$firstStageYears=5
$horizon=10
$terminalGrowth=0.025d
$nativeRate=0.09d
$comparisonRate=0.0508d+0.0462d
$nativeShareProxy=55.10d/200.81d*1000d
$comparisonShares=275.909d
$nativeNetDebt=-0.50d
$septemberCashOnlyNetDebt=2.650d-1.452020d

if(110d/1.1d -ne 100d -or 121d/(1.1d*1.1d) -ne 100d){throw 'Known check failed'}
function Forward-Dcf([decimal]$Rate,[decimal]$Shares,[decimal]$NetDebt){
    $cash=$reportedFcf
    $factor=1d
    $pv=0d
    for($i=1;$i -le $horizon;$i++){
        $fade=[math]::Max(0d,([decimal]$i-$firstStageYears)/($horizon-$firstStageYears))
        $currentGrowth=$firstStageGrowth+($terminalGrowth-$firstStageGrowth)*$fade
        $cash*=1d+$currentGrowth
        $factor*=1d+$Rate
        $pv+=$cash/$factor
    }
    $terminal=$cash*(1d+$terminalGrowth)/($Rate-$terminalGrowth)/$factor
    ($pv+$terminal-$NetDebt)*1000d/$Shares
}
'Approximate native published framework: ${0:F2}, inferred share count {1:F3} million.' -f (Forward-Dcf $nativeRate $nativeShareProxy $nativeNetDebt),$nativeShareProxy
'Same cash path at 9.70% and 275.909m shares: ${0:F2}.' -f (Forward-Dcf $comparisonRate $comparisonShares $nativeNetDebt)
'Same with September cash-only net debt of ${0:F3}bn: ${1:F2}.' -f $septemberCashOnlyNetDebt,(Forward-Dcf $comparisonRate $comparisonShares $septemberCashOnlyNetDebt)
