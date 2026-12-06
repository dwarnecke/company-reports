$ErrorActionPreference = 'Stop'
# Refute stage owns these schedules and scenario weights. Outside assumptions are diagnostics.
$constants = Import-Csv ./04-refute-constants.csv
$cases = Import-Csv ./04-refute-values.csv
$schedule = Import-Csv ./04-refute-schedules.csv
[decimal]$rate = $constants.Rate
[decimal]$shares = $constants.Shares
[decimal]$excess = $constants.ExcessAfter
[decimal]$debt = $constants.DebtAfter
[decimal]$distressWeight = '.01'
[decimal]$distressValue = $constants.F
$tax = [decimal[]]@(.175,.18,.185,.19,.195,.20,.205,.21,.21,.21)

[decimal]$annualPreferredCoupon = '1.203125'
$preferredCoupon = [decimal[]]@($annualPreferredCoupon,$annualPreferredCoupon,($annualPreferredCoupon / 2),0,0,0,0,0,0,0)

# Morningstar methodology pp. 3–4, VertexUno pp. 18 and 28, CMBIGM pp. 1–2.
$houseRate = [decimal]'.05'
$houseGrowth = [decimal]'.01'
$houseTerminalR = [decimal]'.30'
$houseTax = [decimal]'.17'
$houseShares = [decimal]'12.426'
$houseEnd = 9
$fadeLengths = 10,15
$brokerPE = [decimal]27

# Refute November liquidity bridge and Q3 marketable equity carrying amount.
[decimal]$sepLiquid = '174.714'
[decimal]$novOperatingCash = '34'
[decimal]$novCapexCash = [decimal]'68.047' * 2 / 3
[decimal]$novAwardAndLeaseCash = '3.8'
[decimal]$novAnthropicCash = '10'
[decimal]$novPaidPreference = $annualPreferredCoupon / 4
[decimal]$septFinancingDebt = '129.823'
[decimal]$novFinancedEquipment = '3'
[decimal]$novWaymoDebt = '5'
[decimal]$novLeasePrincipal = '.8'
[decimal]$netParentDebtProceeds = $debt - $septFinancingDebt - $novFinancedEquipment - $novWaymoDebt + $novLeasePrincipal
[decimal]$marketableEquity = '90.384'
[decimal]$cashAndMarketable = $sepLiquid + $novOperatingCash - $novCapexCash - $novAwardAndLeaseCash +
    $netParentDebtProceeds - $novAnthropicCash - $novPaidPreference + $marketableEquity

function Discount-Factor([decimal]$r,[int]$period) {
    [decimal]$compound = 1
    for ($i=1;$i -le $period;$i++) { $compound *= 1+$r }
    return 1/$compound
}
function Check-Near([decimal]$a,[decimal]$b,[string]$label) {
    if ([math]::Abs($a-$b) -gt [decimal]'.00000001') { throw "$label $a versus $b" }
}
Check-Near (121 * (Discount-Factor ([decimal]'.10') 2)) 100 'Known PV'
[decimal]$couponValue = 0
for ($i=0;$i -lt $preferredCoupon.Count;$i++) {
    $couponValue += $preferredCoupon[$i] * (Discount-Factor $rate ($i+1))
}

function Get-Repriced([hashtable]$convention) {
    [decimal]$weighted = $distressWeight * $distressValue
    foreach ($case in $cases) {
        $rows = @($schedule | Where-Object ID -eq $case.ID | Sort-Object {[int]$_.Year})
        [int]$end = 10
        if ($convention.ContainsKey('End')) { $end = $convention.End }
        [decimal]$r = $rate
        if ($convention.ContainsKey('Rate')) { $r = $convention.Rate }
        [decimal]$g = $case.Growth
        if ($convention.ContainsKey('Growth')) { $g = $convention.Growth }
        [decimal]$rNew = $case.R
        if ($convention.ContainsKey('NewReturn')) { $rNew = $convention.NewReturn }
        [decimal]$shareCount = $shares
        if ($convention.ContainsKey('Shares')) { $shareCount = $convention.Shares }
        [decimal]$assets = $excess
        if ($convention.DropExcess) { $assets = 0 }
        if ($convention.PublicAssets) { $assets = $cashAndMarketable }
        [decimal]$openingClaims = 0
        if ($convention.Firm) { $openingClaims = $debt + $couponValue }

        [decimal]$growthInvestment = 0
        if ($convention.LevelInvestment) {
            for ($j=0;$j -lt $end;$j++) { $growthInvestment += [decimal]$rows[$j].NetI / $end }
        }
        [decimal]$pv = 0
        for ($j=0;$j -lt $end;$j++) {
            $row = $rows[$j]
            [decimal]$flow = $row.OwnerCF
            if ($convention.Firm) {
                $flow = [decimal]$row.CommonNI + [decimal]$row.Interest * (1-$tax[$j]) +
                    $preferredCoupon[$j] - [decimal]$row.NetI
                if ($convention.ContainsKey('Tax')) {
                    $flow += [decimal]$row.EBIT * ($tax[$j] - [decimal]$convention.Tax)
                }
                if ($convention.LevelInvestment) { $flow += [decimal]$row.NetI - $growthInvestment }
            }
            $pv += $flow * (Discount-Factor $r ($j+1))
        }
        [decimal]$endTax = $tax[$end-1]
        if ($convention.ContainsKey('Tax')) { $endTax = $convention.Tax }
        [decimal]$nopatAtEnd = [decimal]$rows[$end-1].EBIT * (1-$endTax)
        if ($convention.Firm) {
            if ($convention.ContainsKey('Fade')) {
                for ($p=1;$p -le $convention.Fade;$p++) {
                    $nopatAtEnd *= 1+$g
                    [decimal]$fraction = [decimal]$p / [decimal]$convention.Fade
                    [decimal]$fadingR = [decimal]$case.R * (1-$fraction) + $rNew * $fraction
                    $pv += $nopatAtEnd * (1-$g/$fadingR) * (Discount-Factor $r ($end+$p))
                }
                $end += $convention.Fade
            }
            [decimal]$terminalCash = $nopatAtEnd * (1+$g) * (1-$g/$rNew)
            if ($convention.LastYearCash) { $terminalCash /= (1+$g) }
        } else {
            [decimal]$terminalCash = $case.Flow11
        }
        [decimal]$equity = $pv + $terminalCash / ($r-$g) * (Discount-Factor $r $end) + $assets - $openingClaims
        switch ($convention.Multiples) {
            'AtExit' { $equity = $pv + $brokerPE * [decimal]$case.NI11 * (Discount-Factor $r $end) + $assets }
            'AtP1' { $equity = $brokerPE * [decimal]$rows[0].CommonNI + $assets }
            'AtFY27' {
                [decimal]$proxyIncome = [decimal]$rows[0].CommonNI * [decimal]$case.FY27 / [decimal]$rows[0].Revenue
                $equity = $brokerPE * $proxyIncome + $assets
            }
        }
        $weighted += [decimal]$case.P * [math]::Max([decimal]0,$equity)/$shareCount
    }
    return $weighted
}
$start = Get-Repriced @{}
Check-Near $start ([decimal]$constants.WeightedAfter) 'Inherited weighted base'

$specifications = [ordered]@{
    Morningstar = @(
        @{Label='Unlever owner cash flows at unchanged numerical rate'; Change=@{Firm=$true}}
        @{Label='Perpetuity R equals the rate beginning immediately after P10'; Change=@{NewReturn=$rate}}
        @{Label='Insert ten-year post-P10 fade to the rate'; Change=@{Fade=$fadeLengths[0]}}
        @{Label='Extend post-P10 fade to fifteen years'; Change=@{Fade=$fadeLengths[1]}}
    )
    VertexUno = @(
        @{Label='Unlever owner cash flows and deduct opening financing claims'; Change=@{Firm=$true}}
        @{Label='Discount rate to 5%'; Change=@{Rate=$houseRate}}
        @{Label='Perpetuity growth to 1%'; Change=@{Growth=$houseGrowth}}
        @{Label='Perpetuity R to 30%'; Change=@{NewReturn=$houseTerminalR}}
        @{Label='Calendar 2035 horizon approximated by P9'; Change=@{End=$houseEnd}}
        @{Label='Use final explicit-year NOPAT in terminal numerator'; Change=@{LastYearCash=$true}}
        @{Label='Cash tax rate to 17%'; Change=@{Tax=$houseTax}}
        @{Label='Spread the same explicit net investment evenly'; Change=@{LevelInvestment=$true}}
        @{Label='Use cash and marketable securities at November marks'; Change=@{PublicAssets=$true}}
        @{Label='Diluted shares to 12.426 billion'; Change=@{Shares=$houseShares}}
    )
    CMBIGM = @(
        @{Label='27x P11 common earnings replaces Gordon terminal value'; Change=@{Multiples='AtExit'}}
        @{Label='Apply the P/E directly to P1 common earnings'; Change=@{Multiples='AtP1'}}
        @{Label='Anchor to calendar FY2027 common earnings proxy'; Change=@{Multiples='AtFY27'}}
        @{Label='Remove separate excess-asset addition'; Change=@{DropExcess=$true}}
    )
}
$results = foreach ($name in $specifications.Keys) {
    $config = @{}
    $prior = $start
    foreach ($step in $specifications[$name]) {
        foreach ($entry in $step.Change.GetEnumerator()) { $config[$entry.Key] = $entry.Value }
        $value = Get-Repriced $config
        [pscustomobject]@{Method=$name; Convention=$step.Label; Effect=$value-$prior; Total=$value}
        $prior = $value
    }
}
"Refuted weighted value: $start. Remaining preferred coupon PV: $couponValue."
$results | Format-Table -AutoSize
$results | Export-Csv -NoTypeInformation ./05-compare-bridge.csv


