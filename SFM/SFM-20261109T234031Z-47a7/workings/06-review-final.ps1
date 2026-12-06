# SFM review-stage independent final checks
# All monetary amounts are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

# Load the outcome driver arrays, but rebuild schedules and values below using
# separate functions. Capture all prior report output.
$priorReport = . (Join-Path $PSScriptRoot '04-refute-recompute.ps1')

function Review-Rate([int]$period) {
    if ($period -le 3) { return [decimal]0.0525 }
    return [decimal]0.0550
}

# Filed inputs behind R1.
$reviewEquity = [decimal]1529.328
$reviewDebt = [decimal]3.509 + [decimal]129.577
$reviewFiledCash = [decimal]228.664
$reviewOperatingCash = [decimal]200.000
$reviewFiledExcess = $reviewFiledCash - $reviewOperatingCash
$reviewLeaseAsset = [decimal]1863.438
$reviewLeaseLiability = [decimal]192.553 + [decimal]1909.922
$reviewOldIc = $reviewEquity + $reviewDebt - $reviewFiledExcess
$reviewCorrectIc = $reviewOldIc + $reviewLeaseLiability - $reviewLeaseAsset
$reviewOldL = $reviewDebt / $reviewOldIc
$reviewL = $reviewDebt / $reviewCorrectIc

# Filed and run-rate inputs behind R2 and timing.
$reviewValuationDate = [datetime]'2026-11-09'
$reviewShares = [decimal]92.770635
$reviewStubDays = [decimal](($reviewValuationDate - [datetime]'2026-09-27').Days)
$reviewStubDa = [decimal]190.880 * $reviewStubDays / [decimal]365
$reviewStubCapex = [decimal]377.212 * $reviewStubDays / [decimal]365
$reviewStubNetInvestment = $reviewStubCapex - $reviewStubDa
$reviewQ3TaxRate = [decimal]37.945 / [decimal]151.366
$reviewQ3NiExCredit = [decimal]113.421 - [decimal]0.169 * ([decimal]1-$reviewQ3TaxRate)
$reviewStubNi = $reviewQ3NiExCredit * [decimal]4 * $reviewStubDays / [decimal]365
$reviewStubBorrow = $reviewL * $reviewStubNetInvestment
$reviewStubOwnerCash = $reviewStubNi + $reviewStubDa - $reviewStubCapex + $reviewStubBorrow
$reviewKnownBuyback = [decimal]30.000
$reviewExcessAtValuation = $reviewFiledExcess + $reviewStubOwnerCash - $reviewKnownBuyback

# Review finding V1: R2's Q3-annualized stub NI conflicts with the already
# recorded company Q4 13-week EPS guidance of $0.47-$0.51. The 43-day stub
# precedes the separately guided 53rd week. This is an assumption diagnostic,
# not an applied change; use constant run shares and pro-rate 43/91 days.
$reviewQ4EpsLow = [decimal]0.47
$reviewQ4EpsHigh = [decimal]0.51
$reviewGuidedStubNiLow = $reviewQ4EpsLow*$reviewShares*$reviewStubDays/[decimal]91
$reviewGuidedStubNiHigh = $reviewQ4EpsHigh*$reviewShares*$reviewStubDays/[decimal]91
$reviewGuidedOwnerCashLow = $reviewGuidedStubNiLow+$reviewStubDa-$reviewStubCapex+$reviewStubBorrow
$reviewGuidedOwnerCashHigh = $reviewGuidedStubNiHigh+$reviewStubDa-$reviewStubCapex+$reviewStubBorrow
$reviewV1LowEffect = ($reviewGuidedOwnerCashLow-$reviewStubOwnerCash)/$reviewShares
$reviewV1HighEffect = ($reviewGuidedOwnerCashHigh-$reviewStubOwnerCash)/$reviewShares
$reviewV1WeightedLow = [decimal]0.98*$reviewV1LowEffect
$reviewV1WeightedHigh = [decimal]0.98*$reviewV1HighEffect

# TTM inputs behind R3 and R4.
$reviewTtmWc = (-[decimal]14.591) + [decimal]39.365 - (-[decimal]23.242)
$reviewTtmNi = [decimal]523.670 + [decimal]406.340 - [decimal]433.845
$reviewTtmDa = [decimal]157.722 + [decimal]137.671 - [decimal]116.003
$reviewTtmCapex = [decimal]248.267 + [decimal]284.210 - [decimal]176.081
$reviewTtmBorrow = (-[decimal]1.017) + (-[decimal]0.598) - (-[decimal]0.793)
$reviewTtmOwnerCashPreLease = $reviewTtmNi + $reviewTtmDa - $reviewTtmCapex - $reviewTtmWc + $reviewTtmBorrow
$reviewLeaseTiming = ([decimal]146.599-[decimal]166.206) +
                     ([decimal]121.171-[decimal]102.885) -
                     ([decimal]107.866-[decimal]123.680)
$reviewTtmOwnerCashCashRent = $reviewTtmOwnerCashPreLease + $reviewLeaseTiming

# Filed return comparisons behind R5.
$reviewReturnAfterRent = [decimal]496.748/[decimal]1775.069
$reviewReturnLeaseAdjusted = [decimal]598.396/[decimal]3719.030
$reviewReturnMixed = [decimal]598.396/[decimal]1775.069

# Common DCF inputs.
$reviewR = [decimal]0.0488 + [decimal]0.0441
$reviewLatestNwc = ([decimal]31.539+[decimal]440.434+[decimal]35.229) -
                   ([decimal]224.740+[decimal]272.845+[decimal]65.501)
$reviewFy25Revenue = [decimal]8806.159
$reviewFy26Guided52 = $reviewFy25Revenue*([decimal]1+[decimal]0.043)
$reviewQ4Revenue = ($reviewFy26Guided52-[decimal]6959.703)+[decimal]190.000
$reviewP1StubRevenue = $reviewQ4Revenue*[decimal]55/[decimal]98
$reviewUnitContribution = [decimal]0.65

function New-ReviewSchedule($def, [decimal]$latestIc, [decimal]$borrowShare) {
    $openingIc = $latestIc + $reviewStubNetInvestment
    $debt = $reviewDebt + $borrowShare*$reviewStubNetInvestment
    $nwc = $reviewLatestNwc
    $longAssets = $openingIc-$reviewOperatingCash-$nwc
    $priorRevenue = $reviewFy26Guided52
    $factor = [decimal]1
    $rows = @()
    for ($p=1; $p -le 10; $p++) {
        $i=$p-1
        $factor *= ([decimal]1+$reviewR)
        if ($def.DefaultPeriod -gt 0 -and $p -gt $def.DefaultPeriod) {
            $rows += [pscustomobject]@{Period=$p; Revenue=[decimal]0; Ebit=[decimal]0; Da=[decimal]0; Capex=[decimal]0; Wc=[decimal]0; NetInvestment=[decimal]0; Borrow=[decimal]0; Ni=[decimal]0; OwnerCash=[decimal]0; PreFinCash=[decimal]0; Debt=$debt; Ic=($reviewOperatingCash+$nwc+$longAssets); Factor=$factor; BalanceError=[decimal]0}
            continue
        }
        if ($p -eq 1) {
            $runRate=$reviewFy26Guided52*([decimal]1+$def.P1Growth)
            $revenue=$reviewP1StubRevenue+$runRate*[decimal]310/[decimal]365
        } else {
            $comp=([decimal]1+$def.Txn[$i])*([decimal]1+$def.Ticket[$i])-[decimal]1
            $growth=([decimal]1+$comp)*([decimal]1+$reviewUnitContribution*$def.Unit[$i])-[decimal]1
            $revenue=$priorRevenue*([decimal]1+$growth)
        }
        $ebit=$revenue*$def.Ebit[$i]
        $da=$revenue*$def.DandA[$i]
        $interest=$debt*(Review-Rate $p)
        $pretax=$ebit-$interest
        $tax=if ($pretax -gt 0) {$pretax*[decimal]0.255} else {[decimal]0}
        $ni=$pretax-$tax
        $capex=$revenue*$def.Capex[$i]
        $wc=($revenue-$priorRevenue)*$def.Wc[$i]
        $netInvestment=$capex-$da+$wc
        $borrow=$borrowShare*$netInvestment
        $preFinCash=$ni+$da-$capex-$wc
        $ownerCash=$preFinCash+$borrow
        $nwc += $wc
        $longAssets += $capex-$da
        $ic=$reviewOperatingCash+$nwc+$longAssets
        $debt += $borrow
        $equity=$ic-$debt
        $balanceError=$ic-($equity+$debt)
        $rows += [pscustomobject]@{Period=$p; Revenue=$revenue; Ebit=$ebit; Da=$da; Capex=$capex; Wc=$wc; NetInvestment=$netInvestment; Borrow=$borrow; Ni=$ni; OwnerCash=$ownerCash; PreFinCash=$preFinCash; Debt=$debt; Ic=$ic; Factor=$factor; BalanceError=$balanceError}
        $priorRevenue=$revenue
    }
    return ,$rows
}

function Get-ReviewValue($def, $rows, [decimal]$borrowShare, [decimal]$excess) {
    if ($def.DefaultPeriod -gt 0) {
        return [pscustomobject]@{Explicit=[decimal]0; Terminal=[decimal]0; Unfloored=[decimal]0; PerShare=[decimal]0; TerminalCash=[decimal]0}
    }
    $explicit=[decimal]0
    foreach ($row in $rows) { $explicit += $row.OwnerCash/$row.Factor }
    $p10=$rows[9]
    $revenue11=$p10.Revenue*([decimal]1+$def.G)
    $ebit11=$revenue11*$def.Ebit[9]
    $da11=$revenue11*$def.DandA[9]
    $capex11=$revenue11*$def.Capex[9]
    $wc11=($revenue11-$p10.Revenue)*$def.Wc[9]
    $netInvestment11=$capex11-$da11+$wc11
    $borrow11=$borrowShare*$netInvestment11
    $interest11=$p10.Debt*(Review-Rate 11)
    $pretax11=$ebit11-$interest11
    $tax11=if ($pretax11 -gt 0) {$pretax11*[decimal]0.255} else {[decimal]0}
    $ni11=$pretax11-$tax11
    $ownerCash11=$ni11+$da11-$capex11-$wc11+$borrow11
    $terminal=$ownerCash11/($reviewR-$def.G)/$p10.Factor
    $unfloored=$explicit+$terminal+$excess
    $perShare=if ($unfloored -gt 0) {$unfloored/$reviewShares} else {[decimal]0}
    return [pscustomobject]@{Explicit=$explicit; Terminal=$terminal; Unfloored=$unfloored; PerShare=$perShare; TerminalCash=$ownerCash11}
}

$priorFinal=@{
    O1=[decimal]'105.11195444878148814606299185'
    O2=[decimal]'62.245147887285336293465538470'
    O3=[decimal]'21.327816859357663848317853974'
    O4=[decimal]0
}
$originalValues=@{O1=[decimal]105.255025; O2=[decimal]62.380284; O3=[decimal]21.333580; O4=[decimal]0}
$reviewResults=@()
$reviewWeighted=[decimal]0
$probabilitySum=[decimal]0
foreach ($def in $defs) {
    $oldRows=New-ReviewSchedule $def $reviewOldIc $reviewOldL
    $newRows=New-ReviewSchedule $def $reviewCorrectIc $reviewL
    $oldValue=Get-ReviewValue $def $oldRows $reviewOldL $reviewFiledExcess
    $r1Value=Get-ReviewValue $def $newRows $reviewL $reviewFiledExcess
    $finalValue=Get-ReviewValue $def $newRows $reviewL $reviewExcessAtValuation
    $probabilitySum += $def.Probability
    $reviewWeighted += $def.Probability*$finalValue.PerShare
    $maxBalanceError=[decimal]0
    foreach ($row in $newRows) {
        $abs=[decimal][math]::Abs([double]$row.BalanceError)
        if ($abs -gt $maxBalanceError) {$maxBalanceError=$abs}
    }
    $reviewResults += [pscustomobject]@{Def=$def; OldRows=$oldRows; Rows=$newRows; Old=$oldValue; R1=$r1Value; Final=$finalValue; MaxBalanceError=$maxBalanceError; Difference=$finalValue.PerShare-$priorFinal[$def.ID]}
}
if ([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001) { throw 'Probability sum failed' }
foreach ($result in $reviewResults) {
    if ([math]::Abs([double]$result.Difference) -gt 0.000000001) { throw "Outcome value mismatch $($result.Def.ID)" }
}

# Verify event-precedence partition across all Boolean states.
$partitionRows=@()
foreach ($failure in 0..1) {
    foreach ($retrench in 0..1) {
        foreach ($flywheel in 0..1) {
            $assigned=if ($failure -eq 1) {'O4'} elseif ($retrench -eq 1) {'O3'} elseif ($flywheel -eq 1) {'O1'} else {'O2'}
            $partitionRows += [pscustomobject]@{Failure=$failure; Retrench=$retrench; Flywheel=$flywheel; Assigned=$assigned}
        }
    }
}
if ($partitionRows.Count -ne 8 -or @($partitionRows | Where-Object {[string]::IsNullOrWhiteSpace($_.Assigned)}).Count -ne 0) { throw 'Partition coverage failed' }

# Final rounded table and JSON validation.
$descriptions=@{
    O1='Pricing stabilizes traffic and attributable engagement and supply-chain gains sustain high-return store growth.'
    O2='Pricing repairs traffic without a new customer moat, leaving store openings as the main growth driver at lower owner-cash margins.'
    O3='Traffic weakness spreads to store cohorts, forcing curtailed openings, closures or impairments while the company remains solvent.'
    O4='Persistent negative owner cash or a severe shock exhausts ordinary financing and leads to coercive restructuring, bankruptcy or liquidation.'
}
$finalObjects=@()
foreach ($result in $reviewResults) {
    $finalObjects += [ordered]@{
        id=$result.Def.ID
        name=$result.Def.Name
        description=$descriptions[$result.Def.ID]
        probability=[decimal]$result.Def.Probability
        fair_value=[decimal][math]::Round($result.Final.PerShare,2)
    }
}
$json=$finalObjects | ConvertTo-Json -Depth 4
$parsed=$json | ConvertFrom-Json
if ($parsed.Count -ne 4) { throw 'JSON row count failed' }
if (($parsed.id | Sort-Object -Unique).Count -ne 4) { throw 'JSON IDs are not unique' }
$jsonProbability=[decimal]0; $jsonWeighted=[decimal]0
foreach ($item in $parsed) {
    if ($item.probability -isnot [ValueType] -or $item.fair_value -isnot [ValueType]) { throw 'JSON numeric type failed' }
    $jsonProbability += [decimal]$item.probability
    $jsonWeighted += [decimal]$item.probability*[decimal]$item.fair_value
    $table=$finalObjects | Where-Object {$_.id -eq $item.id}
    if ($null -eq $table -or [decimal]$table.probability -ne [decimal]$item.probability -or [decimal]$table.fair_value -ne [decimal]$item.fair_value) { throw 'JSON/table mismatch' }
}
if ([math]::Abs([double]($jsonProbability-[decimal]1)) -gt 0.000000001) { throw 'JSON probability sum failed' }
$reviewWeightedRounded=[decimal][math]::Round($reviewWeighted,2)
$jsonWeightedRounded=[decimal][math]::Round($jsonWeighted,2)
if ($reviewWeightedRounded -ne $jsonWeightedRounded) { throw 'Rounded JSON weighted value mismatch' }

Write-Output "Decimal test: 2 + 3 = $known"
"R1: old IC {0:N3}; corrected IC {1:N3}; old L {2:N9}%; corrected L {3:N9}%" -f $reviewOldIc,$reviewCorrectIc,([decimal]100*$reviewOldL),([decimal]100*$reviewL)
"R2: stub days {0}; NI {1:N6}; D&A {2:N6}; capex {3:N6}; borrowing {4:N6}; owner cash {5:N6}; final excess {6:N6}; per solvent share {7:N9}" -f $reviewStubDays,$reviewStubNi,$reviewStubDa,$reviewStubCapex,$reviewStubBorrow,$reviewStubOwnerCash,$reviewExcessAtValuation,(($reviewExcessAtValuation-$reviewFiledExcess)/$reviewShares)
"V1 diagnostic: guided stub NI {0:N6} to {1:N6}; owner cash {2:N6} to {3:N6}; solvent effect {4:N9} to {5:N9}; weighted effect {6:N9} to {7:N9}" -f $reviewGuidedStubNiLow,$reviewGuidedStubNiHigh,$reviewGuidedOwnerCashLow,$reviewGuidedOwnerCashHigh,$reviewV1LowEffect,$reviewV1HighEffect,$reviewV1WeightedLow,$reviewV1WeightedHigh
"R3/R4: WC {0:N6}; pre-lease owner cash {1:N6}; lease timing {2:N6}; cash-rent owner cash {3:N6}" -f $reviewTtmWc,$reviewTtmOwnerCashPreLease,$reviewLeaseTiming,$reviewTtmOwnerCashCashRent
"R5: after-rent/ex-lease {0:N9}%; company lease-adjusted {1:N9}%; mixed {2:N9}%" -f ([decimal]100*$reviewReturnAfterRent),([decimal]100*$reviewReturnLeaseAdjusted),([decimal]100*$reviewReturnMixed)
Write-Output 'Independent outcome rebuild'
$reviewResults | ForEach-Object {
    [pscustomobject]@{
        ID=$_.Def.ID; Probability=$_.Def.Probability; P1Revenue=$_.Rows[0].Revenue; P10Factor=$_.Rows[9].Factor
        Explicit=$_.Final.Explicit; Terminal=$_.Final.Terminal; Excess=$reviewExcessAtValuation
        Old=$_.Old.PerShare; R1=$_.R1.PerShare; Final=$_.Final.PerShare; Prior=$priorFinal[$_.Def.ID]
        Difference=$_.Difference; MaxBalanceError=$_.MaxBalanceError
    }
} | Format-Table -AutoSize
"Probability sum {0:N12}; weighted unrounded {1:N12}; weighted rounded {2:N2}" -f $probabilitySum,$reviewWeighted,$reviewWeightedRounded
"Partition states {0}; unique assignments represented {1}" -f $partitionRows.Count,(($partitionRows.Assigned | Sort-Object -Unique).Count)
"JSON probability {0:N12}; JSON weighted {1:N4}; JSON weighted rounded {2:N2}" -f $jsonProbability,$jsonWeighted,$jsonWeightedRounded
Write-Output 'Validated JSON'
Write-Output $json
