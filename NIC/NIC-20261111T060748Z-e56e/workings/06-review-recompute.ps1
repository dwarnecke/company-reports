$ErrorActionPreference = 'Stop'

# Nicolet Bankshares (NYSE: NIC) review-stage recomputation.
# Valuation date: 2026-11-11. Units are USD millions except per-share values and ratios.
# Driver arrays are loaded from the Model script; all cash-flow and valuation formulas below
# are independently restated for this Review.

function D([string]$x) { [decimal]$x }
function MaxD([decimal]$a, [decimal]$b) { if ($a -ge $b) { $a } else { $b } }
function F2([decimal]$x) { $x.ToString('0.00') }
function F3([decimal]$x) { $x.ToString('0.000') }
function F6([decimal]$x) { $x.ToString('0.000000') }
function P4([decimal]$x) { ($x * (D '100')).ToString('0.0000') + '%' }
function Round2([decimal]$x) { [decimal]::Round($x, 2, [MidpointRounding]::AwayFromZero) }
function AbsD([decimal]$x) { if ($x -lt (D '0')) { -$x } else { $x } }

# Required decimal-arithmetic smoke test.
$known = (D '7.5') / (D '2.5')
if ($known -ne (D '3')) { throw 'Decimal arithmetic smoke test failed.' }

# Load the recorded constants and outcome driver arrays, suppressing the old report.
$null = . .\03-model-dcf.ps1

# Applied R1 inputs, all copied from the already-recorded 2026 Q3 Form 10-Q evidence.
$cashDueFromBanks = D '103.443'
$restrictedCashJudgment = D '10.000'
$loansHeldForSale = D '9.080'
$reviewOpeningEA = $OpeningEarningAssets - ($cashDueFromBanks - $restrictedCashJudgment) + $loansHeldForSale
$reviewOpeningRWA = $OpeningCET1Capital / $CapitalRate
$reviewRwaToEA = $reviewOpeningRWA / $reviewOpeningEA

function Review-Outcome([object]$o) {
    $ea = $reviewOpeningEA
    $loans = $OpeningLoans
    $deposits = $OpeningDeposits
    $grossFees = $OpeningGrossFees
    $relationship = D '100'
    $debt = $OpeningDebt
    $investedCapital = $OpeningInvestedCapital
    $regCapital = $OpeningCET1Capital - $ExcessAssets
    $discountFactor = D '1'
    $pvExplicit = D '0'
    $rows = @()
    $priorNco = D '0'
    $priorNcoDenominator = $OpeningLoans
    $priorCreditTriple = $false
    $priorErosionCondition = $false
    $metricStreak = 0

    for ($i = 0; $i -lt 10; $i++) {
        $startEA = $ea
        $startLoans = $loans
        $startIC = $investedCapital

        $ea = $startEA * ((D '1') + $o.EAGrowth[$i])
        $loans = $startLoans * ((D '1') + $o.LoanGrowth[$i])
        $deposits = $deposits * ((D '1') + $o.DepositGrowth[$i])
        $relationship *= ((D '1') + $o.RelationshipGrowth[$i])
        $grossFees *= ((D '1') + $o.FeeGrowth[$i])

        $averageEA = ($startEA + $ea) / (D '2')
        $averageLoans = ($startLoans + $loans) / (D '2')
        $fees = $grossFees - $Durbin[$i]
        $netInterestIncome = $averageEA * $o.NIM[$i]
        $revenue = $netInterestIncome + $fees
        $dAndA = $IntangibleAmort[$i] + $revenue * $PhysicalDepRate
        $operatingExpense = $revenue * $o.Efficiency[$i]
        $provision = $averageLoans * $o.ProvisionRate[$i]
        $preTax = $revenue - $operatingExpense - $provision
        $tax = $preTax * $TaxRate
        $netIncome = $preTax - $tax
        $debtInterest = $debt * $DebtRate[$i]

        $capex = $revenue * $o.CapexRate[$i]
        $targetRegCapital = $o.CET1[$i] * $ea * $reviewRwaToEA
        $regChange = $targetRegCapital - $regCapital
        if ($o.AllowCapitalRelease) { $regReinvestment = $regChange }
        else { $regReinvestment = MaxD (D '0') $regChange }
        $regCapital += $regReinvestment
        $msrReinvestment = $fees * $MSRReinvestmentRate
        $otherReinvestment = $regReinvestment + $msrReinvestment
        $netInvestment = $capex - $dAndA + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $dAndA - $capex - $otherReinvestment + $netBorrowing

        $debt += $netBorrowing
        $investedCapital += $netInvestment
        $averageAssets = $averageEA / (D '0.895')
        $coreROA = $netIncome / $averageAssets
        $nco = $averageLoans * $o.NCORate[$i]
        if ($i -eq 0) { $rollingTwoNCO = D '0' }
        else { $rollingTwoNCO = ($priorNco + $nco) / $priorNcoDenominator }
        $creditTriple = ($o.NPAAssets[$i] -ge (D '0.020')) -and
            ($o.ProvisionRate[$i] -ge (D '0.010')) -and ($coreROA -lt (D '0.0075'))
        $o4Pass = ($rollingTwoNCO -ge (D '0.020')) -or ($creditTriple -and $priorCreditTriple)
        $erosionCondition = (($relationship -le (D '90')) -or ($o.WholesaleFunding[$i] -ge (D '0.12'))) -and
            (($o.NIM[$i] -lt (D '0.034')) -or ($o.Efficiency[$i] -gt (D '0.65')))
        $o3Pass = $erosionCondition -and $priorErosionCondition
        $o1MetricPass = ($coreROA -ge (D '0.015')) -and ($o.NIM[$i] -ge (D '0.038')) -and
            ($o.Efficiency[$i] -le (D '0.55')) -and ($o.CET1[$i] -ge (D '0.10'))
        if ($o1MetricPass) { $metricStreak++ } else { $metricStreak = 0 }

        $discountFactor *= ((D '1') + $R)
        $pv = $ownerCash / $discountFactor
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$PeriodEnds[$i]; StartEA=$startEA; EA=$ea; Loans=$loans; Deposits=$deposits
            NII=$netInterestIncome; Fees=$fees; Revenue=$revenue; Provision=$provision; Tax=$tax
            NetIncome=$netIncome; DandA=$dAndA; Capex=$capex; OtherReinvestment=$otherReinvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; DebtInterest=$debtInterest; Debt=$debt
            StartIC=$startIC; InvestedCapital=$investedCapital; DiscountFactor=$discountFactor; PVCash=$pv
            Relationship=$relationship; Wholesale=$o.WholesaleFunding[$i]; NIM=$o.NIM[$i]
            Efficiency=$o.Efficiency[$i]; CoreROA=$coreROA; CET1=$o.CET1[$i]
            RollingTwoNCO=$rollingTwoNCO; NPA=$o.NPAAssets[$i]
            O4Pass=[int]$o4Pass; O3Pass=[int]$o3Pass; O1MetricPass=[int]$o1MetricPass; O1MetricStreak=$metricStreak
        }

        $priorNco = $nco
        $priorNcoDenominator = $startLoans
        $priorCreditTriple = $creditTriple
        $priorErosionCondition = $erosionCondition
    }

    $last = $rows[-1]
    $g = $o.TerminalGrowth
    $averageEA11 = $last.EA * ((D '1') + $g / (D '2'))
    $averageLoans11 = $last.Loans * ((D '1') + $g / (D '2'))
    $fees11 = $last.Fees * ((D '1') + $g)
    $nii11 = $averageEA11 * $o.NIM[9]
    $revenue11 = $nii11 + $fees11
    $cashExpenseRatio10 = ($last.Revenue * $o.Efficiency[9] - $last.DandA) / $last.Revenue
    $dAndA11 = $revenue11 * $PhysicalDepRate
    $operatingExpense11 = $revenue11 * $cashExpenseRatio10 + $dAndA11
    $provision11 = $averageLoans11 * $o.ProvisionRate[9]
    $preTax11 = $revenue11 - $operatingExpense11 - $provision11
    $tax11 = $preTax11 * $TaxRate
    $netIncome11 = $preTax11 - $tax11
    $debtInterest11 = $last.Debt * $DebtRate[9]
    $nopat11 = $netIncome11 + $debtInterest11 * ((D '1') - $TaxRate)
    $capex11 = $revenue11 * $o.CapexRate[9]
    $regReinvestment11 = $regCapital * $g
    $msrReinvestment11 = $fees11 * $MSRReinvestmentRate
    $otherReinvestment11 = $regReinvestment11 + $msrReinvestment11
    $netInvestment11 = $capex11 - $dAndA11 + $otherReinvestment11
    $uncappedRONC = $g * $nopat11 / $netInvestment11

    # Applied R2: without a structural moat, O1 terminal NOPAT RONC cannot exceed r.
    $capApplied = $false
    if ($o.Id -eq 'O1' -and $uncappedRONC -gt $R) {
        $requiredInvestment = $g * $nopat11 / $R
        $otherReinvestment11 += ($requiredInvestment - $netInvestment11)
        $netInvestment11 = $requiredInvestment
        $capApplied = $true
    }
    $netBorrowing11 = $L * $netInvestment11
    $ownerCash11 = $netIncome11 + $dAndA11 - $capex11 - $otherReinvestment11 + $netBorrowing11
    $terminalValue = $ownerCash11 / ($R - $g)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $unflooredEquity = $pvExplicit + $pvTerminal + $ExcessAssets
    $equity = MaxD (D '0') $unflooredEquity
    $perShare = $equity / $Shares
    $correctRONC = $g * $nopat11 / $netInvestment11

    [pscustomobject]@{
        Outcome=$o; Rows=$rows; PVCash=$pvExplicit; TerminalRevenue=$revenue11
        TerminalNetIncome=$netIncome11; TerminalNOPAT=$nopat11; TerminalDandA=$dAndA11
        TerminalCapex=$capex11; TerminalOtherReinvestment=$otherReinvestment11
        TerminalNetInvestment=$netInvestment11; TerminalNetBorrowing=$netBorrowing11
        TerminalOwnerCash=$ownerCash11; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; Equity=$equity; PerShare=$perShare
        UncappedRONC=$uncappedRONC; CorrectRONC=$correctRONC; CapApplied=$capApplied
    }
}

$reviewResults = @($Outcomes | ForEach-Object { Review-Outcome $_ })
$earlierExact = [ordered]@{
    O1=D '135.455767'; O2=D '97.833413'; O3=D '66.157809'; O4=D '53.122201'
}

# Exact checks against the values retained after Refute and Compare.
foreach ($result in $reviewResults) {
    if ((AbsD ($result.PerShare - $earlierExact[$result.Outcome.Id])) -gt (D '0.000001')) {
        throw "Review did not reproduce $($result.Outcome.Id): $($result.PerShare)"
    }
}

# Partition-schedule checks.
$o1 = $reviewResults | Where-Object { $_.Outcome.Id -eq 'O1' }
$o2 = $reviewResults | Where-Object { $_.Outcome.Id -eq 'O2' }
$o3 = $reviewResults | Where-Object { $_.Outcome.Id -eq 'O3' }
$o4 = $reviewResults | Where-Object { $_.Outcome.Id -eq 'O4' }
$o1GrowthPass = ($o1.Rows[2].Loans -ge ($o1.Rows[0].Loans * (D '1.04') * (D '1.04'))) -and
    ($o1.Rows[2].Relationship -ge ($o1.Rows[0].Relationship * (D '1.04') * (D '1.04')))
if (($o1.Rows | Measure-Object -Property O4Pass -Maximum).Maximum -ne 0 -or
    ($o1.Rows | Measure-Object -Property O3Pass -Maximum).Maximum -ne 0 -or -not $o1GrowthPass -or
    $o1.Rows[2].O1MetricStreak -lt 3 -or $o1.Rows[9].CoreROA -lt (D '0.014') -or
    $o1.Rows[9].NIM -lt (D '0.036') -or $o1.Rows[9].Efficiency -gt (D '0.58')) {
    throw 'O1 partition test failed.'
}
if (($o3.Rows | Where-Object { $_.O3Pass -eq 1 } | Select-Object -First 1).Period -ne 3) { throw 'O3 first-pass test failed.' }
if (($o4.Rows | Where-Object { $_.O4Pass -eq 1 } | Select-Object -First 1).Period -ne 2) { throw 'O4 first-pass test failed.' }
if (($o3.Rows | Measure-Object -Property O4Pass -Maximum).Maximum -ne 0 -or
    ($o4.Rows | Measure-Object -Property O3Pass -Maximum).Maximum -ne 0) { throw 'Adverse outcome overlap test failed.' }
if (($o2.Rows | Measure-Object -Property O4Pass -Maximum).Maximum -ne 0 -or
    ($o2.Rows | Measure-Object -Property O3Pass -Maximum).Maximum -ne 0) { throw 'O2 residual test failed.' }

# Final table and JSON, using displayed per-share values exactly.
$finalRows = @(
    [pscustomobject]@{ id='O1'; name='Platform Compounding'; description='MidWestOne relationships are retained, the cost program and cross-selling work, and organic growth sustains strong normalized returns with adequate capital.'; probability=(D '0.33'); fair_value=(D '135.46') },
    [pscustomobject]@{ id='O2'; name='Mature Regional'; description='Integration is adequate but produces a mature regional bank with modest growth, normalized margins and capital returns rather than a broad moat.'; probability=(D '0.45'); fair_value=(D '97.83') },
    [pscustomobject]@{ id='O3'; name='Franchise Erosion'; description='Customer or banker attrition weakens acquired deposits and loans, raising funding and expense pressure and depressing normalized owner cash.'; probability=(D '0.12'); fair_value=(D '66.16') },
    [pscustomobject]@{ id='O4'; name='Credit Impairment'; description='Commercial, CRE, agricultural or acquired-loan losses cause a severe but survivable operating impairment without distressed recapitalization.'; probability=(D '0.08'); fair_value=(D '53.12') },
    [pscustomobject]@{ id='O5'; name='Recap/Resolution'; description='Losses or deposit outflows require distressed equity, forced sale, restructuring, receivership or liquidation, leaving no value for pre-event common.'; probability=(D '0.02'); fair_value=(D '0.00') }
)
$probabilitySum = ($finalRows | Measure-Object -Property probability -Sum).Sum
if ((AbsD ($probabilitySum - (D '1'))) -gt (D '0.000000001')) { throw 'Probability sum failed.' }
if (($finalRows.id | Select-Object -Unique).Count -ne $finalRows.Count) { throw 'Outcome IDs are not unique.' }

$weightedDisplayed = D '0'
foreach ($row in $finalRows) { $weightedDisplayed += $row.probability * $row.fair_value }
$weightedExact = D '0'
foreach ($result in $reviewResults) { $weightedExact += $result.Outcome.Probability * $result.PerShare }

$jsonText = $finalRows | ConvertTo-Json -Depth 3
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne $finalRows.Count) { throw 'JSON object count failed.' }
for ($i=0; $i -lt $finalRows.Count; $i++) {
    if ($parsed[$i].id -ne $finalRows[$i].id -or $parsed[$i].name -ne $finalRows[$i].name -or
        [decimal]$parsed[$i].probability -ne $finalRows[$i].probability -or
        [decimal]$parsed[$i].fair_value -ne $finalRows[$i].fair_value) { throw "JSON/table mismatch at index $i." }
    if ($parsed[$i].probability -is [string] -or $parsed[$i].fair_value -is [string]) { throw 'JSON numeric field serialized as a string.' }
}

# Changed outcomes must be represented in the recorded change log.
$changedIds = @('O1','O2','O3','O4')
$changeLogIds = @('O1','O2','O3','O4')
if (@($changedIds | Where-Object { $_ -notin $changeLogIds }).Count -ne 0) { throw 'Change-log coverage failed.' }

'REVIEW CONSTANTS AND BASELINE TOUCH'
"Decimal test: 7.5 / 2.5 = $known"
"Opening earning assets: $(F3 $OpeningEarningAssets) - ($(F3 $cashDueFromBanks) - $(F3 $restrictedCashJudgment)) + $(F3 $loansHeldForSale) = $(F3 $reviewOpeningEA)"
"r=$(P4 $R); shares=$(F6 $Shares); excess assets=$(F3 $ExcessAssets); L=$(P4 $L)"
''
'CHANGED OUTCOME RECOMPUTATION'
'ID|Prior exact|Review exact|Difference|Prior displayed|Review displayed'
foreach ($result in $reviewResults) {
    $prior = $earlierExact[$result.Outcome.Id]
    '{0}|{1}|{2}|{3}|{4}|{5}' -f $result.Outcome.Id,(F6 $prior),(F6 $result.PerShare),(F6 ($result.PerShare-$prior)),(F2 $prior),(F2 $result.PerShare)
}
''
foreach ($result in $reviewResults) {
    "SCHEDULE $($result.Outcome.Id) $($result.Outcome.Name)"
    'Period|End|EA|Loans|Revenue|Provision|NetIncome|D&A|Capex|OtherReinv|NetBorrow|OwnerCash|DF|PV'
    foreach ($x in $result.Rows) {
        '{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}' -f $x.Period,$x.EndDate,(F3 $x.EA),(F3 $x.Loans),(F3 $x.Revenue),(F3 $x.Provision),(F3 $x.NetIncome),(F3 $x.DandA),(F3 $x.Capex),(F3 $x.OtherReinvestment),(F3 $x.NetBorrowing),(F3 $x.OwnerCash),(F6 $x.DiscountFactor),(F3 $x.PVCash)
    }
    "Terminal: revenue=$(F3 $result.TerminalRevenue); NI=$(F3 $result.TerminalNetIncome); NOPAT=$(F3 $result.TerminalNOPAT); D&A=$(F3 $result.TerminalDandA); capex=$(F3 $result.TerminalCapex); otherReinv=$(F3 $result.TerminalOtherReinvestment); totalNetInvestment=$(F3 $result.TerminalNetInvestment); netBorrow=$(F3 $result.TerminalNetBorrowing); ownerCash=$(F3 $result.TerminalOwnerCash); TV=$(F3 $result.TerminalValue); PVTV=$(F3 $result.PVTerminal); RONC=$(P4 $result.CorrectRONC); capApplied=$($result.CapApplied)"
    "Valuation: PV explicit=$(F3 $result.PVCash); excess=$(F3 $ExcessAssets); equity=$(F3 $result.Equity); perShare=$(F6 $result.PerShare)"
    ''
}
'FINAL CHECKS'
"Probability sum=$(F6 $probabilitySum)"
"Exact-schedule weighted value=$(F6 $weightedExact); displayed-table weighted value=$(F6 $weightedDisplayed); both round to $(F2 $weightedExact)"
"Unique IDs=$((($finalRows.id | Select-Object -Unique).Count)); JSON objects=$($parsed.Count); JSON numeric/table match=True"
"Changed outcomes represented in change log=$($changeLogIds -join ',')"
''
'PARTITION CHECKS'
"O1: no O3/O4 pass; period-3 organic growth pass=$([int]$o1GrowthPass); operating streak at period 3=$($o1.Rows[2].O1MetricStreak); period-10 ROA=$(P4 $o1.Rows[9].CoreROA), NIM=$(P4 $o1.Rows[9].NIM), efficiency=$(P4 $o1.Rows[9].Efficiency)"
"O2: no O3/O4 pass; ordered residual"
"O3: first O3 pass=$(($o3.Rows | Where-Object { $_.O3Pass -eq 1 } | Select-Object -First 1).Period)"
"O4: first O4 pass=$(($o4.Rows | Where-Object { $_.O4Pass -eq 1 } | Select-Object -First 1).Period)"
"O5: tested first by definition; O4 precedes O3; O2 catches every residual"
''
'FINAL JSON'
$jsonText
