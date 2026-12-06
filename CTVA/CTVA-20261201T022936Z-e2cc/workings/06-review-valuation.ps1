# Review of Corteva at November 30, 2026 Central. USD millions and millions of shares.
# Driver inputs from Model and Refute. This rebuild does not call either earlier valuation.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[decimal]$par = .0493
[decimal]$premium = .0441
[decimal]$shareCount = 668.523
[decimal]$tax = .28
[decimal]$preferred = 239
[decimal]$preferredCash = 10
[decimal]$standaloneCash = 1798
[decimal]$marketable = 1
[decimal]$fundingDebt = 1004
[decimal]$bookEquity = 12120
[decimal]$workingCash = 1500
[decimal]$ppeStart = 1729
[decimal]$intangibleStart = 978
[decimal]$dtaStart = 637
[decimal]$awardedReturn = .1095
[decimal[]]$oneOffRunoff = 315,170,100,72,63,52,40,30,25,15
[decimal[]]$amortization = 150,138,124,108,90,73,60,50,45,40
[decimal[]]$p1Quarter = 2000,169.5,108,39,144,394,90,42
[decimal]$guidedQuarterCapex = 55
[decimal[]]$recurringCashUses = 50,15
# Dates below are the first November-ending year that opens after each maturity.
$loanTerms = @(
    @{ Principal = [decimal]65; Coupon = [decimal]0.023; Reprice = 5 }
    @{ Principal = [decimal]24; Coupon = [decimal]0.05125; Reprice = 7 }
    @{ Principal = [decimal]72; Coupon = [decimal]0.048; Reprice = 8 }
    @{ Principal = [decimal]700; Coupon = [decimal]0.06; Reprice = 11 }
    @{ Principal = [decimal]95; Coupon = [decimal]0.0383; Reprice = 11 }
)
# Filed inputs by fiscal year 2025, nine months 2026, and nine months 2025.
$carveOut = [ordered]@{
    Revenue = [decimal[]](7840,5536,5519); COGS = [decimal[]](4739,3225,3376)
    RD = [decimal[]](479,346,328); SGA = [decimal[]](1390,1014,987)
    Amortization = [decimal[]](155,117,116); Restructuring = [decimal[]](143,130,128)
    Separation = [decimal[]](0,1,0); NetIncome = [decimal[]](669,197,406)
    PreferredDividend = [decimal[]](10,7,7); Discontinued = [decimal[]](-99,-95,-87); DA = [decimal[]](422,314,311)
    Capex = [decimal[]](245,146,155); SBCEquity = [decimal[]](33,34,23)
    CashFlowReceivables = [decimal[]](-307,26,-512); CashFlowInventory = [decimal[]](-43,-203,-252)
    CashFlowPayables = [decimal[]](97,277,564); CashFlowDefRevenue = [decimal[]](34,-279,-244)
    OtherCashFlow = [decimal[]](-368,-711,-160); Acquisitions = [decimal[]](0,43,0)
    InvestmentAndLoan = [decimal[]](9,6,0); CashFromOperations = [decimal[]](510,-1240,97)
}
$proForma = [ordered]@{
    Revenue = [decimal[]](7592,5357,5419); COGS = [decimal[]](4696,3205,3366)
    RD = [decimal[]](480,346,328); SGA = [decimal[]](1375,1011,982)
    Amortization = [decimal[]](155,117,116); Restructuring = [decimal[]](143,130,128)
    Separation = [decimal[]](0,1,0); NetIncomeCommon = [decimal[]](523,105,340)
    DA = [decimal[]](424,316,312); AdjustedEbitda = [decimal[]](1267,943,937)
}
$cases = [ordered]@{
 A = @{
    Name = 'Portfolio Renewal'; Probability = [decimal]0.50; Moat = $true
    G = [decimal]0.020; CreditRate = [decimal]0.060; PreFade = 6
    Price = [decimal[]](-.010,-.0075,-.005,-.0025,0,0,0,0,0,0)
    Volume = [decimal[]](.025,.030,.0325,.030,.0275,.025,.023,.022,.021,.020)
    Mix = [decimal[]](.010,.0175,.0175,.015,.0125,.010,.007,.005,.004,.003)
    Gross = [decimal[]](.397,.402,.408,.411,.413,.413,.410,.408,.406,.405)
    RD = [decimal[]](.065,.066,.0665,.0665,.0665,.0665,.066,.0655,.065,.065)
    SGA = [decimal[]](.196,.194,.1915,.1895,.188,.1865,.1865,.1865,.187,.187)
    Capex = [decimal[]](.032,.033,.034,.035,.035,.035,.0345,.034,.0335,.033)
    Dep = [decimal[]](.0365,.036,.035,.034,.033,.032,.031,.030,.029,.028)
    NWC = [decimal[]](.565,.555,.545,.54,.53,.525,.5225,.52,.52,.52)
    License = [decimal[]](25,30,40,50,50,50,45,45,42,42)
    GrowthAccess = [decimal[]](0,0,0,0,0,0,10,24,34,43)
    Credits = [decimal[]](15,10,5,0,0,0,0,0,0,0)
    ExtraClaims = [decimal[]](0,0,0,0,0,0,0,0,0,0)
 }
 B = @{
    Name = 'Generic Erosion'; Probability = [decimal]0.30; Moat = $false
    G = [decimal]0.0125; CreditRate = [decimal]0.0675; PreFade = 4
    Price = [decimal[]](-.0275,-.025,-.020,-.0175,-.015,-.0125,-.010,-.0075,-.005,-.005)
    Volume = [decimal[]](.015,.0125,.015,.015,.015,.015,.015,.015,.015,.015)
    Mix = [decimal[]](.0025,.0025,.005,.005,.005,.005,.005,.005,.004,.003)
    Gross = [decimal[]](.378,.372,.368,.365,.363,.361,.360,.360,.360,.360)
    RD = [decimal[]](.064,.064,.063,.062,.061,.060,.059,.059,.0585,.058)
    SGA = [decimal[]](.200,.200,.198,.1945,.1915,.1895,.188,.1865,.186,.186)
    Capex = [decimal[]](.031,.030,.029,.028,.0275,.027,.027,.027,.027,.027)
    Dep = [decimal[]](.037,.0365,.0355,.0345,.0335,.0325,.0315,.030,.0285,.027)
    NWC = [decimal[]](.600,.605,.600,.590,.580,.57,.565,.560,.555,.550)
    License = [decimal[]](18,20,25,27,30,30,30,30,32,32)
    GrowthAccess = [decimal[]](0,0,0,0,0,0,8,18,29,38)
    Credits = [decimal[]](8,5,2,0,0,0,0,0,0,0)
    ExtraClaims = [decimal[]](0,0,0,0,0,0,0,0,0,0)
 }
 C = @{
    Name = 'Claims Constrain Capital'; Probability = [decimal]0.15; Moat = $true
    G = [decimal]0.0175; CreditRate = [decimal]0.0725; PreFade = 5
    Price = [decimal[]](-.015,-.012,-.0075,-.005,-.005,-.003,-.003,-.002,-.002,-.002)
    Volume = [decimal[]](.023,.026,.030,.028,.026,.024,.023,.022,.021,.020)
    Mix = [decimal[]](.007,.010,.0095,.008,.007,.006,.004,.003,.002,.002)
    Gross = [decimal[]](.391,.396,.400,.403,.404,.403,.401,.399,.398,.397)
    RD = [decimal[]](.0645,.064,.064,.0635,.0635,.063,.0625,.0625,.0625,.0625)
    SGA = [decimal[]](.1975,.196,.194,.192,.190,.189,.189,.189,.189,.189)
    Capex = [decimal[]](.031,.030,.030,.030,.031,.031,.031,.031,.031,.031)
    Dep = [decimal[]](.037,.0365,.0355,.0345,.0335,.0325,.0315,.0305,.0295,.029)
    NWC = [decimal[]](.580,.585,.58,.570,.560,.555,.550,.545,.540,.540)
    License = [decimal[]](20,22,26,30,34,35,35,35,36,36)
    GrowthAccess = [decimal[]](0,0,0,0,0,0,12,28,42,50)
    Credits = [decimal[]](15,10,5,0,0,0,0,0,0,0)
    ExtraClaims = [decimal[]](0,150,250,250,225,200,175,125,100,75)
 }
}



# Reopened pro forma balance sheet and November earnings call.
[decimal]$cashGuide = 1500
[decimal]$filedBasic = 667.323
[decimal]$commonDividend = 0.05
[decimal]$filedReceivables = 4106
[decimal]$filedTaxReceivable = 18
[decimal]$filedIndemnityReceivable = 76
[decimal]$filedInventory = 2661
[decimal]$filedPayables = 2514
[decimal]$filedDeferredRevenue = 67
[decimal]$DProbability = 0.05
[decimal]$DOperatingSales = 7000
[decimal]$DOperatingMargin = 0.07
[decimal]$DRecoveryCash = 300
[decimal]$DPriorityClaims = 1600 + 200 + 1750 + 805 + 239 + 187
$publishedAmounts = [ordered]@{
    A = [decimal[]](12.0879,13.77,10.74,11.94,12.34)
    B = [decimal[]](7.1243,8.03,6.40,7.10,6.28)
    C = [decimal[]](9.3503,10.73,8.25,9.22,9.33)
}
$publishedEffects = [decimal[]](.01424,.02644,-.17138,.04369,0)
$culture = [System.Globalization.CultureInfo]::InvariantCulture

if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne [decimal]100) { throw 'Decimal check failed.' }

function Get-InterestExpense([decimal]$debt, [decimal]$repriceCoupon, [int]$period) {
    [decimal]$principal = 0
    [decimal]$coupons = 0
    foreach ($note in $loanTerms) {
        if ($note.Reprice -gt $period) {
            $principal += $note.Principal
            $coupons += $note.Principal * $note.Coupon
        }
    }
    [decimal]$book = $principal / 956 * 944
    if ($book -gt $debt) { return ($coupons / $book * $debt) }
    return ($coupons + ($debt - $book) * $repriceCoupon)
}

function Invoke-ReviewValuation {
    param($scenario, [int]$correction, [decimal]$discount, [bool]$borrow = $true, [bool]$freeze = $false)
    [decimal]$debtShare = 0
    if ($borrow) { $debtShare = $L }
    [decimal]$quarterCapex = $p1Quarter[6]
    if ($correction -ge 4) { $quarterCapex = $guidedQuarterCapex }
    [decimal]$dec26Sales = $p1Quarter[0] / 3
    [decimal]$dec26EBIT = ($p1Quarter[1] - $p1Quarter[2]) / 3
    [decimal]$couponAtCutoff = Get-InterestExpense $fundingDebt .06 1
    [decimal]$quarterNI = 3 * $dec26EBIT * (1 - $tax) - ($couponAtCutoff * (1 - $tax) + $recurring + $preferredCash) / 4
    [decimal]$twoMonths = 2 / [decimal]3
    [decimal]$openingNWC = $startingNWC + $twoMonths * ($quarterNI + $p1Quarter[2] - $quarterCapex) -
        $p1Quarter[7] - $cashDelta
    [decimal]$ppe = $ppeStart + ($quarterCapex - ($p1Quarter[2] - $p1Quarter[3])) * $twoMonths
    [decimal]$intangibles = $intangibleStart - $p1Quarter[3] * $twoMonths
    [decimal]$deferredTax = $dtaStart
    [decimal]$provision = 0
    foreach ($amount in $scenario.ExtraClaims) { $provision += $amount }
    [decimal]$other = $bookEquity + $fundingDebt - $standaloneCash - $marketable -
        $startingNWC - $ppeStart - $intangibleStart - $dtaStart + $p1Quarter[7] - $provision
    [decimal]$equity = $bookEquity - $preferred - $excess + $twoMonths * $quarterNI - $provision
    [decimal]$debt = $fundingDebt
    [decimal]$sales = $fy26Sales
    [decimal]$NWC = $openingNWC
    [decimal]$factor = 1
    [decimal]$oneYearFactor = 1 / (1 + $discount)
    [decimal]$sumExplicit = 0
    [decimal]$freezeAmortRatio = 0
    [decimal]$maxResidual = 0
    [decimal]$firstFCFE = 0
    [decimal]$ebit = 0
    [decimal]$benefitCost = 0
    for ($period = 1; $period -le 10; $period++) {
        $i = $period - 1
        $costIndex = $i
        if ($freeze -and $period -gt $scenario.PreFade) { $costIndex = $scenario.PreFade - 1 }
        $sales *= 1 + $scenario.Price[$i] + $scenario.Volume[$i] + $scenario.Mix[$i]
        [decimal]$preAmortMargin = $scenario.Gross[$costIndex] - $scenario.RD[$costIndex] - $scenario.SGA[$costIndex]
        [decimal]$amort = $amortization[$i]
        if ($costIndex -ne $i) { $amort = $sales * $freezeAmortRatio }
        [decimal]$capex = $sales * $scenario.Capex[$costIndex]
        [decimal]$depreciation = $sales * $scenario.Dep[$costIndex]
        $ebit = $sales * $preAmortMargin - $amort
        if ($period -eq 1) {
            [decimal]$janNovWeight = 1 - $dec26Sales / $fy26Sales
            $sales = $sales * $janNovWeight + $dec26Sales
            $capex = $capex * $janNovWeight + $quarterCapex / 3
            $ebit = $ebit * $janNovWeight + $dec26EBIT
            $amort = $amort * $janNovWeight + $p1Quarter[3] / 3
            $depreciation = $depreciation * $janNovWeight + ($p1Quarter[2] - $p1Quarter[3]) / 3
        }
        if ($period -eq $scenario.PreFade) { $freezeAmortRatio = $amort / $sales }
        $benefitCost = $recurring * $sales / $fy26Sales
        if ($period -eq 1) { $benefitCost += $recurring / 12 - $recurring * $dec26Sales / $fy26Sales }
        [decimal]$refiCoupon = $scenario.CreditRate
        if ($period -eq 1) { $refiCoupon = .06 }
        [decimal]$interest = Get-InterestExpense $debt $refiCoupon $period
        [decimal]$commonIncome = ($ebit - $interest) * (1 - $tax) - $benefitCost - $preferredCash
        [decimal]$endingNWC = $sales * $scenario.NWC[$costIndex]
        [decimal]$otherCashUse = $scenario.ExtraClaims[$i] + $oneOffRunoff[$i] +
            $scenario.License[$i] + $scenario.GrowthAccess[$i] - $scenario.Credits[$i]
        [decimal]$netInvestment = $capex - $depreciation - $amort + ($endingNWC - $NWC) + $otherCashUse
        [decimal]$borrowed = $debtShare * $netInvestment
        [decimal]$ownerFlow = $commonIncome - $netInvestment + $borrowed
        if ($period -eq 1) { $firstFCFE = $ownerFlow }
        $debt += $borrowed
        $NWC = $endingNWC
        $ppe += $capex - $depreciation
        $intangibles += $scenario.License[$i] - $amort
        $deferredTax -= $scenario.Credits[$i]
        $other += $scenario.GrowthAccess[$i] + $oneOffRunoff[$i] + $scenario.ExtraClaims[$i]
        $equity += $commonIncome - $ownerFlow
        [decimal]$operatingAssets = $workingCash + $NWC + $ppe + $intangibles + $deferredTax + $other
        $maxResidual = [Math]::Max($maxResidual, [Math]::Abs($operatingAssets - ($debt + $equity + $preferred)))
        $factor *= $oneYearFactor
        $sumExplicit += $ownerFlow * $factor
    }
    if ($maxResidual -gt [decimal]0.000001) { throw 'Annual balance sheets do not reconcile.' }
    [decimal]$returnOnInvestment = $discount
    if ($correction -lt 3 -and $scenario.Moat) { $returnOnInvestment = $awardedReturn }
    [decimal]$g = $scenario.G
    [decimal]$p11Nopat = $ebit * (1 - $tax) * (1 + $g)
    [decimal]$p11Investment = $g / $returnOnInvestment * $p11Nopat
    [decimal]$p11Borrowing = $p11Investment * $debtShare
    [decimal]$p11BeforeFinancingCharges = $p11Nopat - $benefitCost * (1 + $g) - $p11Investment + $p11Borrowing

    # Sum the continuing cash flows directly without Refute's closed form.
    [decimal]$terminal = 0
    [decimal]$terminalFactor = 1
    [decimal]$terminalGrowth = 1
    [decimal]$debtAtP10 = $debt
    [decimal]$couponAfterTax = $scenario.CreditRate * (1 - $tax)
    for ($period = 1; $period -le 700; $period++) {
        $terminalFactor *= $oneYearFactor
        [decimal]$terminalInterest = $debt * $couponAfterTax
        if ($correction -lt 2) { $terminalInterest = $debtAtP10 * $couponAfterTax * $terminalGrowth }
        [decimal]$terminalPreferred = $preferredCash
        if ($correction -lt 1) { $terminalPreferred *= $terminalGrowth }
        $terminal += ($p11BeforeFinancingCharges * $terminalGrowth - $terminalInterest - $terminalPreferred) * $terminalFactor
        $debt += $p11Borrowing * $terminalGrowth
        $terminalGrowth *= 1 + $g
    }
    [decimal]$unfloored = ($sumExplicit + $terminal * $factor + $excess) / $shareCount
    return [pscustomobject]@{
        PerShare = [Math]::Max([decimal]0, $unfloored); AnnualPV = $sumExplicit; Terminal = $terminal
        FirstFCFE = $firstFCFE; P11Investment = $p11Investment; OpeningNWC = $openingNWC; Balance = $maxResidual
    }
}

function Round-Cent([decimal]$number) {
    return [Math]::Round($number, 2, [MidpointRounding]::AwayFromZero)
}

[decimal]$r = $par + $premium
[decimal]$L = $fundingDebt / ($bookEquity + $fundingDebt - ($standaloneCash + $marketable - $workingCash))
[decimal]$recurring = $recurringCashUses[0] + $recurringCashUses[1]
[decimal]$startingNWC = $filedReceivables - $filedTaxReceivable - $filedIndemnityReceivable + $filedInventory -
    $filedPayables - $filedDeferredRevenue
[decimal]$fy26Sales = $proForma.Revenue[1] + $p1Quarter[0]
[decimal]$cashDelta = ($cashGuide + $filedBasic * $commonDividend - $standaloneCash) * (2 / [decimal]3)
[decimal]$excess = $standaloneCash + $cashDelta + $marketable - $workingCash

foreach ($basis in @($carveOut,$proForma)) {
    $ttm = @{}
    foreach ($key in $basis.Keys) { $ttm[$key] = $basis[$key][0] + $basis[$key][1] - $basis[$key][2] }
    [decimal]$ttmEBIT = $ttm.Revenue - $ttm.COGS - $ttm.RD - $ttm.SGA -
        $ttm.Amortization - $ttm.Restructuring - $ttm.Separation
    if ($ttm.ContainsKey('NetIncomeCommon')) {
        'Pro forma trailing revenue {0}, EBIT {1}, continuing common NI {2}, D&A {3}' -f
            $ttm.Revenue,$ttmEBIT,$ttm.NetIncomeCommon,$ttm.DA
    } else {
        'Carve-out trailing revenue {0}, EBIT {1}, NI common {2}, D&A {3}, capex {4}, equity SBC {5}' -f
            $ttm.Revenue,$ttmEBIT,($ttm.NetIncome + $ttm.Discontinued - $ttm.PreferredDividend),$ttm.DA,$ttm.Capex,$ttm.SBCEquity
    }
}
'Quarter cash bridge use {0:F6}, excess {1:F6}, r {2:P4}, L {3:P6}, shares {4:F3}' -f
    (-$cashDelta),$excess,$r,$L,$shareCount

[decimal[]]$weighted = 0,0,0,0,0
[decimal]$probabilitySum = $DProbability
[decimal]$printedWeighted = 0
$finalRows = [ordered]@{}
$historicalStates = @{}
foreach ($id in $cases.Keys) {
    $scenario = $cases[$id]
    $probabilitySum += $scenario.Probability
    $stages = @(for ($number = 0; $number -le 4; $number++) { Invoke-ReviewValuation $scenario $number $r })
    $historicalStates[$id] = $stages
    for ($number = 0; $number -le 4; $number++) { $weighted[$number] += $scenario.Probability * $stages[$number].PerShare }
    $end = $stages[4]
    $minusRate = Invoke-ReviewValuation $scenario 4 ($r - [decimal]0.01)
    $plusRate = Invoke-ReviewValuation $scenario 4 ($r + [decimal]0.01)
    $noBorrow = Invoke-ReviewValuation $scenario 4 $r $false
    $frozen = Invoke-ReviewValuation $scenario 4 $r $true $true
    if ([Math]::Round($end.PerShare,4) -ne $publishedAmounts[$id][0] -or
        (Round-Cent $minusRate.PerShare) -ne $publishedAmounts[$id][1] -or
        (Round-Cent $plusRate.PerShare) -ne $publishedAmounts[$id][2] -or
        (Round-Cent $noBorrow.PerShare) -ne $publishedAmounts[$id][3] -or
        (Round-Cent $frozen.PerShare) -ne $publishedAmounts[$id][4]) {
        throw "Published valuation or sensitivity mismatch for $id."
    }
    'Outcome {0}, checkpoints {1}, opening NWC {2:F6}, P1 FCFE {3:F6}, annual PV {4:F6}, terminal {5:F6}, P11 investment {6:F6}, max balance residual {7:E2}' -f
        $id, (($stages.PerShare | ForEach-Object { '{0:F8}' -f $_ }) -join ' '),
        $end.OpeningNWC,$end.FirstFCFE,$end.AnnualPV,$end.Terminal,$end.P11Investment,$end.Balance
    'Sensitivity values {0:F8} {1:F8} {2:F8} {3:F8}' -f
        $minusRate.PerShare,$plusRate.PerShare,$noBorrow.PerShare,$frozen.PerShare
    $finalRows[$id] = [pscustomobject]@{ Name = $scenario.Name; Probability = $scenario.Probability; Value = (Round-Cent $end.PerShare) }
}
[decimal]$distressFactor = 1
for ($period = 1; $period -le 4; $period++) { $distressFactor *= 1 / (1 + $r) }
[decimal]$DUnfloored = ($DOperatingSales * $DOperatingMargin * (1 - $tax) / $r + $DRecoveryCash -
    $DPriorityClaims) * $distressFactor / $shareCount
[decimal]$DRecovery = [Math]::Max([decimal]0, $DUnfloored)
if ($DRecovery -ne 0) { throw 'Distressed case does not reconcile.' }
$finalRows.D = [pscustomobject]@{ Name = 'Financial Restructuring'; Probability = $DProbability; Value = (Round-Cent $DRecovery) }
'D equity per share unfloored {0:F8}, floored {1:F8}' -f $DUnfloored,$DRecovery

$refuteText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Raw -Encoding UTF8
$compareText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\05-compare.md') -Raw -Encoding UTF8
$weighText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\02-weigh.md') -Raw -Encoding UTF8
$modelText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\03-model.md') -Raw -Encoding UTF8
foreach ($id in $finalRows.Keys) {
    $row = $finalRows[$id]
    $header = '(?m)^\|\s*' + $id + '\s*\|\s*' + [regex]::Escape($row.Name) + '\s*\|\s*'
    $weighMatch = [regex]::Match($weighText, $header + '[^|\r\n]+\|\s*\*\*([0-9.]+)\*\*')
    if (-not $weighMatch.Success -or [decimal]::Parse($weighMatch.Groups[1].Value,$culture) -ne $row.Probability) {
        throw "Weigh table mismatch for $id."
    }
    $rowPattern = $header + '([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|'
    [decimal]$originalPrinted = 0
    [decimal]$correctedPrinted = 0
    if ($id -ne 'D') {
        $originalPrinted = Round-Cent $historicalStates[$id][0].PerShare
        $correctedPrinted = [Math]::Round($historicalStates[$id][4].PerShare,4)
    }
    $priorTables = @(
        @{ Text = $modelText; Value = $originalPrinted; Stage = 'Model' }
        @{ Text = $refuteText; Value = $correctedPrinted; Stage = 'Refute' }
        @{ Text = $compareText; Value = $correctedPrinted; Stage = 'Compare' }
    )
    foreach ($prior in $priorTables) {
        $match = [regex]::Match($prior.Text, $rowPattern)
        if (-not $match.Success -or [decimal]::Parse($match.Groups[1].Value,$culture) -ne $row.Probability -or
            [decimal]::Parse($match.Groups[2].Value,$culture) -ne $prior.Value) {
            throw "Published $($prior.Stage) table mismatch for $id."
        }
    }
}
$logFormat = '(?m)^\|\s*(R[1-4]|C7)\s*\|\s*([A-D])\s*\|\s*([0-9.]+)\s*\u2192\s*([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\u2192\s*\$([0-9.]+)\s*\|'
$seenLog = @{}
foreach ($entry in [regex]::Matches($refuteText + [Environment]::NewLine + $compareText, $logFormat)) {
    $finding = $entry.Groups[1].Value
    $id = $entry.Groups[2].Value
    $row = $finalRows[$id]
    $step = 5
    if ($finding -ne 'C7') { $step = [int]$finding.Substring(1) }
    [decimal]$before = $historicalStates[$id][$step - 1].PerShare
    [decimal]$after = $historicalStates[$id][[Math]::Min($step,4)].PerShare
    if ([decimal]::Parse($entry.Groups[3].Value, $culture) -ne $row.Probability -or
        [decimal]::Parse($entry.Groups[4].Value, $culture) -ne $row.Probability -or
        [decimal]::Parse($entry.Groups[5].Value, $culture) -ne (Round-Cent $before) -or
        [decimal]::Parse($entry.Groups[6].Value, $culture) -ne (Round-Cent $after)) {
        throw "Change log mismatch for $finding $id."
    }
    $seenLog["$finding-$id"] = $true
}
for ($number = 1; $number -le 5; $number++) {
    [decimal]$effect = 0
    if ($number -lt 5) { $effect = $weighted[$number] - $weighted[$number - 1] }
    if ([Math]::Round($effect,5) -ne $publishedEffects[$number - 1]) { throw "Finding effect mismatch, step $number." }
    $finding = "R$number"
    if ($number -eq 5) { $finding = 'C7' }
    foreach ($id in $cases.Keys) {
        $states = $historicalStates[$id]
        if ($number -eq 5 -or $states[$number].PerShare -ne $states[$number - 1].PerShare) {
            if (-not $seenLog.ContainsKey("$finding-$id")) { throw "Missing change log entry $finding $id." }
        }
    }
    'Finding {0} effect {1:+0.00000000;-0.00000000;0.00000000}' -f $finding,$effect
}
if ($seenLog.Count -ne 14) { throw 'Incorrect number of inherited change log rows.' }

if ([Math]::Abs($probabilitySum - 1) -gt [decimal]0.000000001 -or $finalRows.Count -ne 4) {
    throw 'Outcome count or probability mass does not reconcile.'
}
$names = @{}
$jsonLines = foreach ($id in $finalRows.Keys) {
    $row = $finalRows[$id]
    if ([string]::IsNullOrWhiteSpace($row.Name) -or $names.ContainsKey($row.Name) -or
        $row.Probability -le 0 -or $row.Probability % [decimal]0.05 -ne 0 -or $row.Value -lt 0) {
        throw "Outcome fields or probability step invalid for $id."
    }
    $names[$row.Name] = $true
    $printedWeighted += $row.Value * $row.Probability
    $encodedName = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $encodedName,
        $row.Probability.ToString('0.00',$culture),$row.Value.ToString('0.00',$culture)
}
$newLine = [Environment]::NewLine
$json = "[" + $newLine + ($jsonLines -join ("," + $newLine)) + $newLine + "]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $finalRows.Count) { throw 'JSON array does not match the table.' }
$i = 0
foreach ($key in $finalRows.Keys) {
    $actual = $parsed[$i]
    $row = $finalRows[$key]
    if (($actual.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $actual.name -cne $row.Name -or [decimal]$actual.probability -ne $row.Probability -or
        [decimal]$actual.fair_value -ne $row.Value -or $actual.probability -is [string] -or
        $actual.fair_value -is [string]) {
        throw "JSON contents do not match table row $key."
    }
    $i++
}
if ((Round-Cent $printedWeighted) -ne (Round-Cent $weighted[4])) { throw 'Rounding changes reported fair value.' }
'Weighted from full values {0:F8}, table {1:F8}, total probability {2:F9}, fair value {3:F2}, change-log rows checked {4}' -f
    $weighted[4],$printedWeighted,$probabilitySum,(Round-Cent $printedWeighted),$seenLog.Count
$json




