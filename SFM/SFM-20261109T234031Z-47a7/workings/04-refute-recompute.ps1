# SFM refute-stage independent recomputation
# All monetary amounts are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required known decimal calculation.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

function Ds([string]$s) {
    return ,($s.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}
function Rnd([decimal]$x, [int]$n = 6) { return [math]::Round($x, $n) }
function Pct([decimal]$x) { return [decimal]100 * $x }

# Filed trailing-twelve-month inputs: FY2025 + 2026 YTD - 2025 YTD.
$fyRevenue = [decimal]8806.159; $cyRevenue = [decimal]6959.703; $pyRevenue = [decimal]6657.468
$fyNetIncome = [decimal]523.670; $cyNetIncome = [decimal]406.340; $pyNetIncome = [decimal]433.845
$fyDandA = [decimal]157.722; $cyDandA = [decimal]137.671; $pyDandA = [decimal]116.003
$fyCapex = [decimal]248.267; $cyCapex = [decimal]284.210; $pyCapex = [decimal]176.081
$fyWcInvestment = -[decimal]14.591; $cyWcInvestment = [decimal]39.365; $pyWcInvestment = -[decimal]23.242
$fyNetBorrowing = -[decimal]1.017; $cyNetBorrowing = -[decimal]0.598; $pyNetBorrowing = -[decimal]0.793
$ttmRevenue = $fyRevenue + $cyRevenue - $pyRevenue
$ttmNetIncome = $fyNetIncome + $cyNetIncome - $pyNetIncome
$ttmDandA = $fyDandA + $cyDandA - $pyDandA
$ttmCapex = $fyCapex + $cyCapex - $pyCapex
$ttmWcInvestment = $fyWcInvestment + $cyWcInvestment - $pyWcInvestment
$ttmNetBorrowing = $fyNetBorrowing + $cyNetBorrowing - $pyNetBorrowing
$ttmOwnerCashReportedBridge = $ttmNetIncome + $ttmDandA - $ttmCapex - $ttmWcInvestment + $ttmNetBorrowing

# Operating-lease expense-to-cash timing: ROU amortization minus liability reduction.
# Add this to the accrual-based NI bridge when operating leases remain operating.
$fyLeaseTiming = [decimal]146.599 - [decimal]166.206
$cyLeaseTiming = [decimal]121.171 - [decimal]102.885
$pyLeaseTiming = [decimal]107.866 - [decimal]123.680
$ttmLeaseTiming = $fyLeaseTiming + $cyLeaseTiming - $pyLeaseTiming
$ttmOwnerCashCashRent = $ttmOwnerCashReportedBridge + $ttmLeaseTiming

# Rate and valuation-date constants.
$valuationDate = [datetime]'2026-11-09'
$treasury10y = [decimal]0.0488
$erp = [decimal]0.0441
$r = $treasury10y + $erp
$shares = [decimal]92.770635
$excessAssets = [decimal]28.664
$operatingCash = [decimal]200.000
$equity = [decimal]1529.328
$financeDebt = [decimal]133.086
$operatingLeaseAsset = [decimal]1863.438
$operatingLeaseLiability = [decimal]192.553 + [decimal]1909.922

# The model denominator retained the net operating-lease liability through equity.
$oldLatestIc = $equity + $financeDebt - $excessAssets
$correctLatestIc = $oldLatestIc + $operatingLeaseLiability - $operatingLeaseAsset
$oldL = $financeDebt / $oldLatestIc
$correctL = $financeDebt / $correctLatestIc

$latestNwc = ([decimal]31.539 + [decimal]440.434 + [decimal]35.229) -
             ([decimal]224.740 + [decimal]272.845 + [decimal]65.501)
$stubDays = [decimal](($valuationDate - [datetime]'2026-09-27').Days)
$stubDandA = [decimal]190.880 * $stubDays / [decimal]365
$stubCapex = [decimal]377.212 * $stubDays / [decimal]365
$stubNetInvestment = $stubCapex - $stubDandA
$q3TaxRate = [decimal]37.945 / [decimal]151.366
$q3NetIncomeExOneOff = [decimal]113.421 - [decimal]0.169 * ([decimal]1 - $q3TaxRate)
$stubNetIncome = ($q3NetIncomeExOneOff * [decimal]4) * $stubDays / [decimal]365
$stubOwnerCashCorrectL = $stubNetIncome + $stubDandA - $stubCapex + $correctL * $stubNetInvestment
$knownPostQuarterBuyback = [decimal]30.000
$estimatedExcessAtValuation = $excessAssets + $stubOwnerCashCorrectL - $knownPostQuarterBuyback
$estimatedExcessIncrement = $estimatedExcessAtValuation - $excessAssets

$fy2025Revenue = [decimal]8806.159
$fy2026Guided52WeekRevenue = $fy2025Revenue * ([decimal]1 + [decimal]0.043)
$q4ExtraWeekRevenue = [decimal]190.000
$q4Full14WeekRevenue = ($fy2026Guided52WeekRevenue - [decimal]6959.703) + $q4ExtraWeekRevenue
$p1GuidedStubRevenue = $q4Full14WeekRevenue * [decimal]55 / [decimal]98
$nextYearDaysInP1 = [decimal]310
$unitContribution = [decimal]0.65

# Filed annual revenue, comparable sales and year-end stores provide an
# independent check on the 65% unit-growth revenue coefficient.
$unitHistory = @(
    [pscustomobject]@{Year=2023; Revenue=[decimal]6837.384; PriorRevenue=[decimal]6404.223; Comp=[decimal]0.034; Stores=[decimal]407; PriorStores=[decimal]386},
    [pscustomobject]@{Year=2024; Revenue=[decimal]7719.290; PriorRevenue=[decimal]6837.384; Comp=[decimal]0.076; Stores=[decimal]440; PriorStores=[decimal]407},
    [pscustomobject]@{Year=2025; Revenue=[decimal]8806.159; PriorRevenue=[decimal]7719.290; Comp=[decimal]0.073; Stores=[decimal]477; PriorStores=[decimal]440}
)
$unitCoefficientMean=[decimal]0
foreach ($h in $unitHistory) {
    $h | Add-Member -NotePropertyName ImpliedCoefficient -NotePropertyValue ((($h.Revenue/$h.PriorRevenue)/([decimal]1+$h.Comp)-[decimal]1)/(($h.Stores/$h.PriorStores)-[decimal]1))
    $unitCoefficientMean += $h.ImpliedCoefficient/[decimal]$unitHistory.Count
}

function New-Def(
    [string]$id, [string]$name, [decimal]$prob, [decimal]$p1Growth, [decimal]$g, [int]$defaultPeriod,
    [string]$txn, [string]$ticket, [string]$unit, [string]$ebit, [string]$da,
    [string]$capex, [string]$wc, [string]$closures, [string]$engage, [string]$supply
) {
    return [pscustomobject]@{
        ID=$id; Name=$name; Probability=$prob; P1Growth=$p1Growth; G=$g; DefaultPeriod=$defaultPeriod
        Txn=Ds $txn; Ticket=Ds $ticket; Unit=Ds $unit; Ebit=Ds $ebit; DandA=Ds $da
        Capex=Ds $capex; Wc=Ds $wc; Closures=Ds $closures; Engage=Ds $engage; Supply=Ds $supply
    }
}

$defs = @(
    New-Def 'O1' 'Engagement Flywheel' 0.20 0.075 0.025 0 `
        '0.005,0.012,0.018,0.022,0.025,0.025,0.023,0.020,0.018,0.015' `
        '0.015,0.015,0.015,0.012,0.010,0.010,0.010,0.008,0.007,0.005' `
        '0.095,0.095,0.090,0.085,0.080,0.075,0.070,0.060,0.050,0.035' `
        '0.062,0.065,0.069,0.072,0.075,0.077,0.079,0.082,0.081,0.080' `
        '0.0205,0.0200,0.0195,0.0190,0.0185,0.0182,0.0180,0.0180,0.0180,0.0180' `
        '0.0380,0.0360,0.0340,0.0320,0.0290,0.0290,0.0285,0.0280,0.0275,0.0270' `
        '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' `
        '0,0,0,0,0,0,0,0,0,0' '0,0,1,1,1,1,1,1,1,1' '0,1,1,1,1,1,1,1,1,1'
    New-Def 'O2' 'Price Repair' 0.50 0.050 0.025 0 `
        '-0.005,0.000,0.005,0.008,0.010,0.010,0.008,0.006,0.005,0.003' `
        '0.015,0.012,0.010,0.010,0.010,0.008,0.008,0.007,0.006,0.005' `
        '0.080,0.075,0.070,0.065,0.060,0.055,0.050,0.045,0.040,0.035' `
        '0.058,0.060,0.062,0.063,0.064,0.064,0.064,0.063,0.062,0.062' `
        '0.0205,0.0200,0.0195,0.0190,0.0185,0.0183,0.0182,0.0181,0.0180,0.0180' `
        '0.0370,0.0360,0.0350,0.0330,0.0300,0.0295,0.0290,0.0290,0.0290,0.0290' `
        '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010' `
        '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,1,1,1,1,1,1,1,1,1'
    New-Def 'O3' 'Expansion Retrenchment' 0.28 0.010 0.010 0 `
        '-0.025,-0.020,-0.015,-0.010,-0.005,0.000,0.000,0.000,0.000,0.000' `
        '0.020,0.015,0.010,0.005,0.005,0.005,0.005,0.005,0.005,0.005' `
        '0.050,0.030,0.010,-0.020,-0.020,-0.010,0.000,0.005,0.005,0.005' `
        '0.045,0.035,0.025,0.015,0.020,0.025,0.030,0.032,0.034,0.033' `
        '0.0205,0.0210,0.0210,0.0210,0.0205,0.0205,0.0200,0.0200,0.0200,0.0200' `
        '0.0320,0.0280,0.0240,0.0220,0.0210,0.0210,0.0220,0.0230,0.0240,0.0245' `
        '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020' `
        '0,0,5,15,30,45,55,60,65,70' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'
    New-Def 'O4' 'Financing Failure' 0.02 -0.020 0.000 4 `
        '-0.040,-0.060,-0.080,-0.100,0,0,0,0,0,0' `
        '0.020,0.010,0.000,0.000,0,0,0,0,0,0' `
        '0.020,-0.050,-0.100,-0.200,0,0,0,0,0,0' `
        '0.025,0.000,-0.050,-0.120,0,0,0,0,0,0' `
        '0.0210,0.0210,0.0210,0.0200,0,0,0,0,0,0' `
        '0.0300,0.0200,0.0120,0.0050,0,0,0,0,0,0' `
        '0.020,0.020,0.020,0.020,0,0,0,0,0,0' `
        '5,25,60,150,150,150,150,150,150,150' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'
)

function Debt-Rate([int]$p) { if ($p -le 3) { return [decimal]0.0525 }; return [decimal]0.0550 }

function Build-Independent($def, [decimal]$latestIc, [decimal]$borrowShare) {
    $openingIc = $latestIc + $stubNetInvestment
    $openingDebt = $financeDebt + $borrowShare * $stubNetInvestment
    $longAssets = $openingIc - $operatingCash - $latestNwc
    $nwc = $latestNwc
    $debt = $openingDebt
    $priorRevenue = $fy2026Guided52WeekRevenue
    $rows = @()
    $df = [decimal]1
    for ($p=1; $p -le 10; $p++) {
        $i = $p - 1
        $df *= ([decimal]1 + $r)
        if ($def.DefaultPeriod -gt 0 -and $p -gt $def.DefaultPeriod) {
            $rows += [pscustomobject]@{Period=$p; Revenue=[decimal]0; Ebit=[decimal]0; DandA=[decimal]0; Capex=[decimal]0; WcInv=[decimal]0; NetInv=[decimal]0; NetBorrow=[decimal]0; NetIncome=[decimal]0; Ocf=[decimal]0; OcfPreFin=[decimal]0; Debt=$debt; IC=($operatingCash+$nwc+$longAssets); DF=$df; BalanceError=[decimal]0}
            continue
        }
        if ($p -eq 1) {
            $nextRun = $fy2026Guided52WeekRevenue * ([decimal]1 + $def.P1Growth)
            $revenue = $p1GuidedStubRevenue + $nextRun * $nextYearDaysInP1 / [decimal]365
        } else {
            $comp = ([decimal]1 + $def.Txn[$i]) * ([decimal]1 + $def.Ticket[$i]) - [decimal]1
            $growth = ([decimal]1 + $comp) * ([decimal]1 + $unitContribution * $def.Unit[$i]) - [decimal]1
            $revenue = $priorRevenue * ([decimal]1 + $growth)
        }
        $ebit = $revenue * $def.Ebit[$i]
        $dandA = $revenue * $def.DandA[$i]
        $interest = $debt * (Debt-Rate $p)
        $pretax = $ebit - $interest
        $tax = if ($pretax -gt 0) { $pretax * [decimal]0.255 } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $capex = $revenue * $def.Capex[$i]
        $wcInv = ($revenue - $priorRevenue) * $def.Wc[$i]
        $netInv = $capex - $dandA + $wcInv
        $netBorrow = $borrowShare * $netInv
        $ocfPreFin = $netIncome + $dandA - $capex - $wcInv
        $ocf = $ocfPreFin + $netBorrow
        $nwc += $wcInv
        $longAssets += $capex - $dandA
        $ic = $operatingCash + $nwc + $longAssets
        $debt += $netBorrow
        $balanceError = $ic - (($ic - $debt) + $debt)
        $rows += [pscustomobject]@{Period=$p; Revenue=$revenue; Ebit=$ebit; DandA=$dandA; Capex=$capex; WcInv=$wcInv; NetInv=$netInv; NetBorrow=$netBorrow; NetIncome=$netIncome; Ocf=$ocf; OcfPreFin=$ocfPreFin; Debt=$debt; IC=$ic; DF=$df; BalanceError=$balanceError}
        $priorRevenue = $revenue
    }
    return ,$rows
}

function Value-Independent($def, $rows, [decimal]$borrowShare, [int]$ratioIndex = 9) {
    $pvExplicit = [decimal]0
    foreach ($row in $rows) { $pvExplicit += $row.Ocf / $row.DF }
    if ($def.DefaultPeriod -gt 0) {
        $unfloored = $pvExplicit + $excessAssets
        $equityValue = if ($unfloored -gt 0) { [decimal]0 } else { [decimal]0 }
        return [pscustomobject]@{PVExplicit=$pvExplicit; PVTerminal=[decimal]0; Unfloored=$unfloored; PerShare=$equityValue/$shares; Terminal=$null}
    }
    $p10 = $rows[9]
    $rev11 = $p10.Revenue * ([decimal]1 + $def.G)
    $ebit11 = $rev11 * $def.Ebit[$ratioIndex]
    $da11 = $rev11 * $def.DandA[$ratioIndex]
    $capex11 = $rev11 * $def.Capex[$ratioIndex]
    $wc11 = ($rev11 - $p10.Revenue) * $def.Wc[$ratioIndex]
    $netInv11 = $capex11 - $da11 + $wc11
    $netBorrow11 = $borrowShare * $netInv11
    $interest11 = $p10.Debt * (Debt-Rate 10)
    $pretax11 = $ebit11 - $interest11
    $tax11 = if ($pretax11 -gt 0) { $pretax11 * [decimal]0.255 } else { [decimal]0 }
    $ni11 = $pretax11 - $tax11
    $ocf11 = $ni11 + $da11 - $capex11 - $wc11 + $netBorrow11
    $tv = $ocf11 / ($r - $def.G)
    $pvTerminal = $tv / $p10.DF
    $unfloored = $pvExplicit + $pvTerminal + $excessAssets
    $equityValue = if ($unfloored -gt 0) { $unfloored } else { [decimal]0 }
    $perShare = $equityValue / $shares
    $nopat10 = $p10.Ebit * ([decimal]1 - [decimal]0.255)
    $nopat11 = $ebit11 * ([decimal]1 - [decimal]0.255)
    $terminal = [pscustomobject]@{
        Revenue=$rev11; Nopat=$nopat11; NetInvestment=$netInv11; IC=($p10.IC+$netInv11)
        ReinvestmentRate=($netInv11/$nopat10); RonicGrowth=($def.G/($netInv11/$nopat10))
        RonicBalance=(($nopat11-$nopat10)/$netInv11); TotalReturn=($nopat11/($p10.IC+$netInv11))
    }
    return [pscustomobject]@{PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; Unfloored=$unfloored; PerShare=$perShare; Terminal=$terminal}
}

function Test-Partition($def, $rows) {
    $restruct = $false; $firstRetrench = 0; $positiveFromP5 = 0; $storeFactor = [decimal]1
    $flywheel = 0; $assigned = 'O2'
    for ($p=1; $p -le 10; $p++) {
        $i=$p-1; $storeFactor *= ([decimal]1+$def.Unit[$i])
        if ($p -ge 3) {
            $txnNeg=0; $cashLow=0; $unitLow=0
            foreach ($j in (($p-3)..($p-1))) {
                if ($def.Txn[$j] -lt 0) {$txnNeg++}
                if ($rows[$j].Revenue -eq 0 -or ($rows[$j].OcfPreFin/$rows[$j].Revenue) -lt [decimal]0.02) {$cashLow++}
                if ($def.Unit[$j] -le [decimal]0.02) {$unitLow++}
            }
            if (($txnNeg -ge 2 -and $cashLow -ge 2 -and $unitLow -ge 2) -or $def.Closures[$i] -ge 51) {
                if (-not $restruct) {$firstRetrench=$p}; $restruct=$true
            }
        }
        if ($p -ge 5 -and $def.Txn[$i] -gt 0) {$positiveFromP5++}
        $storeCagr=[decimal]([math]::Pow([double]$storeFactor,[double]([decimal]1/[decimal]$p))-[double]1)
        if ($p -eq 10) {
            $p5Margin=if ($rows[4].Revenue -ne 0) {$rows[4].Ocf/$rows[4].Revenue} else {[decimal]0}
            $p10Margin=if ($rows[9].Revenue -ne 0) {$rows[9].Ocf/$rows[9].Revenue} else {[decimal]0}
            if ($def.Engage[4] -eq 1 -and $def.Supply[4] -eq 1 -and $positiveFromP5 -ge 4 -and $storeCagr -ge [decimal]0.07 -and $p5Margin -ge [decimal]0.045 -and $p10Margin -ge [decimal]0.045) {$flywheel=1}
        }
        $defaultPass = if ($def.DefaultPeriod -gt 0 -and $p -ge $def.DefaultPeriod) {1} else {0}
        $assigned=if ($defaultPass -eq 1) {'O4'} elseif ($restruct) {'O3'} elseif ($flywheel -eq 1) {'O1'} else {'O2'}
    }
    return [pscustomobject]@{FirstRetrench=$firstRetrench; DefaultPeriod=$def.DefaultPeriod; Flywheel=$flywheel; PositiveTxn=$positiveFromP5; StoreCagr=$storeCagr; P5CashMargin=if ($rows[4].Revenue -ne 0) {$rows[4].Ocf/$rows[4].Revenue} else {[decimal]0}; P10CashMargin=if ($rows[9].Revenue -ne 0) {$rows[9].Ocf/$rows[9].Revenue} else {[decimal]0}; Assigned=$assigned}
}

$modeledValues = @{O1=[decimal]105.255025; O2=[decimal]62.380284; O3=[decimal]21.333580; O4=[decimal]0}
$results = @()
$oldWeighted = [decimal]0; $correctWeighted = [decimal]0; $finalWeighted = [decimal]0; $probSum = [decimal]0
foreach ($def in $defs) {
    $oldRows = Build-Independent $def $oldLatestIc $oldL
    $correctRows = Build-Independent $def $correctLatestIc $correctL
    $oldVal = Value-Independent $def $oldRows $oldL
    $correctVal = Value-Independent $def $correctRows $correctL
    $correctPreFade = Value-Independent $def $correctRows $correctL 5
    $finalPerShare = if ($def.DefaultPeriod -gt 0) {[decimal]0} else {$correctVal.PerShare + $estimatedExcessIncrement/$shares}
    $probSum += $def.Probability
    $oldWeighted += $def.Probability * $oldVal.PerShare
    $correctWeighted += $def.Probability * $correctVal.PerShare
    $finalWeighted += $def.Probability * $finalPerShare
    $maxBalanceError = [decimal]0
    foreach ($row in $correctRows) { if ([math]::Abs([double]$row.BalanceError) -gt [double]$maxBalanceError) { $maxBalanceError = [decimal][math]::Abs([double]$row.BalanceError) } }
    $results += [pscustomobject]@{Def=$def; OldRows=$oldRows; CorrectRows=$correctRows; Old=$oldVal; Correct=$correctVal; FinalPerShare=$finalPerShare; CorrectPreFade=$correctPreFade; MaxBalanceError=$maxBalanceError}
}
if ([math]::Abs([double]($probSum-[decimal]1)) -gt 0.000000001) { throw 'Probability sum failed' }

# Latest filed historical return: after-rent NOPAT / lease-excluded invested capital.
$historicalNopatAfterRent = [decimal]496.748
$historicalNopatLeaseAdjusted = [decimal]598.396
$historicalIcExLease = [decimal]1775.069
$historicalIcInclLease = [decimal]3719.030
$historicalCorrectReturn = $historicalNopatAfterRent / $historicalIcExLease
$historicalCompanyReturn = $historicalNopatLeaseAdjusted / $historicalIcInclLease
$historicalMixedReturn = $historicalNopatLeaseAdjusted / $historicalIcExLease

Write-Output "Decimal test: 2 + 3 = $known"
Write-Output "TTM baseline"
"Revenue {0:N3}; NI {1:N3}; D&A {2:N3}; capex {3:N3}; WC investment {4:N3}; net borrowing {5:N3}" -f $ttmRevenue,$ttmNetIncome,$ttmDandA,$ttmCapex,$ttmWcInvestment,$ttmNetBorrowing
"Owner cash stated bridge {0:N3}; operating-lease timing {1:N3}; cash-rent bridge {2:N3}" -f $ttmOwnerCashReportedBridge,$ttmLeaseTiming,$ttmOwnerCashCashRent
Write-Output "Rate and financing"
"r {0:N6}% = {1:N6}% + {2:N6}%" -f (Pct $r),(Pct $treasury10y),(Pct $erp)
"Old IC {0:N3}; net operating-lease deficit {1:N3}; corrected IC {2:N3}" -f $oldLatestIc,($operatingLeaseLiability-$operatingLeaseAsset),$correctLatestIc
"Old L {0:N9}%; corrected L {1:N9}%" -f (Pct $oldL),(Pct $correctL)
"Old opening IC {0:N3}; corrected opening IC {1:N3}; stub net investment {2:N3}" -f ($oldLatestIc+$stubNetInvestment),($correctLatestIc+$stubNetInvestment),$stubNetInvestment
"Stub NI {0:N3}; D&A {1:N3}; capex {2:N3}; net borrowing {3:N3}; owner cash {4:N3}; known buyback {5:N3}; estimated valuation-date excess assets {6:N3}" -f $stubNetIncome,$stubDandA,$stubCapex,($correctL*$stubNetInvestment),$stubOwnerCashCorrectL,$knownPostQuarterBuyback,$estimatedExcessAtValuation
Write-Output "Independent valuation recomputation"
$results | ForEach-Object {
    [pscustomobject]@{
        ID=$_.Def.ID; Probability=$_.Def.Probability; ModelReported=Rnd $modeledValues[$_.Def.ID] 6
        OldIndependent=Rnd $_.Old.PerShare 6; DifferenceVsReported=Rnd ($_.Old.PerShare-$modeledValues[$_.Def.ID]) 6
        CorrectedL=Rnd $_.Correct.PerShare 6; LEffect=Rnd ($_.Correct.PerShare-$_.Old.PerShare) 6
        Final=Rnd $_.FinalPerShare 6; StubEffect=Rnd ($_.FinalPerShare-$_.Correct.PerShare) 6
        PVExplicit=Rnd $_.Correct.PVExplicit 3; PVTerminal=Rnd $_.Correct.PVTerminal 3; PreFade=Rnd $_.CorrectPreFade.PerShare 3; MaxBalanceError=$_.MaxBalanceError
    }
} | Format-Table -AutoSize
Write-Output "Period-one independent checks"
$latestQRevenueAnnual = [decimal]2304.720 * [decimal]4
$latestQEbitMargin = [decimal]152.785 / [decimal]2304.720
$latestQCapexAnnual = [decimal]377.212
$latestQDandAAnnual = [decimal]190.880
$latestQTaxRate = [decimal]37.945 / [decimal]151.366
$results | ForEach-Object {
    $row=$_.CorrectRows[0]
    [pscustomobject]@{ID=$_.Def.ID; Revenue=Rnd $row.Revenue 3; RevenueVsRunPct=Rnd (Pct ($row.Revenue/$latestQRevenueAnnual-[decimal]1)) 3; EbitMarginPct=Rnd (Pct ($row.Ebit/$row.Revenue)) 3; Capex=Rnd $row.Capex 3; DandA=Rnd $row.DandA 3; TaxRatePct=[decimal]25.500}
} | Format-Table -AutoSize
"Latest-quarter annualized: revenue {0:N3}; EBIT margin {1:N3}%; gross cash capex {2:N3}; full D&A {3:N3}; tax {4:N3}%" -f $latestQRevenueAnnual,(Pct $latestQEbitMargin),$latestQCapexAnnual,$latestQDandAAnnual,(Pct $latestQTaxRate)
Write-Output "Unit-contribution coefficient check"
$unitHistory | Select-Object Year,@{n='ImpliedCoefficientPct';e={Rnd (Pct $_.ImpliedCoefficient) 3}} | Format-Table -AutoSize
"Mean implied coefficient {0:N3}% versus model 65.000%" -f (Pct $unitCoefficientMean)
Write-Output "Partition checks"
$results | ForEach-Object {
    $test=Test-Partition $_.Def $_.CorrectRows
    [pscustomobject]@{Path=$_.Def.ID; FirstRetrench=$test.FirstRetrench; DefaultPeriod=$test.DefaultPeriod; Flywheel=$test.Flywheel; PositiveTxnP5to10=$test.PositiveTxn; StoreCagrPct=Rnd (Pct $test.StoreCagr) 3; P5CashMarginPct=Rnd (Pct $test.P5CashMargin) 3; P10CashMarginPct=Rnd (Pct $test.P10CashMargin) 3; AssignedP10=$test.Assigned}
} | Format-Table -AutoSize
"Old independent weighted {0:N9}; corrected-L weighted {1:N9}; final weighted {2:N9}; L effect {3:N9}; stub effect {4:N9}; probability sum {5:N9}" -f $oldWeighted,$correctWeighted,$finalWeighted,($correctWeighted-$oldWeighted),($finalWeighted-$correctWeighted),$probSum
Write-Output "Terminal checks"
$results | Where-Object {$null -ne $_.Correct.Terminal} | ForEach-Object {
    [pscustomobject]@{ID=$_.Def.ID; ReinvestmentPct=Rnd (Pct $_.Correct.Terminal.ReinvestmentRate) 3; RonicGrowthPct=Rnd (Pct $_.Correct.Terminal.RonicGrowth) 3; RonicBalancePct=Rnd (Pct $_.Correct.Terminal.RonicBalance) 3; TotalReturnPct=Rnd (Pct $_.Correct.Terminal.TotalReturn) 3; BaseFinal=Rnd $_.FinalPerShare 6; PreFadeFinal=Rnd ($_.CorrectPreFade.PerShare+$estimatedExcessIncrement/$shares) 6}
} | Format-Table -AutoSize
"Historical after-rent/ex-lease return {0:N6}%; company lease-adjusted return {1:N6}%; invalid mixed return {2:N6}%" -f (Pct $historicalCorrectReturn),(Pct $historicalCompanyReturn),(Pct $historicalMixedReturn)
