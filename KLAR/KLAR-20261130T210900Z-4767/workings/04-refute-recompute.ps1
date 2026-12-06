# Independent decimal reconstruction. Reads forecast inputs, not cash-flow
# schedules, from the archived model. No earlier script is loaded or executed.
param([string]$ArchivedModel = (Join-Path $PSScriptRoot '..\03-model.md'))
$ErrorActionPreference = 'Stop'

# Primary records: U.S. Treasury 2026-11-30, Damodaran 2026-11-01,
# FY25 20-F F-5/F-8, and Q3 2026 6-K statements pp. 3, 5, 8 and Notes 9–15.
$r = [decimal]0.0493 + [decimal]0.0441
$shares = [decimal]384.045881
$book = [ordered]@{
    Cash = [decimal]3536; Securities = [decimal]2796; Loans = [decimal]10001
    FinanceAssets = [decimal]518; Trade = [decimal]522; PPandE = [decimal]24
    Software = [decimal]323; Goodwill = [decimal]659; TaxAssets = [decimal]25
    Other = [decimal]535; Deposits = [decimal]12733; Warehouses = [decimal]569
    CreditNotes = [decimal]218; Hedges = [decimal]73; FinancialInstitutions = [decimal]352
    Senior = [decimal]457; TierTwo = [decimal]177; Paper = [decimal]100
    MerchantPayables = [decimal]1007; TradePayables = [decimal]484; OtherLiab = [decimal]393
    Common = [decimal]2363; Minority = [decimal]231
}
$fy = [decimal[]](3509,-230,-273,-294,125,157,3,27,-1032,809,794,667,73)
$ytdCurrent = [decimal[]](3063,-9,-55,-72,64,120,1,25,-383,754,579,524,179)
$ytdPrior = [decimal[]](2427,-218,-246,-247,102,124,1,21,2006,559,545,457,0)
# Cash flow signs and order: FVOCI, FVTPL, amortized loans, other financial
# assets, settlement receivables, notes, deposits, long securities, other.
$fyMoves = [decimal[]](-378,-413,-2787,0,-32,-32,2148,-852,-140)
$ytdCurrentMoves = [decimal[]](-930,170,-10,-568,-141,-5,700,-1266,212)
$ytdPriorMoves = [decimal[]](0,0,-1962,0,-32,1267,3189,-969,-150)
$historicalCapital = [decimal[]](2257,452,2684,757)
$historicalFinancingInterest = [decimal[]](35,49)
$q3Actual = @{ Gmv = [decimal]36053; NetSales = [decimal]1009; MarginDollars = [decimal]371; Ebit = [decimal]-53; DepositInterest = [decimal]79 }
$q3Prior = @{ NetSales = [decimal]903; MarginDollars = [decimal]281; Ebit = [decimal]-83 }
$courtAwardWithInterest = @{ SEK = [decimal]1400; DKK = [decimal]925; GBP = [decimal]1250 }
$researchExchangeRates = @{ SEK = [decimal]0.09699074; DKK = [decimal]0.14576643; GBP = [decimal]1.30482693 }
$trailingGmv = [decimal]38698 + 33691 + 36648 + 36053
$trailingTmd = [decimal]372 + 389 + 446 + 371
$annualGMVGuide = [decimal]150000
$quarter = [ordered]@{
    Gmv = [decimal]43600; FairShare = [decimal]0.15; Revenue = [decimal]1057
    TransactionMargin = [decimal]429; AdjEBIT = [decimal]110; CreditInterest = [decimal]211
    LiquidInterest = [decimal]55; SaleGain = [decimal]75; Processing = [decimal]257
    Provision = [decimal]218; NonLeaseDa = [decimal]18; Lease = [decimal]6
    Restructure = [decimal]3; Sbc = [decimal]42; Capex = [decimal]9
    MinorityProfit = [decimal]6
}
$cashTaxRate = [decimal]0.24
$cashTaxFloor = [decimal]0.012
$minorityProfit = [decimal]23
$capitalRatio = [decimal]0.14 / [decimal]0.1796
$openingCashWeight = [decimal]2 / 3
$legalChance = [decimal]0.60
$legalNet = [decimal]1500 * [decimal]0.55 * (1 - [decimal]0.206)
$legalPeriod = 4
$ftcCash = [decimal]16
$synchronyQuarter = @{ Net = [decimal]892; NoteInterest = [decimal]106; Tax = [decimal]289; Pretax = [decimal]1181; Equity = [decimal]16817; Notes = [decimal]7937 }
$scenarios = @(
    @{ ID='A'; Weight=[decimal]0.30; G=[decimal]0.03; R=[decimal]0.145; Interest=[decimal]0.06; TaxShield=[decimal]40 },
    @{ ID='B'; Weight=[decimal]0.10; G=[decimal]0.028; R=[decimal]0.12; Interest=[decimal]0.0625; TaxShield=[decimal]35 },
    @{ ID='C'; Weight=[decimal]0.35; G=[decimal]0.028; R=[decimal]0.13; Interest=[decimal]0.065; TaxShield=[decimal]35 },
    @{ ID='D'; Weight=[decimal]0.20; G=[decimal]0.02; R=[decimal]0.105; Interest=[decimal]0.07; TaxShield=[decimal]20 }
)
$defaultWeight = [decimal]0.05
$outcomeOrder = @('A','B','C','D','E')
$archive = Get-Content -LiteralPath $ArchivedModel -Encoding UTF8

function Assert-Close([decimal]$Actual, [decimal]$Expected, [string]$Message, [decimal]$Tolerance = [decimal]0.000001) {
    if ([math]::Abs($Actual - $Expected) -gt $Tolerance) { throw "$Message. Actual $Actual expected $Expected." }
}

function Get-DiscountVector([decimal]$Rate) {
    $denominator = [decimal]1
    for ($period = 1; $period -le 10; ++$period) {
        $denominator *= 1 + $Rate
        [decimal]1 / $denominator
    }
}

function Get-InputCells([string]$RowLabel) {
    $prefix = '| ' + $RowLabel + ' |'
    $matchingRow = @($archive | Where-Object { $_.StartsWith($prefix, [StringComparison]::Ordinal) })
    if ($matchingRow.Count -ne 1) { throw "Expected one driver row: $RowLabel" }
    $matchingRow[0].Trim('|').Split('|') | Select-Object -Skip 1 | ForEach-Object { $_.Trim() }
}

function Convert-Rates([string]$Text) {
    foreach ($item in $Text.Split('/')) {
        [decimal]::Parse($item.Trim().TrimEnd('%'), [Globalization.CultureInfo]::InvariantCulture) / 100
    }
}

$driverLabels = [ordered]@{
    FairMix = 'Fair Financing share of GMV'; Fee = 'Transaction and service fees / GMV'
    FairInterest = 'Fair Financing interest / own GMV'; ShortInterest = 'Other loan interest / non-Fair GMV'
    Gain = 'Loan gains / GMV'; LiquidInterest = 'Operating liquidity income / GMV'; Processing = 'Processing / GMV'
    Provision = 'Provision / GMV'; Funding = 'Operating funding / GMV'; Tech = 'Technology and product / revenue'
    Sales = 'Sales and marketing / revenue'; Service = 'Customer service / revenue'; Admin = 'Overhead including occupancy / revenue'
    Sbc = 'SBC / revenue'; Da = 'Non-lease D&A / revenue'; Capex = 'Cash capex / revenue'
    Wc = 'Net operating WC / revenue before capital guardrail'
}
$balanceLabels = [ordered]@{
    ShortLoans = 'Retained short-product loans / own GMV'; FairLoans = 'Retained Fair Financing loans / own GMV'
    OtherFinance = 'Other operating financial assets / GMV'
    LinkedFunding = 'Warehouse and credit-linked operating funding / GMV'
    Buffer = 'Operating liquidity / deposits'
}

for ($index = 0; $index -lt $scenarios.Count; ++$index) {
    $case = $scenarios[$index]
    $case.Drivers = @{}
    $case.Balance = @{}
    foreach ($key in $driverLabels.Keys) {
        $cells = @(Get-InputCells $driverLabels[$key])
        $case.Drivers[$key] = @(Convert-Rates $cells[$index])
    }
    foreach ($key in $balanceLabels.Keys) {
        $cells = @(Get-InputCells $balanceLabels[$key])
        $case.Balance[$key] = Convert-Rates $cells[$index]
    }
    $growthLine = @($archive | Where-Object { $_ -match ('^\| ' + $case.ID + ' \| [0-9.]+ \| [0-9.]+ /') })
    if ($growthLine.Count -ne 1) { throw "Missing growth input for $($case.ID)." }
    $case.Growth = @(Convert-Rates (($growthLine[0].Trim('|').Split('|') | Select-Object -Skip 1) -join ' / '))
}

$rateCheck = @(Get-DiscountVector ([decimal]0.10))
Assert-Close $rateCheck[1] (1 / [decimal]1.21) 'Known discount check' 0
Assert-Close ($scenarios[0].Weight+$scenarios[1].Weight+$scenarios[2].Weight+$scenarios[3].Weight+$defaultWeight) 1 'Outcome probabilities' 0
Assert-Close $r ([decimal]0.0934) 'Published rates' 0

$ttm = for ($index = 0; $index -lt $fy.Count; ++$index) { $fy[$index] + ($ytdCurrent[$index] - $ytdPrior[$index]) }
$ttmMoves = [decimal[]]@(for ($index = 0; $index -lt $fyMoves.Count; ++$index) { $fyMoves[$index] + $ytdCurrentMoves[$index] - $ytdPriorMoves[$index] })
$loanInvestment = -($ttmMoves[0]+$ttmMoves[1]+$ttmMoves[2])
$tradeAndOther = -($ttmMoves[4]+$ttmMoves[8])
$broadInvestment = [decimal]0
foreach ($move in $ttmMoves) { $broadInvestment -= $move }
$revenueBase = $ttm[0]
$initialLoans = $book.Loans
$liquidAssets = $book.Cash + $book.Securities
$linkedFunding = $book.Warehouses + $book.CreditNotes
$allTradePayables = $book.MerchantPayables + $book.TradePayables
$balanceSheetsGrossAssets = $liquidAssets + $initialLoans + $book.FinanceAssets + $book.Trade + $book.PPandE + $book.Software + $book.Goodwill + $book.TaxAssets + $book.Other
$financingDebt = $book.Senior + $book.TierTwo + $book.Paper + ($book.FinancialInstitutions - $book.CreditNotes)
$initialOpLiabs = $book.Deposits + $linkedFunding + $book.Hedges + $allTradePayables + $book.OtherLiab
$investedCapital = $balanceSheetsGrossAssets - $initialOpLiabs
$fractionDebt = $financingDebt / $investedCapital
Assert-Close $balanceSheetsGrossAssets 18939 'Reported gross assets' 0
Assert-Close $investedCapital ($financingDebt + $book.Common + $book.Minority) 'Reported capital identity' 0
$quarter.GrossFinCost = $financingDebt * [decimal]0.06 / 4
$quarter.Funding = $quarter.Revenue - $quarter.TransactionMargin - $quarter.Processing - $quarter.Provision - $quarter.GrossFinCost
$quarter.Fees = $quarter.Revenue - $quarter.CreditInterest - $quarter.LiquidInterest - $quarter.SaleGain
$quarter.Fair = $quarter.Gmv * $quarter.FairShare
$quarter.ReportedEbit = $quarter.AdjEBIT - $quarter.Sbc - $quarter.NonLeaseDa - $quarter.Lease - $quarter.Restructure
$quarter.Ebit = $quarter.ReportedEbit + $quarter.GrossFinCost + $quarter.Restructure
$quarter.TotalOpex = $quarter.Revenue - $quarter.Processing - $quarter.Provision - $quarter.Funding - $quarter.Ebit
$openingNetIncome = ($quarter.ReportedEbit * (1-$cashTaxRate) - $quarter.MinorityProfit) * $openingCashWeight
$openingFixed = $book.PPandE + $book.Software + ($quarter.Capex - $quarter.NonLeaseDa) * $openingCashWeight
$openingCommon = $book.Common + $openingNetIncome
$openingWorking = $openingCommon + $book.Minority + $financingDebt - $openingFixed - $book.Goodwill - $book.TaxAssets
$tangibleCommon = $book.Common - $book.Software - $book.Goodwill - $book.TaxAssets

function Get-NeutralRatios($Case,[int]$Period) {
    $result = @{}
    foreach ($key in $Case.Drivers.Keys) {
        $inputRates = $Case.Drivers[$key]
        if ($Period -le 4) {
            $back = ([decimal]4 - $Period) / 3
            $result[$key] = $back*$inputRates[0] + (1-$back)*$inputRates[1]
        } else {
            $back = ([decimal]10 - $Period) / 6
            $result[$key] = $back*$inputRates[1] + (1-$back)*$inputRates[2]
        }
    }
    $result
}

function Get-OperatingAmounts([decimal]$Gmv,$Inputs) {
    $fairGmv = $Gmv * $Inputs.FairMix
    $fees = $Gmv * $Inputs.Fee
    $creditInterest = $fairGmv*$Inputs.FairInterest + ($Gmv-$fairGmv)*$Inputs.ShortInterest
    $gain = $Gmv * $Inputs.Gain
    $liquidInterest = $Gmv * $Inputs.LiquidInterest
    $rev = $fees+$creditInterest+$gain+$liquidInterest
    $process = $Gmv*$Inputs.Processing
    $losses = $Gmv*$Inputs.Provision
    $funding = $Gmv*$Inputs.Funding
    $cashCosts = $rev*($Inputs.Tech+$Inputs.Sales+$Inputs.Service+$Inputs.Admin+$Inputs.Sbc)
    $da = $rev*$Inputs.Da
    $ebit = $rev-$process-$losses-$funding-$cashCosts-$da
    [ordered]@{
        Gmv=$Gmv; Fair=$fairGmv; Fees=$fees; LoanInt=$creditInterest; Gain=$gain; LiquidInt=$liquidInterest; Revenue=$rev
        Processing=$process; Provision=$losses; Funding=$funding; Opex=$cashCosts+$da; Ebit=$ebit
        Da=$da; Capex=$rev*$Inputs.Capex
    }
}

function Get-Value($Case, [decimal]$Rate, [bool]$NoDebt, [bool]$Hold, [decimal]$PayableAdjustment) {
    $dfs = @(Get-DiscountVector $Rate)
    $L = $fractionDebt
    if ($NoDebt) { $L = [decimal]0 }
    $terminalRatios = Get-NeutralRatios $Case 10
    $unitTerminal = Get-OperatingAmounts 1 $terminalRatios
    $targetTerminalWC = ((1+$Case.G)*$unitTerminal.Ebit*(1-$cashTaxRate)/$Case.R -
        (1+$Case.G)*($unitTerminal.Capex-$unitTerminal.Da)/$Case.G)/$unitTerminal.Revenue
    $retainedDebt = $financingDebt
    $retainedCommon = $openingCommon
    $fixed = $openingFixed
    $oldWC = $openingWorking
    $carry = $Case.TaxShield
    $gmv = $annualGMVGuide
    $explicitPV = [decimal]0
    $maxBalance = [decimal]0
    $schedule = @()

    for ($period = 1; $period -le 10; ++$period) {
        $gmv *= 1 + $Case.Growth[$period-1]
        $inputs = Get-NeutralRatios $Case $period
        if ($period -gt 4) {
            $quarterWeight = ([decimal]10 - $period) / 6
            $inputs.Wc = $quarterWeight*$Case.Drivers.Wc[1] + (1-$quarterWeight)*$targetTerminalWC
        }
        $x = Get-OperatingAmounts $gmv $inputs
        if ($period -eq 1) {
            $stub = @{
                Gmv=$quarter.Gmv; Fair=$quarter.Fair; Fees=$quarter.Fees; LoanInt=$quarter.CreditInterest; Gain=$quarter.SaleGain
                LiquidInt=$quarter.LiquidInterest; Revenue=$quarter.Revenue; Processing=$quarter.Processing
                Provision=$quarter.Provision; Funding=$quarter.Funding; Opex=$quarter.TotalOpex
                Ebit=$quarter.Ebit; Da=$quarter.NonLeaseDa; Capex=$quarter.Capex
            }
            foreach ($key in @($x.Keys)) { $x[$key] = ([decimal]11*$x[$key] + [decimal]4*$stub[$key])/12 }
            $gmv = $x.Gmv
        }
        if ($Hold -and $period -gt 4) {
            $x.Ebit = $x.Revenue*$p4Margin
            $x.Opex = $x.Revenue-$x.Processing-$x.Provision-$x.Funding-$x.Ebit
            $x.Capex = $x.Revenue*$p4Capex
            $x.Da = $x.Revenue*$p4Da
            $inputs.Wc = $p4Working
        }

        $phase = [decimal]$period / 10
        $loans = (1-$phase)*$x.Gmv*$initialLoans/$trailingGmv + $phase*($x.Fair*$Case.Balance.FairLoans+($x.Gmv-$x.Fair)*$Case.Balance.ShortLoans)
        $baseWC = $x.Revenue*$inputs.Wc + $PayableAdjustment
        $fixed += $x.Capex-$x.Da
        $minimumEquity = $tangibleCommon*$capitalRatio*($loans/$initialLoans) + $book.Goodwill+$book.TaxAssets+$fixed*$book.Software/($book.PPandE+$book.Software)
        $need = $baseWC-$oldWC+$x.Capex-$x.Da
        $cashConstraint = [math]::Max([decimal]0,($minimumEquity-$retainedCommon)/(1-$L)-$need)
        $wc = $baseWC+$cashConstraint
        if ($period -eq 4) {
            $p4Margin = $x.Ebit/$x.Revenue
            $p4Capex = $x.Capex/$x.Revenue
            $p4Da = $x.Da/$x.Revenue
            $p4Working = ($wc-$PayableAdjustment)/$x.Revenue
        }
        $deltaWC = $wc-$oldWC
        $investment = $deltaWC+$x.Capex-$x.Da
        $borrow = $L*$investment
        $interest = $retainedDebt*$Case.Interest
        $pbt = $x.Ebit-$interest
        $cashFloor = $cashTaxFloor*$x.Revenue
        $grossTax = [math]::Max($pbt*$cashTaxRate,$cashFloor)
        $benefit = [math]::Min($carry,[math]::Min([decimal]12,[decimal]0.35*($grossTax-$cashFloor)))
        $carry -= $benefit
        $tax = $grossTax-$benefit
        $net = $pbt-$tax-$minorityProfit
        $ocf = $net+$x.Da-$x.Capex-$deltaWC+$borrow
        $retainedCommon += $net-$ocf
        $retainedDebt += $borrow

        $revMultiple = $x.Revenue/$revenueBase
        $otherFin = (1-$phase)*$x.Gmv*$book.FinanceAssets/$trailingGmv + $phase*$x.Gmv*$Case.Balance.OtherFinance
        $otherLiabilities = ($book.OtherLiab-$PayableAdjustment+$book.Hedges+$allTradePayables)*$revMultiple +
            (1-$phase)*$x.Gmv*$linkedFunding/$trailingGmv + $phase*$x.Gmv*$Case.Balance.LinkedFunding
        $otherCurrentAssets = ($book.Trade+$book.Other)*$revMultiple+$otherFin
        $operatingLiquidityRatio = (1-$phase)*$liquidAssets/$book.Deposits + $phase*$Case.Balance.Buffer
        $customerDeposits = ($loans+$otherCurrentAssets-$otherLiabilities-$wc)/(1-$operatingLiquidityRatio)
        $liquid = $operatingLiquidityRatio*$customerDeposits
        $assets = $loans+$otherCurrentAssets+$liquid+$fixed+$book.Goodwill+$book.TaxAssets
        $claims = $customerDeposits+$otherLiabilities+$retainedDebt+$retainedCommon+$book.Minority
        $maxBalance = [math]::Max($maxBalance,[math]::Abs($assets-$claims))
        Assert-Close $assets $claims "$($Case.ID) period $period balance"
        Assert-Close $x.Revenue ($x.Fees+$x.LoanInt+$x.Gain+$x.LiquidInt) "$($Case.ID) period $period revenue"
        Assert-Close $x.Ebit ($x.Revenue-$x.Processing-$x.Provision-$x.Funding-$x.Opex) "$($Case.ID) period $period EBIT"
        $explicitPV += $ocf*$dfs[$period-1]
        $schedule += [pscustomobject]@{
            Period=$period; Gmv=$x.Gmv; Fair=$x.Fair; Fees=$x.Fees; LoanInt=$x.LoanInt; Gain=$x.Gain; LiquidInt=$x.LiquidInt
            Revenue=$x.Revenue; EBIT=$x.Ebit; Margin=$x.Ebit/$x.Revenue
            TradeMargin=$x.Revenue-$x.Processing-$x.Provision-$x.Funding; Processing=$x.Processing
            Provision=$x.Provision; Funding=$x.Funding; Tax=$tax; Interest=$interest; NI=$net; DandA=$x.Da; Capex=$x.Capex
            WC=$wc; ChangeWC=$deltaWC; CapitalBuffer=$cashConstraint; Borrow=$borrow; OwnerCash=$ocf; Discount=$dfs[$period-1]
            Loans=$loans; Liquidity=$liquid; Assets=$assets; Deposits=$customerDeposits; OLiabs=$otherLiabilities
            Common=$retainedCommon; Debt=$retainedDebt
        }
        $oldWC = $wc
    }

    $p10 = $schedule[9]
    $revenue11 = $p10.Revenue*(1+$Case.G)
    $ebit11 = $p10.EBIT*(1+$Case.G)
    $nopat = $ebit11*(1-$cashTaxRate)
    $terminalInvestment = $nopat*$Case.G/$Case.R
    $ratioInvest = ($p10.WC-$PayableAdjustment)*$Case.G + ($p10.Capex-$p10.DandA)*(1+$Case.G)
    if (-not $Hold -and -not $NoDebt) { Assert-Close $terminalInvestment $ratioInvest "$($Case.ID) terminal capital" }
    $pbt11 = $ebit11-$p10.Debt*$Case.Interest
    $tax11 = [math]::Max($revenue11*$cashTaxFloor,$pbt11*$cashTaxRate)
    $owner11 = $pbt11-$tax11-$minorityProfit-(1-$L)*$terminalInvestment
    $pvTerminal = $dfs[9]*$owner11/($Rate-$Case.G)
    $pvLegal = $legalChance*$legalNet*$dfs[$legalPeriod-1]
    $perShare = ($explicitPV+$pvTerminal+$pvLegal)/$shares
    [pscustomobject]@{
        ID=$Case.ID; Value=[math]::Max([decimal]0,$perShare); Unfloored=$perShare; Rows=$schedule
        Explicit=$explicitPV; TerminalPV=$pvTerminal; LegalPV=$pvLegal; MaxBalance=$maxBalance
        Ebit11=$ebit11; Nopat11=$nopat; Investment11=$terminalInvestment; Debt11=$L*$terminalInvestment
        OCF11=$owner11; TV10=$owner11/($Rate-$Case.G); WC10=$p10.WC; HoldRatioInvest=$ratioInvest
    }
}

function Get-Estate([decimal]$Rate) {
    $dfs = @(Get-DiscountVector $Rate)
    $proxyLiquid = $liquidAssets + $openingNetIncome - ($openingFixed-$book.PPandE-$book.Software)
    $losses = $initialLoans*[decimal]0.18+$book.Goodwill+($openingFixed-$book.PPandE)*[decimal]0.70+
        $book.FinanceAssets*[decimal]0.20+$book.Other*[decimal]0.20+$proxyLiquid*[decimal]0.01+$book.TaxAssets
    $shortfall = ($openingCommon-$losses-275)*$dfs[1]
    $legal = $legalNet*$dfs[$legalPeriod-1]
    $noRecovery = [math]::Max([decimal]0,$shortfall)
    $withRecovery = [math]::Max([decimal]0,$shortfall+$legal)
    [pscustomobject]@{ Value=((1-$legalChance)*$noRecovery+$legalChance*$withRecovery)/$shares;
        BaseShortfall=$shortfall; WithLegal=$shortfall+$legal; Unfloored=($shortfall+$legalChance*$legal)/$shares }
}

function Convert-PrintedAmounts([string]$InputCell) {
    foreach ($component in $InputCell.Split('/')) {
        $entry = $component.Trim().Replace(',', '').Replace('−', '-').Replace('(', '-').TrimEnd(')', '%')
        [decimal]::Parse($entry, [Globalization.CultureInfo]::InvariantCulture)
    }
}

function Confirm-PrintedSchedule($Case, $Rows) {
    $heading = '### ' + $Case.ID + ' '
    $startLine = 0
    while ($startLine -lt $archive.Length -and -not $archive[$startLine].StartsWith($heading)) { ++$startLine }
    if ($startLine -eq $archive.Length) { throw "Missing case schedule $($Case.ID)." }
    $endLine = $startLine + 1
    while ($endLine -lt $archive.Length -and -not $archive[$endLine].StartsWith('### ')) { ++$endLine }
    $printedRows = @($archive[$startLine..($endLine - 1)] | Where-Object { $_ -match '^\| [0-9]+ \|' })
    if ($printedRows.Count -ne 20) { throw "Expected 20 schedule rows for $($Case.ID)." }
    for ($i = 0; $i -lt 10; ++$i) {
        $income = @($printedRows[$i].Trim('|').Split('|') | ForEach-Object { Convert-PrintedAmounts $_ })
        $sheet = @($printedRows[$i+10].Trim('|').Split('|') | ForEach-Object { Convert-PrintedAmounts $_ })
        $row = $Rows[$i]
        $incomeExpected = @($row.Period,$row.Gmv,$row.Fair,$row.Fees,$row.LoanInt,$row.Gain,$row.LiquidInt,$row.Revenue,$row.EBIT,($row.Margin*100),
            $row.Interest,$row.Tax,$row.NI,$row.DandA,$row.Capex,$row.ChangeWC,$row.Borrow,$row.OwnerCash)
        $sheetExpected = @($row.Period,$row.Loans,$row.Liquidity,($row.Assets-$row.Loans-$row.Liquidity),$row.Assets,$row.Deposits,$row.OLiabs,$row.Debt,$row.Common,$row.WC)
        if ($income.Count -ne $incomeExpected.Count -or $sheet.Count -ne $sheetExpected.Count) { throw "Unexpected number of fields for $($Case.ID)." }
        for ($j = 0; $j -lt $income.Count; ++$j) {
            $tolerance = if ($j -eq 9) { [decimal]0.00500001 } else { [decimal]0.50000001 }
            Assert-Close $income[$j] $incomeExpected[$j] "$($Case.ID) published P$($i+1) income field $j" $tolerance
        }
        for ($j = 0; $j -lt $sheet.Count; ++$j) {
            Assert-Close $sheet[$j] $sheetExpected[$j] "$($Case.ID) published P$($i+1) balance field $j" ([decimal]0.50000001)
        }
    }
}

$syncTax = $synchronyQuarter.Tax/$synchronyQuarter.Pretax
$syncCapitalReturn = 4*($synchronyQuarter.Net + $synchronyQuarter.NoteInterest*(1-$syncTax))/($synchronyQuarter.Equity+$synchronyQuarter.Notes)
Write-Output ('Synchrony Q3 annualized like-classified capital-return proxy {0:P3}.' -f $syncCapitalReturn)
$fy24Capital = $historicalCapital[0]+$historicalCapital[1]
$fy25Capital = $historicalCapital[2]+$historicalCapital[3]
$fy25Return = ($fy[1]+$historicalFinancingInterest[0])/(($fy24Capital+$fy25Capital)/2)
$ltmReturn = ($ttm[1]+$historicalFinancingInterest[1])*(1-$cashTaxRate)/(($fy25Capital+$investedCapital)/2)
$depositCostProxy = 4*$q3Actual.DepositInterest/$book.Deposits
$quarterIncrementalEbit = ($q3Actual.Ebit-$q3Prior.Ebit)/($q3Actual.NetSales-$q3Prior.NetSales)
$q3RunRate = 4*$q3Actual.NetSales
$courtUsd = $courtAwardWithInterest.SEK*$researchExchangeRates.SEK + $courtAwardWithInterest.DKK*$researchExchangeRates.DKK + $courtAwardWithInterest.GBP*$researchExchangeRates.GBP
Write-Output ('FY25 / LTM operating ROIC {0:P2} / {1:P2}. Klarna deposit cost proxy {2:P2}; Q3 YoY incremental reported EBIT / revenue {3:P2}, revenue annualization {4}; court award rounded USD proxy {5:F3}.' -f $fy25Return,$ltmReturn,$depositCostProxy,$quarterIncrementalEbit,$q3RunRate,$courtUsd)
Write-Output ('LTM rev/EBIT/net/common/D&A/SBC/tangible capex/intangible capex/CFO/processing/provision/funding/sale = {0}' -f ($ttm -join '/'))
Write-Output "LTM working-capital movement, loans $loanInvestment, trade/other $tradeAndOther, and broad cash movement $broadInvestment."
Write-Output "LTM GMV $trailingGmv, TMD $trailingTmd, September gross assets $balanceSheetsGrossAssets, operating capital $investedCapital, financing debt $financingDebt, L $fractionDebt, r $r."
Write-Output "Q4 estimated reported EBIT $($quarter.ReportedEbit), normalized $($quarter.Ebit), valuation-date retained earnings $openingNetIncome, net operating WC $openingWorking."
$oldTotal = [decimal]0
$correctedTotal = [decimal]0
foreach ($case in $scenarios) {
    $original = Get-Value $case $r $false $false 0
    Confirm-PrintedSchedule $case $original.Rows
    $corrected = Get-Value $case $r $false $false $ftcCash
    $low = Get-Value $case ($r-[decimal]0.01) $false $false $ftcCash
    $high = Get-Value $case ($r+[decimal]0.01) $false $false $ftcCash
    $without = Get-Value $case $r $true $false $ftcCash
    $held = Get-Value $case $r $false $true $ftcCash
    $oldTotal += $case.Weight*$original.Value
    $correctedTotal += $case.Weight*$corrected.Value
    Write-Output ('{0} original {1:F6}, corrected {2:F6}, weighted change {3:F6}, low/high/no debt/hold {4:F6}/{5:F6}/{6:F6}/{7:F6}, max balance error {8:G}' -f $case.ID,$original.Value,$corrected.Value,($case.Weight*($corrected.Value-$original.Value)),$low.Value,$high.Value,$without.Value,$held.Value,$corrected.MaxBalance)
    Write-Output ('   P11 original NOPAT/invest/borrow/OCF/TV: {0:F3}/{1:F3}/{2:F3}/{3:F3}/{4:F3}. Corrected: {5:F3}/{6:F3}/{7:F3}/{8:F3}/{9:F3}. PV explicit/terminal/legal {10:F3}/{11:F3}/{12:F3}.' -f $original.Nopat11,$original.Investment11,$original.Debt11,$original.OCF11,$original.TV10,$corrected.Nopat11,$corrected.Investment11,$corrected.Debt11,$corrected.OCF11,$corrected.TV10,$corrected.Explicit,$corrected.TerminalPV,$corrected.LegalPV)
    $p1=$original.Rows[0]; $p4=$original.Rows[3]; $p10=$original.Rows[9]
    Write-Output ('   P1 rev/EBIT/provision {0:F2}/{1:F2}/{2:F2}; P1->P4 EBIT/revenue {3:P2}, WC/revenue {4:P2}; P4->P10 EBIT/revenue {5:P2}, WC/revenue {6:P2}.' -f $p1.Revenue,$p1.EBIT,$p1.Provision,(($p4.EBIT-$p1.EBIT)/($p4.Revenue-$p1.Revenue)),(($p4.WC-$p1.WC)/($p4.Revenue-$p1.Revenue)),(($p10.EBIT-$p4.EBIT)/($p10.Revenue-$p4.Revenue)),(($p10.WC-$p4.WC)/($p10.Revenue-$p4.Revenue)))
    Write-Output ('   Original P1–P10 owner cash, directly rebuilt: {0}' -f (($original.Rows | ForEach-Object { $_.OwnerCash.ToString('F1') }) -join '/'))
    Write-Output ('   Corrected P1-P10 owner cash: {0}; P1 delta WC {1:F2}; P10 margin {2:P2}, revenue growth {3:P2}; held-ratio mechanical R {4:P2}.' -f (($corrected.Rows | ForEach-Object { $_.OwnerCash.ToString('F1') }) -join '/'),($corrected.Rows[0].ChangeWC-$p1.ChangeWC),$p10.Margin,($p10.Revenue/$original.Rows[8].Revenue-1),($case.G*$held.Nopat11/$held.HoldRatioInvest))
    Write-Output ('   P1/P4/P10 net operating expense {0:F1}/{1:F1}/{2:F1}; P1/P4/P10 adjusted trading contribution {3:F1}/{4:F1}/{5:F1}; P4/P10 deposits {6:F1}/{7:F1}.' -f ($p1.TradeMargin-$p1.EBIT),($p4.TradeMargin-$p4.EBIT),($p10.TradeMargin-$p10.EBIT),$p1.TradeMargin,$p4.TradeMargin,$p10.TradeMargin,$p4.Deposits,$p10.Deposits)
}
$estate = Get-Estate $r
Write-Output ('E unfloored {0:F6}; with/without favorable legal PV residual {1:F2}/{2:F2}; floored {3:F6}' -f $estate.Unfloored,$estate.WithLegal,$estate.BaseShortfall,$estate.Value)
$oldTotal += $defaultWeight*$estate.Value
$correctedTotal += $defaultWeight*$estate.Value
Write-Output ('Overall original {0:F6}; corrected {1:F6}; change {2:F6}' -f $oldTotal,$correctedTotal,($correctedTotal-$oldTotal))
