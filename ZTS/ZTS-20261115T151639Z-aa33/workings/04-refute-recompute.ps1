[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ZTS Refute stage. Independent reconstruction from the Model-stage stated
# drivers, followed by two corrections. USD millions except per-share values.
# Correction A replaces annual working-capital investment as a percentage of
# total sales with a constant valuation-date operating-NWC/sales balance.
# Correction B caps terminal return on new capital at the equity hurdle after
# reclassifying the alleged structural scale moat.

[decimal]$Treasury10Y = 0.0515
[decimal]$ImpliedERP = 0.0441
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 406.316147
[decimal]$ExcessAssets = 531
[decimal]$OpeningDebt = 9150
[decimal]$OpeningBookEquity = 3303
[decimal]$OpeningInvestedCapitalReportedDate = $OpeningDebt + $OpeningBookEquity - $ExcessAssets
[decimal]$L = $OpeningDebt / $OpeningInvestedCapitalReportedDate
[decimal]$BaseRevenue = 9380
[decimal]$OpeningNWC = 2848 # 2026-09-30 reported 2,828 plus Model's 20 past-stub estimate
[decimal]$StableNWCRatio = $OpeningNWC / $BaseRevenue
[datetime]$ValuationDate = [datetime]'2026-11-15'
[decimal]$September30Shares = 407.487227
[decimal]$October30Shares = 406.316147
[decimal]$Q3AverageRepurchasePrice = 74.77
[decimal]$PostBalanceSheetShareDecline = $September30Shares - $October30Shares
[decimal]$PostBalanceSheetCashProxy = $PostBalanceSheetShareDecline * $Q3AverageRepurchasePrice
[decimal]$PostBalanceSheetPerShareProxy = $PostBalanceSheetCashProxy / $Shares

[decimal[]]$InterestRates = @(0.027,0.032,0.036,0.040,0.043,0.046,0.048,0.050,0.052,0.052)
[decimal]$TerminalInterestRate = 0.052

if (([decimal]2 + [decimal]3) -ne [decimal]5) { throw 'Decimal self-test failed.' }

function DArray([object[]]$Values) { return [decimal[]]$Values }

function New-Scenario {
    param(
        [string]$ID,[string]$Name,[decimal]$Probability,[decimal]$G,
        [decimal[]]$Growth,[decimal[]]$NIMargin,[decimal[]]$DARatio,
        [decimal[]]$CapexRatio,[decimal[]]$WCRatio,[decimal[]]$OtherRatio,
        [decimal[]]$TaxRate,[decimal]$P1Acquisition
    )
    foreach ($a in @($Growth,$NIMargin,$DARatio,$CapexRatio,$WCRatio,$OtherRatio,$TaxRate)) {
        if ($a.Count -ne 10) { throw "$ID input does not contain ten periods." }
    }
    [pscustomobject]@{ID=$ID;Name=$Name;Probability=$Probability;G=$G;Growth=$Growth;
        NIMargin=$NIMargin;DARatio=$DARatio;CapexRatio=$CapexRatio;WCRatio=$WCRatio;
        OtherRatio=$OtherRatio;TaxRate=$TaxRate;P1Acquisition=$P1Acquisition}
}

$Scenarios = @(
    New-Scenario 'O1' 'Category Expansion' 0.22 0.030 `
        (DArray @(0.01,0.04,0.07,0.08,0.08,0.06,0.055,0.05,0.05,0.05)) `
        (DArray @(0.270,0.275,0.280,0.285,0.290,0.291,0.292,0.293,0.294,0.295)) `
        (DArray @(0.051,0.051,0.051,0.050,0.050,0.049,0.048,0.047,0.046,0.045)) `
        (DArray @(0.067,0.067,0.067,0.066,0.065,0.064,0.063,0.062,0.061,0.060)) `
        (DArray @(0.030,0.030,0.028,0.026,0.025,0.024,0.023,0.022,0.021,0.020)) `
        (DArray @(0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010)) `
        (DArray @(0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200)) 160
    New-Scenario 'O2' 'Portfolio Defense' 0.46 0.025 `
        (DArray @(0,0.02,0.04,0.04,0.04,0.035,0.035,0.035,0.035,0.035)) `
        (DArray @(0.260,0.260,0.265,0.268,0.270,0.270,0.270,0.270,0.270,0.270)) `
        (DArray @(0.051,0.051,0.051,0.050,0.050,0.050,0.050,0.050,0.050,0.050)) `
        (DArray @(0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065)) `
        (DArray @(0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035)) `
        (DArray @(0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010)) `
        (DArray @(0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200)) 160
    New-Scenario 'O3' 'Competitive Erosion' 0.26 0.020 `
        (DArray @(-0.02,-0.01,0,0.01,0.01,0.02,0.02,0.02,0.02,0.02)) `
        (DArray @(0.245,0.240,0.235,0.230,0.230,0.231,0.232,0.233,0.234,0.235)) `
        (DArray @(0.051,0.051,0.050,0.050,0.050,0.049,0.048,0.047,0.046,0.045)) `
        (DArray @(0.062,0.062,0.061,0.060,0.060,0.059,0.058,0.057,0.056,0.055)) `
        (DArray @(0.035,0.034,0.033,0.032,0.030,0.030,0.030,0.030,0.030,0.030)) `
        (DArray @(0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015)) `
        (DArray @(0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205,0.205)) 0
    New-Scenario 'O4' 'Safety Restriction' 0.06 0.015 `
        (DArray @(-0.05,-0.03,-0.02,0,0,0.01,0.01,0.01,0.01,0.01)) `
        (DArray @(0.180,0.170,0.180,0.190,0.200,0.204,0.208,0.212,0.216,0.220)) `
        (DArray @(0.055,0.055,0.055,0.055,0.055,0.054,0.053,0.052,0.051,0.050)) `
        (DArray @(0.055,0.055,0.055,0.055,0.055,0.055,0.055,0.055,0.055,0.055)) `
        (DArray @(0.015,0.015,0.015,0.015,0.015,0.018,0.021,0.024,0.027,0.030)) `
        (DArray @(0.025,0.025,0.025,0.025,0.025,0.023,0.021,0.019,0.017,0.015)) `
        (DArray @(0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210,0.210)) 0
)

function Copy-ScenarioPreFade([pscustomobject]$S) {
    $copy = [pscustomobject]@{}
    foreach ($p in $S.PSObject.Properties) {
        if ($p.Value -is [array]) { $copy | Add-Member NoteProperty $p.Name $p.Value.Clone() }
        else { $copy | Add-Member NoteProperty $p.Name $p.Value }
    }
    foreach ($name in @('Growth','NIMargin','DARatio','CapexRatio','WCRatio','OtherRatio','TaxRate')) {
        for ($i=5;$i -lt 10;$i++) { $copy.$name[$i] = $copy.$name[4] }
    }
    return $copy
}

function Calculate {
    param([pscustomobject]$S,[ValidateSet('Original','StableNWC')][string]$WCMethod,[bool]$CapTerminalRONIC)

    [decimal]$revenue = $BaseRevenue
    [decimal]$nwc = $OpeningNWC
    [decimal]$debt = $OpeningDebt
    [decimal]$df = 1
    [decimal]$pv = 0
    [decimal]$pv0 = 0
    [decimal]$lastNOPAT = 0
    $rows = @()

    for ($i=0;$i -lt 10;$i++) {
        [decimal]$priorRevenue = $revenue
        $revenue = $priorRevenue * (1 + $S.Growth[$i])
        [decimal]$ni = $revenue * $S.NIMargin[$i]
        [decimal]$interest = $debt * $InterestRates[$i]
        [decimal]$pretax = $ni / (1 - $S.TaxRate[$i])
        [decimal]$ebit = $pretax + $interest
        [decimal]$nopat = $ebit * (1 - $S.TaxRate[$i])
        [decimal]$da = $revenue * $S.DARatio[$i]
        [decimal]$capex = $revenue * $S.CapexRatio[$i]
        [decimal]$wc = 0
        if ($WCMethod -eq 'Original') { $wc = $revenue * $S.WCRatio[$i] }
        else { $wc = ($revenue * $StableNWCRatio) - $nwc }
        [decimal]$other = $revenue * $S.OtherRatio[$i]
        if ($i -eq 0) { $other += $S.P1Acquisition }
        [decimal]$netInvestment = $capex - $da + $wc + $other
        [decimal]$borrowing = $L * $netInvestment
        [decimal]$ownerCash = $ni - $netInvestment + $borrowing
        [decimal]$ownerCash0 = $ni - $netInvestment
        $nwc += $wc
        $debt += $borrowing
        $df *= (1 + $R)
        $pv += $ownerCash / $df
        $pv0 += $ownerCash0 / $df
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue;NI=$ni;NOPAT=$nopat;DA=$da;Capex=$capex;
            WC=$wc;Other=$other;NetInvestment=$netInvestment;Borrowing=$borrowing;OwnerCash=$ownerCash;
            NWC=$nwc;NWCRatio=$nwc/$revenue;Debt=$debt;DF=$df}
        $lastNOPAT = $nopat
    }

    [decimal]$terminalRevenue = $revenue * (1 + $S.G)
    [decimal]$terminalNI = $terminalRevenue * $S.NIMargin[9]
    [decimal]$terminalInterest = $debt * $TerminalInterestRate
    [decimal]$terminalPretax = $terminalNI / (1 - $S.TaxRate[9])
    [decimal]$terminalEBIT = $terminalPretax + $terminalInterest
    [decimal]$terminalNOPAT = $terminalEBIT * (1 - $S.TaxRate[9])
    [decimal]$terminalDA = $terminalRevenue * $S.DARatio[9]
    [decimal]$terminalCapex = $terminalRevenue * $S.CapexRatio[9]
    [decimal]$terminalOther = $terminalRevenue * $S.OtherRatio[9]
    [decimal]$terminalWC = 0
    if ($WCMethod -eq 'Original') { $terminalWC = $terminalRevenue * $S.WCRatio[9] }
    else { $terminalWC = ($terminalRevenue * $StableNWCRatio) - $nwc }
    [decimal]$terminalNetInvestmentUncapped = $terminalCapex - $terminalDA + $terminalWC + $terminalOther
    [decimal]$terminalNetInvestment = $terminalNetInvestmentUncapped
    [decimal]$uncappedRONIC = $S.G / ($terminalNetInvestmentUncapped / $terminalNOPAT)
    [bool]$capApplied = $false
    if ($CapTerminalRONIC -and $uncappedRONIC -gt $R) {
        $terminalNetInvestment = $terminalNOPAT * $S.G / $R
        $capApplied = $true
    }
    [decimal]$terminalBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNI - $terminalNetInvestment + $terminalBorrowing
    [decimal]$terminalOwnerCash0 = $terminalNI - $terminalNetInvestment
    [decimal]$terminalValue = $terminalOwnerCash / ($R - $S.G)
    [decimal]$terminalValue0 = $terminalOwnerCash0 / ($R - $S.G)
    [decimal]$pvTerminal = $terminalValue / $df
    [decimal]$pvTerminal0 = $terminalValue0 / $df
    [decimal]$equity = $pv + $pvTerminal + $ExcessAssets
    [decimal]$equity0 = $pv0 + $pvTerminal0 + $ExcessAssets
    [decimal]$finalRONIC = $S.G / ($terminalNetInvestment / $terminalNOPAT)

    # Recompute the full bridge and terminal totals as identities.
    [decimal]$bridgeCheck = $terminalOwnerCash - ($terminalNI - $terminalNetInvestment + $terminalBorrowing)
    if ([math]::Abs($bridgeCheck) -gt [decimal]0.0000001) { throw "$($S.ID) bridge check failed." }
    if ([math]::Abs(($rows[-1].NWC / $rows[-1].Revenue) - $rows[-1].NWCRatio) -gt [decimal]0.0000001) { throw "$($S.ID) NWC check failed." }

    [pscustomobject]@{Scenario=$S;Method=$WCMethod;Cap=$CapTerminalRONIC;Rows=$rows;PVFlows=$pv;
        PVTerminal=$pvTerminal;TerminalValue=$terminalValue;Equity=$equity;PerShare=$equity/$Shares;PerShare0=$equity0/$Shares;
        TerminalRevenue=$terminalRevenue;TerminalNI=$terminalNI;TerminalNOPAT=$terminalNOPAT;
        TerminalWC=$terminalWC;TerminalNetInvestmentUncapped=$terminalNetInvestmentUncapped;
        TerminalNetInvestment=$terminalNetInvestment;TerminalBorrowing=$terminalBorrowing;
        TerminalOwnerCash=$terminalOwnerCash;UncappedRONIC=$uncappedRONIC;FinalRONIC=$finalRONIC;
        CapApplied=$capApplied;Year10NWCRatio=$rows[-1].NWCRatio;Year10NWC=$rows[-1].NWC;
        LastNOPAT=$lastNOPAT}
}

# Re-derived TTM baseline. Revenue and NI use recast FY2025; other lines remain
# mixed basis because Zoetis has not published recast annual cash-flow detail.
$TTM = [ordered]@{}
$TTM.Revenue = [decimal]9353 + [decimal]7121 - [decimal]7094
$TTM.NetIncome = [decimal]2583 + [decimal]1883 - [decimal]2049
$TTM.DA = [decimal]487 + [decimal]357 - [decimal]365
$TTM.Capex = [decimal]621 + [decimal]334 - [decimal]462
$TTM.WCInvestment = [decimal]408 + [decimal]583 - [decimal]527
$TTM.OtherReinvestment = [decimal]24 + [decimal]155 - [decimal]10
$TTM.NetBorrowing = [decimal]2498 + [decimal]0 - [decimal]498
$TTM.OwnerCashPreBorrow = $TTM.NetIncome + $TTM.DA - $TTM.Capex - $TTM.WCInvestment - $TTM.OtherReinvestment
$TTM.OwnerCash = $TTM.OwnerCashPreBorrow + $TTM.NetBorrowing

$ReportedNWC = @(
    [pscustomobject]@{Period='2023-12-31';Revenue=[decimal]8544;NWC=[decimal](1304+2564+434-411-683-382-110-102)},
    [pscustomobject]@{Period='2024-12-31';Revenue=[decimal]9256;NWC=[decimal](1316+2306+377-433-746-441-93-125)},
    [pscustomobject]@{Period='2025-12-31 recast';Revenue=[decimal]9353;NWC=[decimal](1409+2464+450-445-841-401-145-109)},
    [pscustomobject]@{Period='2026-09-30';Revenue=[decimal]9380;NWC=[decimal](1692+2536+532-419-899-300-201-113)}
)

$Original = @(); $Stable = @(); $Final = @(); $PreFade = @()
foreach ($s in $Scenarios) {
    $Original += Calculate $s 'Original' $false
    $Stable += Calculate $s 'StableNWC' $false
    $Final += Calculate $s 'StableNWC' $true
    $PreFade += Calculate (Copy-ScenarioPreFade $s) 'Original' $false
}

[decimal]$probSum=0; [decimal]$wOriginal=0; [decimal]$wStable=0; [decimal]$wFinal=0
[decimal]$wOriginal0=0; [decimal]$wFinal0=0
for ($i=0;$i -lt $Scenarios.Count;$i++) {
    $p=$Scenarios[$i].Probability; $probSum += $p
    $wOriginal += $p*$Original[$i].PerShare; $wStable += $p*$Stable[$i].PerShare; $wFinal += $p*$Final[$i].PerShare
    $wOriginal0 += $p*$Original[$i].PerShare0; $wFinal0 += $p*$Final[$i].PerShare0
}
if ([math]::Abs($probSum-1) -gt [decimal]0.000000001) { throw "Probability check failed: $probSum" }

function N([decimal]$x,[int]$d=2) { return $x.ToString("N$d") }
function Pc([decimal]$x,[int]$d=2) { return ($x*100).ToString("N$d")+'%' }

Write-Output "DECIMAL_TEST=2+3=$([decimal]2+[decimal]3)"
Write-Output "RATE=$(Pc $R) TREASURY=$(Pc $Treasury10Y) ERP=$(Pc $ImpliedERP)"
Write-Output "L=$(Pc $L 6) OPENING_REPORTED_DATE_IC=$(N $OpeningInvestedCapitalReportedDate 3)"
Write-Output "PROBABILITY_SUM=$(N $probSum 9)"
[decimal]$DF1 = 1 + $R
[decimal]$DF10 = 1
1..10 | ForEach-Object { $DF10 *= (1 + $R) }
Write-Output "TIMING|Valuation=$($ValuationDate.ToString('yyyy-MM-dd'))|P1End=$($ValuationDate.AddYears(1).ToString('yyyy-MM-dd'))|DF1=$(N $DF1 9)|P10End=$($ValuationDate.AddYears(10).ToString('yyyy-MM-dd'))|DF10=$(N $DF10 9)"
Write-Output "TTM_REVENUE=$($TTM.Revenue) TTM_NI=$($TTM.NetIncome) TTM_DA=$($TTM.DA) TTM_CAPEX=$($TTM.Capex) TTM_WC=$($TTM.WCInvestment) TTM_OTHER=$($TTM.OtherReinvestment) TTM_BORROW=$($TTM.NetBorrowing) TTM_OCF_PREBORROW=$($TTM.OwnerCashPreBorrow) TTM_OCF=$($TTM.OwnerCash)"
Write-Output "REPORTED_NWC_HISTORY"
foreach($x in $ReportedNWC){ Write-Output "$($x.Period)|Revenue=$(N $x.Revenue 1)|NWC=$(N $x.NWC 1)|NWC/Sales=$(Pc ($x.NWC/$x.Revenue) 2)" }
Write-Output "VALUATION_DATE_TARGET_NWC_RATIO=$(Pc $StableNWCRatio 4)"
Write-Output "POST_BALANCE_SHEET_SHARE_PROXY|Decline=$(N $PostBalanceSheetShareDecline 6)m|Q3AveragePrice=$(N $Q3AverageRepurchasePrice 2)|Cash=$(N $PostBalanceSheetCashProxy 3)m|PerShare=$(N $PostBalanceSheetPerShareProxy 6)"
[decimal]$GuidanceRevenueMid = 9270
[decimal]$Q3RevenueRun = 9564
[decimal]$Q3NormalizedNIMargin = ([decimal]2784 / [decimal]9564)
[decimal]$Q3CapexRun = 428
[decimal]$Q3DARun = 476
Write-Output "PERIOD1_RECHECK"
Write-Output "ID|Revenue|vs guidance midpoint|vs Q3 annualized|NI margin|vs normalized NI margin|Capex|vs Q3 capex|D&A|vs Q3 D&A"
foreach($x in $Original){
    $row=$x.Rows[0]
    Write-Output "$($x.Scenario.ID)|$(N $row.Revenue 2)|$(Pc (($row.Revenue/$GuidanceRevenueMid)-1) 2)|$(Pc (($row.Revenue/$Q3RevenueRun)-1) 2)|$(Pc ($row.NI/$row.Revenue) 2)|$(Pc ((($row.NI/$row.Revenue)/$Q3NormalizedNIMargin)-1) 2)|$(N $row.Capex 2)|$(Pc (($row.Capex/$Q3CapexRun)-1) 2)|$(N $row.DA 2)|$(Pc (($row.DA/$Q3DARun)-1) 2)"
}

Write-Output "RECOMPUTATION_AND_CORRECTIONS"
Write-Output "ID|Original|StableNWC|FinalCapped|R1 effect|R2 effect|Original 0 borrow|Final 0 borrow|Original Y10 NWC/Sales|Final Y10 NWC/Sales|Pre-fade original"
for($i=0;$i -lt $Scenarios.Count;$i++){
    Write-Output "$($Scenarios[$i].ID)|$(N $Original[$i].PerShare 6)|$(N $Stable[$i].PerShare 6)|$(N $Final[$i].PerShare 6)|$(N ($Stable[$i].PerShare-$Original[$i].PerShare) 6)|$(N ($Final[$i].PerShare-$Stable[$i].PerShare) 6)|$(N $Original[$i].PerShare0 6)|$(N $Final[$i].PerShare0 6)|$(Pc $Original[$i].Year10NWCRatio 4)|$(Pc $Final[$i].Year10NWCRatio 4)|$(N $PreFade[$i].PerShare 6)"
}
Write-Output "WEIGHTED|$(N $wOriginal 6)|$(N $wStable 6)|$(N $wFinal 6)|$(N ($wStable-$wOriginal) 6)|$(N ($wFinal-$wStable) 6)|$(N $wOriginal0 6)|$(N $wFinal0 6)"

Write-Output "TERMINAL_TEST"
Write-Output "ID|Terminal revenue|NI|NOPAT|WC investment|Uncapped net investment|Capped net investment|Uncapped RONIC|Final RONIC|Cap applied|Net borrowing|Owner cash"
for($i=0;$i -lt $Scenarios.Count;$i++){
    $x=$Final[$i]
    Write-Output "$($Scenarios[$i].ID)|$(N $x.TerminalRevenue 3)|$(N $x.TerminalNI 3)|$(N $x.TerminalNOPAT 3)|$(N $x.TerminalWC 3)|$(N $x.TerminalNetInvestmentUncapped 3)|$(N $x.TerminalNetInvestment 3)|$(Pc $x.UncappedRONIC 4)|$(Pc $x.FinalRONIC 4)|$($x.CapApplied)|$(N $x.TerminalBorrowing 3)|$(N $x.TerminalOwnerCash 3)"
}

Write-Output "FINAL_DCF_BRIDGE"
Write-Output "ID|PV explicit|Terminal value at T10|PV terminal|Excess assets|Equity value|Per share|Per share 0 borrow"
foreach($x in $Final){
    Write-Output "$($x.Scenario.ID)|$(N $x.PVFlows 3)|$(N $x.TerminalValue 3)|$(N $x.PVTerminal 3)|$(N $ExcessAssets 3)|$(N $x.Equity 3)|$(N $x.PerShare 6)|$(N $x.PerShare0 6)"
}

Write-Output "WORKING_CAPITAL_CORRECTED_SCHEDULES"
foreach($x in $Final){
    Write-Output "=== $($x.Scenario.ID) $($x.Scenario.Name) ==="
    Write-Output "T|Revenue|NI|D&A|Capex|WC investment|Other reinvestment|Net investment|Net borrowing|Owner cash|NWC|NWC/Sales|Debt"
    foreach($row in $x.Rows){
        Write-Output "$($row.Period)|$(N $row.Revenue 2)|$(N $row.NI 2)|$(N $row.DA 2)|$(N $row.Capex 2)|$(N $row.WC 2)|$(N $row.Other 2)|$(N $row.NetInvestment 2)|$(N $row.Borrowing 2)|$(N $row.OwnerCash 2)|$(N $row.NWC 2)|$(Pc $row.NWCRatio 4)|$(N $row.Debt 2)"
    }
}
