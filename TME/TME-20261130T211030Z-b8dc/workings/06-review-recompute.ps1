# 06 Review | TME | November 30, 2026 | RMB millions until translation.
# Source inputs from the FY2025 20-F, Q3 2026 6-K and Model assumptions.
# Rebuilds cash flows independently, without importing Model or Refute schedules.
param([switch]$Schedules)
$ErrorActionPreference = 'Stop'
$fx = 6.6527d
$shares = 3159867702d / 2d / 1000000d
$r = 0.0493d + 0.0441d
$operatingCashRate = 0.07d
$minority = 0.03d
$taxAnchors = @(18d,19d,20d)
$cases = [ordered]@{
    A = @{Name='Music Retention'; Probability=0.50d; Growth=0.02d; InitialR=0.125d; FinalR=0.125d; Compare=15.38d}
    B = @{Name='Audio Integration'; Probability=0.15d; Growth=0.025d; InitialR=0.135d; FinalR=0.125d; Compare=17.65d}
    C = @{Name='Competitive Erosion'; Probability=0.30d; Growth=0.01d; InitialR=$r; FinalR=$r; Compare=9.70d}
    D = @{Name='Forced Restructuring'; Probability=0.05d; Compare=0.00d}
}
# Each line gives the P1, P5 and P10 driver percentages in the written model.
$columns = @(
    'MemberActivity','MemberYield','CommerceActivity','CommerceYield','AudioActivity','AudioYield',
    'SocialActivity','SocialYield','MemberGross','CommerceGross','AudioGross','SocialGross',
    'Selling','Research','Admin','OtherCurrentAssets','WorkingCapitalExCash','Capex','Depreciation','Interest'
)
$driverInputs = @{
    A=@(
        '1.5,1.4,.4','4,3,1.6','4,2.7,1.5','1,1.2,.8','5,3.3,1.3','3,1.9,.9','-8,-3.5,-.7','-3,-1.6,0',
        '50.5,52,51','26,28.3,28.5','51,52.5,52','39.5,37,35.5','3.6,3.8,3.7','6.9,6.8,6.7','6.2,5.7,5.8',
        '22.8,22.7,22.5','-23.8,-23.2,-22','4.1,5.2,0','4.8,3.5,3.2','3.25,3.7,3.8'
    )
    B=@(
        '2,1.8,.6','4.5,3.7,1.9','5.5,3.7,1.9','1.5,1.3,1','12,7.5,2','6.5,4,1.4','-8,-3.5,-.7','-3,-1.6,0',
        '51,53,52','26,29.3,29.5','51.5,56,55','39.5,37,35.5','3.8,3.9,3.7','7.3,7.2,7','6.4,5.7,5.5',
        '23.5,24.3,23.8','-22.8,-21.4,-20.5','4.8,6.5,0','5,4.2,3.6','3.25,3.7,3.8'
    )
    C=@(
        '-1,-3,-.5','1.8,.2,1.3','1,-1.5,1','-2,-1.5,.2','3,.6,1','1,.2,.6','-10,-5,-1','-3,-2,-.4',
        '48.7,44.9,43.3','25,22.5,22.1','49.5,47,45.5','38.5,34.5,33','4.3,6,5.2','7.1,7.3,6.8','6.6,6.7,6.3',
        '23.6,25,24.5','-22.8,-18.3,-17.1','4.2,4.6,0','4.8,3.7,3','3.25,4.4,4.6'
    )
}
$streams = @('Member','Commerce','Audio','Social')
# Forecast Q4 and other written Model judgments. H1 audio contribution of 407 is filed.
$q4Sales = @(4600d,2400d,880d,1280d)
$q4GrossMargins = @(0.50d,0.26d,0.52d,0.40d)
$q4Expenses = @(0.035d,0.070d,0.065d)
$q4DA = 0.05d
$q4Capex = 0.041d
$q4PriorSales = 8641d
$audioYtd = 407d+850d
$audioMemberShare = 0.53d
$ytdSales = @(14345d-$audioYtd*$audioMemberShare; 7456d-$audioYtd*(1d-$audioMemberShare); $audioYtd; 3968d)
$openingInterest = 0.0325d

# Filed FY25, 9M25 and 9M26. Depreciation and amortization are added from reconciliation captions.
$reported = [ordered]@{
    Revenue = @(32902d,24261d,25769d)
    OperatingProfit = @(13364d,10524d,8402d)
    Gross = @(14535d,10673d,11318d)
    OperatingExpenses = @(4857d,3610d,4038d)
    DepositInterest = @(1054d,796d,731d)
    OtherGains = @(2632d,2665d,391d)
    CommonIncome = @(11056d,8853d,6716d)
    DA = @(1375d,1025d,1273d)
    SBC = @(669d,508d,552d)
}
$sep = @{
    Liquid=22633d+12719d+16140d; Debt=10034d+5855d+5878d+123d+206d
    FVOCI=18608d; EquityMethod=2759d; OtherInvestment=1019d+55d
    CurrentClaims=410d+218d+108d; LongClaims=230d+216d
    OperatingCurrentAssets=96d+3659d+4132d; CurrentOpLiabGross=7098d+4232d+869d+4844d
    Fixed=1645d+2236d+296d+5550d; OtherOpAssets=29773d+463d+574d
    LongOpLiabGross=1584d+480d+573d; TotalAssets=122357d; TotalEquity=80581d
}
$reserveShare = 0.25d
$investmentRealization = @(0.90d,0.70d,0.60d)
$distress = @{Year=3; Cost=0.08d; Liquid=0.15d; FVOCI=0.70d}
$reportedTransition = @(
    @{A=15.3845d; B=17.6988d; C=9.6984d; Weighted=13.256592d},
    @{A=15.39d; B=17.70d; C=9.70d; Effect=0.000201d},
    @{A=15.38d; B=17.70d; C=9.70d; Effect=0.001572d},
    @{A=15.3846023d; B=17.6475690d; C=9.7035898d; Weighted=13.2505134d; Effect=-0.007852d}
)
$reportedSensitivity = @{
    A=@(16.97d,14.18d,14.61d,15.57d)
    B=@(19.82d,16.03d,16.35d,17.69d)
    C=@(10.22d,9.29d,9.41d,9.65d)
}
$finalJson = @'
[
  {"name": "Music Retention", "probability": 0.50, "fair_value": 15.38},
  {"name": "Audio Integration", "probability": 0.15, "fair_value": 17.65},
  {"name": "Competitive Erosion", "probability": 0.30, "fair_value": 9.70},
  {"name": "Forced Restructuring", "probability": 0.05, "fair_value": 0.00}
]
'@

function Sum-Amounts([decimal[]]$Values) {
    $total = 0d
    foreach ($item in $Values) { $total += $item }
    $total
}
function Verify([decimal]$Actual,[decimal]$Expected,[string]$Subject,[decimal]$Tolerance=0.00000001d) {
    if ([Math]::Abs($Actual-$Expected) -gt $Tolerance) { throw "$Subject expected $Expected but obtained $Actual." }
}
function Discount-Factor([decimal]$Rate,[int]$Years) {
    $factor = 1d
    for ($year=1; $year -le $Years; $year++) { $factor *= (1d+$Rate) }
    $factor
}
function Line([object[]]$Values) {
    $items = foreach ($v in $Values) {
        if ($v -is [decimal]) { $v.ToString('F8',[Globalization.CultureInfo]::InvariantCulture) }
        else { $v }
    }
    $items -join ' | '
}
function Interpolate([decimal[]]$Inputs,[int]$Year) {
    if ($Year -le 5) { return $Inputs[0] + ($Inputs[1]-$Inputs[0])*($Year-1)/4d }
    $Inputs[1] + ($Inputs[2]-$Inputs[1])*($Year-5)/5d
}
Verify (121d/(Discount-Factor 0.10d 2)) 100d 'Known discount calculation'
'Discount check: 121 / 1.21 = 100'

$history = @{}
foreach ($caption in $reported.Keys) {
    $inputAmounts = $reported[$caption]
    $history[$caption] = $inputAmounts[0] + $inputAmounts[2] - $inputAmounts[1]
    Line @('Trailing Sep', $caption, $history[$caption], ($history[$caption]/$fx))
}
$core = $history.OperatingProfit-$history.DepositInterest-$history.OtherGains
Verify $core ($history.Gross-$history.OperatingExpenses) 'Trailing core operating profit'
$grossQ4 = 0d
for ($stream=0; $stream -lt $streams.Count; $stream++) { $grossQ4 += $q4Sales[$stream]*$q4GrossMargins[$stream] }
$totalQ4 = Sum-Amounts $q4Sales
$expensesQ4 = $totalQ4*(Sum-Amounts $q4Expenses)
$forecastQ4Ebit = $grossQ4-$expensesQ4

$novRevenueBasis = $history.Revenue + ($totalQ4-$q4PriorSales)*2d/3d
$septOpCash = $history.Revenue*$operatingCashRate
$septCurrentLiab = $sep.CurrentOpLiabGross-$sep.CurrentClaims
$longOpLiab = $sep.LongOpLiabGross-$sep.LongClaims
$claims = $sep.CurrentClaims+$sep.LongClaims
$septWC = $sep.OperatingCurrentAssets+$septOpCash-$septCurrentLiab
$investedCapitalSep = $sep.Fixed+$sep.OtherOpAssets-$longOpLiab+$septWC
$capitalViaFinancing = $sep.TotalEquity+$sep.Debt+$claims-$sep.Liquid-$sep.FVOCI-$sep.EquityMethod-$sep.OtherInvestment+$septOpCash
Verify $investedCapitalSep $capitalViaFinancing 'September invested capital reconciliation'
$fundedShare = $sep.Debt/$investedCapitalSep
$novOpCash = $novRevenueBasis*$operatingCashRate
$novWC = $septWC*$novRevenueBasis/$history.Revenue
$stubFixedInvestment = ($q4Capex-$q4DA)*$totalQ4*2d/3d
$stubInvestment = $stubFixedInvestment+$novWC-$septWC
$stubBorrowing = $fundedShare*$stubInvestment
$stubCommon = ($forecastQ4Ebit-$sep.Debt*$openingInterest/4d)*(1d-$taxAnchors[0]/100d)*(1d-$minority)*2d/3d
$stubCash = $stubCommon-$stubInvestment+$stubBorrowing
$debtAtValueDate = $sep.Debt+$stubBorrowing
$fixedAtValueDate = $sep.Fixed+$stubFixedInvestment
$liquidAtValueDate = $sep.Liquid+$stubCash+$novOpCash-$septOpCash
$excessAssets = ($liquidAtValueDate-$novOpCash)*(1d-$reserveShare) +
    $sep.FVOCI*$investmentRealization[0]+$sep.EquityMethod*$investmentRealization[1]+$sep.OtherInvestment*$investmentRealization[2]-$claims
Line @('Setup r, P3 factor, P10 factor, shares millions, L, Q4 revenue/gross/EBIT, Dec sales, Oct-Nov owner cash, Nov cash, Nov funded debt, excess assets',
    $r,(Discount-Factor $r 3),(Discount-Factor $r 10),$shares,$fundedShare,($totalQ4/$fx),($grossQ4/$fx),
    ($forecastQ4Ebit/$fx),($totalQ4/3d/$fx),($stubCash/$fx),($liquidAtValueDate/$fx),($debtAtValueDate/$fx),($excessAssets/$fx))

function Build-Operating([string]$Id,[bool]$FixDecember) {
    $annualized = @{}
    $december = @{}
    $balances = @{}
    for ($i=0; $i -lt $streams.Count; $i++) {
        $name = $streams[$i]
        $december[$name] = $q4Sales[$i]/3d
        $annualized[$name] = $ytdSales[$i]+$q4Sales[$i]
    }
    $annualized.Audio = 4d*$q4Sales[2]
    for ($year=1; $year -le 10; $year++) {
        $driver = @{}
        for ($i=0; $i -lt $columns.Count; $i++) {
            $driver[$columns[$i]] = (Interpolate ($driverInputs[$Id][$i] -split ',') $year)/100d
        }
        $separateDecember = $FixDecember -and $year -eq 1
        $sales = 0d
        $gross = 0d
        foreach ($name in $streams) {
            $growthFactor = (1d+$driver[$name+'Activity'])*(1d+$driver[$name+'Yield'])
            if ($year -eq 1) {
                $balances[$name] = ($annualized[$name]-$december[$name])*$growthFactor+$december[$name]
            } else {
                $balances[$name] *= $growthFactor
            }
            $sales += $balances[$name]
            $grossSales = $balances[$name]
            if ($separateDecember) { $grossSales -= $december[$name] }
            $gross += $grossSales*$driver[$name+'Gross']
        }
        $expenseRate = $driver.Selling+$driver.Research+$driver.Admin
        $salesToAllocate = $sales
        $grossAdjustment = 0d
        $expenseAdjustment = 0d
        $capexAdjustment = 0d
        $daAdjustment = 0d
        if ($separateDecember) {
            $salesToAllocate -= $totalQ4/3d
            $grossAdjustment = $grossQ4/3d
            $expenseAdjustment = $expensesQ4/3d
            $capexAdjustment = $q4Capex*$totalQ4/3d
            $daAdjustment = $q4DA*$totalQ4/3d
        }
        $ebit = $gross+$grossAdjustment - ($salesToAllocate*$expenseRate+$expenseAdjustment)
        [pscustomobject]@{
            Year=$year; Sales=$sales; Margin=$ebit/$sales
            WorkingCapital=$driver.WorkingCapitalExCash+$operatingCashRate
            OtherCurrentAssets=$driver.OtherCurrentAssets
            Depreciation=($salesToAllocate*$driver.Depreciation+$daAdjustment)/$sales
            Capex=($salesToAllocate*$driver.Capex+$capexAdjustment)/$sales
            Tax=(Interpolate $taxAnchors $year)/100d; Interest=$driver.Interest
        }
    }
}

function Value-Case([string]$Id,[int]$Stage,[decimal]$Rate,[bool]$NoBorrowing,[bool]$Freeze) {
    $case = $cases[$Id]
    $g = $case.Growth
    $capitalReturn = $case.InitialR
    if ($Stage -ge 3) { $capitalReturn = $case.FinalR }
    $terminalReturn = $capitalReturn
    if ($Id -eq 'C') { $terminalReturn = $Rate }
    $borrowFraction = $fundedShare
    if ($NoBorrowing) { $borrowFraction = 0d }
    $forecast = @(Build-Operating $Id ($Stage -ge 2))
    $fadeStart = $forecast[4]
    $end = $forecast[9]
    $wc = $novWC
    $debt = $debtAtValueDate
    $netFixed = $fixedAtValueDate
    $commonCapital = $investedCapitalSep+$stubInvestment-$debtAtValueDate
    $rows = @(foreach ($point in $forecast) {
        $t = $point.Year
        $ratios = $point
        if ($Freeze -and $t -gt 5) { $ratios = $fadeStart }
        $capexRate = $ratios.Capex
        if ($t -gt 5 -and !$Freeze) {
            $endMargin = $end.Margin
            if ($Stage -lt 1) { $endMargin = $point.Margin }
            $p10Capex = $end.Depreciation+$g/$capitalReturn*$endMargin*(1d-$end.Tax)-$end.WorkingCapital*$g/(1d+$g)
            $capexRate = $fadeStart.Capex+($p10Capex-$fadeStart.Capex)*($t-5)/5d
        }
        $ebit = $point.Sales*$ratios.Margin
        $income = ($ebit-$debt*$point.Interest)*(1d-$point.Tax)*(1d-$minority)
        $oldWC = $wc
        $wc = $point.Sales*$ratios.WorkingCapital
        $capex = $capexRate*$point.Sales
        $depreciation = $ratios.Depreciation*$point.Sales
        $investment = $capex-$depreciation+$wc-$oldWC
        $netBorrowed = $investment*$borrowFraction
        $debt += $netBorrowed
        $ownerFlow = $income+$depreciation-$capex-($wc-$oldWC)+$netBorrowed
        $commonCapital += $income-$ownerFlow
        $netFixed += $capex-$depreciation
        $currentAssets = $point.Sales*($ratios.OtherCurrentAssets+$operatingCashRate)
        $assets = $currentAssets+$sep.OtherOpAssets+$netFixed
        $operatingLiabilities = $currentAssets-$wc+$longOpLiab
        Verify $assets ($operatingLiabilities+$debt+$commonCapital) "$Id P$t operating assets vs liabilities and equity"
        Verify $ownerFlow ($income-(1d-$borrowFraction)*$investment) "$Id P$t owner cash flow"
        [pscustomobject]@{
            P=$t; Sales=$point.Sales; EBIT=$ebit; Margin=$ratios.Margin; Common=$income; Owner=$ownerFlow
            Capex=$capex; DA=$depreciation; WC=$wc; ChangeWC=$wc-$oldWC; Debt=$debt; Draw=$netBorrowed
            Assets=$assets; OpLiab=$operatingLiabilities; Equity=$commonCapital
        }
    })
    $terminalSales = $end.Sales*(1d+$g)
    $terminalEBIT = $terminalSales*$rows[9].Margin
    $terminalNOPAT = $terminalEBIT*(1d-$end.Tax)
    $terminalNetInvestment = $terminalNOPAT*$g/$terminalReturn
    $terminalCommon = ($terminalEBIT-$debt*$end.Interest)*(1d-$end.Tax)*(1d-$minority)
    $terminalBorrowing = $terminalNetInvestment*$borrowFraction
    $terminalOwner = $terminalCommon-$terminalNetInvestment+$terminalBorrowing
    $terminalValue = $terminalOwner/($Rate-$g)
    if (!$Freeze -and $Rate -eq $r) {
        $ratiosInvestment = ($rows[9].Capex-$rows[9].DA)*(1d+$g)+$rows[9].WC*$g
        Verify $terminalNetInvestment $ratiosInvestment "$Id terminal net investment from period 10 ratios"
    }
    # Recursively discount the explicit flows, then verify with separately multiplied factors.
    $pvExplicit = 0d
    $pvCheck = 0d
    for ($i=9; $i -ge 0; $i--) { $pvExplicit = ($rows[$i].Owner+$pvExplicit)/(1d+$Rate) }
    foreach ($row in $rows) { $pvCheck += $row.Owner/(Discount-Factor $Rate $row.P) }
    Verify $pvExplicit $pvCheck "$Id explicit PV by two methods"
    $pvTerminal = $terminalValue/(Discount-Factor $Rate 10)
    $unfloored = ($pvExplicit+$pvTerminal+$excessAssets)/$fx/$shares
    [pscustomobject]@{
        Value=[Math]::Max(0d,$unfloored); Raw=$unfloored; Rows=$rows; R=$terminalReturn
        PV=$pvExplicit/$fx; PVTerminal=$pvTerminal/$fx; TerminalValue=$terminalValue/$fx
        TerminalNOPAT=$terminalNOPAT/$fx; TerminalCommon=$terminalCommon/$fx
        TerminalInvest=$terminalNetInvestment/$fx; TerminalBorrow=$terminalBorrowing/$fx; TerminalOwner=$terminalOwner/$fx
    }
}

$recovery = (1d-$distress.Cost)*($distress.Liquid*$liquidAtValueDate+$distress.FVOCI*$sep.FVOCI)-$debtAtValueDate-$claims
$dRaw = $recovery/(Discount-Factor $r $distress.Year)/$fx/$shares
$dValue = [Math]::Max(0d,$dRaw)
Line @('D year, USD recovery, unfloored, floored',$distress.Year,($recovery/$fx),$dRaw,$dValue)
$ids = @('A','B','C')
$replay = @{}
foreach ($stage in 0..3) {
    $replay[$stage] = @{}
    $weighted = $cases.D.Probability*$dValue
    foreach ($id in $ids) {
        $value = Value-Case $id $stage $r $false $false
        $replay[$stage][$id] = $value
        $weighted += $cases[$id].Probability*$value.Value
        $precision = 2
        if ($stage -eq 0) { $precision = 4 }
        if ($stage -eq 3) { $precision = 7 }
        Verify ([Math]::Round($value.Value,$precision)) $reportedTransition[$stage][$id] "$id stage $stage value"
        Line @('Replayed', $stage, $id, $value.Value)
    }
    $replay[$stage].Weighted = $weighted
    Line @('Weighted at stage', $stage, $weighted)
    if ($stage -gt 0) {
        $effect = $weighted-$replay[($stage-1)].Weighted
        Verify ([Math]::Round($effect,6)) $reportedTransition[$stage].Effect "R$stage weighted effect"
        Line @('Applied finding effect', "R$stage", $effect)
    }
}
Verify ([Math]::Round($replay[0].Weighted,6)) $reportedTransition[0].Weighted 'Original weighted value'
Verify ([Math]::Round($replay[3].Weighted,7)) $reportedTransition[3].Weighted 'Refute and Compare weighted value'

foreach ($id in $ids) {
    $final = $replay[3][$id]
    $p1 = $final.Rows[0]
    Line @('Final P1 sales/EBIT/capex/DA/owner CF USDm',$id,($p1.Sales/$fx),($p1.EBIT/$fx),($p1.Capex/$fx),($p1.DA/$fx),($p1.Owner/$fx))
    Line @('P10 capex ratio before and after R3',$id,($replay[2][$id].Rows[9].Capex/$replay[2][$id].Rows[9].Sales),($final.Rows[9].Capex/$final.Rows[9].Sales))
    Line @('P11 R/NOPAT/NI/invest/draw/owner, TV, PV of terminal, explicit PV',$id,$final.R,$final.TerminalNOPAT,
        $final.TerminalCommon,$final.TerminalInvest,$final.TerminalBorrow,$final.TerminalOwner,$final.TerminalValue,$final.PVTerminal,$final.PV)
    $sensitivity = @(
        (Value-Case $id 3 ($r-0.01d) $false $false).Value
        (Value-Case $id 3 ($r+0.01d) $false $false).Value
        (Value-Case $id 3 $r $true $false).Value
        (Value-Case $id 3 $r $false $true).Value
    )
    for ($j=0; $j -lt 4; $j++) {
        Verify ([Math]::Round($sensitivity[$j],2)) $reportedSensitivity[$id][$j] "$id sensitivity $j at printed precision"
    }
    Line (@('Sensitivities',$id)+$sensitivity)
    if ($Schedules) { $final.Rows | Out-String }
}

$parsed = ConvertFrom-Json -InputObject $finalJson
if ($parsed.Count -ne $cases.Count) { throw 'JSON outcome count differs from the outcome table' }
$weightedPrinted = 0d
$sumProbability = 0d
$caseIndex = 0
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $item = $parsed[$caseIndex]
    $caseIndex++
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $item.name -cne $case.Name) {
        throw "JSON schema or name mismatch for $id"
    }
    $p = $case.Probability
    if ($p -lt 0d -or $p -gt 1d -or $p % 0.05d -ne 0d) { throw "$id invalid probability step" }
    $unrounded = $dValue
    if ($id -ne 'D') { $unrounded = $replay[3][$id].Value }
    Verify ([Math]::Round($unrounded,2)) $case.Compare "$id Compare final table"
    Verify ([decimal]$item.probability) $p "$id JSON probability" 0d
    Verify ([decimal]$item.fair_value) $case.Compare "$id JSON fair value" 0d
    $sumProbability += $p
    $weightedPrinted += $case.Compare*$p
}
Verify $sumProbability 1d 'Total probability' 0.000000001d
Verify ([Math]::Round($weightedPrinted,2)) ([Math]::Round($replay[3].Weighted,2)) 'Weighted value from printed cents'
Line @('From printed table: probability sum, unrounded weighted value, rounded weighted value',$sumProbability,$weightedPrinted,([Math]::Round($weightedPrinted,2)))

$expectedLog = @('R1A','R1B','R1C','R2A','R2B','R2C','R3B','C8A','C8B','C8C')
$checkedLog = [System.Collections.Generic.List[string]]::new()
foreach ($source in @('04-refute.md','05-compare.md')) {
    $parent = Split-Path -Parent $PSScriptRoot
    foreach ($row in (Get-Content -Encoding utf8 (Join-Path $parent $source))) {
        if ($row -notmatch '^\|\s+(R[123]|C8)\s+\|') { continue }
        $cells = @($row.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() })
        if ($cells.Count -ne 4) { continue }
        $finding, $id, $probabilityText, $valueText = $cells
        $checkedLog.Add($finding+$id)
        $afterStage = 3
        $beforeStage = 3
        if ($finding.StartsWith('R')) {
            $afterStage = [int]$finding.Substring(1)
            $beforeStage = $afterStage-1
        }
        $probabilities = $probabilityText -split '\s+\u2192\s+'
        $values = $valueText -split '\s+\u2192\s+'
        Verify ([decimal]$probabilities[0]) $cases[$id].Probability "$finding $id before probability" 0d
        Verify ([decimal]$probabilities[1]) $cases[$id].Probability "$finding $id after probability" 0d
        Verify ([decimal]($values[0].TrimStart('$'))) ([Math]::Round($replay[$beforeStage][$id].Value,2)) "$finding $id before value" 0d
        Verify ([decimal]($values[1].TrimStart('$'))) ([Math]::Round($replay[$afterStage][$id].Value,2)) "$finding $id after value" 0d
    }
}
if (($checkedLog -join ',') -ne ($expectedLog -join ',')) { throw 'Refute or Compare change log coverage differs from the expected sequence' }
Line @('Verified change-log rows',$checkedLog.Count)
$finalJson

