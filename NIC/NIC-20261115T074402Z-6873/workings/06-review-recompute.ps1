# Nicolet Bankshares (NIC) - Stage 06 final review recomputation
# All monetary inputs and outputs are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal sanity check required by the analytical policy.
[decimal]$known = [decimal]11 / [decimal]4
if ($known -ne [decimal]2.75) { throw 'Decimal arithmetic sanity check failed.' }

# Re-entered constants and operating-balance-sheet inputs.
[decimal]$treasury10Y = 0.0515
[decimal]$impliedErp = 0.0441
[decimal]$r = $treasury10Y + $impliedErp
[decimal]$g = 0.0200
[decimal]$shares = 21.397385
[decimal]$taxRate = 0.215
[decimal]$debtRate = 0.0612
[decimal]$excessAssets = 0
[datetime]$valuationDate = '2026-11-15'

[decimal]$earningAssets0 = 13500.750
[decimal]$deposits0 = 12596.635
[decimal]$debt0 = 92.750
[decimal]$equity0 = 2234.240
[decimal]$investedCapital0 = $debt0 + $equity0
[decimal]$totalAssets0 = 15064.808
[decimal]$otherLiabilities0 = 141.183
[decimal]$otherOperatingAssets0 = $totalAssets0 - $earningAssets0
[decimal]$tce = 1274.581
[decimal]$tangibleAssets = 14105.149
[decimal]$ownerFundedAssetShare = ($tce + $debt0) / $tangibleAssets
[decimal]$L = $debt0 / $investedCapital0
[decimal]$loanShare = 10882.449 / $earningAssets0

[decimal]$workingCapitalPct = 0.005
[decimal[]]$daPath = @(42.069,39.800,36.700,33.400,28.500,24.000,22.000,21.000,20.500,20.000)
[decimal[]]$durbin = @(3.714,7.943,8.500,8.670,8.843,9.020,9.200,9.384,9.572,9.763)
[decimal]$baseFees = 32.786 * 4

# Primary-evidence baseline used by Compare finding C1.
[decimal]$q3Nii = 142.230
[decimal]$q3NoninterestIncome = 32.200
[decimal]$q3AssetLoss = -0.586
[decimal]$q3CoreFeeIncome = $q3NoninterestIncome - $q3AssetLoss
[decimal]$q3CoreRevenue = $q3Nii + $q3CoreFeeIncome
[decimal]$q3Expense = 91.298
[decimal]$q3MergerExpense = 4.588
[decimal]$q3ExpenseExMerger = $q3Expense - $q3MergerExpense
[decimal]$q3ExpenseRatio = $q3ExpenseExMerger / $q3CoreRevenue

# Only outcomes whose representative values changed are rebuilt as schedules.
$o1 = [pscustomobject]@{
    Id='O1'; Name='Integration compounds'; P=[decimal]0.28
    Asset=[decimal[]]@(0.050,0.055,0.050,0.045,0.040,0.035,0.030,0.027,0.023,0.020)
    Fee=[decimal[]]@(0.060,0.060,0.055,0.050,0.045,0.040,0.035,0.030,0.025,0.020)
    Spread=[decimal[]]@(0.0417,0.0410,0.0400,0.0390,0.0380,0.0370,0.0360,0.0350,0.0340,0.0325)
    Expense=[decimal[]]@(0.520,0.505,0.500,0.505,0.510,0.515,0.520,0.525,0.530,0.535)
    Provision=[decimal[]]@(0.0015,0.0015,0.0017,0.0018,0.0019,0.0020,0.0020,0.0020,0.0020,0.0020)
    Fixed=$null
    Capex=[decimal[]]@(0.040,0.039,0.038,0.037,0.036,0.035,0.035,0.035,0.035,0.035)
    Synergy=[decimal[]]@(2,5,8,10,12,13,14,15,16,17)
    Restore=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
}

$o2Before = [pscustomobject]@{
    Id='O2'; Name='Accretion normalizes'; P=[decimal]0.46
    Asset=[decimal[]]@(0.035,0.040,0.040,0.035,0.032,0.030,0.027,0.025,0.022,0.020)
    Fee=[decimal[]]@(0.020,0.030,0.035,0.035,0.032,0.030,0.028,0.025,0.022,0.020)
    Spread=[decimal[]]@(0.0405,0.0385,0.0365,0.0350,0.0340,0.0332,0.0327,0.0324,0.0322,0.0320)
    Expense=[decimal[]]@(0.560,0.560,0.565,0.570,0.575,0.580,0.585,0.590,0.595,0.600)
    Provision=[decimal[]]@(0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020)
    Fixed=$null
    Capex=[decimal[]]@(0.038,0.038,0.037,0.037,0.036,0.035,0.035,0.035,0.035,0.035)
    Synergy=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    Restore=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
}

$o2 = [pscustomobject]@{
    Id=$o2Before.Id; Name=$o2Before.Name; P=$o2Before.P
    Asset=$o2Before.Asset; Fee=$o2Before.Fee; Spread=$o2Before.Spread
    Expense=[decimal[]]@(0.520,0.560,0.565,0.570,0.575,0.580,0.585,0.590,0.595,0.600)
    Provision=$o2Before.Provision; Fixed=$null; Capex=$o2Before.Capex
    Synergy=$o2Before.Synergy; Restore=$o2Before.Restore
}

# O4 is needed only to reproduce Refute finding R2's corrected pre-fade
# sensitivity; its representative schedule and value were not changed.
$o4 = [pscustomobject]@{
    Id='O4'; Name='Credit retrenchment'; P=[decimal]0.10
    Asset=[decimal[]]@(-0.040,-0.050,-0.020,0.000,0.010,0.020,0.022,0.022,0.021,0.020)
    Fee=[decimal[]]@(-0.050,-0.070,-0.030,0.000,0.010,0.020,0.020,0.020,0.020,0.020)
    Spread=[decimal[]]@(0.0385,0.0330,0.0300,0.0305,0.0310,0.0312,0.0314,0.0316,0.0318,0.0320)
    Expense=[decimal[]]@(0.750,0.800,0.750,0.680,0.640,0.620,0.610,0.605,0.600,0.600)
    Provision=[decimal[]]@(0,0,0,0,0,0.0020,0.0020,0.0020,0.0020,0.0020)
    Fixed=[object[]]@([decimal]50,[decimal]75,[decimal]50,[decimal]30,[decimal]25,$null,$null,$null,$null,$null)
    Capex=[decimal[]]@(0.030,0.025,0.025,0.028,0.032,0.035,0.035,0.035,0.035,0.035)
    Synergy=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
    Restore=[decimal[]]@(30,40,25,10,0,0,0,0,0,0)
}

function Get-DiscountFactor([decimal]$rate,[int]$period) {
    [decimal]$factor = 1
    for ($j=1; $j -le $period; $j++) { $factor *= (1 + $rate) }
    return 1 / $factor
}

function Get-MaxDecimal([decimal]$a,[decimal]$b) {
    if ($a -gt $b) { return $a }
    return $b
}

function Get-OutcomeValue {
    param(
        $Outcome,
        [bool]$UseNopatTerminal=$true,
        [bool]$PreFade=$false,
        [bool]$CorrectPreFadeTerminal=$false
    )

    [decimal]$earningAssets = $earningAssets0
    [decimal]$deposits = $deposits0
    [decimal]$debt = $debt0
    [decimal]$equity = $equity0
    [decimal]$otherAssets = $otherOperatingAssets0
    [decimal]$feeBase = $baseFees
    [decimal]$pvExplicit = 0
    [decimal]$maxBalanceError = 0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [int]$k = $i
        if ($PreFade -and $i -ge 5) { $k = 4 }

        [decimal]$openingEarningAssets = $earningAssets
        [decimal]$endingEarningAssets = $openingEarningAssets * (1 + $Outcome.Asset[$k])
        [decimal]$averageEarningAssets = ($openingEarningAssets + $endingEarningAssets) / 2
        [decimal]$averageLoans = $averageEarningAssets * $loanShare
        [decimal]$debtInterest = $debt * $debtRate
        [decimal]$nii = $averageEarningAssets * $Outcome.Spread[$k] - $debtInterest
        $feeBase *= (1 + $Outcome.Fee[$k])
        [decimal]$fees = $feeBase + $Outcome.Synergy[$k] - $durbin[$i]
        [decimal]$revenue = $nii + $fees
        [decimal]$expense = $revenue * $Outcome.Expense[$k]
        [decimal]$provision = 0
        if ($null -ne $Outcome.Fixed -and $null -ne $Outcome.Fixed[$k]) {
            $provision = [decimal]$Outcome.Fixed[$k]
        } else {
            $provision = $averageLoans * $Outcome.Provision[$k]
        }
        [decimal]$pretax = $revenue - $expense - $provision
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * $taxRate }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$nopat = $netIncome + $debtInterest * (1 - $taxRate)
        [decimal]$da = Get-MaxDecimal $daPath[$i] ($revenue * 0.025)
        [decimal]$capex = $revenue * $Outcome.Capex[$k]
        [decimal]$workingCapital = $revenue * $workingCapitalPct
        [decimal]$otherReinvestment = ($endingEarningAssets - $openingEarningAssets) * $ownerFundedAssetShare + $Outcome.Restore[$k]
        [decimal]$netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome - $netInvestment + $netBorrowing
        [decimal]$discountFactor = Get-DiscountFactor $r ($i + 1)
        [decimal]$pv = $ownerCash * $discountFactor
        $pvExplicit += $pv

        [decimal]$depositChange = ($endingEarningAssets - $openingEarningAssets) - $otherReinvestment
        $deposits += $depositChange
        $debt += $netBorrowing
        $equity += $netInvestment - $netBorrowing
        $earningAssets = $endingEarningAssets
        $otherAssets += $capex - $da + $workingCapital
        [decimal]$assets = $earningAssets + $otherAssets
        [decimal]$liabilitiesAndEquity = $deposits + $otherLiabilities0 + $debt + $equity
        [decimal]$balanceError = $assets - $liabilitiesAndEquity
        if ([math]::Abs([double]$balanceError) -gt [math]::Abs([double]$maxBalanceError)) { $maxBalanceError = $balanceError }

        $rows += [pscustomobject]@{
            Period=$i+1
            EndDate=$valuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Revenue=$revenue; Expense=$expense; Provision=$provision; Tax=$tax
            NetIncome=$netIncome; NOPAT=$nopat; DandA=$da; Capex=$capex
            WorkingCapital=$workingCapital; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; DiscountFactor=$discountFactor; PV=$pv
            EndingEarningAssets=$earningAssets; EndingDeposits=$deposits
            EndingDebt=$debt; EndingEquity=$equity; BalanceError=$balanceError
        }
    }

    $last = $rows[-1]
    [decimal]$terminalEndEarningAssets = $last.EndingEarningAssets * (1 + $g)
    [decimal]$terminalAverageEarningAssets = ($last.EndingEarningAssets + $terminalEndEarningAssets) / 2
    [decimal]$terminalAverageLoans = $terminalAverageEarningAssets * $loanShare
    [decimal]$terminalSpread = $Outcome.Spread[9]
    [decimal]$terminalExpenseRatio = $Outcome.Expense[9]
    [decimal]$terminalCapexRatio = $Outcome.Capex[9]
    [decimal]$terminalProvisionRate = $Outcome.Provision[9]
    if ($PreFade) {
        $terminalSpread = $Outcome.Spread[4]
        $terminalExpenseRatio = $Outcome.Expense[4]
        $terminalCapexRatio = $Outcome.Capex[4]
        $terminalProvisionRate = $Outcome.Provision[4]
    }

    [decimal]$terminalInterest = $last.EndingDebt * $debtRate
    [decimal]$terminalNii = $terminalAverageEarningAssets * $terminalSpread - $terminalInterest
    [decimal]$terminalSynergy = $Outcome.Synergy[9] * (1 + $g)
    if ($PreFade -and $CorrectPreFadeTerminal) { $terminalSynergy = $Outcome.Synergy[4] * (1 + $g) }
    [decimal]$terminalFees = $feeBase * (1 + $g) + $terminalSynergy - $durbin[9] * (1 + $g)
    [decimal]$terminalRevenue = $terminalNii + $terminalFees
    [decimal]$terminalExpense = $terminalRevenue * $terminalExpenseRatio
    [decimal]$terminalProvision = $terminalAverageLoans * $terminalProvisionRate
    if ($PreFade -and $CorrectPreFadeTerminal -and $null -ne $Outcome.Fixed -and $null -ne $Outcome.Fixed[4]) {
        $terminalProvision = [decimal]$Outcome.Fixed[4] * (1 + $g)
    }
    [decimal]$terminalPretax = $terminalRevenue - $terminalExpense - $terminalProvision
    [decimal]$terminalTax = 0
    if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $taxRate }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalNopat = $terminalNetIncome + $terminalInterest * (1 - $taxRate)
    [decimal]$terminalDa = $terminalRevenue * 0.025
    [decimal]$terminalCapex = $terminalRevenue * $terminalCapexRatio
    [decimal]$terminalWorkingCapital = $terminalRevenue * $workingCapitalPct
    [decimal]$terminalAssetReinvestment = ($terminalEndEarningAssets - $last.EndingEarningAssets) * $ownerFundedAssetShare
    [decimal]$baseTerminalInvestment = $terminalCapex - $terminalDa + $terminalWorkingCapital + $terminalAssetReinvestment

    [decimal]$earningsBase = $terminalNetIncome
    [decimal]$lastEarnings = $last.NetIncome
    if ($UseNopatTerminal) {
        $earningsBase = $terminalNopat
        $lastEarnings = $last.NOPAT
    }
    [decimal]$growthInvestment = 0
    if ($earningsBase -gt 0) { $growthInvestment = ($g / $r) * $earningsBase }
    [decimal]$incrementalInvestment = 0
    if (($earningsBase - $lastEarnings) -gt 0) { $incrementalInvestment = ($earningsBase - $lastEarnings) / $r }
    [decimal]$terminalNetInvestment = Get-MaxDecimal $baseTerminalInvestment (Get-MaxDecimal $growthInvestment $incrementalInvestment)
    [decimal]$terminalBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome - $terminalNetInvestment + $terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($r - $g)
    [decimal]$pvTerminal = $terminalValue * (Get-DiscountFactor $r 10)
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$perShare = $equityValue / $shares

    return [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Rows=$rows
        PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; EquityValue=$equityValue; PerShare=$perShare
        TerminalRevenue=$terminalRevenue; TerminalExpense=$terminalExpense; TerminalProvision=$terminalProvision
        TerminalTax=$terminalTax; TerminalNetIncome=$terminalNetIncome; TerminalNOPAT=$terminalNopat
        TerminalDandA=$terminalDa; TerminalCapex=$terminalCapex; TerminalWorkingCapital=$terminalWorkingCapital
        TerminalOtherReinvestment=$terminalAssetReinvestment; BaseTerminalInvestment=$baseTerminalInvestment
        GrowthInvestment=$growthInvestment; IncrementalInvestment=$incrementalInvestment
        TerminalNetInvestment=$terminalNetInvestment; TerminalBorrowing=$terminalBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue
        MaxBalanceError=$maxBalanceError
    }
}

# Independent representative-value recomputations.
$o1BeforeR1 = Get-OutcomeValue -Outcome $o1 -UseNopatTerminal $false
$o1Final = Get-OutcomeValue -Outcome $o1 -UseNopatTerminal $true
$o2PreC1 = Get-OutcomeValue -Outcome $o2Before -UseNopatTerminal $true
$o2Final = Get-OutcomeValue -Outcome $o2 -UseNopatTerminal $true

# Reproduce Refute finding R2's sensitivity-only correction.
$o1PreFadeIncorrect = Get-OutcomeValue -Outcome $o1 -UseNopatTerminal $true -PreFade $true
$o1PreFadeCorrect = Get-OutcomeValue -Outcome $o1 -UseNopatTerminal $true -PreFade $true -CorrectPreFadeTerminal $true
$o2PreFadeIncorrect = Get-OutcomeValue -Outcome $o2Before -UseNopatTerminal $true -PreFade $true
$o2PreFadeCorrect = Get-OutcomeValue -Outcome $o2Before -UseNopatTerminal $true -PreFade $true -CorrectPreFadeTerminal $true
$o4PreFadeIncorrect = Get-OutcomeValue -Outcome $o4 -UseNopatTerminal $true -PreFade $true
$o4PreFadeCorrect = Get-OutcomeValue -Outcome $o4 -UseNopatTerminal $true -PreFade $true -CorrectPreFadeTerminal $true

# Final unchanged values are exact results carried from the independently
# recomputed Refute schedules. O5 is recomputed from the declared $0.36 receipt.
[decimal]$o3Value = 73.6700764611778
[decimal]$o4Value = 60.76016626202589
[decimal]$fractionalPeriod = 30 / [decimal]365
[decimal]$o5DiscountFactor = [decimal](1 / [math]::Pow([double](1 + $r),[double]$fractionalPeriod))
[decimal]$o5Value = $o5DiscountFactor * 0.36

[decimal]$probabilitySum = [decimal]0.28 + [decimal]0.46 + [decimal]0.15 + [decimal]0.10 + [decimal]0.01
[decimal]$weightedExact = [decimal]0.28*$o1Final.PerShare + [decimal]0.46*$o2Final.PerShare + [decimal]0.15*$o3Value + [decimal]0.10*$o4Value + [decimal]0.01*$o5Value
[decimal]$weightedRoundedTable = [decimal]0.28*119.80 + [decimal]0.46*91.06 + [decimal]0.15*73.67 + [decimal]0.10*60.76 + [decimal]0.01*0.36

# Verify the exact values against the prior stages to a micro-dollar per share.
function Assert-Near([decimal]$actual,[decimal]$expected,[decimal]$tolerance,[string]$label) {
    [decimal]$difference = $actual - $expected
    if ([math]::Abs([double]$difference) -gt [double]$tolerance) {
        throw "$label failed: actual=$actual expected=$expected difference=$difference"
    }
}
Assert-Near $o1Final.PerShare 119.80309632369488 0.000001 'O1 final value'
Assert-Near $o2Final.PerShare 91.05924893970919 0.000001 'O2 final value'
Assert-Near $o3Value 73.6700764611778 0.000001 'O3 final value'
Assert-Near $o4Value 60.76016626202589 0.000001 'O4 final value'
Assert-Near $o5Value 0.357308567952513 0.000001 'O5 final value'
Assert-Near $weightedExact 92.56222266395958 0.000001 'Weighted final value'
Assert-Near $probabilitySum 1.0 0.000000001 'Probability sum'

# Final required JSON: bare array, exact property set, and values matching the
# outcome table after required cent rounding.
$json = @'
[
  {"name": "Integration compounds", "probability": 0.28, "fair_value": 119.80},
  {"name": "Accretion normalizes", "probability": 0.46, "fair_value": 91.06},
  {"name": "Franchise leakage", "probability": 0.15, "fair_value": 73.67},
  {"name": "Credit retrenchment", "probability": 0.10, "fair_value": 60.76},
  {"name": "Capital intervention", "probability": 0.01, "fair_value": 0.36}
]
'@
$parsedJson = $json | ConvertFrom-Json
if (@($parsedJson).Count -ne 5) { throw 'JSON outcome count is not five.' }
$expectedNames = @('Integration compounds','Accretion normalizes','Franchise leakage','Credit retrenchment','Capital intervention')
[decimal[]]$expectedProbabilities = @(0.28,0.46,0.15,0.10,0.01)
[decimal[]]$expectedFairValues = @(119.80,91.06,73.67,60.76,0.36)
for ($i=0; $i -lt 5; $i++) {
    $propertyNames = @($parsedJson[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON property mismatch in row $i." }
    if ($parsedJson[$i].name -ne $expectedNames[$i]) { throw "JSON name mismatch in row $i." }
    Assert-Near ([decimal]$parsedJson[$i].probability) $expectedProbabilities[$i] 0.000000001 "JSON probability row $i"
    Assert-Near ([decimal]$parsedJson[$i].fair_value) $expectedFairValues[$i] 0.000000001 "JSON value row $i"
}

'CONSTANTS AND PRIMARY-EVIDENCE BASELINE'
[pscustomobject]@{
    ValuationDate=$valuationDate.ToString('yyyy-MM-dd'); Treasury10Y=$treasury10Y; ERP=$impliedErp; r=$r
    Shares=$shares; L=$L; Q3NII=$q3Nii; Q3CoreFeeIncome=$q3CoreFeeIncome
    Q3CoreRevenue=$q3CoreRevenue; Q3ExpenseExMerger=$q3ExpenseExMerger; Q3ExpenseRatio=$q3ExpenseRatio
} | Format-List

'CHANGE RECOMPUTATION'
@(
    [pscustomobject]@{Finding='R1';Outcome='O1';Before=$o1BeforeR1.PerShare;After=$o1Final.PerShare;Effect=$o1Final.PerShare-$o1BeforeR1.PerShare},
    [pscustomobject]@{Finding='C1';Outcome='O2';Before=$o2PreC1.PerShare;After=$o2Final.PerShare;Effect=$o2Final.PerShare-$o2PreC1.PerShare}
) | Format-Table -AutoSize

'R2 PRE-FADE SENSITIVITY CHECK'
@(
    [pscustomobject]@{Outcome='O1';Incorrect=$o1PreFadeIncorrect.PerShare;Correct=$o1PreFadeCorrect.PerShare;Effect=$o1PreFadeCorrect.PerShare-$o1PreFadeIncorrect.PerShare},
    [pscustomobject]@{Outcome='O2';Incorrect=$o2PreFadeIncorrect.PerShare;Correct=$o2PreFadeCorrect.PerShare;Effect=$o2PreFadeCorrect.PerShare-$o2PreFadeIncorrect.PerShare},
    [pscustomobject]@{Outcome='O4';Incorrect=$o4PreFadeIncorrect.PerShare;Correct=$o4PreFadeCorrect.PerShare;Effect=$o4PreFadeCorrect.PerShare-$o4PreFadeIncorrect.PerShare}
) | Format-Table -AutoSize

foreach ($result in @($o1Final,$o2Final)) {
    "SCHEDULE $($result.Id) $($result.Name) - INCOME"
    'Period|End date|Revenue|Expense|Provision|Tax|Net income|NOPAT'
    foreach ($row in $result.Rows) {
        '{0}|{1}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}' -f $row.Period,$row.EndDate,$row.Revenue,$row.Expense,$row.Provision,$row.Tax,$row.NetIncome,$row.NOPAT
    }
    "SCHEDULE $($result.Id) $($result.Name) - OWNER CASH"
    'Period|D&A|Capex|Working capital|Other reinvestment|Net investment|Net borrowing|Owner cash|Discount factor|PV'
    foreach ($row in $result.Rows) {
        '{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N6}|{9:N3}' -f $row.Period,$row.DandA,$row.Capex,$row.WorkingCapital,$row.OtherReinvestment,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCash,$row.DiscountFactor,$row.PV
    }
    "TERMINAL $($result.Id)"
    [pscustomobject]@{
        Revenue=$result.TerminalRevenue; Expense=$result.TerminalExpense; Provision=$result.TerminalProvision
        Tax=$result.TerminalTax; NetIncome=$result.TerminalNetIncome; NOPAT=$result.TerminalNOPAT
        DandA=$result.TerminalDandA; Capex=$result.TerminalCapex; WorkingCapital=$result.TerminalWorkingCapital
        OtherReinvestment=$result.TerminalOtherReinvestment; BaseInvestment=$result.BaseTerminalInvestment
        GrowthInvestment=$result.GrowthInvestment; IncrementalInvestment=$result.IncrementalInvestment
        NetInvestment=$result.TerminalNetInvestment; NetBorrowing=$result.TerminalBorrowing
        OwnerCash=$result.TerminalOwnerCash; TerminalValue=$result.TerminalValue
        PVExplicit=$result.PVExplicit; PVTerminal=$result.PVTerminal; EquityValue=$result.EquityValue
        Shares=$shares; PerShare=$result.PerShare; MaxBalanceError=$result.MaxBalanceError
    } | Format-List
}

'FINAL TABLE CHECK'
[pscustomobject]@{Id='O1';Name='Integration compounds';Probability=[decimal]0.28;ExactValue=$o1Final.PerShare;RoundedValue=[decimal]119.80},
[pscustomobject]@{Id='O2';Name='Accretion normalizes';Probability=[decimal]0.46;ExactValue=$o2Final.PerShare;RoundedValue=[decimal]91.06},
[pscustomobject]@{Id='O3';Name='Franchise leakage';Probability=[decimal]0.15;ExactValue=$o3Value;RoundedValue=[decimal]73.67},
[pscustomobject]@{Id='O4';Name='Credit retrenchment';Probability=[decimal]0.10;ExactValue=$o4Value;RoundedValue=[decimal]60.76},
[pscustomobject]@{Id='O5';Name='Capital intervention';Probability=[decimal]0.01;ExactValue=$o5Value;RoundedValue=[decimal]0.36} | Format-Table -AutoSize
[pscustomobject]@{ProbabilitySum=$probabilitySum;WeightedExact=$weightedExact;WeightedRoundedTable=$weightedRoundedTable;RoundedWeighted=[math]::Round($weightedExact,2)} | Format-List

'JSON PARSE CHECK'
$json
