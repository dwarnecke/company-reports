$ErrorActionPreference = 'Stop'
[decimal]$MonthsPerYear = 12
[decimal]$MillionsPerBillion = 1000
$Outcomes = @(
    # Membership is for recorded music. The other three revenues are USD billions.
    @{ Id='A'; Probability=[decimal]0.50; P5=@(155,2.05,1.95,0.55,0.50); P10=@(180,2.30,2.20,0.62,0.34); PaidMarket=290; Reach=420; ReachMarket=850 }
    @{ Id='B'; Probability=[decimal]0.20; P5=@(165,2.18,2.45,0.68,0.50); P10=@(210,2.57,3.65,0.95,0.34); PaidMarket=320; Reach=470; ReachMarket=850 }
    @{ Id='C'; Probability=[decimal]0.25; P5=@(107,1.65,1.16,0.42,0.37); P10=@(85,1.60,0.96,0.40,0.22); PaidMarket=260; Reach=280; ReachMarket=850 }
    @{ Id='D'; Probability=[decimal]0.04 }
    @{ Id='E'; Probability=[decimal]0.01 }
)
function Get-Revenue($Inputs) {
    $paidMillions, $monthlyPrice, $marketing, $audio, $social = $Inputs
    $musicMembership = [decimal]$paidMillions * [decimal]$monthlyPrice * $MonthsPerYear / $MillionsPerBillion
    $musicMembership + [decimal]$marketing + [decimal]$audio + [decimal]$social
}
if ((Get-Revenue @(100,2,0,0,0)) -ne [decimal]2.4) { throw 'Decimal revenue check failed.' }
[decimal]$totalProbability = 0
foreach ($outcome in $Outcomes) {
    $totalProbability += $outcome.Probability
    if ($outcome.ContainsKey('P10')) {
        '{0}: probability {1:F2}, P5 USD bn {2:F4}, P10 USD bn {3:F4}, paid share {4:P1}, broad reach share {5:P1}' -f $outcome.Id,$outcome.Probability,(Get-Revenue $outcome.P5),(Get-Revenue $outcome.P10),([decimal]$outcome.P10[0] / [decimal]$outcome.PaidMarket),([decimal]$outcome.Reach / [decimal]$outcome.ReachMarket)
    } else {
        '{0}: probability {1:F2}, recovery case' -f $outcome.Id,$outcome.Probability
    }
}
if ($totalProbability -ne 1) { throw 'Probabilities must sum to one.' }
'Total probability: {0:F2}' -f $totalProbability
