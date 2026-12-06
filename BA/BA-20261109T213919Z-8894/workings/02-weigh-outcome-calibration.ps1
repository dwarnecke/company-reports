# Boeing weigh-stage outcome calibration.
# Currency is USD millions. This is not a DCF: it checks probability arithmetic,
# converts outcome revenue multiples into dollars, and applies owner-cash margins.

$test = [decimal]7 / [decimal]2
if ($test -ne [decimal]3.5) { throw "Decimal arithmetic sanity test failed" }

# Research-stage trailing-twelve-month baseline at September 30, 2026.
$ttmRevenue = [decimal]94913
$ttmReportedOwnerCash = [decimal]-4383 # unnormalized; includes the DAS sale gain in common income

# Peak-cycle reference from the 2018 10-K. Working-capital investment is the
# negative of the reported $2,284 cash source. Net borrowing = 8,548 - 7,183.
$fy2018Revenue = [decimal]101127
$fy2018CommonIncome = [decimal]10460
$fy2018DA = [decimal]2114
$fy2018Capex = [decimal]1722
$fy2018WcInvestment = [decimal]-2284
$fy2018OtherReinvestment = [decimal]69 # purchase of distribution rights
$fy2018NetBorrowing = [decimal]8548 - [decimal]7183
$fy2018OwnerCashPreFinancing = $fy2018CommonIncome + $fy2018DA - $fy2018Capex - $fy2018WcInvestment - $fy2018OtherReinvestment
$fy2018OwnerCashPolicy = $fy2018OwnerCashPreFinancing + $fy2018NetBorrowing

# Boeing's October 27, 2026 cash-flow targets. These are company-defined free
# cash flow (CFO - capex), not policy owner cash.
$managementGuide = @(
    [pscustomobject]@{ Year=2026; CFO=[decimal]6000; Capex=[decimal]4000 },
    [pscustomobject]@{ Year=2027; CFO=[decimal]8000; Capex=[decimal]5000 },
    [pscustomobject]@{ Year=2028; CFO=[decimal]10000; Capex=[decimal]4000 },
    [pscustomobject]@{ Year=2029; CFO=[decimal]14000; Capex=[decimal]4000 }
)

# Outcome probabilities are disclosed judgments. O1 has no meaningful P10
# current-common owner-cash range because the equity claim is reset.
# Revenue multiples and margins are model-stage calibration bounds, not DCF values.
$outcomes = @(
    [pscustomobject]@{ ID='O1'; Name='Capital reset'; Probability=[decimal]0.03; LowMultiple=$null; HighMultiple=$null; LowMargin=$null; HighMargin=$null },
    [pscustomobject]@{ ID='O2'; Name='Regulatory rupture'; Probability=[decimal]0.07; LowMultiple=[decimal]0.70; HighMultiple=[decimal]0.95; LowMargin=[decimal]-0.02; HighMargin=[decimal]0.01 },
    [pscustomobject]@{ ID='O3'; Name='Factory stall'; Probability=[decimal]0.19; LowMultiple=[decimal]0.95; HighMultiple=[decimal]1.20; LowMargin=[decimal]0.01; HighMargin=[decimal]0.035 },
    [pscustomobject]@{ ID='O4'; Name='Legacy cost trap'; Probability=[decimal]0.18; LowMultiple=[decimal]1.15; HighMultiple=[decimal]1.40; LowMargin=[decimal]0.025; HighMargin=[decimal]0.05 },
    [pscustomobject]@{ ID='O5'; Name='Disciplined recovery'; Probability=[decimal]0.43; LowMultiple=[decimal]1.35; HighMultiple=[decimal]1.60; LowMargin=[decimal]0.06; HighMargin=[decimal]0.08 },
    [pscustomobject]@{ ID='O6'; Name='Franchise renewal'; Probability=[decimal]0.10; LowMultiple=[decimal]1.50; HighMultiple=[decimal]1.80; LowMargin=[decimal]0.055; HighMargin=[decimal]0.08 }
)

$probabilitySum = [decimal]0
$outcomes | ForEach-Object { $probabilitySum += $_.Probability }
if ($probabilitySum -ne [decimal]1) { throw "Outcome probabilities do not sum exactly to 1: $probabilitySum" }

"DECIMAL TEST: 7 / 2 = $test"
""
"BASELINE AND PEAK-CYCLE REFERENCE"
"TTM revenue: $ttmRevenue"
"TTM reported, unnormalized owner cash: $ttmReportedOwnerCash"
"2018 pre-financing owner cash: $fy2018CommonIncome + $fy2018DA - $fy2018Capex - ($fy2018WcInvestment) - $fy2018OtherReinvestment = $fy2018OwnerCashPreFinancing ({0:N3}% revenue)" -f ([decimal]100*$fy2018OwnerCashPreFinancing/$fy2018Revenue)
"2018 policy owner cash after net borrowing: $fy2018OwnerCashPreFinancing + $fy2018NetBorrowing = $fy2018OwnerCashPolicy ({0:N3}% revenue)" -f ([decimal]100*$fy2018OwnerCashPolicy/$fy2018Revenue)
""
"MANAGEMENT CASH-FLOW GUIDE (COMPANY DEFINITION, NOT POLICY OWNER CASH)"
foreach ($g in $managementGuide) {
    $fcf = $g.CFO - $g.Capex
    "{0}: CFO {1}; capex {2}; FCF {1} - {2} = {3}" -f $g.Year,$g.CFO,$g.Capex,$fcf
}
""
"OUTCOME PROBABILITIES"
$outcomes | ForEach-Object { "{0} {1}: {2}" -f $_.ID,$_.Name,$_.Probability }
"Sum: $probabilitySum"
"Sequential conditional branches under the partition order O1, O2, O3, O4, O6, O5:"
$partitionOrder = @('O1','O2','O3','O4','O6','O5')
$remaining = [decimal]1
foreach ($id in $partitionOrder) {
    $o = $outcomes | Where-Object { $_.ID -eq $id }
    $conditional = $o.Probability / $remaining
    "{0}: unconditional {1}; conditional on reaching test {0} = {2:N9}%" -f $id,$o.Probability,([decimal]100*$conditional)
    $remaining -= $o.Probability
}
""
"P10 ECONOMIC CALIBRATION"
foreach ($o in $outcomes) {
    if ($null -eq $o.LowMultiple) {
        "{0} {1}: current-common owner cash is not meaningful after a capital reset" -f $o.ID,$o.Name
        continue
    }
    $lowRevenue = $ttmRevenue * $o.LowMultiple
    $highRevenue = $ttmRevenue * $o.HighMultiple
    $lowOwnerCash = $lowRevenue * $o.LowMargin
    $highOwnerCash = $highRevenue * $o.HighMargin
    "{0} {1}: revenue {2:N1}-{3:N1}; owner-cash margin {4:N3}%-{5:N3}%; owner cash {6:N1}-{7:N1}" -f $o.ID,$o.Name,$lowRevenue,$highRevenue,([decimal]100*$o.LowMargin),([decimal]100*$o.HighMargin),$lowOwnerCash,$highOwnerCash
}
