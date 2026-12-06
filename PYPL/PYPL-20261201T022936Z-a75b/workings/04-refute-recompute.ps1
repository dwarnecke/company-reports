param([switch]$VerifyAgainstModel)

$ErrorActionPreference = 'Stop'

# USD millions and million shares. Sources are cited in the Refute report.
# Filed inputs are ordered FY2025, 9M2026, 9M2025.
$history = [ordered]@{
    Revenue = 33172d,25619d,24496d; EBIT = 6065d,4317d,4554d; NetIncome = 5233d,3290d,3796d
    DA = 963d,735d,729d; Capex = 852d,600d,658d; SbcExpense = 1084d,846d,851d; SbcCash = 1002d,767d,792d
    ARCash = 144d,124d,11d; OtherAssetCash = -493d,178d,-371d; APCash = 4d,-53d,-6d; OtherLiabilityCash = 599d,-37d,-119d
    HfsOriginated = 36730d,36426d,24040d; HfsCollected = 35414d,35558d,23160d
    HfiOriginated = 20190d,12322d,15904d; HfiCollected = 19688d,11662d,15945d
    Acquisitions = 19d,134d,19d; CapitalizedSoftwareSbc = 134d,90d,101d
    TransactionExpense = 15987d,12798d,11735d; TransactionAndCreditLoss = 1720d,1161d,1330d
    RestructuringAndOther = 331d,442d,251d; LoanSaleAndValuationLoss = 193d,206d,122d
    Pretax = 6292d,4077d,4665d; TaxExpense = 1059d,787d,869d; CashTax = 1099d,420d,1033d
}
$book = @{
    BusinessPortfolio=13337d; Marketable=126d; Private=1602d; AR=716d; OCA=1824d; AP=152d; OCL=4281d
    ONA=3461d; ONL=3310d; PPE=1705d; Intangibles=154d; Goodwill=10968d
    CustomerAssets=38424d; CustomerClaims=40924d; HFS=3687d; HFI=5618d
    CurrentDebt=2533d; LongDebt=10939d; CurrentFinanceLease=5d; LongFinanceLease=6d; Equity=19483d; Liabilities=62139d
}
$rate = .0493d + .0441d
$probabilities = [ordered]@{ A=.30d; B=.35d; C=.10d; D=.20d; E=.04d; F=.01d }
$shares = 830658298d / 1000000d + (858d - 849d)
$reservedFunds = 3500d + 2000d
$cashYield = .03d
$octoberMaturity = 1250d
$fyVolume = 1437541d
$volumeMix = .276d,.45d,.274d
$q4Volume = 137000d,232000d,138000d
$q4Take = .0320d,.0137d,.0020d
$q4Cost = .0098d,.0121d,.0010d
$q4InterestRevenue = 280d
$q4CreditRevenue = 350d
$q4Services = 250d
$q4Loss = 390d
$q4Overhead = 460d,570d,850d,520d,90d
$q4DA = 240d
$q4Capex = 1000d - 600d
$q4TradeInvestment = 120d
$q4CreditInvestment = 180d
$q4Tax = .195d
$tax = .205d
$decFromQ4 = .36d
$decFromYear = .095d
$buybackQ4 = 6000d - 4553d
$worldpayNetEV = 24250d - 1550d
$worldpayGAAP = 233.2d + 1627.8d
$saleMultipleDiscount = .10d
$saleCost = 450d
$windDown = 600d
$cfoSigningPayment = 6d # November 24 Form 8-K/A. No separately modeled tax benefit.
$benchmarks = @{
    PayPalEbit=6065d; PayPalTax=1059d; PayPalPretax=6292d
    PayPalEquity2024=20417d; PayPalDebt2024=11070d; PayPalEquity2025=20256d; PayPalDebt2025=11583d
    VisaEbit=28110d; VisaTax=4589d; VisaPretax=28093d; VisaPublishedRoundedTax=.16d
    VisaEquity2025=37909d; VisaDebt2025=25171d; VisaHedge2025=50d
    VisaEquity2026=36111d; VisaDebt2026=22071d; VisaHedge2026=355d
}
$lossRecoveryRates = @{
    BusinessPortfolio=.85d; Marketable=.40d; Private=.40d; CustomerAssets=.99d; HFS=.72d; HFI=.55d
    AR=.65d; OCA=.20d; PPE=.35d; Intangibles=.10d; ONA=.15d; Goodwill=0d
}
# Read the stated judgment inputs only. Do not execute the model or use its schedules.
$parseTokens = $null
$parseErrors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile((Join-Path $PSScriptRoot '03-model-dcf.ps1'), [ref]$parseTokens, [ref]$parseErrors)
if ($parseErrors.Count) { throw 'Cannot parse the stage 03 inputs.' }
$caseAssignment = $ast.Find({ param($node) $node -is [System.Management.Automation.Language.AssignmentStatementAst] -and $node.Left.Extent.Text -eq '$cases' }, $false)
$literal = $caseAssignment.Find({ param($node) $node -is [System.Management.Automation.Language.HashtableAst] }, $false)
$cases = $literal.SafeGetValue()
function Sum([decimal[]]$Values) {
    $result = 0d
    foreach ($value in $Values) { $result += $value }
    $result
}

function Check-Equal([decimal]$Actual, [decimal]$Expected, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt 0.00000001d) { throw "$Label failed ($Actual / $Expected)." }
}

Check-Equal (121d / (1.1d * 1.1d)) 100d 'Known two-period discount calculation'
Check-Equal (Sum @($probabilities.Values)) 1d 'Outcome weights'
$ttm = [ordered]@{}
foreach ($item in $history.GetEnumerator()) { $ttm[$item.Key] = $item.Value[0] + $item.Value[1] - $item.Value[2] }
$ttm.WorkingCapital = -($ttm.ARCash + $ttm.OtherAssetCash + $ttm.APCash + $ttm.OtherLiabilityCash)
$ttm.HfsInvestment = $ttm.HfsOriginated - $ttm.HfsCollected
$ttm.HfiInvestment = $ttm.HfiOriginated - $ttm.HfiCollected
$ttm.TransactionMargin = $ttm.Revenue - $ttm.TransactionExpense - $ttm.TransactionAndCreditLoss
$softwareSbcRatio = $ttm.CapitalizedSoftwareSbc / $ttm.Revenue
$visaCapital = $benchmarks.VisaEquity2025 + $benchmarks.VisaDebt2025 + $benchmarks.VisaEquity2026 + $benchmarks.VisaDebt2026
$visaNopat = $benchmarks.VisaEbit * (1d - $benchmarks.VisaTax / $benchmarks.VisaPretax)
$paypalCapital = $benchmarks.PayPalEquity2024 + $benchmarks.PayPalDebt2024 + $benchmarks.PayPalEquity2025 + $benchmarks.PayPalDebt2025
$historicalReturns = [ordered]@{
    PayPal=$benchmarks.PayPalEbit * (1d - $benchmarks.PayPalTax / $benchmarks.PayPalPretax) / ($paypalCapital / 2d)
    VisaReportedDebt=$visaNopat / ($visaCapital / 2d)
    VisaRoundedRate=$benchmarks.VisaEbit * (1d - $benchmarks.VisaPublishedRoundedTax) / ($visaCapital / 2d)
    VisaModel=$benchmarks.VisaEbit * (1d - $benchmarks.VisaPublishedRoundedTax) / (($visaCapital + $benchmarks.VisaHedge2025 + $benchmarks.VisaHedge2026) / 2d)
}

$bookDebt = $book.CurrentDebt + $book.LongDebt + $book.CurrentFinanceLease + $book.LongFinanceLease
$bookWC = $book.AR + $book.OCA - $book.AP - ($book.OCL - $book.CurrentFinanceLease)
$bookCredit = $book.HFI + $book.HFS + $book.CustomerAssets - $book.CustomerClaims
$bookFixed = $book.PPE + $book.Intangibles
$otherNet = $book.Goodwill + $book.ONA - ($book.ONL - $book.LongFinanceLease)
$bookCapital = $reservedFunds + $bookWC + $bookCredit + $bookFixed + $otherNet
Check-Equal $bookCapital ($book.Equity + $bookDebt - ($book.BusinessPortfolio - $reservedFunds) - $book.Marketable - $book.Private) 'Filed capitalization bridge'
$debtShare = $bookDebt / $bookCapital
$startDebt = $bookDebt - $octoberMaturity
$q4Transaction = Sum @(for ($k=0; $k -lt 3; $k++) { $q4Volume[$k] * $q4Take[$k] })
$q4Processing = Sum @(for ($k=0; $k -lt 3; $k++) { $q4Volume[$k] * $q4Cost[$k] })
$q4Revenue = $q4Transaction + $q4InterestRevenue + $q4CreditRevenue + $q4Services
$q4TM = $q4Revenue - $q4Processing - $q4Loss
$q4EBIT = $q4TM - (Sum $q4Overhead)
$q4NI = ($q4EBIT + ($reservedFunds * $cashYield - $startDebt * .042d) / 4d) * (1d - $q4Tax)
$beforeDate = 1d - $decFromQ4
$q4ActualCashProxy = $q4NI + $q4DA - $q4Capex - $q4TradeInvestment - $q4CreditInvestment + (767d - 238d) / 3d
$startPortfolio = $book.BusinessPortfolio - $octoberMaturity + $beforeDate * ($q4ActualCashProxy - $buybackQ4)
$excess = $startPortfolio - $reservedFunds + $book.Marketable + .80d * $book.Private
$startWC = $bookWC + $beforeDate * $q4TradeInvestment
$startCredit = $bookCredit + $beforeDate * $q4CreditInvestment
$startFixed = $bookFixed + $beforeDate * ($q4Capex - $q4DA)
$startCapital = $reservedFunds + $startWC + $startCredit + $startFixed + $otherNet
$fyBase = 25619d + $q4Revenue
$fyCreditBook = $bookCredit + $q4CreditInvestment
$fyCreditRevenue = 1050d + $q4CreditRevenue
$fyFloat = 844d + $q4InterestRevenue
$fyServices = 2575d - 1050d - 844d + $q4Services
$recoverable = Sum @(foreach ($name in $lossRecoveryRates.Keys) { $book[$name] * $lossRecoveryRates[$name] })

function Get-Step([decimal[]]$Bounds, [int]$Year) {
    $left = 0
    $share = ($Year - 1d) / 4d
    if ($Year -gt 5) {
        $left = 1
        $share = ($Year - 5d) / 5d
    }
    (1d - $share) * $Bounds[$left] + $share * $Bounds[$left + 1]
}

function Get-Fiscal($case) {
    $tpv = [decimal[]]@(for ($k=0; $k -lt 3; $k++) { $fyVolume * $volumeMix[$k] + $q4Volume[$k] })
    $credit = $fyCreditBook
    $float = $fyFloat
    $service = $fyServices
    for ($p=1; $p -le 10; $p++) {
        $i = $p - 1
        $growth = $case.Brand[$i],$case.Psp[$i],$case.Other[$i]
        $salesByChannel = @()
        $costByChannel = @()
        for ($k=0; $k -lt 3; $k++) {
            $tpv[$k] *= 1d + $growth[$k] / 100d
            $salesByChannel += $tpv[$k] * (Get-Step @($case.Take1[$k],$case.Take5[$k],$case.Take10[$k]) $p) / 10000d
            $costByChannel += $tpv[$k] * (Get-Step @($case.Cost1[$k],$case.Cost5[$k],$case.Cost10[$k]) $p) / 10000d
        }
        $endCredit = $credit * (1d + $case.Loan[$i] / 100d)
        $creditSales = ($endCredit + $credit) / 2d * ($fyCreditRevenue / $fyCreditBook) * (Get-Step $case.CreditYieldFactor $p)
        $float *= 1d + $case.Float[$i] / 100d
        $service *= 1d + $case.Service[$i] / 100d
        $sales = (Sum $salesByChannel) + $creditSales + $float + $service
        $indirect = @(for ($k=0; $k -lt 5; $k++) { $sales * (Get-Step @($case.Op1[$k],$case.Op5[$k],$case.Op10[$k]) $p) / 100d })
        $loss = (Sum $tpv) * (Get-Step $case.Loss $p) / 10000d
        [pscustomobject]@{
            Revenue=$sales; TM=$sales - (Sum $costByChannel) - $loss; Overhead=$indirect
            DA=$sales * (Get-Step $case.DA $p) / 100d; Capex=$sales * (Get-Step $case.Capex $p) / 100d; Credit=$endCredit
        }
        $credit = $endCredit
    }
}

function Get-Value([string]$Id, [decimal]$DiscountRate, [bool]$NoBorrow, [bool]$HoldRatios, [bool]$IncludeSoftwareSbc, [bool]$ResetC, [decimal]$TransitionPayment) {
    $pv = 0d
    $discount = 1d
    if ($Id -eq 'F') {
        for ($p=1; $p -le 3; $p++) { $discount /= 1d + $DiscountRate }
        $raw = ($recoverable - $book.Liabilities - $windDown) * $discount / $shares
        return [pscustomobject]@{ Value=[math]::Max(0d,$raw); Raw=$raw; GrossRecovery=$recoverable; RecoveryBeforeFloor=$recoverable-$book.Liabilities-$windDown }
    }
    $years = 10
    $case = $cases[$Id]
    if ($Id -eq 'E') {
        $years = 2
        $case = $cases.B
    }
    $fiscal = @(Get-Fiscal $case)
    $prior = [pscustomobject]@{ Revenue=$q4Revenue; TM=$q4TM; Overhead=$q4Overhead; DA=$q4DA; Capex=$q4Capex; Credit=$fyCreditBook }
    $cash = $reservedFunds
    $trade = $startWC
    $credit = $startCredit
    $fixed = $startFixed
    if ($IncludeSoftwareSbc) { $fixed += $beforeDate * $q4Revenue * $softwareSbcRatio }
    $capital = $reservedFunds + $trade + $credit + $fixed + $otherNet
    $debt = $startDebt
    $equity = $capital - $debt
    $priorSales = $fyBase
    $rows = @(for ($p=1; $p -le $years; $p++) {
        $year = $fiscal[$p - 1]
        $fromPrior = $decFromYear
        $incomeTaxRate = $tax
        if ($p -eq 1) {
            $fromPrior = $decFromQ4
            $incomeTaxRate = ($q4Tax + 11d * $tax) / 12d
        }
        $fromCurrent = 1d - $decFromYear
        $revenue = $prior.Revenue * $fromPrior + $year.Revenue * $fromCurrent
        $tm = $prior.TM * $fromPrior + $year.TM * $fromCurrent
        $overhead = @(for ($k=0; $k -lt 5; $k++) { $prior.Overhead[$k] * $fromPrior + $year.Overhead[$k] * $fromCurrent })
        $ebit = $tm - (Sum $overhead)
        $capex = $prior.Capex * $fromPrior + $year.Capex * $fromCurrent
        $da = $prior.DA * $fromPrior + $year.DA * $fromCurrent
        $tradeScale = Get-Step @(1d, ((1d + $case.WcFactor) / 2d), $case.WcFactor) $p
        $endCash = $reservedFunds / $fyBase * $revenue
        $endTrade = $startWC / $fyBase * $tradeScale * $revenue
        $endCredit = $prior.Credit * $decFromYear + $year.Credit * $fromCurrent
        if ($HoldRatios -and $p -gt 5) {
            $ebit = $revenue * $held.Margin
            $capex = $revenue * $held.Capex
            $da = $revenue * $held.DA
            $endTrade = $revenue * $held.Trade
            $endCash = $revenue * $held.Cash
        }
        if ($p -eq 5) {
            $held = @{ Margin=$ebit/$revenue; Capex=$capex/$revenue; DA=$da/$revenue; Trade=$endTrade/$revenue; Cash=$endCash/$revenue }
        }
        $softwareSbc = 0d
        if ($IncludeSoftwareSbc) { $softwareSbc = $softwareSbcRatio * $revenue }
        $totalCapex = $capex + $softwareSbc
        $debtRate = (Get-Step $case.DebtRate $p) / 100d
        $ni = ($ebit + $cash * $cashYield - $debt * $debtRate) * (1d - $incomeTaxRate)
        if ($p -eq 1) { $ni -= $TransitionPayment }
        $endFixed = $fixed + $totalCapex - $da
        $endCapital = $endCash + $endTrade + $endCredit + $endFixed + $otherNet
        $netInvestment = $endCapital - $capital
        $wcInvestment = $endCash + $endTrade - $cash - $trade
        $creditInvestment = $endCredit - $credit
        Check-Equal $netInvestment ($totalCapex - $da + $wcInvestment + $creditInvestment) "$Id P$p investment roll"
        $netDebt = 0d
        if (!$NoBorrow) { $netDebt = $netInvestment * $debtShare }
        $owner = $ni + $da - $totalCapex - $wcInvestment - $creditInvestment + $netDebt
        $endDebt = $debt + $netDebt
        $endEquity = $equity + $ni - $owner
        Check-Equal $endCapital ($endDebt + $endEquity) "$Id P$p balance sheet"
        $discount /= 1d + $DiscountRate
        $pv += $discount * $owner
        [pscustomobject]@{
            Year=$p; Revenue=$revenue; Growth=$revenue/$priorSales-1d; TM=$tm; Overhead=($overhead -join '/'); EBIT=$ebit
            Margin=$ebit/$revenue; NI=$ni; DA=$da; Capex=$totalCapex; SoftwareSbc=$softwareSbc
            WorkingCapital=$wcInvestment; LoanInvestment=$creditInvestment
            Investment=$netInvestment; Borrowing=$netDebt; Owner=$owner; PV=$discount*$owner; Capital=$endCapital
            Equity=$endEquity; Debt=$endDebt; Cash=$endCash; Trade=$endTrade; Credit=$endCredit; Fixed=$endFixed; DebtRate=$debtRate
        }
        $prior = $year
        $priorSales = $revenue
        $cash = $endCash
        $trade = $endTrade
        $credit = $endCredit
        $fixed = $endFixed
        $capital = $endCapital
        $debt = $endDebt
        $equity = $endEquity
    })
    $last = $rows[-1]
    if ($Id -eq 'E') {
        $ebitda = $last.EBIT + $last.DA
        $multiple = (1d - $saleMultipleDiscount) * $worldpayNetEV / $worldpayGAAP
        $proceeds = $ebitda * $multiple - $last.Debt - $saleCost
        $raw = ($pv + $discount * $proceeds + $excess) / $shares
        return [pscustomobject]@{ Value=[math]::Max(0d,$raw); Raw=$raw; Rows=$rows; PV=$pv; EBITDA=$ebitda; Multiple=$multiple; Proceeds=$proceeds; ProceedsPV=$discount*$proceeds }
    }
    $g = $case.G
    $return = $case.R
    if ($return -eq 0d -or ($Id -eq 'C' -and $ResetC)) { $return = $DiscountRate }
    if ($g -ge $DiscountRate -or [math]::Abs($last.Growth - $g) -gt .02d) { throw "$Id has an invalid terminal growth rate." }
    $year11Ebit = $last.EBIT * (1d + $g)
    $nopat = $year11Ebit * (1d - $tax)
    $ni = $nopat + ($last.Cash * $cashYield - $last.Debt * $last.DebtRate) * (1d - $tax)
    $requiredInvestment = $nopat * $g / $return
    Check-Equal ($requiredInvestment * $return) ($nopat * $g) "$Id terminal investment identity"
    $netDebt = 0d
    if (!$NoBorrow) { $netDebt = $requiredInvestment * $debtShare }
    $year11Cash = $ni - $requiredInvestment + $netDebt
    Check-Equal ($last.Capital + $requiredInvestment) ($last.Debt + $netDebt + $last.Equity + $ni - $year11Cash) "$Id terminal-year balance sheet"
    $terminalValue = $year11Cash / ($DiscountRate - $g)
    $raw = ($pv + $discount * $terminalValue + $excess) / $shares
    [pscustomobject]@{
        Value=[math]::Max(0d,$raw); Raw=$raw; Rows=$rows; PV=$pv; Discount10=$discount; TerminalPV=$discount*$terminalValue
        R=$return; G=$g; NOPAT=$nopat; RequiredInvestment=$requiredInvestment; TerminalOwner=$year11Cash
        TerminalOther=$requiredInvestment - ($last.Capex - $last.DA) * (1d + $g) - ($last.Cash + $last.Trade) * $g
    }
}

function Get-Grid([string]$Id, [bool]$IncludeSoftwareSbc, [bool]$ResetC, [decimal]$TransitionPayment) {
    $fade = $null
    if ($Id -in 'A','B','C','D') { $fade = (Get-Value $Id $rate $false $true $IncludeSoftwareSbc $ResetC $TransitionPayment).Value }
    [pscustomobject]@{
        Minus100=(Get-Value $Id ($rate - .01d) $false $false $IncludeSoftwareSbc $ResetC $TransitionPayment).Value
        Plus100=(Get-Value $Id ($rate + .01d) $false $false $IncludeSoftwareSbc $ResetC $TransitionPayment).Value
        NoNewBorrowing=(Get-Value $Id $rate $true $false $IncludeSoftwareSbc $ResetC $TransitionPayment).Value
        HoldRatios=$fade
    }
}

$original = [ordered]@{}
$afterSoftware = [ordered]@{}
$afterVenmo = [ordered]@{}
$corrected = [ordered]@{}
$originalGrids = [ordered]@{}
$correctedGrids = [ordered]@{}
foreach ($id in $probabilities.Keys) {
    $original[$id] = Get-Value $id $rate $false $false $false $false 0d
    $originalGrids[$id] = Get-Grid $id $false $false 0d
    $afterSoftware[$id] = Get-Value $id $rate $false $false $true $false 0d
    $afterVenmo[$id] = Get-Value $id $rate $false $false $true $true 0d
    $corrected[$id] = Get-Value $id $rate $false $false $true $true $cfoSigningPayment
    $correctedGrids[$id] = Get-Grid $id $true $true $cfoSigningPayment
}
$originalWeighted = Sum @(foreach ($id in $probabilities.Keys) { $probabilities[$id] * $original[$id].Value })
$afterSoftwareWeighted = Sum @(foreach ($id in $probabilities.Keys) { $probabilities[$id] * $afterSoftware[$id].Value })
$afterVenmoWeighted = Sum @(foreach ($id in $probabilities.Keys) { $probabilities[$id] * $afterVenmo[$id].Value })
$correctedWeighted = Sum @(foreach ($id in $probabilities.Keys) { $probabilities[$id] * $corrected[$id].Value })
Check-Equal ($correctedWeighted - $afterVenmoWeighted) (-$cfoSigningPayment / (1d + $rate) / $shares * (1d - $probabilities.F)) 'One-time payment weighted effect'
$modelComparison = 'Skipped'
if ($VerifyAgainstModel) {
    $priorStage = & (Join-Path $PSScriptRoot '03-model-dcf.ps1') | ConvertFrom-Json
    foreach ($id in $probabilities.Keys) {
        $expected = $priorStage.Outcomes.$id
        Check-Equal $original[$id].Value $expected.Value "$id price"
        Check-Equal $original[$id].Raw $expected.Raw "$id unfloored price"
        $grid = $priorStage.Sensitivities.$id
        Check-Equal $originalGrids[$id].Minus100 $grid.Lower "$id discount rate less 100 basis points"
        Check-Equal $originalGrids[$id].Plus100 $grid.Higher "$id discount rate plus 100 basis points"
        if ($id -ne 'F') { Check-Equal $originalGrids[$id].NoNewBorrowing $grid.NoBorrow "$id without new borrowing" }
        if ($id -in 'A','B','C','D') {
            Check-Equal $originalGrids[$id].HoldRatios $grid.HoldRatios "$id pre-fade sensitivity"
            Check-Equal $original[$id].RequiredInvestment $expected.TerminalReinvestment "$id terminal investment"
            Check-Equal $original[$id].TerminalPV $expected.PvTerminal "$id discounted terminal value"
        }
        for ($p=0; $p -lt $original[$id].Rows.Count; $p++) {
            $rebuilt = $original[$id].Rows[$p]
            $filedModel = $expected.Rows[$p]
            Check-Equal $rebuilt.Revenue $filedModel.Revenue "$id p$p revenue"
            Check-Equal $rebuilt.EBIT $filedModel.Ebit "$id p$p operating income"
            Check-Equal $rebuilt.Owner $filedModel.Fcfe "$id p$p owner cash flow"
            Check-Equal $rebuilt.Capital $filedModel.Invested "$id p$p invested capital"
            Check-Equal $rebuilt.Debt $filedModel.Debt "$id p$p financing debt"
            Check-Equal $rebuilt.Equity $filedModel.Equity "$id p$p operating equity"
        }
    }
    Check-Equal $originalWeighted $priorStage.Weighted 'Original weighted value'
    $modelComparison = 'Passed'
}
[pscustomobject]@{
    TTM=$ttm; HistoricalReturns=$historicalReturns; Rate=$rate; DebtShare=$debtShare; Shares=$shares; Surplus=$excess; StartCapital=$startCapital
    StartDebt=$startDebt; StartPortfolio=$startPortfolio; Q4Revenue=$q4Revenue; Q4TM=$q4TM; Q4NI=$q4NI; FY26Revenue=$fyBase
    SoftwareSbcRatio=$softwareSbcRatio; EstimatedPreDateSoftwareSbc=$beforeDate*$q4Revenue*$softwareSbcRatio
    Original=$original; AfterSoftware=$afterSoftware; AfterVenmo=$afterVenmo; Corrected=$corrected
    OriginalSensitivities=$originalGrids; CorrectedSensitivities=$correctedGrids
    OriginalWeighted=$originalWeighted; AfterSoftwareWeighted=$afterSoftwareWeighted; AfterVenmoWeighted=$afterVenmoWeighted; CorrectedWeighted=$correctedWeighted
    WeightedSoftwareEffect=$afterSoftwareWeighted-$originalWeighted; WeightedVenmoEffect=$afterVenmoWeighted-$afterSoftwareWeighted
    WeightedTransitionEffect=$correctedWeighted-$afterVenmoWeighted
    ModelComparison=$modelComparison
} | ConvertTo-Json -Depth 8
