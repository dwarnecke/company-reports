$known = [decimal]2 + [decimal]3
$r = [decimal]0.0918
$shares = [decimal]1050
$excessAssets = [decimal]7511
$operatingCash = [decimal]1500
$startRevenue = [decimal]15431
$startSubscription = [decimal]15002
$startProfessional = [decimal]429
$startWorkingCapital = [decimal]-6598
$startCommissionAsset = [decimal]1764
$startLongLivedAssets = [decimal]16530
$startInvestedCapital = $operatingCash + $startWorkingCapital + $startCommissionAsset + $startLongLivedAssets
$interest = @([decimal]315,[decimal]320,[decimal]330,[decimal]370,[decimal]380,[decimal]385,[decimal]390,[decimal]400,[decimal]405,[decimal]410)
$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')
$Results = @{}

function Build-OperatingOutcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$SubGrowth,
        [decimal[]]$ProGrowth,
        [decimal[]]$GrossMargin,
        [decimal[]]$OperatingMargin,
        [decimal[]]$DaRatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$CommissionRatio,
        [decimal[]]$SbcRatio,
        [decimal]$WorkingCapitalFactor,
        [decimal]$TerminalGrowth
    )
    $sub = [decimal]$startSubscription
    $pro = [decimal]$startProfessional
    $priorRevenue = [decimal]$startRevenue
    $wcBalance = [decimal]$startWorkingCapital
    $commissionAsset = [decimal]$startCommissionAsset
    $longLived = [decimal]$startLongLivedAssets
    $discountAccumulator = [decimal]1
    $explicitPv = [decimal]0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        $sub = $sub * ([decimal]1 + $SubGrowth[$i])
        $pro = $pro * ([decimal]1 + $ProGrowth[$i])
        $revenue = $sub + $pro
        $grossProfit = $revenue * $GrossMargin[$i]
        $operatingIncome = $revenue * $OperatingMargin[$i]
        $operatingExpenses = $grossProfit - $operatingIncome
        $pretaxIncome = $operatingIncome - $interest[$i]
        if ($pretaxIncome -gt [decimal]0) {
            if ($i -eq 0) { $taxRate = [decimal]0.22 } else { $taxRate = [decimal]0.21 }
            $tax = $pretaxIncome * $taxRate
        } else {
            $taxRate = [decimal]0
            $tax = [decimal]0
        }
        $netIncome = $pretaxIncome - $tax
        $da = $revenue * $DaRatio[$i]
        $capex = $revenue * $CapexRatio[$i]
        $wcInvestment = ($revenue - $priorRevenue) * $WorkingCapitalFactor
        $commissionInvestment = $revenue * $CommissionRatio[$i]
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $commissionInvestment
        $wcBalance = $wcBalance + $wcInvestment
        $commissionAsset = $commissionAsset + $commissionInvestment
        $longLived = $longLived + $capex - $da
        $investedCapital = $operatingCash + $wcBalance + $commissionAsset + $longLived
        $discountAccumulator = $discountAccumulator * ([decimal]1 + $r)
        $pv = $ownerCash / $discountAccumulator
        $explicitPv = $explicitPv + $pv
        $rows += ,@(($i+1),$dates[$i],$sub,$pro,$revenue,$SubGrowth[$i],$GrossMargin[$i],$grossProfit,$OperatingMargin[$i],$operatingExpenses,$operatingIncome,$SbcRatio[$i],$interest[$i],$pretaxIncome,$taxRate,$tax,$netIncome,$DaRatio[$i],$da,$CapexRatio[$i],$capex,$wcInvestment,$CommissionRatio[$i],$commissionInvestment,$ownerCash,($ownerCash/$revenue),$wcBalance,$commissionAsset,$longLived,$investedCapital,$discountAccumulator,$pv)
        $priorRevenue = $revenue
    }

    $last = $rows[9]
    $terminalOwnerCash = $last[24] * ([decimal]1 + $TerminalGrowth)
    $terminalValue = $terminalOwnerCash / ($r - $TerminalGrowth)
    $terminalPv = $terminalValue / $last[30]
    $equityValue = $explicitPv + $terminalPv + $excessAssets
    $perShare = $equityValue / $shares
    $terminalReinvestment = $last[20] - $last[18] + $last[21] + $last[23]
    $terminalReinvestmentRate = $terminalReinvestment / $last[16]
    $impliedRonic = $TerminalGrowth / $terminalReinvestmentRate
    $prior = $rows[8]
    $balanceRonic = ($last[16] - $prior[16]) / ($last[29] - $prior[29])

    $sensitivityValues = @()
    foreach ($rate in @(($r-[decimal]0.01),$r,($r+[decimal]0.01))) {
        $df = [decimal]1
        $pvFlows = [decimal]0
        foreach ($row in $rows) {
            $df = $df * ([decimal]1 + $rate)
            $pvFlows = $pvFlows + ($row[24] / $df)
        }
        $pvTerminal = ($last[24] * ([decimal]1 + $TerminalGrowth) / ($rate - $TerminalGrowth)) / $df
        $sensitivityValues += ($pvFlows + $pvTerminal + $excessAssets) / $shares
    }

    $preFadeExplicitPv = [decimal]0
    $preFadeDf = [decimal]1
    $preFadeOwnerCash10 = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $row = $rows[$i]
        if ($i -lt 5) {
            $preFadeOwnerCash = $row[24]
        } else {
            $p5 = $rows[4]
            $revenue = $row[4]
            $pretax = ($revenue * $p5[8]) - $interest[$i]
            if ($pretax -gt [decimal]0) { $preFadeTax = $pretax * [decimal]0.21 } else { $preFadeTax = [decimal]0 }
            $preFadeNetIncome = $pretax - $preFadeTax
            $preFadeDa = $revenue * $p5[17]
            $preFadeCapex = $revenue * $p5[19]
            if ($i -eq 0) { $preFadePriorRevenue = $startRevenue } else { $preFadePriorRevenue = $rows[$i-1][4] }
            $preFadeWc = ($revenue - $preFadePriorRevenue) * $WorkingCapitalFactor
            $preFadeCommission = $revenue * $p5[22]
            $preFadeOwnerCash = $preFadeNetIncome + $preFadeDa - $preFadeCapex - $preFadeWc - $preFadeCommission
        }
        $preFadeDf = $preFadeDf * ([decimal]1 + $r)
        $preFadeExplicitPv = $preFadeExplicitPv + ($preFadeOwnerCash / $preFadeDf)
        if ($i -eq 9) { $preFadeOwnerCash10 = $preFadeOwnerCash }
    }
    $preFadeTerminalPv = ($preFadeOwnerCash10 * ([decimal]1 + $TerminalGrowth) / ($r - $TerminalGrowth)) / $preFadeDf
    $preFadePerShare = ($preFadeExplicitPv + $preFadeTerminalPv + $excessAssets) / $shares

    $Results[$Id] = @($Name,$Probability,$rows,$TerminalGrowth,$explicitPv,$terminalValue,$terminalPv,$equityValue,$perShare,$terminalReinvestment,$terminalReinvestmentRate,$impliedRonic,$balanceRonic,$sensitivityValues,$preFadePerShare)
}

Build-OperatingOutcome -Id 'O1' -Name 'AI execution standard' -Probability ([decimal]0.30) `
 -SubGrowth @([decimal]0.2145,[decimal]0.18,[decimal]0.16,[decimal]0.135,[decimal]0.11,[decimal]0.09,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05) `
 -ProGrowth @([decimal]0.2587,[decimal]0.12,[decimal]0.10,[decimal]0.08,[decimal]0.06,[decimal]0.04,[decimal]0.03,[decimal]0.02,[decimal]0.02,[decimal]0.02) `
 -GrossMargin @([decimal]0.72,[decimal]0.735,[decimal]0.75,[decimal]0.76,[decimal]0.77,[decimal]0.775,[decimal]0.78,[decimal]0.782,[decimal]0.785,[decimal]0.788) `
 -OperatingMargin @([decimal]0.125,[decimal]0.18,[decimal]0.23,[decimal]0.27,[decimal]0.29,[decimal]0.30,[decimal]0.305,[decimal]0.31,[decimal]0.313,[decimal]0.315) `
 -DaRatio @([decimal]0.075,[decimal]0.068,[decimal]0.058,[decimal]0.05,[decimal]0.044,[decimal]0.04,[decimal]0.037,[decimal]0.035,[decimal]0.034,[decimal]0.033) `
 -CapexRatio @([decimal]0.035,[decimal]0.036,[decimal]0.037,[decimal]0.038,[decimal]0.039,[decimal]0.04,[decimal]0.042,[decimal]0.043,[decimal]0.044,[decimal]0.045) `
 -CommissionRatio @([decimal]0.011,[decimal]0.011,[decimal]0.012,[decimal]0.013,[decimal]0.014,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015) `
 -SbcRatio @([decimal]0.14,[decimal]0.125,[decimal]0.11,[decimal]0.095,[decimal]0.085,[decimal]0.08,[decimal]0.075,[decimal]0.072,[decimal]0.07,[decimal]0.068) `
 -WorkingCapitalFactor ([decimal]-0.12) -TerminalGrowth ([decimal]0.03)

Build-OperatingOutcome -Id 'O2' -Name 'Workflow compounder' -Probability ([decimal]0.49) `
 -SubGrowth @([decimal]0.1985,[decimal]0.14,[decimal]0.12,[decimal]0.10,[decimal]0.08,[decimal]0.07,[decimal]0.06,[decimal]0.05,[decimal]0.045,[decimal]0.04) `
 -ProGrowth @([decimal]0.2121,[decimal]0.10,[decimal]0.08,[decimal]0.06,[decimal]0.05,[decimal]0.04,[decimal]0.03,[decimal]0.02,[decimal]0.02,[decimal]0.02) `
 -GrossMargin @([decimal]0.715,[decimal]0.725,[decimal]0.735,[decimal]0.742,[decimal]0.748,[decimal]0.752,[decimal]0.755,[decimal]0.757,[decimal]0.759,[decimal]0.76) `
 -OperatingMargin @([decimal]0.12,[decimal]0.15,[decimal]0.175,[decimal]0.195,[decimal]0.215,[decimal]0.23,[decimal]0.24,[decimal]0.245,[decimal]0.25,[decimal]0.255) `
 -DaRatio @([decimal]0.075,[decimal]0.068,[decimal]0.06,[decimal]0.053,[decimal]0.047,[decimal]0.043,[decimal]0.04,[decimal]0.038,[decimal]0.036,[decimal]0.035) `
 -CapexRatio @([decimal]0.035,[decimal]0.036,[decimal]0.037,[decimal]0.038,[decimal]0.039,[decimal]0.04,[decimal]0.041,[decimal]0.042,[decimal]0.043,[decimal]0.045) `
 -CommissionRatio @([decimal]0.011,[decimal]0.011,[decimal]0.0115,[decimal]0.012,[decimal]0.0125,[decimal]0.013,[decimal]0.013,[decimal]0.013,[decimal]0.013,[decimal]0.013) `
 -SbcRatio @([decimal]0.14,[decimal]0.13,[decimal]0.12,[decimal]0.11,[decimal]0.10,[decimal]0.095,[decimal]0.09,[decimal]0.087,[decimal]0.085,[decimal]0.083) `
 -WorkingCapitalFactor ([decimal]-0.10) -TerminalGrowth ([decimal]0.025)

Build-OperatingOutcome -Id 'O3' -Name 'Open-agent squeeze' -Probability ([decimal]0.12) `
 -SubGrowth @([decimal]0.0865,[decimal]0.07,[decimal]0.05,[decimal]0.03,[decimal]0.01,[decimal]0,[decimal]-0.01,[decimal]-0.015,[decimal]-0.01,[decimal]0) `
 -ProGrowth @([decimal]0.1655,[decimal]0.05,[decimal]0.03,[decimal]0,[decimal]-0.02,[decimal]-0.03,[decimal]-0.03,[decimal]-0.02,[decimal]-0.01,[decimal]0) `
 -GrossMargin @([decimal]0.70,[decimal]0.69,[decimal]0.68,[decimal]0.67,[decimal]0.675,[decimal]0.68,[decimal]0.685,[decimal]0.69,[decimal]0.695,[decimal]0.70) `
 -OperatingMargin @([decimal]0.10,[decimal]0.08,[decimal]0.06,[decimal]0.05,[decimal]0.06,[decimal]0.07,[decimal]0.08,[decimal]0.09,[decimal]0.10,[decimal]0.11) `
 -DaRatio @([decimal]0.075,[decimal]0.07,[decimal]0.065,[decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.046,[decimal]0.043,[decimal]0.041,[decimal]0.04) `
 -CapexRatio @([decimal]0.03,[decimal]0.03,[decimal]0.032,[decimal]0.033,[decimal]0.034,[decimal]0.035,[decimal]0.036,[decimal]0.037,[decimal]0.038,[decimal]0.038) `
 -CommissionRatio @([decimal]0.011,[decimal]0.011,[decimal]0.011,[decimal]0.0105,[decimal]0.01,[decimal]0.01,[decimal]0.01,[decimal]0.01,[decimal]0.01,[decimal]0.01) `
 -SbcRatio @([decimal]0.145,[decimal]0.14,[decimal]0.135,[decimal]0.13,[decimal]0.125,[decimal]0.12,[decimal]0.115,[decimal]0.11,[decimal]0.105,[decimal]0.10) `
 -WorkingCapitalFactor ([decimal]-0.05) -TerminalGrowth ([decimal]0.01)

Build-OperatingOutcome -Id 'O4' -Name 'Integration fracture' -Probability ([decimal]0.08) `
 -SubGrowth @([decimal]-0.00347,[decimal]-0.05,[decimal]-0.02,[decimal]0.01,[decimal]0.02,[decimal]0.03,[decimal]0.03,[decimal]0.02,[decimal]0.015,[decimal]0.01) `
 -ProGrowth @([decimal]0.04895,[decimal]-0.05,[decimal]-0.03,[decimal]0,[decimal]0.01,[decimal]0.02,[decimal]0.02,[decimal]0.01,[decimal]0.01,[decimal]0.01) `
 -GrossMargin @([decimal]0.65,[decimal]0.60,[decimal]0.62,[decimal]0.64,[decimal]0.66,[decimal]0.67,[decimal]0.68,[decimal]0.69,[decimal]0.70,[decimal]0.70) `
 -OperatingMargin @([decimal]-0.05,[decimal]-0.08,[decimal]-0.02,[decimal]0.02,[decimal]0.05,[decimal]0.07,[decimal]0.08,[decimal]0.09,[decimal]0.10,[decimal]0.11) `
 -DaRatio @([decimal]0.085,[decimal]0.08,[decimal]0.075,[decimal]0.065,[decimal]0.058,[decimal]0.053,[decimal]0.05,[decimal]0.047,[decimal]0.043,[decimal]0.04) `
 -CapexRatio @([decimal]0.025,[decimal]0.025,[decimal]0.028,[decimal]0.03,[decimal]0.032,[decimal]0.034,[decimal]0.036,[decimal]0.038,[decimal]0.041,[decimal]0.043) `
 -CommissionRatio @([decimal]0.01,[decimal]0.009,[decimal]0.008,[decimal]0.007,[decimal]0.007,[decimal]0.007,[decimal]0.007,[decimal]0.006,[decimal]0.006,[decimal]0.006) `
 -SbcRatio @([decimal]0.15,[decimal]0.15,[decimal]0.145,[decimal]0.14,[decimal]0.135,[decimal]0.13,[decimal]0.125,[decimal]0.12,[decimal]0.115,[decimal]0.11) `
 -WorkingCapitalFactor ([decimal]-0.05) -TerminalGrowth ([decimal]0.01)

function Show-OperatingOutcome {
    param([string]$Id)
    $result = $Results[$Id]
    $rows = $result[2]
    "### $Id - $($result[0])"
    '| P | End date | Subscription | Services | Revenue | Sub growth | Gross profit | Operating expenses | Operating income | SBC/revenue | Interest | Pretax income | Tax | Net income |'
    '|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        '| {0} | {1} | {2:0} | {3:0} | {4:0} | {5:0.0%} | {6:0} | {7:0} | {8:0} | {9:0.0%} | {10:0} | {11:0} | {12:0} | {13:0} |' -f $row[0],$row[1],$row[2],$row[3],$row[4],$row[5],$row[7],$row[9],$row[10],$row[11],$row[12],$row[13],$row[15],$row[16]
    }
    '| P | Net income | D&A | Capex | WC investment | Commission investment | Owner cash | Owner-cash margin | Discount factor | PV owner cash |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        '| {0} | {1:0} | {2:0} | {3:0} | {4:0} | {5:0} | {6:0} | {7:0.0%} | {8:0.0000} | {9:0} |' -f $row[0],$row[16],$row[18],$row[20],$row[21],$row[23],$row[24],$row[25],$row[30],$row[31]
    }
    '| P | WC balance | Deferred commissions | Long-lived operating assets | Operating cash | Invested capital | Debt principal | Owner distribution/(funding) |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $rows) {
        '| {0} | {1:0} | {2:0} | {3:0} | {4:0} | {5:0} | 7,600 | {6:0} |' -f $row[0],$row[26],$row[27],$row[28],$operatingCash,$row[29],$row[24]
    }
    $last = $rows[9]
    '| Explicit PV | Terminal growth | P10 owner cash | Terminal value at P10 | PV terminal | Excess assets | Equity value | Per share | r-100bp | r | r+100bp | P5-ratios sensitivity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    '| {0:0} | {1:0.0%} | {2:0} | {3:0} | {4:0} | {5:0} | {6:0} | ${7:0.00} | ${8:0.00} | ${9:0.00} | ${10:0.00} | ${11:0.00} |' -f $result[4],$result[3],$last[24],$result[5],$result[6],$excessAssets,$result[7],$result[8],$result[13][0],$result[13][1],$result[13][2],$result[14]
    '| P10 revenue | Net margin | D&A | Capex | WC investment | Commission reinvestment | Net reinvestment | Reinvestment rate | g / rate RONIC | P9-to-P10 balance-sheet RONIC |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    '| {0:0} | {1:0.0%} | {2:0} | {3:0} | {4:0} | {5:0} | {6:0} | {7:0.0%} | {8:0.0%} | {9:0.0%} |' -f $last[4],($last[16]/$last[4]),$last[18],$last[20],$last[21],$last[23],$result[9],$result[10],$result[11],$result[12]
}

"Known decimal test: 2 + 3 = $known"
"Common inputs: r=$r; shares=$shares; excessAssets=$excessAssets; startInvestedCapital=$startInvestedCapital"
foreach ($id in @('O1','O2','O3','O4')) { Show-OperatingOutcome -Id $id }

# O5: representative capital reset at P2, no common recovery and no terminal value.
$o5Revenue = @([decimal]13400,[decimal]8200)
$o5OpMargin = @([decimal]-0.10,[decimal]-0.25)
$o5Interest = @([decimal]350,[decimal]500)
$o5DaRatio = @([decimal]0.09,[decimal]0.10)
$o5CapexRatio = @([decimal]0.02,[decimal]0.01)
$o5CommissionRatio = @([decimal]0.005,[decimal]0)
$o5WcFactor = [decimal]-0.05
$o5PriorRevenue = $startRevenue
$o5Df = [decimal]1
$o5Pv = [decimal]0
$o5Rows = @()
for ($i=0; $i -lt 2; $i++) {
    $opIncome = $o5Revenue[$i] * $o5OpMargin[$i]
    $netIncome = $opIncome - $o5Interest[$i]
    $da = $o5Revenue[$i] * $o5DaRatio[$i]
    $capex = $o5Revenue[$i] * $o5CapexRatio[$i]
    $wc = ($o5Revenue[$i] - $o5PriorRevenue) * $o5WcFactor
    $commission = $o5Revenue[$i] * $o5CommissionRatio[$i]
    $ownerCash = $netIncome + $da - $capex - $wc - $commission
    $o5Df = $o5Df * ([decimal]1 + $r)
    $pv = $ownerCash / $o5Df
    $o5Pv = $o5Pv + $pv
    $o5Rows += ,@(($i+1),$dates[$i],$o5Revenue[$i],$o5OpMargin[$i],$o5Interest[$i],$netIncome,$da,$capex,$wc,$commission,$ownerCash,$o5Df,$pv)
    $o5PriorRevenue = $o5Revenue[$i]
}
$o5PerShareUnfloored = $o5Pv / $shares
$o5PerShareFloored = [decimal]0
$Results['O5'] = @('Capital reset',[decimal]0.01,$o5Rows,$o5Pv,$o5PerShareUnfloored,$o5PerShareFloored)
'### O5 - Capital reset'
'| P | End date | Revenue | Op margin | Interest | Tax | Net income | D&A | Capex | WC investment | Commission investment | Owner funding | Discount factor | PV |'
'|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($row in $o5Rows) {
    '| {0} | {1} | {2:0} | {3:0.0%} | {4:0} | 0 | {5:0} | {6:0} | {7:0} | {8:0} | {9:0} | {10:0} | {11:0.0000} | {12:0} |' -f $row[0],$row[1],$row[2],$row[3],$row[4],$row[5],$row[6],$row[7],$row[8],$row[9],$row[10],$row[11],$row[12]
}
"O5 event at P2; common recovery=0; excess assets available to creditors/operations=0; explicit PV=$('{0:0}' -f $o5Pv); unfloored per share=$('{0:0.00}' -f $o5PerShareUnfloored); reported per share=$('{0:0.00}' -f $o5PerShareFloored)"

$weighted = [decimal]0
foreach ($id in @('O1','O2','O3','O4')) { $weighted = $weighted + ($Results[$id][1] * $Results[$id][8]) }
$weighted = $weighted + ($Results['O5'][1] * $Results['O5'][5])
"Probability-weighted scenario value per share=$('{0:0.00}' -f $weighted)"
foreach ($id in @('O1','O2','O3','O4')) { "$id per share=$('{0:0.00}' -f $Results[$id][8]) probability=$($Results[$id][1]) contribution=$('{0:0.00}' -f ($Results[$id][1]*$Results[$id][8]))" }
"O5 per share=0.00 probability=0.01 contribution=0.00"
