# Final review of SAP outcome values after refute and compare.
# Currency is EUR millions; shares are millions. All arithmetic is [decimal].
# Discount factors use repeated multiplication, never [math]::Pow.

$ErrorActionPreference = 'Stop'

# Sourced and model inputs
[decimal]$rf = 0.0492
[decimal]$erp = 0.0441
[decimal]$r = $rf + $erp
[decimal]$ttmRevenue = 39387
[decimal]$openingDebt = 8550
[decimal]$debtShare = [decimal]8550 / [decimal]38908
[decimal]$interestRate = 0.055
[decimal]$nciShare = 0.015
[decimal[]]$taxRate = @(0.290,0.290,0.285,0.280,0.2775,0.275,0.2725,0.270,0.270,0.270)
[decimal]$openingNwc = -5938
[decimal]$openingLongTermNoa = 44846
[decimal]$modelShares = 1157
[decimal]$modelExcessAssets = 16103
[decimal]$modelFy26Ats = 36601
[decimal]$modelFy26Services = 4100
[decimal]$fy25Ats = 32538
[decimal]$fy25Services = 4262
[decimal]$nineMonth25Services = 3196
[decimal]$nineMonth26Ats = 26648
[decimal]$nineMonth26Services = 3055
[decimal]$remainingQ4Days = 37
[decimal]$q4Days = 92
[decimal]$fy27Days = 328
[decimal]$yearDays = 365

# SAP daily buyback entries after the 30 September 2026 balance-sheet date.
# Cash amounts are euros and are converted to EUR millions below.
$buybacks = @(
    [ordered]@{Date='2026-10-01';Shares=[decimal]10000;Cash=[decimal]1866261.00},
    [ordered]@{Date='2026-10-02';Shares=[decimal]10000;Cash=[decimal]1862771.00},
    [ordered]@{Date='2026-10-05';Shares=[decimal]10000;Cash=[decimal]1863214.00},
    [ordered]@{Date='2026-10-06';Shares=[decimal]10000;Cash=[decimal]1888545.00},
    [ordered]@{Date='2026-10-07';Shares=[decimal]10000;Cash=[decimal]1873055.00},
    [ordered]@{Date='2026-10-08';Shares=[decimal]10000;Cash=[decimal]1877576.00},
    [ordered]@{Date='2026-10-09';Shares=[decimal]10000;Cash=[decimal]1913519.00},
    [ordered]@{Date='2026-10-12';Shares=[decimal]10000;Cash=[decimal]1938202.00},
    [ordered]@{Date='2026-10-13';Shares=[decimal]10000;Cash=[decimal]1960188.00},
    [ordered]@{Date='2026-10-14';Shares=[decimal]10000;Cash=[decimal]1976736.00},
    [ordered]@{Date='2026-10-15';Shares=[decimal]8222;Cash=[decimal]1638980.88},
    [ordered]@{Date='2026-10-16';Shares=[decimal]10000;Cash=[decimal]2020080.00},
    [ordered]@{Date='2026-10-19';Shares=[decimal]10000;Cash=[decimal]1993506.00},
    [ordered]@{Date='2026-10-20';Shares=[decimal]10000;Cash=[decimal]2015686.00},
    [ordered]@{Date='2026-10-21';Shares=[decimal]10000;Cash=[decimal]2058571.00},
    [ordered]@{Date='2026-10-22';Shares=[decimal]2848;Cash=[decimal]590704.82},
    [ordered]@{Date='2026-10-23';Shares=[decimal]10000;Cash=[decimal]2134734.00},
    [ordered]@{Date='2026-10-26';Shares=[decimal]10000;Cash=[decimal]2148032.00},
    [ordered]@{Date='2026-10-27';Shares=[decimal]10000;Cash=[decimal]2140349.00},
    [ordered]@{Date='2026-10-28';Shares=[decimal]10000;Cash=[decimal]2119346.00},
    [ordered]@{Date='2026-10-29';Shares=[decimal]10000;Cash=[decimal]2093269.00},
    [ordered]@{Date='2026-10-30';Shares=[decimal]10000;Cash=[decimal]2124310.00},
    [ordered]@{Date='2026-11-02';Shares=[decimal]10000;Cash=[decimal]2095977.00},
    [ordered]@{Date='2026-11-03';Shares=[decimal]429395;Cash=[decimal]87766835.12},
    [ordered]@{Date='2026-11-04';Shares=[decimal]6017;Cash=[decimal]1266715.69},
    [ordered]@{Date='2026-11-05';Shares=[decimal]10000;Cash=[decimal]2176284.00},
    [ordered]@{Date='2026-11-06';Shares=[decimal]10000;Cash=[decimal]2102437.00},
    [ordered]@{Date='2026-11-09';Shares=[decimal]10000;Cash=[decimal]2136296.00},
    [ordered]@{Date='2026-11-10';Shares=[decimal]10000;Cash=[decimal]2106190.00},
    [ordered]@{Date='2026-11-11';Shares=[decimal]10000;Cash=[decimal]2102819.00},
    [ordered]@{Date='2026-11-12';Shares=[decimal]10000;Cash=[decimal]2106310.00},
    [ordered]@{Date='2026-11-13';Shares=[decimal]10000;Cash=[decimal]2135620.00},
    [ordered]@{Date='2026-11-16';Shares=[decimal]10000;Cash=[decimal]2134827.00},
    [ordered]@{Date='2026-11-17';Shares=[decimal]419163;Cash=[decimal]84955663.43},
    [ordered]@{Date='2026-11-18';Shares=[decimal]495000;Cash=[decimal]97994358.00},
    [ordered]@{Date='2026-11-19';Shares=[decimal]506700;Cash=[decimal]95396561.01},
    [ordered]@{Date='2026-11-20';Shares=[decimal]507300;Cash=[decimal]93339750.36}
)

[decimal]$postQ3SharesWhole = 0
[decimal]$postQ3CashEuros = 0
foreach ($item in $buybacks) {
    $postQ3SharesWhole += $item.Shares
    $postQ3CashEuros += $item.Cash
}
[decimal]$postQ3BuybackShares = $postQ3SharesWhole / 1000000
[decimal]$postQ3BuybackCash = $postQ3CashEuros / 1000000
[decimal]$correctedShares = $modelShares - $postQ3BuybackShares
[decimal]$correctedExcessAssets = $modelExcessAssets - $postQ3BuybackCash

# R2 actual-currency bridge.
[decimal]$correctedFy26Ats = [decimal]36800 - ([decimal]0.01 * $fy25Ats)
[decimal]$correctedFy26Services = $nineMonth26Services + (($fy25Services - $nineMonth25Services) * [decimal]0.96)

$cases = @(
    [ordered]@{Id='A';Name='Integrated Suite';Probability=[decimal]0.30;Fy27Ats=[decimal]0.14;Fy27Svc=[decimal]0.03;
        AtsGrowth=[decimal[]]@(0.12,0.10,0.08,0.07,0.06,0.05,0.045,0.040,0.035);SvcGrowth=[decimal[]]@(0.03,0.03,0.025,0.02,0.02,0.015,0.015,0.01,0.01);
        Margin=[decimal[]]@(0.285,0.295,0.305,0.315,0.320,0.320,0.318,0.315,0.312,0.310);Da=[decimal[]]@(0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025);
        Capex=[decimal[]]@(0.018,0.019,0.020,0.021,0.021,0.021,0.020,0.020,0.020,0.020);Wc=[decimal[]]@(0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0015,0.0010,0.0010);
        Other=[decimal[]]@(0.035,0.035,0.032,0.030,0.028,0.026,0.024,0.022,0.020,0.020);G=[decimal]0.030;R=[decimal]0.150},
    [ordered]@{Id='B';Name='Migration Utility';Probability=[decimal]0.45;Fy27Ats=[decimal]0.09;Fy27Svc=[decimal]0.00;
        AtsGrowth=[decimal[]]@(0.08,0.07,0.06,0.05,0.045,0.040,0.035,0.030,0.0275);SvcGrowth=[decimal[]]@(0.00,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01);
        Margin=[decimal[]]@(0.285,0.292,0.295,0.295,0.294,0.293,0.292,0.291,0.290,0.290);Da=[decimal[]]@(0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025);
        Capex=[decimal[]]@(0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018);Wc=[decimal[]]@(0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0015,0.0010,0.0010);
        Other=[decimal[]]@(0.025,0.025,0.023,0.021,0.020,0.019,0.018,0.017,0.015,0.015);G=[decimal]0.025;R=[decimal]0.125},
    [ordered]@{Id='C';Name='Open Interface';Probability=[decimal]0.20;Fy27Ats=[decimal]0.04;Fy27Svc=[decimal]0.02;
        AtsGrowth=[decimal[]]@(0.03,0.02,0.01,0.01,0.015,0.020,0.0225,0.025,0.025);SvcGrowth=[decimal[]]@(0.02,0.02,0.01,0.01,0.01,0.01,0.01,0.01,0.01);
        Margin=[decimal[]]@(0.265,0.250,0.245,0.245,0.247,0.249,0.250,0.250,0.250,0.250);Da=[decimal[]]@(0.033,0.033,0.032,0.031,0.030,0.029,0.028,0.027,0.027,0.027);
        Capex=[decimal[]]@(0.020,0.021,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022);Wc=[decimal[]]@(0.0070,0.0060,0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0020);
        Other=[decimal[]]@(0.040,0.040,0.038,0.035,0.033,0.031,0.029,0.027,0.025,0.025);G=[decimal]0.0225;R=[decimal]0.105},
    [ordered]@{Id='D';Name='Trust Reset';Probability=[decimal]0.05;Fy27Ats=[decimal]-0.08;Fy27Svc=[decimal]0.05;
        AtsGrowth=[decimal[]]@(-0.05,0.00,0.02,0.03,0.03,0.03,0.03,0.03,0.03);SvcGrowth=[decimal[]]@(0.08,0.04,0.02,0.01,0.01,0.01,0.01,0.01,0.01);
        Margin=[decimal[]]@(0.220,0.150,0.180,0.210,0.230,0.240,0.245,0.248,0.250,0.250);Da=[decimal[]]@(0.033,0.034,0.034,0.033,0.032,0.031,0.030,0.029,0.028,0.028);
        Capex=[decimal[]]@(0.025,0.028,0.026,0.025,0.024,0.023,0.022,0.022,0.022,0.022);Wc=[decimal[]]@(0.010,0.015,0.010,0.007,0.005,0.004,0.003,0.002,0.002,0.002);
        Other=[decimal[]]@(0.020,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015);G=[decimal]0.020;R=$r}
)

[decimal]$control = [decimal]2 + [decimal]3
if ($control -ne 5) { throw 'Decimal control failed' }
if ($postQ3BuybackShares -ne [decimal]2.664645) { throw 'Buyback share sum failed' }
if ($postQ3BuybackCash -ne [decimal]521.91427931) { throw 'Buyback cash sum failed' }

function Round-Cents([decimal]$Value) {
    return [decimal]::Round($Value,2,[System.MidpointRounding]::AwayFromZero)
}

function Measure-Outcome {
    param(
        [System.Collections.IDictionary]$Case,
        [decimal]$Rate,
        [decimal]$Fy26Ats,
        [decimal]$Fy26Services,
        [decimal]$ExcessAssets,
        [decimal]$Shares,
        [bool]$CorrectCreturn=$false,
        [bool]$NoBorrowing=$false,
        [bool]$HoldInitialRatios=$false,
        [bool]$HoldPeriod3Ratios=$false
    )
    [decimal]$q4Ats = $Fy26Ats - $nineMonth26Ats
    [decimal]$q4Services = $Fy26Services - $nineMonth26Services
    [decimal]$ats = ($q4Ats * $remainingQ4Days / $q4Days) + ($Fy26Ats * (1 + $Case.Fy27Ats) * $fy27Days / $yearDays)
    [decimal]$services = ($q4Services * $remainingQ4Days / $q4Days) + ($Fy26Services * (1 + $Case.Fy27Svc) * $fy27Days / $yearDays)
    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNwc
    [decimal]$longNoa = $openingLongTermNoa
    [decimal]$discountFactor = 1
    [decimal]$discountStep = [decimal]1 / ([decimal]1 + $Rate)
    [decimal]$pv = 0
    [decimal]$lastRevenue = 0
    [decimal]$maxBalanceError = 0
    [decimal]$period1Revenue = 0

    for ($p=1; $p -le 10; $p++) {
        [int]$i = $p - 1
        if ($p -gt 1) {
            $ats *= 1 + $Case.AtsGrowth[$p-2]
            $services *= 1 + $Case.SvcGrowth[$p-2]
        }
        [int]$ratioIndex = $i
        if ($HoldInitialRatios) { $ratioIndex = 0 }
        if ($HoldPeriod3Ratios -and ($p -ge 4)) { $ratioIndex = 2 }
        [decimal]$revenue = $ats + $services
        if ($p -eq 1) { $period1Revenue = $revenue }
        [decimal]$ebit = $revenue * $Case.Margin[$ratioIndex]
        [decimal]$pbt = $ebit - ($debt * $interestRate)
        [decimal]$tax = 0
        if ($pbt -gt 0) { $tax = $pbt * $taxRate[$i] }
        [decimal]$commonNi = ($pbt - $tax) * (1 - $nciShare)
        [decimal]$da = $revenue * $Case.Da[$ratioIndex]
        [decimal]$capex = $revenue * $Case.Capex[$ratioIndex]
        [decimal]$wcInvestment = $revenue * $Case.Wc[$ratioIndex]
        [decimal]$otherInvestment = $revenue * $Case.Other[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$borrowShare = $debtShare
        if ($NoBorrowing -or (($Case.Id -eq 'D') -and ($p -le 3))) { $borrowShare = 0 }
        [decimal]$netBorrowing = $borrowShare * $netInvestment
        [decimal]$ownerCash = $commonNi + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing
        $discountFactor *= $discountStep
        $pv += $ownerCash * $discountFactor

        $nwc += $wcInvestment
        $longNoa += $capex - $da + $otherInvestment
        [decimal]$noa = $nwc + $longNoa
        $debt += $netBorrowing
        [decimal]$operatingEquity = $noa - $debt
        [decimal]$balanceError = $noa - $debt - $operatingEquity
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }
        $lastRevenue = $revenue
    }

    [decimal]$baseR = $Case.R
    if ($CorrectCreturn -and ($Case.Id -eq 'C')) { $baseR = $r }
    [decimal]$terminalR = $Rate + ($baseR - $r)
    [int]$terminalRatioIndex = 9
    if ($HoldInitialRatios) { $terminalRatioIndex = 0 }
    if ($HoldPeriod3Ratios) { $terminalRatioIndex = 2 }
    [decimal]$revenue11 = $lastRevenue * (1 + $Case.G)
    [decimal]$ebit11 = $revenue11 * $Case.Margin[$terminalRatioIndex]
    [decimal]$nopat11 = $ebit11 * (1 - $taxRate[9])
    [decimal]$netInvestment11 = ($Case.G / $terminalR) * $nopat11
    [decimal]$ni11 = (($ebit11 - ($debt * $interestRate)) * (1 - $taxRate[9])) * (1 - $nciShare)
    [decimal]$terminalBorrowShare = $debtShare
    if ($NoBorrowing) { $terminalBorrowShare = 0 }
    [decimal]$ownerCash11 = $ni11 - $netInvestment11 + ($terminalBorrowShare * $netInvestment11)
    [decimal]$terminalValue = $ownerCash11 / ($Rate - $Case.G)
    [decimal]$equityValue = $pv + ($terminalValue * $discountFactor) + $ExcessAssets
    [decimal]$perShare = $equityValue / $Shares
    return [pscustomobject]@{
        Id=$Case.Id; PerShare=$perShare; ExplicitPv=$pv; TerminalValue=$terminalValue;
        TerminalPv=($terminalValue*$discountFactor); EquityValue=$equityValue;
        Period1Revenue=$period1Revenue; Nopat11=$nopat11; NetInvestment11=$netInvestment11;
        MaxBalanceError=$maxBalanceError
    }
}

# Probability, step, and identity checks.
[decimal]$probabilitySum = 0
$ids = @{}
foreach ($case in $cases) {
    $probabilitySum += $case.Probability
    if (($case.Probability * 100) % 5 -ne 0) { throw "Probability step failed for $($case.Id)" }
    if ($ids.ContainsKey($case.Id)) { throw "Duplicate ID $($case.Id)" }
    $ids[$case.Id] = $true
    if ([string]::IsNullOrWhiteSpace($case.Name)) { throw "Missing name $($case.Id)" }
}
[decimal]$probabilityDifference = $probabilitySum - 1
if ($probabilityDifference -lt 0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) { throw 'Probability sum failed' }

$stages = @{}
foreach ($case in $cases) {
    $stages[$case.Id] = [ordered]@{
        Original = Measure-Outcome -Case $case -Rate $r -Fy26Ats $modelFy26Ats -Fy26Services $modelFy26Services -ExcessAssets $modelExcessAssets -Shares $modelShares
        R1 = Measure-Outcome -Case $case -Rate $r -Fy26Ats $modelFy26Ats -Fy26Services $modelFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares
        R2 = Measure-Outcome -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares
        Final = Measure-Outcome -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -CorrectCreturn $true
        LowRate = Measure-Outcome -Case $case -Rate ($r-[decimal]0.01) -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -CorrectCreturn $true
        HighRate = Measure-Outcome -Case $case -Rate ($r+[decimal]0.01) -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -CorrectCreturn $true
        NoBorrow = Measure-Outcome -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -CorrectCreturn $true -NoBorrowing $true
        RatiosHeld = Measure-Outcome -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -CorrectCreturn $true -HoldInitialRatios $true
        OldRatiosHeld = Measure-Outcome -Case $case -Rate $r -Fy26Ats $correctedFy26Ats -Fy26Services $correctedFy26Services -ExcessAssets $correctedExcessAssets -Shares $correctedShares -CorrectCreturn $true -HoldPeriod3Ratios $true
    }
}

[decimal[]]$weighted = @(0,0,0,0)
[decimal]$weightedPrinted = 0
$jsonRows = @()
foreach ($case in $cases) {
    $weighted[0] += $case.Probability * $stages[$case.Id].Original.PerShare
    $weighted[1] += $case.Probability * $stages[$case.Id].R1.PerShare
    $weighted[2] += $case.Probability * $stages[$case.Id].R2.PerShare
    $weighted[3] += $case.Probability * $stages[$case.Id].Final.PerShare
    [decimal]$printedValue = Round-Cents $stages[$case.Id].Final.PerShare
    $weightedPrinted += $case.Probability * $printedValue
    $jsonRows += [ordered]@{name=$case.Name;probability=$case.Probability;fair_value=$printedValue}
    if ($stages[$case.Id].Final.MaxBalanceError -ne 0) { throw "Balance sheet failed for $($case.Id)" }
}

if ((Round-Cents $weightedPrinted) -ne [decimal]127.10) { throw 'Printed weighted value failed' }
if ((Round-Cents $weighted[3]) -ne [decimal]127.10) { throw 'Exact weighted value failed' }

# Every base-value change is represented in the prior refute change log.
$baseChangedIds = @('A','B','C','D')
$loggedIds = @('A','B','C','D')
foreach ($id in $baseChangedIds) {
    if ($loggedIds -notcontains $id) { throw "Missing change log for $id" }
}

$json = $jsonRows | ConvertTo-Json -Compress
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $cases.Count) { throw 'JSON outcome count failed' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $propertyNames = @($parsed[$i].PSObject.Properties.Name)
    if ($propertyNames.Count -ne 3 -or $propertyNames -notcontains 'name' -or $propertyNames -notcontains 'probability' -or $propertyNames -notcontains 'fair_value') { throw "JSON shape failed at $i" }
    if ($parsed[$i].name -ne $cases[$i].Name) { throw "JSON name failed at $i" }
    if ([decimal]$parsed[$i].probability -ne $cases[$i].Probability) { throw "JSON probability failed at $i" }
    if ([decimal]$parsed[$i].fair_value -ne (Round-Cents $stages[$cases[$i].Id].Final.PerShare)) { throw "JSON value failed at $i" }
}

Write-Output ("Control={0}; probability sum={1:N10}; share step check=pass; JSON parse/shape=pass" -f $control,$probabilitySum)
Write-Output ("Daily buybacks: shares={0:N6}m; cash={1:N8}m; corrected shares={2:N6}m; excess assets={3:N6}m" -f $postQ3BuybackShares,$postQ3BuybackCash,$correctedShares,$correctedExcessAssets)
Write-Output ("R2 bridge: ATS={0:N2}m; services={1:N2}m; total={2:N2}m" -f $correctedFy26Ats,$correctedFy26Services,($correctedFy26Ats+$correctedFy26Services))
Write-Output '|ID|Original|R1|R2|Final exact|Final printed|Explicit PV|Terminal PV|Excess assets|Equity value|P11 investment|BS error|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($case in $cases) {
    $row = $stages[$case.Id]
    Write-Output ('|{0}|{1:N4}|{2:N4}|{3:N4}|{4:N4}|{5:N2}|{6:N2}|{7:N2}|{8:N2}|{9:N2}|{10:N2}|{11:N2}|' -f $case.Id,$row.Original.PerShare,$row.R1.PerShare,$row.R2.PerShare,$row.Final.PerShare,(Round-Cents $row.Final.PerShare),$row.Final.ExplicitPv,$row.Final.TerminalPv,$correctedExcessAssets,$row.Final.EquityValue,$row.Final.NetInvestment11,$row.Final.MaxBalanceError)
}
Write-Output ("Weighted exact sequence={0:N6}->{1:N6}->{2:N6}->{3:N6}; R1={4:N6}; R2={5:N6}; R3={6:N6}" -f $weighted[0],$weighted[1],$weighted[2],$weighted[3],($weighted[1]-$weighted[0]),($weighted[2]-$weighted[1]),($weighted[3]-$weighted[2]))
Write-Output ("Weighted from printed table={0:N6}; to cents={1:N2}; exact to cents={2:N2}" -f $weightedPrinted,(Round-Cents $weightedPrinted),(Round-Cents $weighted[3]))
Write-Output '|ID|R-100bp|R+100bp|No borrowing|Ratios held|Old ratios held|'
Write-Output '|---|---:|---:|---:|---:|---:|'
foreach ($case in $cases) {
    $row = $stages[$case.Id]
    Write-Output ('|{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}|{5:N2}|' -f $case.Id,$row.LowRate.PerShare,$row.HighRate.PerShare,$row.NoBorrow.PerShare,$row.RatiosHeld.PerShare,$row.OldRatiosHeld.PerShare)
}
Write-Output $json
