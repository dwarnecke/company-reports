$ErrorActionPreference = 'Stop'

# Filing inputs, USD billions. For 2023, each quarter is on the basis in
# the 3Q24 supplement. The 2024 and 2025 pairs use their own 4Q supplements.
$q3MarketsHistory = [decimal[]]@(6.617,7.152,8.944)
$q4MarketsHistory = [decimal[]]@(5.847,7.049,8.239)
$q3MarketsLatest = [decimal]10.320
$paymentsMigrationProbability = [decimal]0.05

# New outcome adjustments to A, fiscal or November-ended periods 2 through 10.
$paymentsMigration = @{
    Name='Wholesale Payments Migration'; G=[decimal]0.0275; R=[decimal]0.105; KeepBaseCredit=$true
    Growth=@{
        WholesaleNii=[decimal[]]@(-.005,-.010,-.018,-.024,-.022,-.016,-.012,-.006,-.003)
        WholesaleFees=[decimal[]]@(-.004,-.009,-.015,-.021,-.020,-.015,-.010,-.006,-.003)
    }
    Costs=@{Cib=[decimal[]]@(.004,.008,.014,.023,.027,.027,.025,.023,.022)}
    Balance=@{
        DepositGrowth=[decimal[]]@(-.001,-.003,-.005,-.007,-.007,-.006,-.004,-.003,-.002)
        RwaGrowth=[decimal[]]@(0,-.001,-.002,-.003,-.003,-.002,-.002,-.001,-.001)
        Capex=[decimal[]]@(.001,.002,.003,.003,.002,.001,0,0,0)
    }
}

# Reuse the independently checked stage-04 forecast and R1 opening bridge.
. (Join-Path $PSScriptRoot '04-refute-independent-valuation.ps1') | Out-Null
$refuteBridge = $newBridge
$refuteWeighted = $correctedWeighted
$stage04FiscalSchedule = (Get-Item -LiteralPath 'Function:Fiscal-Schedule').ScriptBlock

function Fiscal-Schedule($Scenario,[decimal]$FullYearInterest) {
    $fiscal = @(& $stage04FiscalSchedule $Scenario $FullYearInterest)
    if ($Scenario.KeepBaseCredit) {
        # Payment balances and transaction fees migrate in G. A's lending
        # and funded-loan growth still apply, so retain its total credit costs.
        $baseCredit = @(& $stage04FiscalSchedule $cases.A $FullYearInterest)
        for ($index=0; $index -lt $fiscal.Count; $index++) {
            $fiscal[$index].Credit = $baseCredit[$index].Credit
        }
    }
    $fiscal
}

function Weight-CaseValues($Valuations,$Weights) {
    $weightedValue = $Weights.F * $recovery / $shares
    foreach ($caseId in $Valuations.Keys) { $weightedValue += $Weights[$caseId] * $Valuations[$caseId].Value }
    $weightedValue
}

function Build-CaseValues($ScenarioInputs,$BridgeInput,[switch]$IncludeSensitivities) {
    $results = [ordered]@{}
    foreach ($caseId in $ScenarioInputs.Keys) {
        $specification = $ScenarioInputs[$caseId]
        $normal = @(Rebuild $caseId $specification 'Base' $null $BridgeInput)
        $normalValue = Value-Cash $caseId $normal $specification $r $true
        $results[$caseId] = [pscustomobject]@{Value=$normalValue.Value; Dcf=$normalValue; Rows=$normal
            Minus=$null; Plus=$null; Without=$null; Held=$null}
        if ($IncludeSensitivities) {
            $norollover = @(Rebuild $caseId $specification 'NoDebt' $normal $BridgeInput)
            $frozen = @(Rebuild $caseId $specification 'Hold' $normal $BridgeInput)
            $results[$caseId].Minus = (Value-Cash $caseId $normal $specification ($r-$bp100) $true).Value
            $results[$caseId].Plus = (Value-Cash $caseId $normal $specification ($r+$bp100) $true).Value
            $results[$caseId].Without = (Value-Cash $caseId $norollover $specification $r $false).Value
            $results[$caseId].Held = (Value-Cash $caseId $frozen $specification $r $true).Value
        }
    }
    $results
}

$originalValuations = Build-CaseValues $cases $refuteBridge
Check-Equal (Weight-CaseValues $originalValuations $probability) $refuteWeighted 'R1 audited weighted result'

$seasonRatios = for ($index = 0; $index -lt $q3MarketsHistory.Count; $index++) {
    $q4MarketsHistory[$index] / $q3MarketsHistory[$index]
}
$seasonMedian = ($seasonRatios | Sort-Object)[1]
$oldMarket = $quarter4[5]
$quarter4[5] = $q3MarketsLatest * $seasonMedian
$marketDelta = $quarter4[5] - $oldMarket
$newGaapQ4 = $gaapQ4 + $marketDelta
$stage05Bridge = @{
    Retained=$refuteBridge.Retained + $marketDelta * ([decimal]1-$q4Tax) * [decimal]2 /
        [decimal]3 * ([decimal]1-$participant)
    Paid=$refuteBridge.Paid
    Payable=$refuteBridge.Payable
}
$seasonalValues = Build-CaseValues $cases $stage05Bridge -IncludeSensitivities
$seasonalWeighted = Weight-CaseValues $seasonalValues $probability
'C1 seasonal ratios {0:P4}/{1:P4}/{2:P4} | median {3:P4} | Q4 Markets {4:F9} -> {5:F9} | Q4 GAAP net revenue {6:F9}' -f $seasonRatios[0],$seasonRatios[1],$seasonRatios[2],$seasonMedian,$oldMarket,$quarter4[5],$newGaapQ4
'C1 revised opening common {0:F9} | weighted {1:F8} | effect {2:F8}' -f ($common+$stage05Bridge.Retained),$seasonalWeighted,($seasonalWeighted-$refuteWeighted)

$cases.Add('G',$paymentsMigration)
$probability.A -= $paymentsMigrationProbability
$probability.Add('G',$paymentsMigrationProbability)
Check-Equal (Sum-Decimal $probability.Values) 1 'Revised probability total'
$onlyG = [ordered]@{G=$paymentsMigration}
$gValue = Build-CaseValues $onlyG $stage05Bridge -IncludeSensitivities
$finalValues = $seasonalValues
$finalValues.Add('G',$gValue.G)
$finalWeighted = Weight-CaseValues $finalValues $probability
Check-Equal ($finalWeighted-$seasonalWeighted) ($paymentsMigrationProbability*($gValue.G.Value-$seasonalValues.A.Value)) 'New outcome signed impact'
'C2 new probability {0:F2} | weighted {1:F8} | effect {2:F8}' -f $paymentsMigrationProbability,$finalWeighted,($finalWeighted-$seasonalWeighted)
'ID | Probability | Refute value | Compare value | Minus 100 bp | Plus 100 bp | Without new borrowing | Held ratios'
foreach ($caseId in $finalValues.Keys) {
    $result = $finalValues[$caseId]
    $before = 'N/A'
    if ($originalValuations.Contains($caseId)) { $before = '{0:F6}' -f $originalValuations[$caseId].Value }
    '{0} | {1:F2} | {2} | {3:F6} | {4:F6} | {5:F6} | {6:F6} | {7:F6}' -f $caseId,$probability[$caseId],$before,$result.Value,$result.Minus,$result.Plus,$result.Without,$result.Held
}
'G period | GAAP revenue | Operating margin | Common income | RWA | CET1 % | Net investment | New debt | OCF'
foreach ($line in $finalValues.G.Rows) {
    '{0} | {1:F6} | {2:P4} | {3:F6} | {4:F6} | {5:P4} | {6:F6} | {7:F6} | {8:F6}' -f $line.Period,($line.Rev-$line.Interest),$line.Margin,$line.Earnings,$line.Rwa,$line.Cet1,$line.Investment,$line.Borrow,$line.Cash
}
'G terminal | NOPAT {0:F6} | net investment {1:F6} | owner cash {2:F6} | terminal value {3:F6} | PV1-10 {4:F6} | PV of terminal {5:F6}' -f $gValue.G.Dcf.P11NOPAT,$gValue.G.Dcf.P11Reinvest,$gValue.G.Dcf.P11Cash,$gValue.G.Dcf.Terminal,$gValue.G.Dcf.PV,$gValue.G.Dcf.PVTerminal
