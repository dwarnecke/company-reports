# Sprouts Farmers Market (SFM) model-stage DCF
# All monetary amounts are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal-arithmetic test.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

function D([double]$x) { return [decimal]$x }
function Pct([decimal]$x) { return [decimal]100 * $x }
function R3([decimal]$x) { return [math]::Round($x, 3) }
function R4([decimal]$x) { return [math]::Round($x, 4) }

# Constants at the valuation date.
$valuationDate = [datetime]'2026-11-09'
$treasury10y = [decimal]0.0488
$impliedErp = [decimal]0.0441
$r = $treasury10y + $impliedErp
$shares = [decimal]92.770635
$excessAssets = [decimal]28.664
$operatingCash = [decimal]200.000
$latestEquity = [decimal]1529.328
$latestDebt = [decimal]133.086
$latestInvestedCapital = $latestEquity + $latestDebt - $excessAssets
$L = $latestDebt / $latestInvestedCapital

# Latest operating balance-sheet components at 2026-09-27.
$latestNwc = ([decimal]31.539 + [decimal]440.434 + [decimal]35.229) -
    ([decimal]224.740 + [decimal]272.845 + [decimal]65.501)
$latestLongTermOperatingAssetsNet = $latestInvestedCapital - $operatingCash - $latestNwc

# Roll the latest balance sheet to the valuation date. The 43-day stub is not a
# future cash receipt. D&A and cash capex use the latest-quarter annualized rates;
# normalized working-capital investment is zero because quarterly timing dominates.
$stubDays = [decimal](($valuationDate - [datetime]'2026-09-27').Days)
$stubDandA = [decimal]190.880 * $stubDays / [decimal]365
$stubCapex = [decimal]377.212 * $stubDays / [decimal]365
$stubWcInvestment = [decimal]0
$stubOtherReinvestment = [decimal]0
$stubNetInvestment = $stubCapex - $stubDandA + $stubWcInvestment + $stubOtherReinvestment
$openingInvestedCapital = $latestInvestedCapital + $stubNetInvestment
$openingDebt = $latestDebt + $L * $stubNetInvestment
$openingNwc = $latestNwc + $stubWcInvestment
$openingLongTermOperatingAssetsNet = $latestLongTermOperatingAssetsNet + $stubCapex - $stubDandA + $stubOtherReinvestment

# Period-one revenue is built from the part of guided fiscal Q4 after the
# valuation date plus 310/365 of the next annual run rate.
$fy2025Revenue = [decimal]8806.159
$fy2026Guided52WeekRevenue = $fy2025Revenue * ([decimal]1 + [decimal]0.043)
$q4ExtraWeekRevenue = [decimal]190.000
$q4Full14WeekRevenue = ($fy2026Guided52WeekRevenue - [decimal]6959.703) + $q4ExtraWeekRevenue
$q4Days = [decimal]98
$q4DaysAfterValuation = [decimal]55
$nextYearDaysInP1 = [decimal]310
$p1GuidedStubRevenue = $q4Full14WeekRevenue * $q4DaysAfterValuation / $q4Days
$openingStoreEstimate = [decimal]504 + ([decimal]42 - ([decimal]504 - [decimal]477)) * $stubDays / $q4Days
$unitContribution = [decimal]0.65

# Outcome definitions. The growth arrays are transactions, ticket and net unit
# growth. The P1 annual run-rate growth is used only for the 310-day component.
$outcomeDefs = @(
    [pscustomobject]@{
        ID='O1'; Name='Engagement Flywheel'; Probability=[decimal]0.20; P1AnnualRunGrowth=[decimal]0.075; G=[decimal]0.025; DefaultPeriod=0
        Txn=@(0.005,0.012,0.018,0.022,0.025,0.025,0.023,0.020,0.018,0.015) | ForEach-Object {[decimal]$_}
        Ticket=@(0.015,0.015,0.015,0.012,0.010,0.010,0.010,0.008,0.007,0.005) | ForEach-Object {[decimal]$_}
        Unit=@(0.095,0.095,0.090,0.085,0.080,0.075,0.070,0.060,0.050,0.035) | ForEach-Object {[decimal]$_}
        Gross=@(0.378,0.380,0.383,0.385,0.387,0.388,0.388,0.388,0.388,0.388) | ForEach-Object {[decimal]$_}
        Ebit=@(0.062,0.065,0.069,0.072,0.075,0.077,0.079,0.082,0.081,0.080) | ForEach-Object {[decimal]$_}
        DandA=@(0.0205,0.0200,0.0195,0.0190,0.0185,0.0182,0.0180,0.0180,0.0180,0.0180) | ForEach-Object {[decimal]$_}
        Capex=@(0.0380,0.0360,0.0340,0.0320,0.0290,0.0290,0.0285,0.0280,0.0275,0.0270) | ForEach-Object {[decimal]$_}
        WcDeltaRate=@(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005) | ForEach-Object {[decimal]$_}
        Sbc=@(0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035) | ForEach-Object {[decimal]$_}
        Closures=@(0,0,0,0,0,0,0,0,0,0)
        Engage=@(0,0,1,1,1,1,1,1,1,1); Supply=@(0,1,1,1,1,1,1,1,1,1)
    },
    [pscustomobject]@{
        ID='O2'; Name='Price Repair'; Probability=[decimal]0.50; P1AnnualRunGrowth=[decimal]0.050; G=[decimal]0.025; DefaultPeriod=0
        Txn=@(-0.005,0.000,0.005,0.008,0.010,0.010,0.008,0.006,0.005,0.003) | ForEach-Object {[decimal]$_}
        Ticket=@(0.015,0.012,0.010,0.010,0.010,0.008,0.008,0.007,0.006,0.005) | ForEach-Object {[decimal]$_}
        Unit=@(0.080,0.075,0.070,0.065,0.060,0.055,0.050,0.045,0.040,0.035) | ForEach-Object {[decimal]$_}
        Gross=@(0.372,0.374,0.376,0.377,0.378,0.378,0.378,0.378,0.378,0.378) | ForEach-Object {[decimal]$_}
        Ebit=@(0.058,0.060,0.062,0.063,0.064,0.064,0.064,0.063,0.062,0.062) | ForEach-Object {[decimal]$_}
        DandA=@(0.0205,0.0200,0.0195,0.0190,0.0185,0.0183,0.0182,0.0181,0.0180,0.0180) | ForEach-Object {[decimal]$_}
        Capex=@(0.0370,0.0360,0.0350,0.0330,0.0300,0.0295,0.0290,0.0290,0.0290,0.0290) | ForEach-Object {[decimal]$_}
        WcDeltaRate=@(0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010) | ForEach-Object {[decimal]$_}
        Sbc=@(0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035,0.0035) | ForEach-Object {[decimal]$_}
        Closures=@(0,0,0,0,0,0,0,0,0,0)
        Engage=@(0,0,0,0,0,0,0,0,0,0); Supply=@(0,1,1,1,1,1,1,1,1,1)
    },
    [pscustomobject]@{
        ID='O3'; Name='Expansion Retrenchment'; Probability=[decimal]0.28; P1AnnualRunGrowth=[decimal]0.010; G=[decimal]0.010; DefaultPeriod=0
        Txn=@(-0.025,-0.020,-0.015,-0.010,-0.005,0.000,0.000,0.000,0.000,0.000) | ForEach-Object {[decimal]$_}
        Ticket=@(0.020,0.015,0.010,0.005,0.005,0.005,0.005,0.005,0.005,0.005) | ForEach-Object {[decimal]$_}
        Unit=@(0.050,0.030,0.010,-0.020,-0.020,-0.010,0.000,0.005,0.005,0.005) | ForEach-Object {[decimal]$_}
        Gross=@(0.365,0.358,0.355,0.355,0.356,0.358,0.360,0.360,0.360,0.360) | ForEach-Object {[decimal]$_}
        Ebit=@(0.045,0.035,0.025,0.015,0.020,0.025,0.030,0.032,0.034,0.033) | ForEach-Object {[decimal]$_}
        DandA=@(0.0205,0.0210,0.0210,0.0210,0.0205,0.0205,0.0200,0.0200,0.0200,0.0200) | ForEach-Object {[decimal]$_}
        Capex=@(0.0320,0.0280,0.0240,0.0220,0.0210,0.0210,0.0220,0.0230,0.0240,0.0245) | ForEach-Object {[decimal]$_}
        WcDeltaRate=@(0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020) | ForEach-Object {[decimal]$_}
        Sbc=@(0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030,0.0030) | ForEach-Object {[decimal]$_}
        Closures=@(0,0,5,15,30,45,55,60,65,70)
        Engage=@(0,0,0,0,0,0,0,0,0,0); Supply=@(0,0,0,0,0,0,0,0,0,0)
    },
    [pscustomobject]@{
        ID='O4'; Name='Financing Failure'; Probability=[decimal]0.02; P1AnnualRunGrowth=[decimal]-0.020; G=[decimal]0; DefaultPeriod=4
        Txn=@(-0.040,-0.060,-0.080,-0.100,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
        Ticket=@(0.020,0.010,0.000,0.000,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
        Unit=@(0.020,-0.050,-0.100,-0.200,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
        Gross=@(0.350,0.330,0.300,0.250,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
        Ebit=@(0.025,0.000,-0.050,-0.120,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
        DandA=@(0.0210,0.0210,0.0210,0.0200,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
        Capex=@(0.0300,0.0200,0.0120,0.0050,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
        WcDeltaRate=@(0.020,0.020,0.020,0.020,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
        Sbc=@(0.0020,0.0020,0.0020,0.0020,0,0,0,0,0,0) | ForEach-Object {[decimal]$_}
        Closures=@(5,25,60,150,150,150,150,150,150,150)
        Engage=@(0,0,0,0,0,0,0,0,0,0); Supply=@(0,0,0,0,0,0,0,0,0,0)
    }
)

function Get-DebtRate([int]$period) {
    if ($period -le 3) { return [decimal]0.0525 }
    return [decimal]0.0550
}

function Build-Schedule($def, [decimal]$borrowShare) {
    $rows = @()
    $revenue = [decimal]0
    $priorRevenue = $fy2026Guided52WeekRevenue
    $stores = $openingStoreEstimate
    $debt = $openingDebt
    $nwc = $openingNwc
    $longAssets = $openingLongTermOperatingAssetsNet
    $ic = $openingInvestedCapital
    $discountFactor = [decimal]1
    $restructuringLatched = $false
    $positiveTxnFromP5 = 0
    for ($p = 1; $p -le 10; $p++) {
        $i = $p - 1
        $periodEnd = $valuationDate.AddYears($p)
        $openingDebtForPeriod = $debt
        $openingIcForPeriod = $ic
        if ($def.DefaultPeriod -gt 0 -and $p -gt $def.DefaultPeriod) {
            $discountFactor = $discountFactor * ([decimal]1 + $r)
            $rows += [pscustomobject]@{
                Period=$p; EndDate=$periodEnd.ToString('yyyy-MM-dd'); Revenue=[decimal]0; Txn=[decimal]0; Ticket=[decimal]0; Comp=[decimal]0; UnitGrowth=[decimal]0; Stores=[decimal]0
                GrossProfit=[decimal]0; GrossMargin=[decimal]0; SgaExDandA=[decimal]0; DandA=[decimal]0; Ebit=[decimal]0; EbitMargin=[decimal]0; Sbc=[decimal]0
                Interest=[decimal]0; Pretax=[decimal]0; Tax=[decimal]0; NetIncome=[decimal]0; Capex=[decimal]0; WcInvestment=[decimal]0; OtherReinvestment=[decimal]0
                NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCash=[decimal]0; OwnerCashPreFin=[decimal]0; OwnerCashMargin=[decimal]0; OwnerCashPreFinMargin=[decimal]0
                OperatingCash=[decimal]0; Nwc=[decimal]0; LongAssets=[decimal]0; InvestedCapital=[decimal]0; Debt=[decimal]0; EquityBook=[decimal]0
                DiscountFactor=$discountFactor; PvOwnerCash=[decimal]0; CumClosures=$def.Closures[$i]; EngagePass=$def.Engage[$i]; SupplyPass=$def.Supply[$i]; PositiveTxnCount=$positiveTxnFromP5
                StoreCagr=[decimal]-1; InterestCoverage=[decimal]0; DefaultPass=1; RetrenchmentPass=1; FlywheelPass=0; Assigned=$def.ID
            }
            continue
        }
        $comp = ([decimal]1 + $def.Txn[$i]) * ([decimal]1 + $def.Ticket[$i]) - [decimal]1
        if ($p -eq 1) {
            $nextAnnualRun = $fy2026Guided52WeekRevenue * ([decimal]1 + $def.P1AnnualRunGrowth)
            $revenue = $p1GuidedStubRevenue + $nextAnnualRun * $nextYearDaysInP1 / [decimal]365
        } else {
            $growth = ([decimal]1 + $comp) * ([decimal]1 + $unitContribution * $def.Unit[$i]) - [decimal]1
            $revenue = $priorRevenue * ([decimal]1 + $growth)
        }
        $stores = $stores * ([decimal]1 + $def.Unit[$i])
        $grossProfit = $revenue * $def.Gross[$i]
        $dandA = $revenue * $def.DandA[$i]
        $ebit = $revenue * $def.Ebit[$i]
        $sgaExDandA = $grossProfit - $ebit - $dandA
        $sbc = $revenue * $def.Sbc[$i]
        $interest = $openingDebtForPeriod * (Get-DebtRate $p)
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * [decimal]0.255 } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $capex = $revenue * $def.Capex[$i]
        $wcInvestment = ($revenue - $priorRevenue) * $def.WcDeltaRate[$i]
        $otherReinvestment = [decimal]0
        $netInvestment = $capex - $dandA + $wcInvestment + $otherReinvestment
        $netBorrowing = $borrowShare * $netInvestment
        $ownerCashPreFin = $netIncome + $dandA - $capex - $wcInvestment - $otherReinvestment
        $ownerCash = $ownerCashPreFin + $netBorrowing
        $ownerCashMargin = if ($revenue -ne 0) { $ownerCash / $revenue } else { [decimal]0 }
        $ownerCashPreFinMargin = if ($revenue -ne 0) { $ownerCashPreFin / $revenue } else { [decimal]0 }
        $interestCoverage = if ($interest -ne 0) { ($ebit + $dandA) / $interest } else { [decimal]0 }
        $nwc += $wcInvestment
        $longAssets += $capex - $dandA + $otherReinvestment
        $ic = $operatingCash + $nwc + $longAssets
        $debt += $netBorrowing
        $equityBook = $ic - $debt
        $discountFactor = $discountFactor * ([decimal]1 + $r)
        $pvOwnerCash = $ownerCash / $discountFactor

        $defaultPass = if ($def.DefaultPeriod -gt 0 -and $p -ge $def.DefaultPeriod) { 1 } else { 0 }
        if ($p -ge 3) {
            $txnNegCount = 0; $cashLowCount = 0; $unitLowCount = 0
            foreach ($j in (($p-3)..($p-1))) {
                if ($def.Txn[$j] -lt 0) { $txnNegCount++ }
                if ($j -lt $rows.Count -and $rows[$j].OwnerCashPreFinMargin -lt [decimal]0.02) { $cashLowCount++ }
                elseif ($j -eq $i -and $ownerCashPreFinMargin -lt [decimal]0.02) { $cashLowCount++ }
                if ($def.Unit[$j] -le [decimal]0.02) { $unitLowCount++ }
            }
            if (($txnNegCount -ge 2 -and $cashLowCount -ge 2 -and $unitLowCount -ge 2) -or $def.Closures[$i] -ge 51) { $restructuringLatched = $true }
        }
        if ($p -ge 5 -and $def.Txn[$i] -gt 0) { $positiveTxnFromP5++ }
        $flywheelPass = 0
        $storeCagr = [decimal]([math]::Pow([double]($stores / $openingStoreEstimate), [double]([decimal]1/[decimal]$p)) - 1)
        if ($p -eq 10) {
            $p5CashMargin = $rows[4].OwnerCashMargin
            if ($def.Engage[4] -eq 1 -and $def.Supply[4] -eq 1 -and $positiveTxnFromP5 -ge 4 -and $storeCagr -ge [decimal]0.07 -and $p5CashMargin -ge [decimal]0.045 -and $ownerCashMargin -ge [decimal]0.045) { $flywheelPass = 1 }
        }
        $assigned = if ($defaultPass -eq 1) { 'O4' } elseif ($restructuringLatched) { 'O3' } elseif ($flywheelPass -eq 1) { 'O1' } else { 'O2' }
        $rows += [pscustomobject]@{
            Period=$p; EndDate=$periodEnd.ToString('yyyy-MM-dd'); Revenue=$revenue; Txn=$def.Txn[$i]; Ticket=$def.Ticket[$i]; Comp=$comp; UnitGrowth=$def.Unit[$i]; Stores=$stores
            GrossProfit=$grossProfit; GrossMargin=$def.Gross[$i]; SgaExDandA=$sgaExDandA; DandA=$dandA; Ebit=$ebit; EbitMargin=$def.Ebit[$i]; Sbc=$sbc
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; Capex=$capex; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashPreFin=$ownerCashPreFin; OwnerCashMargin=$ownerCashMargin; OwnerCashPreFinMargin=$ownerCashPreFinMargin
            OperatingCash=$operatingCash; Nwc=$nwc; LongAssets=$longAssets; InvestedCapital=$ic; Debt=$debt; EquityBook=$equityBook
            DiscountFactor=$discountFactor; PvOwnerCash=$pvOwnerCash; CumClosures=$def.Closures[$i]; EngagePass=$def.Engage[$i]; SupplyPass=$def.Supply[$i]; PositiveTxnCount=$positiveTxnFromP5
            StoreCagr=$storeCagr; InterestCoverage=$interestCoverage; DefaultPass=$defaultPass; RetrenchmentPass=([int]$restructuringLatched); FlywheelPass=$flywheelPass; Assigned=$assigned
        }
        $priorRevenue = $revenue
    }
    return ,$rows
}

function Get-Terminal($def, $schedule, [decimal]$borrowShare, [int]$ratioIndex, [decimal]$rate) {
    if ($def.DefaultPeriod -gt 0) { return $null }
    $p10 = $schedule[9]
    $revenue11 = $p10.Revenue * ([decimal]1 + $def.G)
    $ebit11 = $revenue11 * $def.Ebit[$ratioIndex]
    $dandA11 = $revenue11 * $def.DandA[$ratioIndex]
    $capex11 = $revenue11 * $def.Capex[$ratioIndex]
    $wc11 = ($revenue11 - $p10.Revenue) * $def.WcDeltaRate[$ratioIndex]
    $netInvestment11 = $capex11 - $dandA11 + $wc11
    $netBorrowing11 = $borrowShare * $netInvestment11
    $interest11 = $p10.Debt * (Get-DebtRate 10)
    $pretax11 = $ebit11 - $interest11
    $tax11 = if ($pretax11 -gt 0) { $pretax11 * [decimal]0.255 } else { [decimal]0 }
    $netIncome11 = $pretax11 - $tax11
    $ownerCash11 = $netIncome11 + $dandA11 - $capex11 - $wc11 + $netBorrowing11
    $nopat10 = $p10.Ebit * ([decimal]1 - [decimal]0.255)
    $nopat11 = $ebit11 * ([decimal]1 - [decimal]0.255)
    $reinvestmentRate = $netInvestment11 / $nopat10
    $ronicGrowth = $def.G / $reinvestmentRate
    $ronicBalance = ($nopat11 - $nopat10) / $netInvestment11
    $ic11 = $p10.InvestedCapital + $netInvestment11
    $totalReturn11 = $nopat11 / $ic11
    $tv = $ownerCash11 / ($rate - $def.G)
    return [pscustomobject]@{
        Revenue=$revenue11; EbitMargin=$def.Ebit[$ratioIndex]; DandARatio=$def.DandA[$ratioIndex]; CapexRatio=$def.Capex[$ratioIndex]
        Ebit=$ebit11; Nopat=$nopat11; DandA=$dandA11; Capex=$capex11; WcInvestment=$wc11; NetInvestment=$netInvestment11; NetBorrowing=$netBorrowing11
        NetIncome=$netIncome11; OwnerCash=$ownerCash11; ReinvestmentRate=$reinvestmentRate; RonicGrowth=$ronicGrowth; RonicBalance=$ronicBalance
        InvestedCapital=$ic11; TotalReturn=$totalReturn11; TerminalValue=$tv
    }
}

function Get-Valuation($def, $schedule, [decimal]$borrowShare, [int]$ratioIndex, [decimal]$rate) {
    $df = [decimal]1
    $pvExplicit = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $df *= ([decimal]1 + $rate)
        $pvExplicit += $schedule[$i].OwnerCash / $df
    }
    $terminal = Get-Terminal $def $schedule $borrowShare $ratioIndex $rate
    $pvTerminal = [decimal]0
    if ($null -ne $terminal) { $pvTerminal = $terminal.TerminalValue / $df }
    $unfloored = $pvExplicit + $pvTerminal + $excessAssets
    $equityValue = if ($unfloored -lt 0) { [decimal]0 } else { $unfloored }
    return [pscustomobject]@{ PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; ExcessAssets=$excessAssets; Unfloored=$unfloored; EquityValue=$equityValue; PerShare=$equityValue/$shares; Terminal=$terminal }
}

$models = @()
foreach ($def in $outcomeDefs) {
    $schedule = Build-Schedule $def $L
    $zeroBorrowSchedule = Build-Schedule $def ([decimal]0)
    $baseVal = Get-Valuation $def $schedule $L 9 $r
    $zeroBorrowVal = Get-Valuation $def $zeroBorrowSchedule ([decimal]0) 9 $r
    $lowRateVal = Get-Valuation $def $schedule $L 9 ($r - [decimal]0.01)
    $highRateVal = Get-Valuation $def $schedule $L 9 ($r + [decimal]0.01)
    $preFadeVal = Get-Valuation $def $schedule $L 5 $r
    $models += [pscustomobject]@{ Def=$def; Schedule=$schedule; ZeroBorrowSchedule=$zeroBorrowSchedule; Base=$baseVal; ZeroBorrow=$zeroBorrowVal; LowRate=$lowRateVal; HighRate=$highRateVal; PreFade=$preFadeVal }
}

$probSum = [decimal]0; $weightedPerShare = [decimal]0
foreach ($m in $models) { $probSum += $m.Def.Probability; $weightedPerShare += $m.Def.Probability * $m.Base.PerShare }
if ([math]::Abs([double]($probSum - [decimal]1)) -gt 0.000000001) { throw 'Probability sum failed' }

Write-Output "Decimal test: 2 + 3 = $known"
Write-Output "Constants"
"r {0:N4}% = Treasury {1:N4}% + ERP {2:N4}%" -f (Pct $r),(Pct $treasury10y),(Pct $impliedErp)
"Latest invested capital {0:N3}; debt {1:N3}; L {2:N6}%" -f $latestInvestedCapital,$latestDebt,(Pct $L)
"Valuation-date opening IC {0:N3}; opening debt {1:N3}; diluted shares {2:N6}; excess assets {3:N3}" -f $openingInvestedCapital,$openingDebt,$shares,$excessAssets
"Stub days {0:N0}; D&A {1:N3}; capex {2:N3}; net investment {3:N3}" -f $stubDays,$stubDandA,$stubCapex,$stubNetInvestment
"P1 guided Q4 stub revenue {0:N3}; starting store estimate {1:N3}" -f $p1GuidedStubRevenue,$openingStoreEstimate

foreach ($m in $models) {
    $def = $m.Def; $s = $m.Schedule
    Write-Output ""
    Write-Output ("===== {0} {1} =====" -f $def.ID,$def.Name)
    Write-Output "Revenue drivers and partition tests"
    $s | Select-Object Period,EndDate,@{n='Revenue';e={R3 $_.Revenue}},@{n='TxnPct';e={R3 (Pct $_.Txn)}},@{n='PreFinOCFPct';e={R3 (Pct $_.OwnerCashPreFinMargin)}},@{n='UnitPct';e={R3 (Pct $_.UnitGrowth)}},@{n='StoreCAGR';e={R3 (Pct $_.StoreCagr)}},CumClosures,EngagePass,SupplyPass,PositiveTxnCount,DefaultPass,RetrenchmentPass,FlywheelPass,Assigned | Format-Table -AutoSize
    Write-Output "Income statement"
    $s | Select-Object Period,EndDate,@{n='Revenue';e={R3 $_.Revenue}},@{n='GrossProfit';e={R3 $_.GrossProfit}},@{n='SGAexDA';e={R3 $_.SgaExDandA}},@{n='DandA';e={R3 $_.DandA}},@{n='EBIT';e={R3 $_.Ebit}},@{n='Interest';e={R3 $_.Interest}},@{n='Pretax';e={R3 $_.Pretax}},@{n='Tax';e={R3 $_.Tax}},@{n='NICommon';e={R3 $_.NetIncome}},@{n='SBCmemo';e={R3 $_.Sbc}} | Format-Table -AutoSize
    Write-Output "Owner cash flow bridge"
    $s | Select-Object Period,EndDate,@{n='NI';e={R3 $_.NetIncome}},@{n='PlusDA';e={R3 $_.DandA}},@{n='LessCapex';e={R3 $_.Capex}},@{n='LessWC';e={R3 $_.WcInvestment}},@{n='LessOther';e={R3 $_.OtherReinvestment}},@{n='PlusNetBorrow';e={R3 $_.NetBorrowing}},@{n='OwnerCash';e={R3 $_.OwnerCash}},@{n='MarginPct';e={R3 (Pct $_.OwnerCashMargin)}},@{n='PV';e={R3 $_.PvOwnerCash}} | Format-Table -AutoSize
    Write-Output "Operating balance sheet"
    $s | Select-Object Period,EndDate,@{n='OpCash';e={R3 $_.OperatingCash}},@{n='NWC';e={R3 $_.Nwc}},@{n='NetLongAssets';e={R3 $_.LongAssets}},@{n='InvestedCapital';e={R3 $_.InvestedCapital}},@{n='Debt';e={R3 $_.Debt}},@{n='EquityBook';e={R3 $_.EquityBook}} | Format-Table -AutoSize
    if ($null -ne $m.Base.Terminal) {
        $t = $m.Base.Terminal
        "Terminal: revenue {0:N3}; EBIT margin {1:N3}%; D&A {2:N3}; capex {3:N3}; WC investment {4:N3}; net investment {5:N3}; owner cash {6:N3}" -f $t.Revenue,(Pct $t.EbitMargin),$t.DandA,$t.Capex,$t.WcInvestment,$t.NetInvestment,$t.OwnerCash
        "Terminal: reinvestment rate {0:N3}%; RONIC g/RR {1:N3}%; balance-sheet incremental RONIC {2:N3}%; total NOPAT/IC {3:N3}%" -f (Pct $t.ReinvestmentRate),(Pct $t.RonicGrowth),(Pct $t.RonicBalance),(Pct $t.TotalReturn)
    }
    "Valuation: PV explicit {0:N3}; PV terminal {1:N3}; excess assets {2:N3}; unfloored equity {3:N3}; per share {4:N3}" -f $m.Base.PvExplicit,$m.Base.PvTerminal,$excessAssets,$m.Base.Unfloored,$m.Base.PerShare
    "Sensitivities per share: r-100bp {0:N3}; r+100bp {1:N3}; zero net borrowing {2:N3}; P6 ratios held in terminal {3:N3}" -f $m.LowRate.PerShare,$m.HighRate.PerShare,$m.ZeroBorrow.PerShare,$m.PreFade.PerShare
}

Write-Output ""
Write-Output "Outcome values"
$models | ForEach-Object { [pscustomobject]@{ ID=$_.Def.ID; Name=$_.Def.Name; Probability=$_.Def.Probability; PerShare=R3 $_.Base.PerShare; Weighted=R3 ($_.Def.Probability*$_.Base.PerShare); ZeroBorrow=R3 $_.ZeroBorrow.PerShare; LowRate=R3 $_.LowRate.PerShare; HighRate=R3 $_.HighRate.PerShare; PreFade=R3 $_.PreFade.PerShare } } | Format-Table -AutoSize
"Probability sum {0:N9}; weighted scenario value per share {1:N3}" -f $probSum,$weightedPerShare
