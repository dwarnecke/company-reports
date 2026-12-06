$ErrorActionPreference = 'Stop'

# Diagnostic inputs only, USD millions except per-share values and ratios.
# MarketScreener, Projected Income Statement, Nov. 30 snapshot, annual and quarterly tables.
$street = @{
    Sales26 = [decimal]6410; Sales27 = [decimal]7337; Sales28 = [decimal]8368
    NI26 = [decimal]1337; NI27 = [decimal]1650; NI28 = [decimal]1988
    Q4Sales = [decimal]1715; Q4NI = [decimal]'348.3'
    EBT27 = [decimal]2245; EBT28 = [decimal]2740
}
# Published methods. The bridge reuses the corrected scenario forecasts.
$morningstarFade = 10 # Illustrative bridge to twenty years total; actual CDNS fade undisclosed.
$agenticRate = [decimal]'0.10'
$agenticGrowth = [decimal]'0.03'
$slateRate = [decimal]'0.095'
$slateShares = [decimal]'273.312'
$slateOperatingCashMargin = [decimal]'0.213'
$slateNewEquipment = [decimal]'0.10'
$slateNewWorkingCapital = [decimal]'-0.14'
$slateCash = [decimal]1500
$slateDebt = [decimal]2500
$slateGrowth = [decimal]'0.025'
$aardvarkMultiple = [decimal]'37.5'
$aardvarkShares = [decimal]'274.5'
$aardvarkTax = [decimal]'0.165'
$mchRate = [decimal]'0.09'
$mchExit = [decimal]30
$mchHorizon = 5

# Refute's independent schedules and rates. No stage input values are modified on disk.
. (Join-Path $PSScriptRoot '04-refute-independent-dcf.ps1') | Out-Null
Check-Close ([decimal]121 / (Discount ([decimal]'0.10') 2)) 100 'Known discount'
Check-Close ([decimal]25 * [decimal]'0.09' + [decimal]50 * [decimal]'0.91') ([decimal]'47.75') 'Known rebase'
$correctedBase = $weighted[4]
$caseById = @{}
foreach ($case in $outcomes) { $caseById[$case.ID] = $case }

$consensus = @(
    [pscustomobject]@{
        Period = 1
        Revenue = $lastQuarterFraction * $street.Q4Sales + (1 - $decemberFiscalShare) * $street.Sales27
        NetIncome = $lastQuarterFraction * $street.Q4NI + (1 - $decemberFiscalShare) * $street.NI27
    }
    [pscustomobject]@{
        Period = 2
        Revenue = $decemberFiscalShare * $street.Sales27 + (1 - $decemberFiscalShare) * $street.Sales28
        NetIncome = $decemberFiscalShare * $street.NI27 + (1 - $decemberFiscalShare) * $street.NI28
    }
)
$consensusRows = [System.Collections.Generic.List[object]]::new()
$gaps = [System.Collections.Generic.List[object]]::new()
$likely = ($final | Where-Object ID -eq A).Results
foreach ($row in $consensus) {
    $number = $row.Period
    $mostLikely = $likely.Rows[$number - 1]
    [decimal]$weightedSales = 0
    [decimal]$weightedNI = 0
    foreach ($entry in $final) {
        $scenarioYear = $entry.Results.Rows[$number - 1]
        $weightedSales += $entry.Results.Weight * $scenarioYear.Sales
        $weightedNI += $entry.Results.Weight * $scenarioYear.NI
    }
    foreach ($series in @(
        @{ Name='Consensus'; Sales=$row.Revenue; NI=$row.NetIncome }
        @{ Name='Probability-weighted model'; Sales=$weightedSales; NI=$weightedNI }
        @{ Name='A / Qualified Workflows'; Sales=$mostLikely.Sales; NI=$mostLikely.NI }
    )) {
        $consensusRows.Add([pscustomobject]@{
            Period = $number; Series = $series.Name; Revenue = $series.Sales
            NetIncome = $series.NI; EPS = $series.NI / $shares
        })
    }
    $niGap = $row.NetIncome - $mostLikely.NI
    $scale = ($row.Revenue - $mostLikely.Sales) * ($mostLikely.NI / $mostLikely.Sales)
    $residual = $niGap - $scale
    Check-Close ($scale + $residual) $niGap "Consensus gap $number"
    $gaps.Add([pscustomobject]@{
        Period = $number; Gap = $niGap; GapPct = $niGap / $mostLikely.NI; SalesGap = $row.Revenue - $mostLikely.Sales
        Basis = 'Not computable beyond zero share-denominator effect'; Scale = $scale; Unallocated = $residual
        ConsensusNetMargin = $row.NetIncome / $row.Revenue; ANetMargin = $mostLikely.NI / $mostLikely.Sales
    })
}

$decPretax = $q4Revenue * $lastQuarterFraction * $q4Margin -
    ($openingCoupon + ($facility - $facilityNote.Size) * $undrawnFee) / 12
$decNI = $decPretax * (1 - $q4TaxRate)
$decSBC = $q4Revenue * $lastQuarterFraction * $stubSBC
$decAmort = $amortFiscal[0] * $lastQuarterFraction
$decOpTaxAdjustment = $q4Revenue * $lastQuarterFraction * $q4Margin

function Get-BridgeValue($Settings) {
    [decimal]$portfolio = 0
    foreach ($entry in $final) {
        $result = $entry.Results
        $case = $caseById[$entry.ID]
        $tax = [decimal]$case.Tax / 100
        $refi = [decimal]$case.Refi / 100
        $rate = $Settings.Rate
        if ($Settings.BookWACC) { $rate = (1 - $leverage) * $r + $leverage * $refi * (1 - $tax) }
        $horizon = $Settings.Horizon
        $g = $result.Growth
        if ($null -ne $Settings.Growth) { $g = $Settings.Growth }
        $terminalReturn = $result.Return
        if ($Settings.ZeroExcessReturn) { $terminalReturn = $rate }
        $operating = $Settings.Claim -ne 'Equity'
        $assets = $Settings.CashBridge
        if ($operating) { $assets -= $Settings.DebtBridge }
        [decimal]$present = 0
        $priorSales = $fy26 * $Settings.SalesScale
        $lastFlow = [decimal]0
        for ($period = 1; $period -le $horizon; $period++) {
            $year = $result.Rows[$period - 1]
            $sales = $year.Sales * $Settings.SalesScale
            $flow = $year.OwnerCash
            if ($operating) {
                $operatingProfit = $year.NOPAT
                if ($period -eq 1) { $operatingProfit -= $decOpTaxAdjustment * ($q4TaxRate - $tax) }
                $flow = $operatingProfit - $year.NetInvestment
            }
            if ($Settings.Claim -eq 'Slate') {
                $flow = $sales * $slateOperatingCashMargin -
                    ($sales - $priorSales) * ($slateNewEquipment + $slateNewWorkingCapital)
            }
            $present += $flow / (Discount $rate $period)
            $lastFlow = $flow
            $priorSales = $sales
        }
        $last = $result.Rows[$horizon - 1]
        $fade = 0
        if ($Settings.Exit -gt 0) {
            $terminalAtHorizon = $Settings.Exit * $lastFlow
        } elseif ($Settings.Claim -eq 'Slate') {
            $terminalAtHorizon = $last.Sales * $Settings.SalesScale * (1 + $g) * $slateOperatingCashMargin / $rate
        } else {
            $nopat = $last.NOPAT
            if ($result.Return -gt $r) { $fade = $Settings.Fade }
            for ($step = 0; $step -lt $fade; $step++) {
                $nopat *= 1 + $g
                $returnAtStep = $result.Return - ($result.Return - $terminalReturn) * ([decimal]$step / $fade)
                $fadeCash = $nopat * (1 - $g / $returnAtStep)
                $present += $fadeCash / (Discount $rate ($horizon + 1 + $step))
            }
            $nopat *= 1 + $g
            $newInvestment = $nopat * $g / $terminalReturn
            $terminalFlow = $nopat - $newInvestment
            if (-not $operating) {
                $terminalFlow += $leverage * $newInvestment - $last.Debt * $refi * (1 - $tax)
            }
            $terminalAtHorizon = $terminalFlow / ($rate - $g)
        }
        $present += $terminalAtHorizon / (Discount $rate ($horizon + $fade))
        $value = [Math]::Max([decimal]0, ($present + $assets) / $Settings.Shares)
        $portfolio += $value * $result.Weight
    }
    $portfolio + $defaultValue * $defaultWeight
}

function New-BridgeSettings {
    @{
        Claim='Equity'; Rate=$r; Horizon=10; CashBridge=$excess; DebtBridge=$debtStart; Shares=$shares
        BookWACC=$false; ZeroExcessReturn=$false; Fade=0; Exit=[decimal]0; Growth=$null; SalesScale=[decimal]1
    }
}
function Run-Step([string]$Method, [string]$Convention, [decimal]$From, [decimal]$To) {
    [pscustomobject]@{ Method=$Method; Convention=$Convention; EndingValue=$To; Effect=$To-$From }
}
Check-Close (Get-BridgeValue (New-BridgeSettings)) $correctedBase 'Corrected DCF bridge origin'

$bridges = @(foreach ($method in 'Morningstar','Agentic','Slate','MCH') {
    $settings = New-BridgeSettings
    $prior = $correctedBase
    $settings.Claim = 'Enterprise'
    $next = Get-BridgeValue $settings
    Run-Step $method 'Operating FCFF and opening debt deduction' $prior $next
    $prior = $next
    switch ($method) {
        Morningstar {
            $settings.BookWACC = $true
            $next = Get-BridgeValue $settings
            Run-Step $method 'Model-implied book-weight WACC proxy' $prior $next
            $prior = $next
            $settings.ZeroExcessReturn = $true
            $next = Get-BridgeValue $settings
            Run-Step $method 'Terminal R equals WACC' $prior $next
            $prior = $next
            $settings.Fade = $morningstarFade
            $next = Get-BridgeValue $settings
            Run-Step $method 'Ten-year finite fade after P10' $prior $next
        }
        Agentic {
            $settings.Rate = $agenticRate
            $next = Get-BridgeValue $settings
            Run-Step $method '10 percent rate' $prior $next
            $prior = $next
            $settings.Growth = $agenticGrowth
            $next = Get-BridgeValue $settings
            Run-Step $method 'Uniform 3 percent terminal growth' $prior $next
        }
        Slate {
            $settings.Rate = $slateRate
            $next = Get-BridgeValue $settings
            Run-Step $method 'Displayed 9.5 percent blended rate' $prior $next
            $prior = $next
            $settings.ZeroExcessReturn = $true
            $next = Get-BridgeValue $settings
            Run-Step $method 'Terminal R equals discount rate' $prior $next
            $prior = $next
            $settings.Shares = $slateShares
            $next = Get-BridgeValue $settings
            Run-Step $method 'FY25 weighted diluted share proxy' $prior $next
            $prior = $next
            $settings.CashBridge = $slateCash
            $settings.DebtBridge = $slateDebt
            $next = Get-BridgeValue $settings
            Run-Step $method 'Displayed cash and debt bridge' $prior $next
            $prior = $next
            $settings.Claim = 'Slate'
            $next = Get-BridgeValue $settings
            Run-Step $method 'Historical cash margin and explicit growth capital' $prior $next
            $prior = $next
            $revenueFY25 = [decimal]($filings | Where-Object Line -eq Revenue).FY25 / 1000
            $settings.SalesScale = [Math]::Min($ttm.Revenue,$revenueFY25) / $fy26
            $next = Get-BridgeValue $settings
            Run-Step $method 'Lower of FY25 and TTM sale base, same scenario growth' $prior $next
            $prior = $next
            $settings.Growth = $slateGrowth
            $next = Get-BridgeValue $settings
            Run-Step $method 'Published 2.5 percent Year 11 growth input' $prior $next
        }
        MCH {
            $settings.Rate = $mchRate
            $next = Get-BridgeValue $settings
            Run-Step $method '9 percent WACC input' $prior $next
            $prior = $next
            $settings.Exit = $mchExit
            $next = Get-BridgeValue $settings
            Run-Step $method '30 times exit cash flow' $prior $next
            $prior = $next
            $settings.Horizon = $mchHorizon
            $next = Get-BridgeValue $settings
            Run-Step $method 'Five explicit years' $prior $next
        }
    }
})

function Get-MultipleCheck([bool]$Fiscal, [decimal]$Denominator, [bool]$AddSBC,
    [bool]$AddAcquiredAmort, [bool]$AdjustTax) {
    [decimal]$portfolio = 0
    foreach ($entry in $final) {
        $result = $entry.Results
        $year = $result.Rows[0]
        $tax = [decimal]$caseById[$entry.ID].Tax / 100
        $income = $year.NI
        $sbc = $year.SBC
        $amort = $year.LegacyAmort + $year.NewAmort
        $bookTax = $year.BookTax
        if ($Fiscal) {
            $fiscalWeight = 1 - $decemberFiscalShare
            $income = ($income - $decNI) / $fiscalWeight
            $sbc = ($sbc - $decSBC) / $fiscalWeight
            $amort = ($amort - $decAmort) / $fiscalWeight
            $bookTax = ($bookTax - $decPretax * $q4TaxRate) / $fiscalWeight
        }
        $addBacks = [decimal]0
        if ($AddSBC) { $addBacks += $sbc }
        if ($AddAcquiredAmort) { $addBacks += $amort }
        $income += $addBacks * (1 - $tax)
        if ($AdjustTax) { $income = ($income + $bookTax + $addBacks * $tax) * (1 - $aardvarkTax) }
        $portfolio += $result.Weight * $aardvarkMultiple * $income / $Denominator / (1 + $r)
    }
    $portfolio + $defaultValue * $defaultWeight
}
$multipleBridge = @(
    $prior = $correctedBase
    $next = Get-MultipleCheck $false $shares $false $false $false
    Run-Step 'Aardvark' 'One-year 37.5x payoff on normalized P1 EPS' $prior $next
    $prior = $next
    $next = Get-MultipleCheck $true $shares $false $false $false
    Run-Step 'Aardvark' 'Fiscal 2027 earnings timing' $prior $next
    $prior = $next
    $next = Get-MultipleCheck $true $aardvarkShares $false $false $false
    Run-Step 'Aardvark' '274.5m share-count convention' $prior $next
    $prior = $next
    $next = Get-MultipleCheck $true $aardvarkShares $true $false $false
    Run-Step 'Aardvark' 'Add SBC back after tax' $prior $next
    $prior = $next
    $next = Get-MultipleCheck $true $aardvarkShares $true $true $false
    Run-Step 'Aardvark' 'Add purchased amortization back after tax' $prior $next
    $prior = $next
    $next = Get-MultipleCheck $true $aardvarkShares $true $true $true
    Run-Step 'Aardvark' 'Use disclosed non-GAAP tax convention' $prior $next
)

'Known checks passed. Values and bridge effects are displayed after decimal arithmetic.'
$consensusRows | Format-Table Period,Series,@{N='Revenue';E={'{0:F3}' -f $_.Revenue}},@{N='NI';E={'{0:F3}' -f $_.NetIncome}},@{N='EPS';E={'{0:F4}' -f $_.EPS}} | Out-String -Width 130
$gaps | Format-List | Out-String -Width 130
'Consensus December revenue {0:F3}, net income {1:F3}; normalized model December NI {2:F3}.' -f ($street.Q4Sales/3),($street.Q4NI/3),$decNI
'Consensus implied FY27 and FY28 book tax rates {0:P2} and {1:P2}.' -f (1-$street.NI27/$street.EBT27),(1-$street.NI28/$street.EBT28)
'September principal-to-cash net debt {0:F3}; carrying-to-cash net debt {1:F3}.' -f ($debtStart-$balance.Cash),($balance.CarryingDebt-$balance.Cash)
'TTM capex ratio {0:P2}; CFO less capex {1:F3}.' -f ($ttm.CapitalExpenditure/$ttm.Revenue),($ttm.OperatingCashFlow-$ttm.CapitalExpenditure)
'Corrected earnings and cash by case'
foreach ($entry in $final) {
    $one = $entry.Results.Rows[0]
    $two = $entry.Results.Rows[1]
    '{0}, P1 NI {1:F3}, P2 NI {2:F3}, P1 cash tax {3:F3}, P2 cash tax {4:F3}' -f $entry.ID,$one.NI,$two.NI,$one.CashTax,$two.CashTax
}
@($bridges + $multipleBridge) | Format-Table Method,Convention,@{N='EndingValue';E={'{0:F4}' -f $_.EndingValue}},@{N='Effect';E={'{0:+0.0000;-0.0000;0.0000}' -f $_.Effect}} | Out-String -Width 160
'Morningstar diagnostic WACC rates from existing rates and L'
foreach ($case in $outcomes | Where-Object ID -ne E) {
    $proxy = (1 - $leverage) * $r + $leverage * ([decimal]$case.Refi / 100) * (1 - [decimal]$case.Tax / 100)
    '{0}: {1:P4}' -f $case.ID,$proxy
}

