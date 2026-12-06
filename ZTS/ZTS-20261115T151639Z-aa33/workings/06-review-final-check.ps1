[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ZTS Review stage: a self-contained recalculation from the stated drivers.
# USD millions except ratios and per-share values.

if (([decimal]7 / [decimal]4) -ne [decimal]1.75) { throw 'Decimal self-test failed.' }

[decimal]$Treasury10Y = 0.0515
[decimal]$ImpliedERP = 0.0441
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 406.316147
[decimal]$ExcessAssets = 531
[decimal]$OpeningDebt = 9150
[decimal]$OpeningBookEquity = 3303
[decimal]$OpeningInvestedCapital = $OpeningDebt + $OpeningBookEquity - $ExcessAssets
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital
[decimal]$BaseRevenue = 9380
[decimal]$OpeningNWC = 2848
[decimal]$StableNWCRatio = $OpeningNWC / $BaseRevenue
[datetime]$ValuationDate = [datetime]'2026-11-15'
[decimal[]]$InterestRates = @(0.027,0.032,0.036,0.040,0.043,0.046,0.048,0.050,0.052,0.052)
[decimal]$TerminalInterestRate = 0.052

function Decimals([object[]]$Values) { [decimal[]]$Values }

function New-Outcome {
    param(
        [string]$ID,[string]$Name,[decimal]$Probability,[decimal]$G,
        [decimal[]]$Growth,[decimal[]]$NIMargin,[decimal[]]$DARatio,
        [decimal[]]$CapexRatio,[decimal[]]$OriginalWCFlowRatio,
        [decimal[]]$OtherRatio,[decimal[]]$TaxRate,[decimal]$P1Acquisition
    )
    foreach ($series in @($Growth,$NIMargin,$DARatio,$CapexRatio,$OriginalWCFlowRatio,$OtherRatio,$TaxRate)) {
        if ($series.Count -ne 10) { throw "$ID requires ten annual observations." }
    }
    [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; G=$G; Growth=$Growth;
        NIMargin=$NIMargin; DARatio=$DARatio; CapexRatio=$CapexRatio;
        OriginalWCFlowRatio=$OriginalWCFlowRatio; OtherRatio=$OtherRatio;
        TaxRate=$TaxRate; P1Acquisition=$P1Acquisition
    }
}

$Outcomes = @(
    New-Outcome 'O1' 'Category Expansion' 0.22 0.030 `
        (Decimals @(0.01,0.04,0.07,0.08,0.08,0.06,0.055,0.05,0.05,0.05)) `
        (Decimals @(0.270,0.275,0.280,0.285,0.290,0.291,0.292,0.293,0.294,0.295)) `
        (Decimals @(0.051,0.051,0.051,0.050,0.050,0.049,0.048,0.047,0.046,0.045)) `
        (Decimals @(0.067,0.067,0.067,0.066,0.065,0.064,0.063,0.062,0.061,0.060)) `
        (Decimals @(0.030,0.030,0.028,0.026,0.025,0.024,0.023,0.022,0.021,0.020)) `
        (Decimals @(0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010)) `
        (Decimals @(0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200)) 160
    New-Outcome 'O2' 'Portfolio Defense' 0.46 0.025 `
        (Decimals @(0,0.02,0.04,0.04,0.04,0.035,0.035,0.035,0.035,0.035)) `
        (Decimals @(0.260,0.260,0.265,0.268,0.270,0.270,0.270,0.270,0.270,0.270)) `
        (Decimals @(0.051,0.051,0.051,0.050,0.050,0.050,0.050,0.050,0.050,0.050)) `
        (Decimals @(0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)) `
        (Decimals @(0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035)) `
        (Decimals @(0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010)) `
        (Decimals @(0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200)) 160
    New-Outcome 'O3' 'Competitive Erosion' 0.26 0.020 `
        (Decimals @(-0.02,-0.01,0,0.01,0.01,0.02,0.02,0.02,0.02,0.02)) `
        (Decimals @(0.245,0.240,0.235,0.230,0.230,0.231,0.232,0.233,0.234,0.235)) `
        (Decimals @(0.051,0.051,0.050,0.050,0.050,0.049,0.048,0.047,0.046,0.045)) `
        (Decimals @(0.062,0.062,0.061,0.060,0.060,0.059,0.058,0.057,0.056,0.055)) `
        (Decimals @(0.035,0.034,0.033,0.032,0.030,0.030,0.030,0.030,0.030,0.030)) `
        (Decimals @(0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015)) `
        (Decimals @(0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205)) 0
    New-Outcome 'O4' 'Safety Restriction' 0.06 0.015 `
        (Decimals @(-0.05,-0.03,-0.02,0,0,0.01,0.01,0.01,0.01,0.01)) `
        (Decimals @(0.180,0.170,0.180,0.190,0.200,0.204,0.208,0.212,0.216,0.220)) `
        (Decimals @(0.055,0.055,0.055,0.055,0.055,0.054,0.053,0.052,0.051,0.050)) `
        (Decimals @(0.055,0.055,0.055,0.055,0.055,0.055,0.055,0.055,0.055,0.055)) `
        (Decimals @(0.015,0.015,0.015,0.015,0.015,0.018,0.021,0.024,0.027,0.030)) `
        (Decimals @(0.025,0.025,0.025,0.025,0.025,0.023,0.021,0.019,0.017,0.015)) `
        (Decimals @(0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210)) 0
)

function Invoke-ReviewDCF {
    param(
        [pscustomobject]$Outcome,
        [ValidateSet('OriginalFlowRatio','StableBalanceRatio')][string]$WorkingCapitalMethod,
        [bool]$CapTerminalReturn
    )

    [decimal]$revenue = $BaseRevenue
    [decimal]$nwc = $OpeningNWC
    [decimal]$debt = $OpeningDebt
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    $schedule = @()

    for ($t=0; $t -lt 10; $t++) {
        [decimal]$priorRevenue = $revenue
        $revenue = $priorRevenue * (1 + $Outcome.Growth[$t])
        [decimal]$netIncome = $revenue * $Outcome.NIMargin[$t]
        [decimal]$interest = $debt * $InterestRates[$t]
        [decimal]$pretaxIncome = $netIncome / (1 - $Outcome.TaxRate[$t])
        [decimal]$ebit = $pretaxIncome + $interest
        [decimal]$nopat = $ebit * (1 - $Outcome.TaxRate[$t])
        [decimal]$da = $revenue * $Outcome.DARatio[$t]
        [decimal]$capex = $revenue * $Outcome.CapexRatio[$t]
        [decimal]$wcInvestment = 0
        if ($WorkingCapitalMethod -eq 'OriginalFlowRatio') {
            $wcInvestment = $revenue * $Outcome.OriginalWCFlowRatio[$t]
        } else {
            [decimal]$targetNWC = $revenue * $StableNWCRatio
            $wcInvestment = $targetNWC - $nwc
        }
        [decimal]$otherInvestment = $revenue * $Outcome.OtherRatio[$t]
        if ($t -eq 0) { $otherInvestment += $Outcome.P1Acquisition }
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing
        $nwc += $wcInvestment
        $debt += $netBorrowing
        $discountFactor *= (1 + $R)
        $pvExplicit += $ownerCash / $discountFactor
        $schedule += [pscustomobject]@{
            Period=$t+1; EndDate=$ValuationDate.AddYears($t+1); Revenue=$revenue;
            NetIncome=$netIncome; NOPAT=$nopat; DA=$da; Capex=$capex;
            WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment;
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing;
            OwnerCash=$ownerCash; NWC=$nwc; Debt=$debt; DiscountFactor=$discountFactor
        }
    }

    [decimal]$terminalRevenue = $revenue * (1 + $Outcome.G)
    [decimal]$terminalNetIncome = $terminalRevenue * $Outcome.NIMargin[9]
    [decimal]$terminalInterest = $debt * $TerminalInterestRate
    [decimal]$terminalPretaxIncome = $terminalNetIncome / (1 - $Outcome.TaxRate[9])
    [decimal]$terminalEBIT = $terminalPretaxIncome + $terminalInterest
    [decimal]$terminalNOPAT = $terminalEBIT * (1 - $Outcome.TaxRate[9])
    [decimal]$terminalDA = $terminalRevenue * $Outcome.DARatio[9]
    [decimal]$terminalCapex = $terminalRevenue * $Outcome.CapexRatio[9]
    [decimal]$terminalOtherInvestment = $terminalRevenue * $Outcome.OtherRatio[9]
    [decimal]$terminalWCInvestment = 0
    if ($WorkingCapitalMethod -eq 'OriginalFlowRatio') {
        $terminalWCInvestment = $terminalRevenue * $Outcome.OriginalWCFlowRatio[9]
    } else {
        $terminalWCInvestment = ($terminalRevenue * $StableNWCRatio) - $nwc
    }
    [decimal]$uncappedTerminalInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOtherInvestment
    [decimal]$terminalInvestment = $uncappedTerminalInvestment
    [decimal]$uncappedReturn = $Outcome.G / ($uncappedTerminalInvestment / $terminalNOPAT)
    [bool]$capApplied = $false
    if ($CapTerminalReturn -and $uncappedReturn -gt $R) {
        $terminalInvestment = $terminalNOPAT * $Outcome.G / $R
        $capApplied = $true
    }
    [decimal]$terminalReturnSupportInvestment = $terminalInvestment - $uncappedTerminalInvestment
    [decimal]$terminalReturn = $Outcome.G / ($terminalInvestment / $terminalNOPAT)
    [decimal]$terminalBorrowing = $L * $terminalInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome - $terminalInvestment + $terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($R - $Outcome.G)
    [decimal]$pvTerminal = $terminalValue / $discountFactor
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$perShare = $equityValue / $Shares

    # Independent identities for the lines changed by Refute.
    [decimal]$bridgeIdentity = $terminalOwnerCash - ($terminalNetIncome + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOtherInvestment - $terminalReturnSupportInvestment + $terminalBorrowing)
    if ([math]::Abs($bridgeIdentity) -gt [decimal]0.000000001) { throw "$($Outcome.ID) terminal bridge failed." }
    if ([math]::Abs($schedule[-1].NWC - ($schedule[-1].Revenue * $StableNWCRatio)) -gt [decimal]0.000001 -and $WorkingCapitalMethod -eq 'StableBalanceRatio') { throw "$($Outcome.ID) stable NWC roll-forward failed." }

    [pscustomobject]@{
        Outcome=$Outcome; Schedule=$schedule; PVExplicit=$pvExplicit;
        TerminalRevenue=$terminalRevenue; TerminalNetIncome=$terminalNetIncome;
        TerminalNOPAT=$terminalNOPAT; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex;
        TerminalWCInvestment=$terminalWCInvestment; TerminalOtherInvestment=$terminalOtherInvestment;
        UncappedTerminalInvestment=$uncappedTerminalInvestment;
        TerminalReturnSupportInvestment=$terminalReturnSupportInvestment;
        TerminalInvestment=$terminalInvestment; UncappedReturn=$uncappedReturn;
        TerminalReturn=$terminalReturn; CapApplied=$capApplied;
        TerminalBorrowing=$terminalBorrowing; TerminalOwnerCash=$terminalOwnerCash;
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal;
        EquityValue=$equityValue; PerShare=$perShare
    }
}

# Recheck the untouched TTM baseline from the three stated filing inputs.
$TTM = [ordered]@{
    Revenue = [decimal]9353 + [decimal]7121 - [decimal]7094
    NetIncome = [decimal]2583 + [decimal]1883 - [decimal]2049
    DA = [decimal]487 + [decimal]357 - [decimal]365
    Capex = [decimal]621 + [decimal]334 - [decimal]462
    WCInvestment = [decimal]408 + [decimal]583 - [decimal]527
    OtherInvestment = [decimal]24 + [decimal]155 - [decimal]10
    NetBorrowing = [decimal]2498 + [decimal]0 - [decimal]498
}
$TTM.OwnerCash = $TTM.NetIncome + $TTM.DA - $TTM.Capex - $TTM.WCInvestment - $TTM.OtherInvestment + $TTM.NetBorrowing

$ReportedNWC = @(
    [pscustomobject]@{Period='2023-12-31';Revenue=[decimal]8544;NWC=[decimal](1304+2564+434-411-683-382-110-102)},
    [pscustomobject]@{Period='2024-12-31';Revenue=[decimal]9256;NWC=[decimal](1316+2306+377-433-746-441-93-125)},
    [pscustomobject]@{Period='2025-12-31 recast';Revenue=[decimal]9353;NWC=[decimal](1409+2464+450-445-841-401-145-109)},
    [pscustomobject]@{Period='2026-09-30';Revenue=[decimal]9380;NWC=[decimal](1692+2536+532-419-899-300-201-113)}
)

$Original = @()
$Stable = @()
$Corrected = @()
foreach ($outcome in $Outcomes) {
    $Original += Invoke-ReviewDCF $outcome 'OriginalFlowRatio' $false
    $Stable += Invoke-ReviewDCF $outcome 'StableBalanceRatio' $false
    $Corrected += Invoke-ReviewDCF $outcome 'StableBalanceRatio' $true
}

$Expected = @(
    [pscustomobject]@{ID='O1';Original=[decimal]122.301715;Stable=[decimal]123.360509;Corrected=[decimal]119.384245},
    [pscustomobject]@{ID='O2';Original=[decimal]89.811264;Stable=[decimal]91.987111;Corrected=[decimal]89.929182},
    [pscustomobject]@{ID='O3';Original=[decimal]63.874771;Stable=[decimal]65.652584;Corrected=[decimal]64.780070},
    [pscustomobject]@{ID='O4';Original=[decimal]48.938586;Stable=[decimal]50.263124;Corrected=[decimal]49.810181}
)

[decimal]$probabilitySum = 0
[decimal]$weightedOriginal = 0
[decimal]$weightedStable = 0
[decimal]$weightedCorrected = 0
[decimal]$weightedRoundedTable = 0
$ChangeLog = @()
for ($i=0; $i -lt $Outcomes.Count; $i++) {
    if ($Outcomes[$i].ID -ne $Expected[$i].ID) { throw 'Outcome ordering mismatch.' }
    foreach ($pair in @(
        @($Original[$i].PerShare,$Expected[$i].Original,'original'),
        @($Stable[$i].PerShare,$Expected[$i].Stable,'R1'),
        @($Corrected[$i].PerShare,$Expected[$i].Corrected,'R2')
    )) {
        if ([decimal]::Round([decimal]$pair[0],6) -ne [decimal]$pair[1]) {
            throw "$($Outcomes[$i].ID) $($pair[2]) value differs from the prior stage: $($pair[0])"
        }
    }
    [decimal]$p = $Outcomes[$i].Probability
    $probabilitySum += $p
    $weightedOriginal += $p * $Original[$i].PerShare
    $weightedStable += $p * $Stable[$i].PerShare
    $weightedCorrected += $p * $Corrected[$i].PerShare
    $weightedRoundedTable += $p * [decimal]::Round($Corrected[$i].PerShare,2)
    $ChangeLog += [pscustomobject]@{Finding='R1';ID=$Outcomes[$i].ID;Before=$Original[$i].PerShare;After=$Stable[$i].PerShare}
    $ChangeLog += [pscustomobject]@{Finding='R2';ID=$Outcomes[$i].ID;Before=$Stable[$i].PerShare;After=$Corrected[$i].PerShare}
}

if ([math]::Abs($probabilitySum - 1) -gt [decimal]0.000000001) { throw "Probability total is $probabilitySum." }
if ([decimal]::Round($weightedOriginal,6) -ne [decimal]87.763314) { throw 'Original weighted value mismatch.' }
if ([decimal]::Round($weightedStable,6) -ne [decimal]89.538842) { throw 'R1 weighted value mismatch.' }
if ([decimal]::Round($weightedCorrected,6) -ne [decimal]87.463387) { throw 'Corrected weighted value mismatch.' }
if ([decimal]::Round($weightedCorrected,2) -ne [decimal]87.46) { throw 'Corrected weighted cents mismatch.' }
if ([decimal]::Round($weightedRoundedTable,2) -ne [decimal]87.46) { throw 'Rounded table weighted cents mismatch.' }
if (($Outcomes.ID | Select-Object -Unique).Count -ne $Outcomes.Count) { throw 'Outcome IDs are not unique.' }
foreach ($outcome in $Outcomes) {
    if ([string]::IsNullOrWhiteSpace($outcome.ID) -or [string]::IsNullOrWhiteSpace($outcome.Name)) { throw 'Outcome ID or name is missing.' }
    if (($ChangeLog | Where-Object {$_.ID -eq $outcome.ID}).Count -ne 2) { throw "$($outcome.ID) is missing a change-log entry." }
}

$Json = '[{"name":"Category Expansion","probability":0.22,"fair_value":119.38},{"name":"Portfolio Defense","probability":0.46,"fair_value":89.93},{"name":"Competitive Erosion","probability":0.26,"fair_value":64.78},{"name":"Safety Restriction","probability":0.06,"fair_value":49.81}]'
$ParsedJson = ConvertFrom-Json -InputObject $Json
if ($ParsedJson.Count -ne $Outcomes.Count) { throw 'JSON outcome count mismatch.' }
for ($i=0; $i -lt $Outcomes.Count; $i++) {
    $propertyNames = @($ParsedJson[$i].PSObject.Properties.Name) -join ','
    if ($propertyNames -ne 'name,probability,fair_value') { throw "JSON fields are $propertyNames." }
    if ($ParsedJson[$i].name -ne $Outcomes[$i].Name -or
        [decimal]$ParsedJson[$i].probability -ne $Outcomes[$i].Probability -or
        [decimal]$ParsedJson[$i].fair_value -ne [decimal]::Round($Corrected[$i].PerShare,2)) {
        throw "$($Outcomes[$i].ID) JSON does not match the outcome table."
    }
}

function Num([decimal]$Value,[int]$Places=2) { $Value.ToString("F$Places",[Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$Value,[int]$Places=2) { (Num ($Value*100) $Places) + '%' }

[decimal]$df10 = 1
1..10 | ForEach-Object { $df10 *= (1 + $R) }
Write-Output "SELF_TEST=7/4=$([decimal]7/[decimal]4)"
Write-Output "BASELINE|Revenue=$($TTM.Revenue)|NetIncome=$($TTM.NetIncome)|DA=$($TTM.DA)|Capex=$($TTM.Capex)|WC=$($TTM.WCInvestment)|Other=$($TTM.OtherInvestment)|NetBorrowing=$($TTM.NetBorrowing)|OwnerCash=$($TTM.OwnerCash)"
foreach ($point in $ReportedNWC) {
    Write-Output "NWC_EVIDENCE|$($point.Period)|Revenue=$(Num $point.Revenue 0)|NWC=$(Num $point.NWC 0)|NWCToRevenue=$(Pct ($point.NWC/$point.Revenue) 4)"
}
Write-Output "NWC_TARGET|OpeningNWC=$(Num $OpeningNWC 0)|BaseRevenue=$(Num $BaseRevenue 0)|TargetRatio=$(Pct $StableNWCRatio 4)"
Write-Output "TIMING|Valuation=$($ValuationDate.ToString('yyyy-MM-dd'))|P1=$($ValuationDate.AddYears(1).ToString('yyyy-MM-dd'))|P10=$($ValuationDate.AddYears(10).ToString('yyyy-MM-dd'))|DF1=$(Num (1+$R) 9)|DF10=$(Num $df10 9)"
Write-Output "CHECKS|ProbabilitySum=$(Num $probabilitySum 9)|WeightedExact=$(Num $weightedCorrected 6)|WeightedTable=$(Num $weightedRoundedTable 6)|JSON=parsed-and-matched|ChangeLog=complete"
Write-Output 'VALUES|ID|Original|AfterR1|AfterR2|R1Effect|R2Effect|PVExplicit|TerminalValueT10|PVTerminal|EquityValue'
for ($i=0; $i -lt $Outcomes.Count; $i++) {
    Write-Output "VALUES|$($Outcomes[$i].ID)|$(Num $Original[$i].PerShare 6)|$(Num $Stable[$i].PerShare 6)|$(Num $Corrected[$i].PerShare 6)|$(Num ($Stable[$i].PerShare-$Original[$i].PerShare) 6)|$(Num ($Corrected[$i].PerShare-$Stable[$i].PerShare) 6)|$(Num $Corrected[$i].PVExplicit 3)|$(Num $Corrected[$i].TerminalValue 3)|$(Num $Corrected[$i].PVTerminal 3)|$(Num $Corrected[$i].EquityValue 3)|OriginalY10NWCToRevenue=$(Pct ($Original[$i].Schedule[-1].NWC/$Original[$i].Schedule[-1].Revenue) 4)"
}
Write-Output "WEIGHTED|Original=$(Num $weightedOriginal 6)|AfterR1=$(Num $weightedStable 6)|AfterR2=$(Num $weightedCorrected 6)|R1Effect=$(Num ($weightedStable-$weightedOriginal) 6)|R2Effect=$(Num ($weightedCorrected-$weightedStable) 6)"
Write-Output 'TERMINAL|ID|Revenue|NetIncome|NOPAT|DA|Capex|WCInvestment|OtherInvestment|UncappedInvestment|ReturnSupportInvestment|FinalInvestment|UncappedReturn|FinalReturn|Borrowing|OwnerCash'
foreach ($result in $Corrected) {
    Write-Output "TERMINAL|$($result.Outcome.ID)|$(Num $result.TerminalRevenue 3)|$(Num $result.TerminalNetIncome 3)|$(Num $result.TerminalNOPAT 3)|$(Num $result.TerminalDA 3)|$(Num $result.TerminalCapex 3)|$(Num $result.TerminalWCInvestment 3)|$(Num $result.TerminalOtherInvestment 3)|$(Num $result.UncappedTerminalInvestment 3)|$(Num $result.TerminalReturnSupportInvestment 3)|$(Num $result.TerminalInvestment 3)|$(Pct $result.UncappedReturn 4)|$(Pct $result.TerminalReturn 4)|$(Num $result.TerminalBorrowing 3)|$(Num $result.TerminalOwnerCash 3)"
}
Write-Output 'CHANGED_SCHEDULES'
foreach ($result in $Corrected) {
    Write-Output "SCHEDULE|$($result.Outcome.ID)|$($result.Outcome.Name)"
    Write-Output 'T|EndDate|WCInvestment|NetInvestment|NetBorrowing|OwnerCash|NWC|Debt'
    foreach ($row in $result.Schedule) {
        Write-Output "$($row.Period)|$($row.EndDate.ToString('yyyy-MM-dd'))|$(Num $row.WCInvestment 2)|$(Num $row.NetInvestment 2)|$(Num $row.NetBorrowing 2)|$(Num $row.OwnerCash 2)|$(Num $row.NWC 2)|$(Num $row.Debt 2)"
    }
}
Write-Output "JSON=$Json"
