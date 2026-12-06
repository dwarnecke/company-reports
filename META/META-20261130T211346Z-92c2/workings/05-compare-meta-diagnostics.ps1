Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Consensus display only. USD billions and raw USD EPS. MarketScreener financials, November 30, 2026.
$q4Street = @{Revenue=[decimal]75.180; NetIncome=[decimal]21.637}
$street2026 = @{Revenue=[decimal]256.910; NetIncome=[decimal]74.880; EPS=[decimal]29.01}
$reported9M26 = @{Revenue=[decimal]181.712; NetIncome=[decimal]52.481}
$reported2025 = @{CFO=[decimal]115.800; PPE=[decimal]69.691; LeasePrincipal=[decimal]2.524}
$street2027 = @{Revenue=[decimal]313.285; NetIncome=[decimal]88.151; EPS=[decimal]33.79}
$street2028 = @{Revenue=[decimal]374.415; NetIncome=[decimal]102.883; EPS=[decimal]39.57}
$dec26RevenueShare = [decimal]0.38
$dec26EarningsShare = [decimal]1 / 3

# Bridge conventions. All value calculations keep the run's probabilities and operating drivers.
$vertexDiscount = [decimal]0.05
$vertexShareCount = [decimal]2.568
$vertexLastPeriod = 9
$vertexTax = [decimal]0.17
$vertexGrowth = [decimal]0.01
$vertexCentralReturn = [decimal]0.20
$proxyStatutoryTax = [decimal]0.21
$preferredDividendYield = [decimal]0.065
$morningstarIllustrativeFade = @{A=10; B=10; C=5; D=1; E=5}
$fpiDCFWeight = [decimal]0.50
$refuteInputs = Join-Path $PSScriptRoot '04-refute-meta-dcf.ps1'
$refuteStep = 5

$check = [decimal]1
foreach ($year in 1..2) { $check *= [decimal]1.10 }
if ([decimal]::Round(100/$check,4) -ne [decimal]82.6446) { throw 'Known decimal calculation failed.' }

. $refuteInputs | Out-Null
$cases = @{}
foreach ($caseId in $weights.Keys) { $cases[$caseId] = Get-Value $caseId $r $refuteStep }
$nativeTotal = [decimal]0
foreach ($caseId in $weights.Keys) { $nativeTotal += [decimal]$weights[$caseId]*$cases[$caseId].Value }

# Rebase from the fiscal years to the run's November period-ends and divide net income by fixed diluted shares.
$street = @(
    [pscustomobject]@{
        Revenue=($q4Street.Revenue*$dec26RevenueShare+$street2027.Revenue*(1-$decFraction))
        NetIncome=($q4Street.NetIncome*$dec26EarningsShare+$street2027.NetIncome*(1-$decFraction))
    }
    [pscustomobject]@{
        Revenue=($street2027.Revenue*$decFraction+$street2028.Revenue*(1-$decFraction))
        NetIncome=($street2027.NetIncome*$decFraction+$street2028.NetIncome*(1-$decFraction))
    }
)
$operatingWeight = 1-[decimal]$weights.F
'CONSENSUS (USD billions; EPS USD/share)'
foreach ($i in 0..1) {
    $a = $cases.A.Rows[$i]
    $weightedRevenue = $weightedIncome = [decimal]0
    foreach ($caseId in @('A','B','C','D','E')) {
        $row = $cases[$caseId].Rows[$i]
        $weightedRevenue += [decimal]$weights[$caseId]*$row.Revenue
        $weightedIncome += [decimal]$weights[$caseId]*$row.NI
    }
    $outside = $street[$i]
    $gap = $outside.NetIncome-$a.NI
    $scale = ($outside.Revenue-$a.Revenue)*$a.NI/$a.Revenue
    $basisAndMargin = $gap-$scale
    Assert-Close ($scale+$basisAndMargin) $gap 'Earnings diagnostic reconciliation'
    'P{0} consensus {1:F6}/{2:F6}/{3:F6}; A {4:F6}/{5:F6}/{6:F6}' -f ($i+1),
        $outside.Revenue,$outside.NetIncome,($outside.NetIncome/$valuationShares),
        $a.Revenue,$a.NI,($a.NI/$valuationShares)
    'P{0} A-E contribution {1:F6}/{2:F6}/{3:F6}; A-E conditional {4:F6}/{5:F6}/{6:F6}' -f ($i+1),
        $weightedRevenue,$weightedIncome,($weightedIncome/$valuationShares),($weightedRevenue/$operatingWeight),
        ($weightedIncome/$operatingWeight),($weightedIncome/$valuationShares/$operatingWeight)
    'P{0} consensus minus A: gap {1:F6}; scale {2:F6}; combined basis and margin {3:F6}' -f ($i+1),$gap,$scale,$basisAndMargin
}
'Annual apparent consensus shares FY27 {0:F6}, FY28 {1:F6} (ratios of separate means)' -f
    ($street2027.NetIncome/$street2027.EPS),($street2028.NetIncome/$street2028.EPS)
'Annual forecast less reported nine months implies Q4: revenue {0:F3}, net income {1:F3}' -f
    ($street2026.Revenue-$reported9M26.Revenue),($street2026.NetIncome-$reported9M26.NetIncome)
'FY25 fiscal cash before/after finance lease principal: {0:F3}/{1:F3}' -f
    ($reported2025.CFO-$reported2025.PPE),($reported2025.CFO-$reported2025.PPE-$reported2025.LeasePrincipal)
$cap2027 = ($cases.A.Rows[0].Capex-$dec26.Capex)/(1-$decFraction)
$cap2028 = ($cases.A.Rows[1].Capex-$cap2027*$decFraction)/(1-$decFraction)
'A fiscal economic capex FY27 {0:F6}, FY28 {1:F6}' -f $cap2027,$cap2028

$bridgeExcess = Get-Excess $refuteStep
$proxyCommonEquity = $nativeTotal*$valuationShares
$proxyDebtRate = $openingCoupon/$openingDebt
$waccProxy = ($proxyCommonEquity*$r+$openingDebt*$proxyDebtRate*(1-$proxyStatutoryTax)+
    $bridgeExcess.Preferred*$preferredDividendYield)/($proxyCommonEquity+$openingDebt+$bridgeExcess.Preferred)
'WACC proxy {0:P6}; common equity proxy {1:F6}; debt cost {2:P6}' -f $waccProxy,$proxyCommonEquity,$proxyDebtRate

# A changed convention affects this reconstruction only. External estimates never enter this function.
function Get-BridgeValue([hashtable]$config) {
    $total = [decimal]0
    $forwardUnits = $baseForwardUnits+$addedForwardUnits
    $forwardPV = ($forwardUnits*$forwardPrice-$forwardExpense)/(Get-Factor $config.ClaimRate 1)
    if ($config.NoForward) { $forwardUnits = $forwardPV = [decimal]0 }
    $excessContribution = $bridgeExcess.Net
    if ($config.SeptemberNetDebt) { $excessContribution = [decimal]$sepAssets.CashAndSecurities }
    $legacyPV = [decimal]0
    foreach ($i in 0..9) { $legacyPV += [decimal]$legalCash[$i]/(Get-Factor $config.ClaimRate ($i+1)) }
    if ($config.BookLegal) { $legacyPV = [decimal]$sepClaims.LegalCurrent+[decimal]$sepClaims.LegalLong }
    foreach ($caseId in @('A','B','C','D','E')) {
        $case = $cases[$caseId]
        $npv = [decimal]0
        $debtAdjustment = [decimal]0
        $capitalGapAverage = [decimal]0
        if ($config.SmoothBuild) {
            foreach ($i in 0..($config.Horizon-1)) {
                $capitalGapAverage += $case.Rows[$i].Capex-$case.Rows[$i].DA
            }
            $capitalGapAverage /= $config.Horizon
        }
        foreach ($i in 0..($config.Horizon-1)) {
            $row = $case.Rows[$i]
            $forecast = $periods[$caseId][$i]
            $cashFlow = $row.OwnerCF
            if ($config.Firm) {
                $decEbit = $forecast.DecEBIT
                $nopat = $decEbit*(1-$forecast.DecTax)+($row.EBIT-$decEbit)*(1-$forecast.JanNovTax)
                if ($null -ne $config.Tax) { $nopat = $row.EBIT*(1-$config.Tax) }
                $cashFlow = $nopat-$row.NetInvest
                if ($config.SmoothBuild) { $cashFlow += $row.Capex-$row.DA-$capitalGapAverage }
            }
            $npv += $cashFlow/(Get-Factor $config.OperatingRate ($i+1))
        }
        if ($config.Firm) { $debtAdjustment = $openingDebt }
        if ($config.SeptemberNetDebt) { $debtAdjustment = [decimal]$sepClaims.DebtDue+[decimal]$sepClaims.LongDebt }
        $endpoint = $case.Rows[$config.Horizon-1]
        $terminalTax = $periods[$caseId][$config.Horizon-1].JanNovTax
        if ($null -ne $config.Tax) { $terminalTax = $config.Tax }
        $growth = $case.G
        if ($null -ne $config.Growth) { $growth = $config.Growth }
        $ron = $case.R
        if ($config.CentralReturn -and $caseId -eq 'A') { $ron = $vertexCentralReturn }
        $terminalReturn = $ron
        if ($config.EndAtWacc) { $terminalReturn = $config.OperatingRate }
        $terminalYear = $config.Horizon
        $nopatLast = $endpoint.EBIT*(1-$terminalTax)
        if ($config.Fade) {
            $length = $morningstarIllustrativeFade[$caseId]
            for ($y = 1; $y -le $length; $y++) {
                $fadeReturn = $ron+($terminalReturn-$ron)*([decimal]$y/$length)
                $nopatLast *= 1+$growth
                $terminalYear++
                $npv += ($nopatLast*(1-$growth/$fadeReturn))/(Get-Factor $config.OperatingRate $terminalYear)
            }
        }
        $nopatNext = $nopatLast*(1+$growth)
        if ($config.EndPeriodNumerator) { $nopatNext = $nopatLast }
        $netInvestNext = $nopatNext*$growth/$terminalReturn
        $cashNext = $nopatNext-$netInvestNext
        if (!$config.Firm) {
            $couponNext = Get-Coupon ($config.Horizon+1) ([decimal]$terms[$caseId][2]) ($endpoint.Debt-$openingDebt)
            $cashNext += $leverage*$netInvestNext-$couponNext*(1-$terminalTax)
        }
        $pvTerminal = $cashNext/($config.OperatingRate-$growth)/(Get-Factor $config.OperatingRate $terminalYear)
        $raw = ($npv+$pvTerminal+$excessContribution-$legacyPV-$debtAdjustment+$forwardPV)/($config.Units+$forwardUnits)
        $total += [decimal]$weights[$caseId]*[math]::Max([decimal]0,$raw)
    }
    $total += [decimal]$weights.F*(Get-Value 'F' $config.ClaimRate $refuteStep).Value
    $total
}

$settings = @{
    OperatingRate=$r; ClaimRate=$r; Units=$valuationShares; Horizon=10; Firm=$false; Tax=$null
    Growth=$null; CentralReturn=$false; SmoothBuild=$false; Fade=$false; EndAtWacc=$false
    NoForward=$false; SeptemberNetDebt=$false; BookLegal=$false; EndPeriodNumerator=$false
}
Assert-Close (Get-BridgeValue $settings) $nativeTotal 'Bridge opening convention'

function Write-BridgeStep([string]$method, [string]$label, [decimal]$previous, [decimal]$updated) {
    'BRIDGE {0} | {1} | step {2:F6} | running {3:F6}' -f $method,$label,($updated-$previous),$updated
}
$morning = $settings.Clone()
$morning.Firm = $true
$step1 = Get-BridgeValue $morning
Write-BridgeStep 'Morningstar' 'Unlevered firm cash flow and opening debt deduction' $nativeTotal $step1
$morning.OperatingRate = $waccProxy
$step2 = Get-BridgeValue $morning
Write-BridgeStep 'Morningstar' 'Proxy WACC for operating cash flows' $step1 $step2
$morning.EndAtWacc = $true
$step3 = Get-BridgeValue $morning
Write-BridgeStep 'Morningstar' 'Terminal return equal to WACC' $step2 $step3
$morning.Fade = $true
$step4 = Get-BridgeValue $morning
Write-BridgeStep 'Morningstar' 'Illustrative finite fade of new-capital returns' $step3 $step4

$vertex = $settings.Clone()
$vertex.OperatingRate = $vertexDiscount
$vertex.ClaimRate = $vertexDiscount
$step1 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' '5 percent house discount' $nativeTotal $step1
$vertex.Units = $vertexShareCount
$step2 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' '2.568 billion historic diluted shares' $step1 $step2
$vertex.Firm = $true
$step3 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' 'Operating cash flow before financing' $step2 $step3
$vertex.Horizon = $vertexLastPeriod
$step4 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' 'November 2035 endpoint as December 2035 proxy' $step3 $step4
$vertex.Tax = $vertexTax
$step5 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' '17 percent tax on operating profit' $step4 $step5
$vertex.Growth = $vertexGrowth
$step6 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' '1 percent terminal growth' $step5 $step6
$vertex.CentralReturn = $true
$step7 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' '20 percent return in central case A only' $step6 $step7
$vertex.SmoothBuild = $true
$step8 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' 'Even timing of model net PP&E addition' $step7 $step8

$vertex.EndPeriodNumerator = $true
$step9 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' 'Capitalize the endpoint cash basis at 25 times' $step8 $step9
$vertex.SeptemberNetDebt = $true
$step10 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' 'September cash and note debt bridge' $step9 $step10
$vertex.BookLegal = $true
$step11 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' 'Book legal accrual instead of timed legacy claims' $step10 $step11
$vertex.NoForward = $true
$step12 = Get-BridgeValue $vertex
Write-BridgeStep 'VertexUno' 'Exclude the forward settlement' $step11 $step12
$fpi = $settings.Clone()
$fpi.Firm = $true
$step1 = Get-BridgeValue $fpi
Write-BridgeStep 'FPI DCF leg' 'Unlevered cash flow as a WACC-consistent proxy' $nativeTotal $step1
$fpi.OperatingRate = $waccProxy
$step2 = Get-BridgeValue $fpi
Write-BridgeStep 'FPI DCF leg' 'Proxy WACC for operating cash flows' $step1 $step2
'FPI diagnostic DCF contribution at published weight: {0:F6}; blended value not computable' -f ($fpiDCFWeight*$step2)




