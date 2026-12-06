$ErrorActionPreference = 'Stop'

# USD billions and billions of shares. Forecast driver assumptions are read as
# text from the model input block. No function or output of the model is loaded.
$driverFile = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$publishedFile = Join-Path (Split-Path $PSScriptRoot -Parent) '03-model.md'
$treasury = [decimal]'0.0493'
$erp = [decimal]'0.0441'
$datedPremiumAfterClose = [decimal]'0.0462'
$probability = [ordered]@{ A = [decimal]'.40'; B = [decimal]'.35'; C = [decimal]'.15'; D = [decimal]'.09'; E = [decimal]'.01' }
$actualBasicShares = [decimal]'7.426194552'
$treasuryStockDilution = [decimal]'.020'
$filedAnnual = [ordered]@{
    Revenue = '331.839 281.724 245.122 92.279 77.673'
    Ebit = '155.237 128.528 109.433 45.915 37.961'
    Income = '133.749 101.832 88.136 36.629 27.747'
    ExOpenAI = '128.786 105.452 89.262 36.422 30.833'
    Depreciation = '34.3 22.0 15.2 11.1 7.1'
    IntangibleAmortization = '4.7 6.0 4.8 1.0 1.5'
    CashFlowDaOther = '38.534 29.433 20.958 11.744 8.147'
    CashCapex = '115.948 64.551 44.477 39.367 19.394'
    FinanceLeaseAdd = '24.608 20.511 11.633 5.192 9.147'
    LeasePrincipal = '3.101 2.283 1.286 1.000 .639'
    CashFromOperations = '182.935 136.162 118.548 58 45.057'
    Sbc = '12.405 11.974 10.734 3.134 2.983'
    AcquisitionOther = '1.743 5.978 69.132 .397 .578'
    OtherInvesting = '19.861 -2.317 1.298 12.949 6.209'
    RAndD = '35.562 32.488 29.510 9.047 8.146'
    Interest = '3.051 2.385 2.935 .870 .698'
    Tax = '32.185 21.795 19.651 9.324 6.554'
    Pretax = '165.934 123.627 107.787 45.953 34.301'
    Shares = '7.453 7.465 7.469 7.446 7.466'
    Receivables = '-12.737 -10.581 -7.191 17.104 16.490'
    Inventory = '-.461 .309 1.284 -.436 -.192'
    OtherCurrentAssets = '-2.627 -3.044 -1.648 -1.903 -1.162'
    AccountsPayable = '5.268 .569 3.545 .525 -.614'
    CustomerDeferrals = '9.361 5.438 5.348 -5.942 -5.418'
    CurrentLiabilities = '6.847 5.922 4.867 -4.528 -5.507'
    OtherLongAssets = '-3.964 -2.950 -6.817 -6.389 -.394'
    OtherLongLiabilities = '-4.707 -.975 .749 4.240 -.477'
}

# Opening assets and obligations, September 10-Q and October prospectus.
$balanceInputs = [ordered]@{
    CashAndShortTermInvestments = [decimal]'64.509'; CurrentRestricted = [decimal]4; LongRestricted = [decimal]'8.6'
    LongFinancialAssets = [decimal]'37.808'; EquityMethod = [decimal]'12.4'; CashMinimum = [decimal]15
    AccountsReceivable = [decimal]'62.084'; Inventory = [decimal]'1.835'; OtherCurrentAssets = [decimal]'57.709'
    SupplierReceivables = [decimal]'35.7'; AP = [decimal]'42.625'; CapexAP = [decimal]'26.5'; Payroll = [decimal]'10.156'
    CurrentTax = [decimal]'1.447'; DeferredSales = [decimal]'69.563'; OtherCurrentLiab = [decimal]'26.483'; DeclaredDividend = [decimal]'7.279'
    LeaseOpCurrent = [decimal]'5.758'; LeaseOpLong = [decimal]'21.719'; LeaseOpAsset = [decimal]'30.178'
    LeaseFinCurrent = [decimal]'5.005'; LeaseFinLong = [decimal]'65.968'; BondCarry = [decimal]'35.481'; BondFace = [decimal]'41.269'
    Ppe = [decimal]'346.844'; Intangible = [decimal]'17.751'; Goodwill = [decimal]'119.646'; OtherLongAssets = [decimal]'41.039'
    LongTax = [decimal]'29.235'; DeferredTax = [decimal]'3.174'; OtherLongLiab = [decimal]'69.011'
    UncommencedLeases = [decimal]'364.6'; TotalLiabilities = [decimal]'308.894'; TotalAssets = [decimal]'779.403'; BookEquity = [decimal]'470.509'
    NewFace = [decimal]25; NewCarry = [decimal]'24.877'; ProceedsBeforeFees = [decimal]'24.911915'; OfferingExpenses = [decimal]'.0347'
}
$fixedNewBondFace = '2 3.25 3.25 2.5 4 2 4 2'
$fixedNewBondRates = '.0485 .05 .052 .0535 .0555 .0615 .0625 .0635'
$floatAnnualSpreadTotal = [decimal]'.0088'
$floatPrincipal = [decimal]2
$sofrProxy = [decimal]'.041'
$intervalDays = [decimal]26
$originalCouponYear = [decimal]365
$contractCouponYear = [decimal]360
$passedMonths = [decimal]2 / [decimal]3
$stubDiscretionaryBuybacks = [decimal]'1.95'
$q2CostOfRevenue = [decimal]'32.8'
$q2OperatingCosts = '10 6.3 2.25'
$q2LeaseNetBorrowing = [decimal]9
$q2EconomicCapex = [decimal]52
$q2Depreciation = [decimal]'12.5'
$q2WorkingCapital = [decimal]'6.25'
$q2SupplierCapital = [decimal]4
$q2Midpoints = '80.4 16.15'
$q2Drivers = '.495 .185 .11 -.35'
$quarterFiled = @('24.129 24.466 15.846 6.393 5.958 4.481', '26.008 25.418 16.012 6.065 5.341 4.042',
    '29.417 26.721 18.438 6.435 4.983 4.013', '33.165 27.778 15.852 6.554 5.379 3.551')
$openAIRound = [decimal]852
$openAIConversion = [decimal]'.24'
$openAIRemaining = [decimal]1
$openAIFraction = @{ A = [decimal]'.5'; B = [decimal]'.5'; C = [decimal]'.15'; D = [decimal]'.5' }
$terminalRates = @{ A = '.035 .14'; B = '.03 .12'; C = '.025 .12'; D = '.0225 .11' }
$tax = '.20 .20 .205 .21 .21 .21 .21 .21 .21 .21'
$commonSalesGrowth = @('.085 .075 .065 .060 .055 .050 .045 .040 .035', '.04 .05 .045 .04 .04 .036 .034 .032 .03', '.045 .04 .035 .032 .03 .03 .028 .028 .026')
$commonDeviceMargin = '.614 .612 .61 .609 .609 .609 .608 .608 .608'
$commonLeases = '.09 .10 .11 .12 .12 .115 .11 .105 .10 .10'
$minimumCashRatio = [decimal]'.042'
$coreAssetsRatio = [decimal]'.25'
$preFade = 4
$stressRecoveryFactors = '.60 .25 .20 .25 .25'
$stressSoftwareSale = [decimal]105
$stressDeferredClaims = [decimal]'.4'
$stressLeaseClaims = [decimal]'.12'
$stressAdmin = [decimal]8
$stressPeriod = 4

function Get-Series([string]$Text) { foreach ($part in ($Text -split '\s+' | Where-Object { $_ })) { [decimal]::Parse($part, [cultureinfo]::InvariantCulture) } }
function Get-Sum([decimal[]]$Values) { $total = [decimal]0; foreach ($v in $Values) { $total += $v }; $total }
function Get-Discount([decimal]$Rate, [int]$Periods) {
    $result = [decimal]1
    for ($i = 0; $i -lt $Periods; $i++) { $result *= 1 + $Rate }
    return $result
}
function Confirm-Close([decimal]$Value, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs([decimal]($Value - $Expected)) -gt [decimal]'.000001') { throw "$Label differs: $Value versus $Expected" }
}

Confirm-Close ([decimal]121 / (Get-Discount ([decimal]'.10') 2)) ([decimal]100) 'Known compound example'
$rate = $treasury + $erp
$shares = $actualBasicShares + $treasuryStockDilution
Confirm-Close (Get-Sum @($probability.Values)) ([decimal]1) 'Probability sum'
$ttm = @{}
foreach ($key in $filedAnnual.Keys) { $values = Get-Series $filedAnnual[$key]; $ttm[$key] = $values[0] + $values[3] - $values[4] }
$ttm.Shares = [decimal]'7.453' + ([decimal]'7.446' - [decimal]'7.466') * [decimal]92 / [decimal]365
$ttm.MemoDA = $ttm.Depreciation + $ttm.IntangibleAmortization
$ttm.EconomicCapex = $ttm.CashCapex + $ttm.FinanceLeaseAdd
$ttm.CoreWC = -(Get-Sum @($ttm.Receivables, $ttm.Inventory, $ttm.OtherCurrentAssets, $ttm.AccountsPayable, $ttm.CustomerDeferrals, $ttm.CurrentLiabilities))
$ttm.BroaderWC = $ttm.CoreWC - $ttm.OtherLongAssets - $ttm.OtherLongLiabilities
$ttm.CashAfterCapex = $ttm.CashFromOperations - $ttm.CashCapex
$ttm.CashAfterCapexAndLeasePrincipal = $ttm.CashAfterCapex - $ttm.LeasePrincipal
$ttm.EffectiveTax = $ttm.Tax / $ttm.Pretax
Write-Output 'Trailing baseline, independent rebuild'
$ttm.GetEnumerator() | Sort-Object Name | Format-Table -AutoSize | Out-String | Write-Output

$f = $balanceInputs
$opLease = $f.LeaseOpCurrent + $f.LeaseOpLong
$opLeaseDifference = $f.LeaseOpAsset - $opLease
$debtSeptember = $f.BondCarry + $f.LeaseFinCurrent + $f.LeaseFinLong
$liquidSeptember = $f.CashAndShortTermInvestments - $f.CurrentRestricted - $f.CashMinimum
$noncurrentSeptember = $f.LongFinancialAssets - $f.LongRestricted
$wcAssets = $f.AccountsReceivable + $f.Inventory + $f.OtherCurrentAssets - $f.SupplierReceivables
$wcPayables = $f.AP - $f.CapexAP + $f.Payroll + $f.CurrentTax + $f.DeferredSales + $f.OtherCurrentLiab - $f.DeclaredDividend - $f.LeaseOpCurrent - $f.LeaseFinCurrent
$wcSeptember = $f.CashMinimum + $wcAssets - $wcPayables
$supplierSeptember = $f.SupplierReceivables + $f.CurrentRestricted + $f.LongRestricted
$plantSeptember = $f.Ppe + $f.Intangible - $f.CapexAP
$fixedAssets = $f.Goodwill + $f.OtherLongAssets
$fixedLiabilities = $f.DeferredTax + $f.OtherLongLiab - $f.LeaseFinLong
$ic = $plantSeptember + $wcSeptember + $supplierSeptember + $opLeaseDifference + $fixedAssets - $fixedLiabilities
Confirm-Close ($f.TotalAssets - $f.TotalLiabilities) $f.BookEquity 'Filed equity'
Confirm-Close $ic ($f.BookEquity + $debtSeptember - $liquidSeptember - $noncurrentSeptember + $f.LongTax + $f.DeclaredDividend) 'September invested capital'
$l = $debtSeptember / $ic

$face = Get-Series $fixedNewBondFace
$coupons = Get-Series $fixedNewBondRates
$annualNewInterest = $floatAnnualSpreadTotal + $floatPrincipal * $sofrProxy
for ($j = 0; $j -lt $face.Count; $j++) { $annualNewInterest += $face[$j] * $coupons[$j] }
$q2Prior = Get-Series $quarterFiled[0]
$q2Target = Get-Series $q2Midpoints
$q2Growth = Get-Series $q2Drivers
$azureQ2 = $q2Prior[0] * (1 + $q2Growth[0]); $m365Q2 = $q2Prior[1] * (1 + $q2Growth[1])
$adQ2 = $q2Prior[3] * (1 + $q2Growth[2]); $windowsQ2 = $q2Prior[5] * (1 + $q2Growth[3])
$q2 = @($azureQ2, $m365Q2, ($q2Target[0] - $azureQ2 - $m365Q2), $adQ2, ($q2Target[1] - $adQ2 - $windowsQ2), $windowsQ2)
$q2Revenue = Get-Sum $q2
$q2Op = Get-Series $q2OperatingCosts
[decimal]$q2Ebit = $q2Revenue - $q2CostOfRevenue - (Get-Sum $q2Op)
$q2DeviceGross = $q2Target[1] * [decimal]'.61'
$q2AgentGross = $q2Revenue - $q2CostOfRevenue - $q2DeviceGross
$taxes = Get-Series $tax
$novRevenue = $ttm.Revenue + ($q2Revenue - (Get-Sum $q2Prior)) * $passedMonths
$startDebt = $debtSeptember + $f.NewCarry + $q2LeaseNetBorrowing * $passedMonths
$startPlant = $plantSeptember + ($q2EconomicCapex - $q2Depreciation) * $passedMonths
$startWc = $wcSeptember + $q2WorkingCapital * $passedMonths
$startSupplier = $supplierSeptember + $q2SupplierCapital * $passedMonths
$startIc = $startPlant + $startWc + $startSupplier + $opLeaseDifference + $fixedAssets - $fixedLiabilities
$startEquity = $startIc - $startDebt
$q2OtherInterest = [decimal]'.870' * $passedMonths
$stubInvestment = ($q2EconomicCapex - $q2Depreciation + $q2WorkingCapital + $q2SupplierCapital) * $passedMonths

function Get-Excess([string]$Id, [decimal]$CouponDays, [decimal]$Headline = $openAIRound) {
    $stubInterest = $q2OtherInterest + $annualNewInterest * $intervalDays / $CouponDays
    $stubIncome = ($q2Ebit * $passedMonths - $stubInterest) * (1 - $taxes[0])
    $stubCash = $stubIncome - $stubInvestment + $q2LeaseNetBorrowing * $passedMonths - $stubDiscretionaryBuybacks
    $liquid = $liquidSeptember + ($f.ProceedsBeforeFees - $f.OfferingExpenses) + $stubCash
    $stake = $Headline * $openAIConversion * $openAIFraction[$Id]
    $taxOnGain = [math]::Max([decimal]0, [decimal]($stake - $f.EquityMethod)) * [decimal]'.21'
    return ($liquid + $noncurrentSeptember - $f.EquityMethod - $f.LongTax - $f.DeclaredDividend - $openAIRemaining + $stake - $taxOnGain)
}

$source = Get-Content -Raw -LiteralPath $driverFile
$assumptions = @{}
foreach ($match in [regex]::Matches($source, '(?ms)^    ([A-D]) = @\{\s*\r?\n(.*?)^    \}')) {
    $entry = @{}
    $entry.Q = @([regex]::Matches([regex]::Match($match.Groups[2].Value, '(?m)^        Quarter = @\(([^\r\n]+)\)').Groups[1].Value, "'([^']+)'") |
        ForEach-Object { ,(Get-Series $_.Groups[1].Value) })
    foreach ($line in [regex]::Matches($match.Groups[2].Value, "(?m)^        (\w+) = '([-.\d ]+)'\s*$")) { $entry[$line.Groups[1].Value] = Get-Series $line.Groups[2].Value }
    $assumptions[$match.Groups[1].Value] = $entry
}
if ($assumptions.Count -ne 4) { throw 'Expected four declaration blocks' }
$devicesGm = Get-Series $commonDeviceMargin
$leaseRatios = Get-Series $commonLeases
$consumerGrowth = foreach ($series in $commonSalesGrowth) { ,(Get-Series $series) }
$remainingQuarters = @((Get-Series $quarterFiled[1]), (Get-Series $quarterFiled[2]), (Get-Series $quarterFiled[3]), $q2)

function Invoke-Rebuild([string]$Id, [decimal]$Discount, [decimal]$CouponDays, [switch]$NoDebt, [switch]$Hold, [decimal]$OverrideR = 0) {
    $a = $assumptions[$Id]; $terminal = Get-Series $terminalRates[$Id]
    $g = $terminal[0]; $rNew = $terminal[1]
    if ($OverrideR -gt 0) { $rNew = $OverrideR }
    $leverage = $l
    if ($NoDebt) { $leverage = [decimal]0 }

    $rest = [decimal]1 - $passedMonths
    $qWeights = @([decimal]1, [decimal]1, [decimal]1, $passedMonths)
    $qP1 = [decimal[]]::new(6)
    for ($product = 0; $product -lt 6; $product++) {
        for ($q = 0; $q -lt 4; $q++) {
            $qP1[$product] += $qWeights[$q] * $remainingQuarters[$q][$product] * (1 + $a.Q[$q][$product] / [decimal]100)
        }
    }
    $last = for ($j = 0; $j -lt 6; $j++) { $qP1[$j] + $rest * $q2[$j] }
    $drivers = @($a.Azure, $a.M365, $a.Other, $consumerGrowth[0], $consumerGrowth[1], $consumerGrowth[2])
    $debt = $startDebt; $equity = $startEquity; $plant = $startPlant; $wc = $startWc; $supplier = $startSupplier
    $previousRevenue = $novRevenue
    $rows = for ($p = 1; $p -le 10; $p++) {
        $i = $p - 1
        if ($p -gt 1) { for ($j = 0; $j -lt 6; $j++) { $last[$j] *= 1 + $drivers[$j][$i - 1] } }
        $rev = Get-Sum $last
        $agents = Get-Sum $last[0..2]; $devices = Get-Sum $last[3..5]
        if ($p -eq 1) {
            $u = $a.EarlyCosts
            $gpA = $q2AgentGross * $rest + (Get-Sum $qP1[0..2]) * $u[0]
            $gpD = $q2DeviceGross * $rest + (Get-Sum $qP1[3..5]) * $u[1]
            $rd = $q2Op[0] * $rest + (Get-Sum $qP1) * $u[2]
            $sales = $q2Op[1] * $rest + (Get-Sum $qP1) * $u[3]
            $ga = $q2Op[2] * $rest + (Get-Sum $qP1) * $u[4]
            $capRatio = ($q2EconomicCapex * $rest + (Get-Sum $qP1) * $u[5]) / $rev
            $daRatio = ($q2Depreciation * $rest + (Get-Sum $qP1) * $u[6]) / $rev
        } else {
            $gpA = $a.AgentsGm[$i - 1] * $agents; $gpD = $devicesGm[$i - 1] * $devices
            $rd = $a.Rd[$i - 1] * $rev; $sales = $a.Sell[$i - 1] * $rev; $ga = $a.Admin[$i - 1] * $rev
            $daRatio = $a.Da[$i - 1]
            if ($p -lt 10) { $capRatio = $a.Capex[$i - 1] }
        }
        $ebit = $gpA + $gpD - $rd - $sales - $ga
        $margin = $ebit / $rev
        $netWcRatio = $a.Wc[$i]
        $supplierRatio = $a.Supplier[$i]
        if ($p -eq 10) {
            # Solve P11 target investment less P11 change in operating balances.
            $next = $rev * (1 + $g)
            $invest = $g / $rNew * $next * $margin * (1 - $taxes[$i])
            $capRatio = $daRatio + ($invest - ($next - $rev) * ($netWcRatio + $supplierRatio)) / $next
        }
        if ($p -eq $preFade) { $save = @($margin, $capRatio, $daRatio, $netWcRatio) }
        if ($Hold -and $p -gt $preFade) { $margin, $capRatio, $daRatio, $netWcRatio = $save; $ebit = $rev * $margin }
        $closingWc = $rev * $netWcRatio; $closingSupplier = $rev * $supplierRatio
        $wcSpend = $closingWc - $wc; $otherSpend = $closingSupplier - $supplier
        $capex = $capRatio * $rev; $da = $daRatio * $rev
        $closingPlant = $plant + $capex - $da
        $netInvest = $closingPlant + $closingWc + $closingSupplier - ($plant + $wc + $supplier)
        $netDebt = $leverage * $netInvest
        $interest = $debt * $a.Interest[$i]
        $taxCash = ($ebit - $interest) * $taxes[$i]
        $netInc = $ebit - $interest - $taxCash
        $cf = $netInc + $da - $capex - $wcSpend - $otherSpend + $netDebt
        $debt += $netDebt; $equity += $netInc - $cf
        $cash = $rev * $minimumCashRatio; $coreAssets = $rev * $coreAssetsRatio
        $leaseLiability = $rev * $leaseRatios[$i]; $rou = $leaseLiability + $opLeaseDifference
        $coreLiabilities = $cash + $coreAssets - $closingWc
        $totalAssets = $cash + $coreAssets + $closingSupplier + $closingPlant + $rou + $fixedAssets
        $totalLiabEquity = $coreLiabilities + $leaseLiability + $fixedLiabilities + $debt + $equity
        Confirm-Close $totalAssets $totalLiabEquity "$Id balance sheet period $p"
        $equityReinvestment = $netInvest - $netDebt
        Confirm-Close $cf ($netInc - $equityReinvestment) "$Id cash flow period $p"
        [pscustomobject]@{
            P = $p; Revenue = $rev; Growth = 100 * ($rev / $previousRevenue - 1); Agents = $agents; Azure = $last[0]; M365 = $last[1]; Other = $last[2]
            GPAgents = $gpA; GPDevices = $gpD; RD = $rd; Sales = $sales; GA = $ga; EBIT = $ebit; Margin = 100 * $margin; Interest = $interest; Tax = $taxCash; Net = $netInc
            DA = $da; Capex = $capex; WC = $wcSpend; OtherInv = $otherSpend; NetInv = $netInvest; Borrow = $netDebt; CashFlow = $cf; PV = $cf / (Get-Discount $Discount $p)
            Cash = $cash; CoreAssets = $coreAssets; Supplier = $closingSupplier; Plant = $closingPlant; ROU = $rou; CoreLiab = $coreLiabilities; LeaseLiab = $leaseLiability
            Debt = $debt; Equity = $equity; Assets = $totalAssets; LiabEquity = $totalLiabEquity
            WCRatio = $netWcRatio; CapexRatio = $capRatio; DARatio = $daRatio; AgentGM = $gpA / $agents
            IncrementalEbitMargin = $null
        }
        $wc = $closingWc; $supplier = $closingSupplier; $plant = $closingPlant; $previousRevenue = $rev
    }
    for ($j = 1; $j -lt 10; $j++) { $rows[$j].IncrementalEbitMargin = ($rows[$j].Ebit - $rows[$j - 1].Ebit) / ($rows[$j].Revenue - $rows[$j - 1].Revenue) }
    $nextRevenue = $rows[-1].Revenue * (1 + $g)
    $np = $nextRevenue * $margin * (1 - $taxes[-1])
    $terminalNet = $np - $debt * $a.Interest[-1] * (1 - $taxes[-1])
    $invByRatios = $nextRevenue * ($capRatio - $daRatio) + ($nextRevenue - $rows[-1].Revenue) * ($netWcRatio + $supplierRatio)
    $invByR = $np * $g / $rNew
    if ($Hold) { $invByR = $invByRatios; $rNew = $g * $np / $invByRatios } else { Confirm-Close $invByRatios $invByR "$Id terminal net investment" }
    $terminalCf = $terminalNet - $invByR + $leverage * $invByR
    $tv = $terminalCf / ($Discount - $g)
    $pvExplicit = Get-Sum @($rows.PV)
    $pvTerminal = $tv / (Get-Discount $Discount 10)
    $excess = Get-Excess $Id $CouponDays
    $unfloored = ($pvExplicit + $pvTerminal + $excess) / $shares
    [pscustomobject]@{
        Rows = $rows; G = $g; R = $rNew; TerminalNOPAT = $np; TerminalNetInv = $invByR; TerminalRatioInv = $invByRatios
        TerminalNet = $terminalNet; TerminalCF = $terminalCf; TV = $tv; PVExplicit = $pvExplicit; PVTerminal = $pvTerminal
        Excess = $excess; Unfloored = $unfloored; Value = [math]::Max([decimal]0, $unfloored)
    }
}

$audit = @{}; $corrected = @{}; $changed = @{}
$beforeWeighted = [decimal]0; $afterWeighted = [decimal]0
foreach ($id in @('A','B','C','D')) {
    $audit[$id] = Invoke-Rebuild $id $rate $originalCouponYear
    $corrected[$id] = Invoke-Rebuild $id $rate $contractCouponYear
    $changed[$id] = [pscustomobject]@{
        Id = $id; AsModeled = $audit[$id].Value; Corrected = $corrected[$id].Value
        Minus100 = (Invoke-Rebuild $id ($rate - [decimal]'.01') $contractCouponYear).Value
        Plus100 = (Invoke-Rebuild $id ($rate + [decimal]'.01') $contractCouponYear).Value
        NoBorrowing = (Invoke-Rebuild $id $rate $contractCouponYear -NoDebt).Value
        RatiosHeld = (Invoke-Rebuild $id $rate $contractCouponYear -Hold).Value
        HeldR = (Invoke-Rebuild $id $rate $contractCouponYear -Hold).R
        TestRAtDiscountRate = (Invoke-Rebuild $id $rate $contractCouponYear -OverrideR $rate).Value
    }
    $beforeWeighted += $probability[$id] * $audit[$id].Value
    $afterWeighted += $probability[$id] * $corrected[$id].Value
}

# Recreate the E waterfall from the same dated claims and stated recovery assumptions.
$haircuts = Get-Series $stressRecoveryFactors
$sale = $f.CashMinimum + $haircuts[0] * $f.AccountsReceivable + $haircuts[1] * $supplierSeptember + $haircuts[2] * $f.Inventory +
    $haircuts[3] * $noncurrentSeptember + $haircuts[4] * $f.Ppe + $stressSoftwareSale
$claims = $f.TotalLiabilities - $f.BondCarry - $f.DeferredSales + $f.BondFace + $f.NewFace +
    $stressDeferredClaims * $f.DeferredSales + $stressLeaseClaims * $f.UncommencedLeases + $stressAdmin
$rawE = ($sale - $claims) / (Get-Discount $rate $stressPeriod) / $shares
Write-Output "E recovery: assets=$sale claims=$claims unfloored=$rawE floored=$([math]::Max([decimal]0, $rawE))"
Write-Output "Rates, debt and timing: r=$rate L=$l IC=$ic shares=$shares Q2Revenue=$q2Revenue Q2Ebit=$q2Ebit NovRevenue=$novRevenue openingDebt=$startDebt"
Write-Output "Stub interest: old denominator=$($q2OtherInterest + $annualNewInterest * $intervalDays / $originalCouponYear), contract denominator=$($q2OtherInterest + $annualNewInterest * $intervalDays / $contractCouponYear)"

function Get-Cells([string]$Text) { foreach ($n in [regex]::Matches($Text.Replace([char]0x2212, '-').Replace(',', ''), '-?\d+(?:\.\d+)?')) { [decimal]::Parse($n.Value, [cultureinfo]::InvariantCulture) } }

# Compare every numerical cell of each printed income/cash/operating balance row.
$published = Get-Content -Encoding UTF8 -LiteralPath $publishedFile
$caseId = ''; $schedule = ''; $n = 0
foreach ($line in $published) {
    if ($line -match '^### ([A-E]) ') { $caseId = $Matches[1]; $schedule = '' }
    if ($caseId -notin @('A','B','C','D')) { continue }
    if ($line -match '^\| P \| Azure') { $schedule = 'Income'; continue }
    if ($line -match '^\| P \| D&A') { $schedule = 'Cash and balance'; continue }
    if ($line -notmatch '^\| (\d+) \|' -or !$schedule) { continue }
    $n++
    $p = [int]$Matches[1]
    $row = $audit[$caseId].Rows[$p - 1]
    if ($schedule -eq 'Income') {
        $keys = 'P','Azure','M365','Other','Agents','Revenue','Growth','GPAgents','GPDevices','RD','Sales','GA','EBIT','Margin','Interest','Tax','Net'
    } else {
        $keys = 'P','DA','Capex','WC','OtherInv','NetInv','Borrow','CashFlow','PV','Cash','CoreAssets','Supplier','Plant','ROU','CoreLiab','LeaseLiab','Debt','Equity','Assets'
    }
    $shown = Get-Cells $line
    if ($shown.Count -ne $keys.Count) { throw "Unexpected cell count $caseId $schedule period $p" }
    for ($j = 0; $j -lt $keys.Count; $j++) {
        $expected = [decimal]::Round($row.($keys[$j]), 2)
        if ($shown[$j] -ne $expected) { Write-Output "Published $caseId P$p $($keys[$j]): $($shown[$j]) should read $expected" }
    }
}
if ($n -ne 80) { throw "Expected 80 published schedule rows, read $n" }

foreach ($id in @('A','B','C','D')) {
    $m = $corrected[$id]
    Write-Output "$id rebuild"
    $m.Rows | Select-Object P,Revenue,Growth,EBIT,Margin,Net,NetInv,Borrow,CashFlow,PV,Assets,LiabEquity,IncrementalEbitMargin |
        Format-Table -AutoSize | Out-String -Width 550 | Write-Output
    $marginObservations = for ($p = 2; $p -le 10; $p++) {
        '{0}:{1:F2}%' -f $p, (100 * $m.Rows[$p - 1].IncrementalEbitMargin)
    }
    Write-Output "Incremental EBIT margins $id | $($marginObservations -join ' ')"
    if ($id -eq 'C') {
        foreach ($p in 6, 8) {
            $row = $m.Rows[$p - 1]
            'C corrected display P{0} | core liability {1:F2} | operating lease liability {2:F2} | debt {3:F2} | equity {4:F2} | each total {5:F2}' -f
                $p, $row.CoreLiab, $row.LeaseLiab, $row.Debt, $row.Equity, $row.Assets
        }
    }
    $m | Select-Object * -ExcludeProperty Rows | Format-List | Out-String | Write-Output
    $changed[$id] | Format-List | Out-String | Write-Output
    $forHeadlineTest = (Get-Excess $id $contractCouponYear ([decimal]1250)) - $m.Excess
    Write-Output "$id unverified private headline sensitivity, dollars per share: $($forHeadlineTest / $shares)"
}
Write-Output "Weighted as modeled=$beforeWeighted, corrected=$afterWeighted, change=$($afterWeighted - $beforeWeighted)"
Write-Output "For comparison, pairing the later-dated premium with the November 30 yield would give r=$($treasury + $datedPremiumAfterClose)."
