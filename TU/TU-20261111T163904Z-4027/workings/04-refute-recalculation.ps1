# TELUS Corporation (TU) refute-stage independent recalculation
# All monetary amounts are CAD millions unless stated otherwise.
# Ratios are decimals. Filing inputs and model assumptions are stated first.

$ErrorActionPreference = 'Stop'

# PowerShell defines `rd` as an alias for Remove-Item; clear it in this script
# scope so the decimal parser below is unambiguous.
Remove-Item Alias:RD -ErrorAction SilentlyContinue
Remove-Item Alias:RP -Force -ErrorAction SilentlyContinue

function RDec([string]$value) { [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
Set-Alias -Name RD -Value RDec -Force
function RF([decimal]$value, [int]$decimals = 3) { $value.ToString("N$decimals", [Globalization.CultureInfo]::InvariantCulture) }
function RPercent([decimal]$value, [int]$decimals = 3) { ($value * (RD '100')).ToString("N$decimals", [Globalization.CultureInfo]::InvariantCulture) + '%' }
Set-Alias -Name RP -Value RPercent -Force
function RAssert([string]$name, [decimal]$actual, [decimal]$expected, [decimal]$tolerance) {
    [decimal]$difference = $actual - $expected
    if ($difference -lt 0) { $difference = -$difference }
    if ($difference -gt $tolerance) { throw "$name failed: actual=$actual expected=$expected difference=$difference" }
}

# Required arithmetic sanity check.
$known = (RD '2') + (RD '3')
RAssert 'Known 2 + 3 test' $known (RD '5') (RD '0')

# Rate, valuation, share and balance-sheet inputs.
$treasury10y = RD '0.0498'       # Treasury Daily Par Yield Curve, 2026-11-10
$impliedERP = RD '0.0441'        # Damodaran TTM adjusted-payout ERP, 2026-11-01
$refuteRate = $treasury10y + $impliedERP
$valuationDate = [datetime]'2026-11-11'
$shares = RD '1618'
$excessAssets = RD '458'
$grossDebtSep30 = RD '31360'
$commonEquitySep30 = RD '13443'
$nciEquitySep30 = RD '808'
$investedCapitalSep30 = $grossDebtSep30 + $commonEquitySep30 + $nciEquitySep30 - $excessAssets
$leverageShare = $grossDebtSep30 / $investedCapitalSep30

# Latest filed TTM inputs: FY2025 + 9M2026 - 9M2025.
$baselineInputs = [ordered]@{
    Revenue = @((RD '20346'), (RD '14929'), (RD '15116'))
    CommonNI = @((RD '1113'), (RD '-2371'), (RD '821'))
    DA = @((RD '4059'), (RD '3010'), (RD '3007'))
    Capex = @((RD '2566'), (RD '2030'), (RD '1917'))
    WCInvestment = @((RD '105'), (RD '-507'), (RD '-68'))
    SBC = @((RD '176'), (RD '138'), (RD '144'))
    NetBorrowing = @((RD '1155'), (RD '-1380'), (RD '-423'))
    OtherReinvestment = @((RD '525'), (RD '531'), (RD '469'))
}
$ttm = [ordered]@{}
foreach ($key in $baselineInputs.Keys) {
    $v = $baselineInputs[$key]
    $ttm[$key] = $v[0] + $v[1] - $v[2]
}
$ttmOwnerCash = $ttm.CommonNI + $ttm.DA - $ttm.Capex - $ttm.WCInvestment - $ttm.OtherReinvestment + $ttm.NetBorrowing

# Load the stated outcome driver arrays read-only, then independently rebuild
# every schedule below. No value or schedule row from the model is reused in
# the independent calculations.
$modelStageOutput = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')
$modeledResults = $results
$driverScenarios = $scenarios

function Get-RefuteIndex([int]$period, [bool]$holdPreFade) {
    if ($holdPreFade -and $period -ge 8) { return 6 }
    return $period - 1
}

function Get-OpeningState([decimal]$stubDays) {
    [decimal]$days = RD '365'
    [decimal]$annualCapex = RD '2804'
    [decimal]$annualDA = RD '3988'
    [decimal]$annualWC = RD '-334'
    [decimal]$annualOther = RD '587'
    [decimal]$netInvestment = ($annualCapex - $annualDA + $annualWC + $annualOther) * $stubDays / $days
    [decimal]$netBorrowing = $leverageShare * $netInvestment
    [decimal]$productiveSep30 = (RD '18115') + (RD '19799')
    [decimal]$otherSep30 = RD '8097'
    [decimal]$nwcSep30 = $investedCapitalSep30 - $productiveSep30 - $otherSep30
    [pscustomobject]@{
        StubDays = $stubDays
        NetInvestment = $netInvestment
        NetBorrowing = $netBorrowing
        InvestedCapital = $investedCapitalSep30 + $netInvestment
        GrossDebt = $grossDebtSep30 + $netBorrowing
        TestNetDebt = (RD '25981') + $netBorrowing
        Productive = $productiveSep30 + (($annualCapex - $annualDA) * $stubDays / $days)
        NWC = $nwcSep30 + ($annualWC * $stubDays / $days)
        OtherCapital = $otherSep30 + ($annualOther * $stubDays / $days)
    }
}

function Invoke-IndependentScenario {
    param(
        [pscustomobject]$Scenario,
        [decimal]$StubDays,
        [bool]$CorrectTerminal,
        [bool]$HoldPreFade = $false
    )

    $opening = Get-OpeningState $StubDays
    RAssert 'Opening balance sheet' ($opening.Productive + $opening.NWC + $opening.OtherCapital) $opening.InvestedCapital (RD '0.0000001')

    [decimal]$mobile = RD '9184'
    [decimal]$fixed = RD '6232'
    [decimal]$health = RD '2116'
    [decimal]$digital = RD '2548'
    [decimal]$debt = $opening.GrossDebt
    [decimal]$testNetDebt = $opening.TestNetDebt
    [decimal]$productive = $opening.Productive
    [decimal]$nwc = $opening.NWC
    [decimal]$otherCapital = $opening.OtherCapital
    [decimal]$factor = RD '1'
    [decimal]$pvExplicit = RD '0'
    [decimal]$aiCumulative = RD '0'
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        $idx = Get-RefuteIndex $period $HoldPreFade
        $endDate = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
        $triggered = ($Scenario.TriggerPeriod -gt 0 -and $period -ge $Scenario.TriggerPeriod)
        $factor = $factor * ((RD '1') + $refuteRate)

        if ($triggered) {
            $rows += [pscustomobject]@{Period=$period;EndDate=$endDate;Revenue=(RD '0');AdjEBITDA=(RD '0');Restructuring=(RD '0');DA=(RD '0');EBIT=(RD '0');Interest=(RD '0');Tax=(RD '0');NCI=(RD '0');NetIncome=(RD '0');Capex=(RD '0');WC=(RD '0');Other=(RD '0');RegularNetInvestment=(RD '0');NetBorrowing=(RD '0');OwnerCash=(RD '0');Productive=(RD '0');NWC=(RD '0');OtherCapital=(RD '0');InvestedCapital=(RD '0');Debt=$debt;TestNetDebt=$testNetDebt;Leverage=(RD '99');TTechReal=(RD '0');Savings=(RD '0');AICumulative=$aiCumulative;Disposal=(RD '0');Control=(RD '1');HealthGrowth=(RD '0');DigitalGrowth=(RD '0');FinancingBreak=(RD '1');PV=(RD '0')}
            continue
        }

        [decimal]$mobileGrowth = ((RD '1') + $Scenario.MobileVolume[$idx]) * ((RD '1') + $Scenario.MobilePrice[$idx]) - (RD '1')
        [decimal]$fixedGrowth = ((RD '1') + $Scenario.FixedVolume[$idx]) * ((RD '1') + $Scenario.FixedPrice[$idx]) - (RD '1')
        [decimal]$healthGrowth = ((RD '1') + $Scenario.HealthVolume[$idx]) * ((RD '1') + $Scenario.HealthPrice[$idx]) - (RD '1')
        [decimal]$digitalGrowth = ((RD '1') + $Scenario.DigitalVolume[$idx]) * ((RD '1') + $Scenario.DigitalPrice[$idx]) - (RD '1')
        $mobile = $mobile * ((RD '1') + $mobileGrowth)
        $fixed = $fixed * ((RD '1') + $fixedGrowth)
        $health = $health * ((RD '1') + $healthGrowth)
        $digital = $digital * ((RD '1') + $digitalGrowth)
        if ($Scenario.SalePeriod -gt 0 -and $period -eq ($Scenario.SalePeriod + 1)) {
            $health = $health * $Scenario.HealthRetained
            $digital = $digital * $Scenario.DigitalRetained
        }

        [decimal]$ttech = $mobile + $fixed
        [decimal]$revenue = $ttech + $health + $digital
        [decimal]$adjEBITDA = ($ttech * $Scenario.TTechMargin[$idx]) + ($health * $Scenario.HealthMargin[$idx]) + ($digital * $Scenario.DigitalMargin[$idx]) - $Scenario.CorporateCost[$idx]
        [decimal]$restructuring = $revenue * $Scenario.RestructuringRate[$idx]
        [decimal]$da = $revenue * $Scenario.DARate[$idx]
        [decimal]$ebit = $adjEBITDA - $restructuring - $da
        [decimal]$interest = $debt * $Scenario.DebtRate[$idx]
        [decimal]$preTax = $ebit - $interest
        [decimal]$tax = if ($Scenario.Id -eq 'O5' -and $preTax -lt 0) { RD '0' } else { $preTax * (RD '0.25') }
        [decimal]$nci = $revenue * (RD '0.001')
        [decimal]$netIncome = $preTax - $tax - $nci
        [decimal]$capex = $revenue * $Scenario.CapexRate[$idx]
        [decimal]$wc = $revenue * $Scenario.WCRate[$idx]
        [decimal]$other = $revenue * $Scenario.OtherRate[$idx]
        [decimal]$regularNetInvestment = $capex - $da + $wc + $other
        [decimal]$regularNetBorrowing = $leverageShare * $regularNetInvestment
        [decimal]$sale = if ($Scenario.SalePeriod -eq $period) { $Scenario.SaleProceeds } else { RD '0' }
        [decimal]$netBorrowing = $regularNetBorrowing - $sale
        [decimal]$reportedOther = $other - $sale
        [decimal]$ownerCash = $netIncome + $da - $capex - $wc - $reportedOther + $netBorrowing

        $productive = $productive + $capex - $da
        $nwc = $nwc + $wc
        $otherCapital = $otherCapital + $other - $sale
        [decimal]$investedCapital = $productive + $nwc + $otherCapital
        $debt = $debt + $netBorrowing
        $testNetDebt = $testNetDebt + $netBorrowing
        [decimal]$inflationFactor = RD '1'
        1..$period | ForEach-Object { $inflationFactor = $inflationFactor * (RD '1.02') }
        [decimal]$ttechReal = (($ttech * $Scenario.TTechMargin[$idx]) - ((RD '0.90') * $capex)) / $inflationFactor
        [decimal]$leverage = if ($adjEBITDA -gt 0) { $testNetDebt / $adjEBITDA } else { RD '99' }
        $aiCumulative += $Scenario.AIRevenue[$idx]
        [decimal]$rowPV = $ownerCash / $factor
        $pvExplicit += $rowPV

        $rows += [pscustomobject]@{Period=$period;EndDate=$endDate;Revenue=$revenue;AdjEBITDA=$adjEBITDA;Restructuring=$restructuring;DA=$da;EBIT=$ebit;Interest=$interest;Tax=$tax;NCI=$nci;NetIncome=$netIncome;Capex=$capex;WC=$wc;Other=$reportedOther;RegularNetInvestment=$regularNetInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;Productive=$productive;NWC=$nwc;OtherCapital=$otherCapital;InvestedCapital=$investedCapital;Debt=$debt;TestNetDebt=$testNetDebt;Leverage=$leverage;TTechReal=$ttechReal;Savings=$Scenario.Savings[$idx];AICumulative=$aiCumulative;Disposal=$Scenario.DisposalShare[$idx];Control=$Scenario.Control[$idx];HealthGrowth=$healthGrowth;DigitalGrowth=$digitalGrowth;FinancingBreak=(RD '0');PV=$rowPV}
    }

    [decimal]$terminalOwnerCash = RD '0'
    [decimal]$terminalValue = RD '0'
    [decimal]$requiredTerminalInvestment = RD '0'
    [decimal]$ratioTerminalInvestment = RD '0'
    [decimal]$missingTerminalInvestment = RD '0'
    if ($Scenario.TriggerPeriod -eq 0) {
        $last = $rows[-1]
        [decimal]$growthScale = (RD '1') + $Scenario.TerminalGrowth
        $ratioTerminalInvestment = $last.RegularNetInvestment * $growthScale
        if ($CorrectTerminal) {
            # A steady terminal capital intensity requires invested capital to
            # grow at g. Supply the shortfall as other reinvestment and finance
            # it at the policy leverage share.
            $requiredTerminalInvestment = $Scenario.TerminalGrowth * $last.InvestedCapital
            $missingTerminalInvestment = $requiredTerminalInvestment - $ratioTerminalInvestment
            [decimal]$ebit11 = $last.EBIT * $growthScale
            [decimal]$interest11 = $last.Debt * $Scenario.DebtRate[9]
            [decimal]$preTax11 = $ebit11 - $interest11
            [decimal]$tax11 = $preTax11 * (RD '0.25')
            [decimal]$netIncome11 = $preTax11 - $tax11 - ($last.NCI * $growthScale)
            [decimal]$da11 = $last.DA * $growthScale
            [decimal]$capex11 = $last.Capex * $growthScale
            [decimal]$wc11 = $last.WC * $growthScale
            [decimal]$other11 = ($last.Other * $growthScale) + $missingTerminalInvestment
            [decimal]$netBorrowing11 = $leverageShare * $requiredTerminalInvestment
            $terminalOwnerCash = $netIncome11 + $da11 - $capex11 - $wc11 - $other11 + $netBorrowing11
        } else {
            $requiredTerminalInvestment = $ratioTerminalInvestment
            $terminalOwnerCash = $last.OwnerCash * $growthScale
        }
        $terminalValue = $terminalOwnerCash / ($refuteRate - $Scenario.TerminalGrowth)
    }
    [decimal]$terminalPV = $terminalValue / $factor
    [decimal]$unfloored = $pvExplicit + $terminalPV + $excessAssets
    [decimal]$equity = if ($unfloored -lt 0) { RD '0' } else { $unfloored }
    [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; Opening=$opening; PVExplicit=$pvExplicit
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; TerminalPV=$terminalPV
        RequiredTerminalInvestment=$requiredTerminalInvestment; RatioTerminalInvestment=$ratioTerminalInvestment
        MissingTerminalInvestment=$missingTerminalInvestment; EquityUnfloored=$unfloored
        PerShare=($equity/$shares)
    }
}

$reproduced = [ordered]@{}
$corrected = [ordered]@{}
$preFade = [ordered]@{}
$stubOnly = [ordered]@{}
$terminalOnly = [ordered]@{}
foreach ($scenario in $driverScenarios) {
    $reproduced[$scenario.Id] = Invoke-IndependentScenario $scenario (RD '42') $false
    $stubOnly[$scenario.Id] = Invoke-IndependentScenario $scenario (RD '41') $false
    $terminalOnly[$scenario.Id] = Invoke-IndependentScenario $scenario (RD '42') $true
    $corrected[$scenario.Id] = Invoke-IndependentScenario $scenario (RD '41') $true
    $preFade[$scenario.Id] = Invoke-IndependentScenario $scenario (RD '42') $false $true
    RAssert "$($scenario.Id) independent reproduction" $reproduced[$scenario.Id].PerShare $modeledResults[$scenario.Id].Main.PerShare (RD '0.0000001')
}

# Probability, valuation, balance-sheet, and partition checks.
[decimal]$probabilityTotal = RD '0'
[decimal]$modeledWeighted = RD '0'
[decimal]$correctedWeighted = RD '0'
[decimal]$stubOnlyWeighted = RD '0'
[decimal]$terminalOnlyWeighted = RD '0'
foreach ($scenario in $driverScenarios) {
    $probabilityTotal += $scenario.Probability
    $modeledWeighted += $scenario.Probability * $modeledResults[$scenario.Id].Main.PerShare
    $stubOnlyWeighted += $scenario.Probability * $stubOnly[$scenario.Id].PerShare
    $terminalOnlyWeighted += $scenario.Probability * $terminalOnly[$scenario.Id].PerShare
    $correctedWeighted += $scenario.Probability * $corrected[$scenario.Id].PerShare
    [decimal]$maxBalanceResidual = RD '0'
    foreach ($row in $corrected[$scenario.Id].Rows) {
        if ($row.FinancingBreak -eq 1) { continue }
        [decimal]$residual = $row.Productive + $row.NWC + $row.OtherCapital - $row.InvestedCapital
        if ($residual -lt 0) { $residual = -$residual }
        if ($residual -gt $maxBalanceResidual) { $maxBalanceResidual = $residual }
    }
    RAssert "$($scenario.Id) operating balance sheet" $maxBalanceResidual (RD '0') (RD '0.0000001')
}
RAssert 'Probability total' $probabilityTotal (RD '1') (RD '0.000000001')

$o1 = $corrected.O1.Rows
if (-not ($o1[3].Savings -ge (RD '675') -and $o1[3].Leverage -le (RD '3') -and $o1[3].AICumulative -ge (RD '500') -and $o1[2].HealthGrowth -ge 0 -and $o1[3].HealthGrowth -ge 0 -and $o1[2].DigitalGrowth -ge 0 -and $o1[3].DigitalGrowth -ge 0 -and $o1[3].Control -eq 1)) { throw 'O1 partition check failed' }
if ($corrected.O2.Rows[2].Disposal -lt (RD '0.50')) { throw 'O2 partition check failed' }
if (-not ($corrected.O4.Rows[4].TTechReal -le (RD '3697.5') -and $corrected.O4.Rows[5].TTechReal -le (RD '3697.5'))) { throw 'O4 partition check failed' }
if ($corrected.O5.Rows[2].FinancingBreak -ne 1) { throw 'O5 partition check failed' }

# Terminal return diagnostics after the explicit P11 correction.
$terminalDiagnostics = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4')) {
    $x = $corrected[$id]
    $p10 = $x.Rows[9]
    [decimal]$nopat10 = $p10.EBIT * (RD '0.75')
    [decimal]$bookROIC = if ($p10.InvestedCapital -ne 0) { $nopat10 / $p10.InvestedCapital } else { RD '0' }
    [decimal]$terminalReinvestmentRate = if ($nopat10 -ne 0) { $x.RequiredTerminalInvestment / $nopat10 } else { RD '0' }
    [decimal]$impliedReturn = if ($terminalReinvestmentRate -ne 0) { $x.Scenario.TerminalGrowth / $terminalReinvestmentRate } else { RD '0' }
    $terminalDiagnostics[$id] = [pscustomobject]@{NOPAT=$nopat10;BookROIC=$bookROIC;RequiredInvestment=$x.RequiredTerminalInvestment;RatioInvestment=$x.RatioTerminalInvestment;Missing=$x.MissingTerminalInvestment;ReinvestmentRate=$terminalReinvestmentRate;ImpliedReturn=$impliedReturn}
    if ($x.Scenario.TerminalGrowth -gt 0) { RAssert "$id terminal return reconciliation" $impliedReturn $bookROIC (RD '0.0000001') }
}

Write-Output "Arithmetic test: 2 + 3 = $known (PASS)"
Write-Output ("Rate: Treasury={0}; ERP={1}; r={2}; probability total={3}" -f (RP $treasury10y 2),(RP $impliedERP 2),(RP $refuteRate 2),(RF $probabilityTotal 9))
Write-Output ("TTM: revenue={0}; common NI={1}; D&A={2}; capex={3}; WC investment={4}; SBC={5}; net borrowing={6}; other reinvestment={7}; owner cash={8}" -f (RF $ttm.Revenue 0),(RF $ttm.CommonNI 0),(RF $ttm.DA 0),(RF $ttm.Capex 0),(RF $ttm.WCInvestment 0),(RF $ttm.SBC 0),(RF $ttm.NetBorrowing 0),(RF $ttm.OtherReinvestment 0),(RF $ttmOwnerCash 0))
Write-Output ("Stub correction: modeled days=42, correct elapsed days=41; opening IC {0}->{1}; opening debt {2}->{3}" -f (RF $reproduced.O1.Opening.InvestedCapital),(RF $corrected.O1.Opening.InvestedCapital),(RF $reproduced.O1.Opening.GrossDebt),(RF $corrected.O1.Opening.GrossDebt))
Write-Output ''
Write-Output 'Outcome|Modeled value|Independent reproduction|Corrected value|Signed change|Pre-fade modeled|P1 revenue|P1 EBITDA margin|P1 capex|P1 D&A'
foreach ($scenario in $driverScenarios) {
    $id = $scenario.Id
    $m = $modeledResults[$id].Main.PerShare
    $c = $corrected[$id].PerShare
    $p1 = $corrected[$id].Rows[0]
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}" -f $id,(RF $m 6),(RF $reproduced[$id].PerShare 6),(RF $c 6),(RF ($c-$m) 6),(RF $preFade[$id].PerShare 6),(RF $p1.Revenue 1),(RP ($p1.AdjEBITDA/$p1.Revenue) 2),(RF $p1.Capex 1),(RF $p1.DA 1))
}
Write-Output ("Weighted|{0}|{1}|{2}|{3}" -f (RF $modeledWeighted 6),(RF $modeledWeighted 6),(RF $correctedWeighted 6),(RF ($correctedWeighted-$modeledWeighted) 6))
Write-Output ''
Write-Output 'Finding effects|Stub-day correction|Terminal-capital correction (at modeled stub)|Combined correction'
foreach ($scenario in $driverScenarios) {
    $id = $scenario.Id
    Write-Output ("{0}|{1}|{2}|{3}" -f $id,(RF ($stubOnly[$id].PerShare-$reproduced[$id].PerShare) 6),(RF ($terminalOnly[$id].PerShare-$reproduced[$id].PerShare) 6),(RF ($corrected[$id].PerShare-$reproduced[$id].PerShare) 6))
}
Write-Output ("Weighted|{0}|{1}|{2}" -f (RF ($stubOnlyWeighted-$modeledWeighted) 6),(RF ($terminalOnlyWeighted-$modeledWeighted) 6),(RF ($correctedWeighted-$modeledWeighted) 6))
Write-Output ''
Write-Output 'Terminal|Ratio-derived P11 investment|Required P11 investment|Missing investment|Corrected reinvestment rate|Implied return|Book ROIC|Corrected terminal OCF'
foreach ($id in @('O1','O2','O3','O4')) {
    $d = $terminalDiagnostics[$id]
    Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $id,(RF $d.RatioInvestment 3),(RF $d.RequiredInvestment 3),(RF $d.Missing 3),(RP $d.ReinvestmentRate 3),(RP $d.ImpliedReturn 3),(RP $d.BookROIC 3),(RF $corrected[$id].TerminalOwnerCash 3))
}
Write-Output ''
Write-Output 'P1 comparison constants: Q3 annualized revenue=20,080; EBITDA margin=35.06%; capex=2,804; D&A=3,988; 2026 capex guidance=2,600.'
Write-Output 'All independent arithmetic, probability, operating-balance-sheet, partition-path, and terminal-return reconciliation checks PASS.'
