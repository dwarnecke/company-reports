$ErrorActionPreference = 'Stop'

# September filings and November guidance, USD millions. Fiscal days follow the annual filing.
$treasury = 0.0508d
$premium = 0.0462d
$growth = 0.025d
$latestCash = 249.908d
$minimumCash = 140d
$shareCount = 185.203126d + 0.027999d + 1.606456d
$dividend = 185.203126d * 0.249d
$tradeAr = 1004.899d
$inventory = 2068.292d
$prepaid = 215.628d
$tradePayables = 1156.257d
$ownedPpe = 1308.420d
$netOwnedAssets = $ownedPpe + 2983.727d + 857.264d
$netOther = 3.094d + 35.462d + 88.676d - 27.415d - 367.213d - 103.621d - 37.069d
$hedgedDebt = 390.593d + 3590.220d - 3.9d
$priorWC = $tradeAr + $inventory + $prepaid - $tradePayables
$debtShare = $hedgedDebt / ($minimumCash + $priorWC + $netOwnedAssets + $netOther)
# The filing confirms the $500m loan payoff. A $35m residual sweep keeps the original net cash bridge.
$openingDebt = $hedgedDebt - 500d - 35d
$q4Sales = (5400d + 5500d) / 2d - 4215.067d
$q4TimeFraction = 30d / 98d
$fy27TimeFraction = 335d / 364d
$q4CoreEbit = 5450d * 0.20d - 915.4d - 18d
$q4LeaseDepreciationRate = 35.678d / 4215.067d
$q4OperatingReclass = $q4Sales * ($q4LeaseDepreciationRate - 0.013d - 0.0058d)
$q4Capex = 5450d * 0.03d - 78.495d
$credit = @(10d,7d,4d,2d,0d,0d,0d,0d,0d,0d)
$acquiredDa = @(44d,42d,38d,33d,27d,22d,17d,12d,8d,4d)
$reserve = @(0d,0d,0d,0d,0d,0d,0d,0.004d,0.009d,0.015d)

# Driver series transcribed from the model input assumptions, without its forecast outputs.
$outcomes = @(
    @{
        Id='A'; Name='Integrated Basics'; Probability=0.45d; Moat=$true; W27=2670d; R27=2830d
        W=@(.045d,.025d,.023d,.019d,.010d,.010d,.010d,.010d,.010d)
        Retail=@(.050d,.030d,.028d,.024d,.018d,.016d,.016d,.014d,.011d)
        WPrice=.014d; RPrice=.013d; Marketing=0d
        Savings=@(.32d,.73d,1d,1d,.97d,.94d,.85d,.92d,.92d,.92d)
        Conversion=@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        CashExit=@(40d,22d,8d,0d,0d,0d,0d,0d,0d,0d)
        Capex=@(.024d,.036d,.034d,.031d,.030d,.030d,.023d,.030d,.033d,.032d)
        Tax=.180d; DebtRate=.055d; ARExtra=0d; Size5=6200d; Size10=7000d
    }
    @{
        Id='B'; Name='Retail Share Gains'; Probability=0.20d; Moat=$true; W27=2780d; R27=3000d
        W=@(.043d,.042d,.032d,.026d,.021d,.019d,.017d,.015d,.014d)
        Retail=@(.085d,.075d,.060d,.050d,.045d,.041d,.037d,.032d,.027d)
        WPrice=.017d; RPrice=.016d; Marketing=.010d
        Savings=@(.37d,.83d,1.15d,1.18d,1.17d,1.15d,1.04d,1.12d,1.12d,1.12d)
        Conversion=@(0d,-.002d,-.003d,-.004d,-.005d,-.006d,-.006d,-.007d,-.007d,-.007d)
        CashExit=@(42d,23d,9d,0d,0d,0d,0d,0d,0d,0d)
        Capex=@(.030d,.047d,.044d,.042d,.040d,.039d,.028d,.037d,.039d,.036d)
        Tax=.188d; DebtRate=.053d; ARExtra=.006d; Size5=7300d; Size10=9200d
    }
    @{
        Id='C'; Name='Cost Parity'; Probability=0.15d; Moat=$false; W27=2540d; R27=2750d
        W=@(-.010d,-.018d,-.010d,0d,.010d,.008d,.006d,.006d,.006d)
        Retail=@(.004d,.004d,.006d,.007d,.008d,.008d,.008d,.008d,.008d)
        WPrice=.004d; RPrice=.007d; Marketing=-.003d
        Savings=@(.20d,.25d,.18d,.08d,0d,0d,0d,0d,0d,0d)
        Conversion=@(.003d,.007d,.013d,.017d,.018d,.018d,.018d,.017d,.017d,.017d)
        CashExit=@(50d,40d,22d,14d,0d,0d,0d,0d,0d,0d)
        Capex=@(.023d,.028d,.024d,.024d,.024d,.024d,.020d,.024d,.026d,.026d)
        Tax=.193d; DebtRate=.067d; ARExtra=.005d; Size5=5200d; Size10=5600d
    }
    @{
        Id='D'; Name='Distributor Reset'; Probability=0.15d; Moat=$true; W27=2340d; R27=2790d
        W=@(-.060d,.034d,.035d,.030d,.018d,.015d,.015d,.012d,.010d)
        Retail=@(.047d,.030d,.028d,.024d,.018d,.016d,.016d,.014d,.011d)
        WPrice=.009d; RPrice=.013d; Marketing=0d
        Savings=@(.27d,.55d,.73d,.78d,.79d,.80d,.72d,.78d,.78d,.78d)
        Conversion=@(.008d,.011d,.009d,.006d,.004d,.004d,.004d,.004d,.004d,.004d)
        CashExit=@(105d,65d,9d,0d,0d,0d,0d,0d,0d,0d)
        Capex=@(.023d,.030d,.029d,.028d,.028d,.028d,.021d,.028d,.031d,.030d)
        Tax=.184d; DebtRate=.062d; ARExtra=.010d; Size5=5600d; Size10=6500d
    }
)

function Measure-OperatingCase ($case, [decimal]$rate, [string]$test, $changes) {
    $discountFactor = 1d
    $debt = $openingDebt + $changes.DebtAdd
    $loanShare = ($hedgedDebt + $changes.DebtAdd) / ($minimumCash + $priorWC + $netOwnedAssets + $netOther + $changes.CapitalAdd)
    $workingCapital = $priorWC - 30d + $changes.CapitalAdd
    $longCapital = $netOwnedAssets - 8d
    $otherCapital = $netOther
    $bookEquity = $minimumCash + $workingCapital + $longCapital + $otherCapital - $debt
    $salesW = $q4Sales * $q4TimeFraction * 0.48d + $case.W27 * $fy27TimeFraction
    $salesR = $q4Sales * $q4TimeFraction * 0.52d + $case.R27 * $fy27TimeFraction
    $priceW = 1d
    $priceR = 1d
    $costIndex = 1d
    $return = $rate
    if ($case.Moat) { $return = 0.13d }
    $annual = [System.Collections.Generic.List[object]]::new()
    $pvYears = 0d

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        if ($i -gt 0) {
            $salesW *= (1d + $case.W[$i - 1]) * (1d + $case.WPrice)
            $salesR *= (1d + $case.Retail[$i - 1]) * (1d + $case.RPrice)
            $priceW *= 1d + $case.WPrice
            $priceR *= 1d + $case.RPrice
            $costIndex *= 1.012d
        }
        $normalSales = $salesW + $salesR
        $w = $salesW
        $retail = $salesR
        $pW = $priceW
        $pR = $priceR
        $markdown = 0d
        $stockStress = 0d
        switch ($period) {
            6 { $wPeak = $w; $rPeak = $retail; $wPeakPrice = $pW; $rPeakPrice = $pR }
            7 {
                $wTrough = $wPeak * .68d; $rTrough = $rPeak * .86d
                $w = $wTrough; $retail = $rTrough
                $pW = $wPeakPrice * .942d; $pR = $rPeakPrice * .942d
                $markdown = .029d; $stockStress = .035d
            }
            8 {
                $w = .40d * $wTrough + .60d * $w
                $retail = .40d * $rTrough + .60d * $retail
                $pW *= .982d; $pR *= .982d
                $markdown = .007d; $stockStress = .010d
            }
        }
        $sales = $w + $retail
        $wholesaleCostSales = $w / $pW * $costIndex
        $retailCostSales = $retail / $pR * $costIndex
        $cotton = 0d
        if ($period -le 2) { $cotton = .008d / $period }
        $gross = $sales * (1d - $markdown) - $normalSales * .135d -
            $wholesaleCostSales * (.541d + $cotton + $case.Conversion[$i]) -
            $retailCostSales * (.550d + $cotton + $case.Conversion[$i])
        $stockComp = $sales * .0075d
        $operatingProfit = $gross - $normalSales * (.057d + $reserve[$i]) - $stockComp -
            $sales * .0058d - $w * .068d - $retail * (.102d + $case.Marketing) + 120d * $case.Savings[$i]
        if ($period -eq 1) {
            $operatingProfit = $operatingProfit * (1d - $q4Sales * $q4TimeFraction / $sales) +
                ($q4CoreEbit + $changes.StubReclass) * $q4TimeFraction
        }
        $tradePenalty = $case.ARExtra
        if ($case.Id -eq 'D' -and $period -lt 3) { $tradePenalty += .035d }
        $ar = $w * (.160d + $tradePenalty) + $retail * .190d
        $stock = $w * (.302d + $stockStress) + $retail * (.402d + $stockStress)
        $payable = .198d * $sales
        $prepayment = .030d * $sales
        $netTrade = $ar + $stock + $prepayment - $payable
        $da = .0255d * $normalSales + $acquiredDa[$i]
        $capex = $case.Capex[$i] * $sales
        if ($period -eq 1) { $capex += $q4TimeFraction * ($q4Capex - $q4Sales * $case.Capex[$i]) }
        if ($period -ge 9) {
            $da = .026d * $sales
            $steadyInvestment = $operatingProfit * (1d - $case.Tax) * $growth / $return
            $fadeWeight = @(0.55d,1d)[$period - 9]
            $capex = (1d - $fadeWeight) * $capex + $fadeWeight * ($da + $steadyInvestment - $netTrade * $growth / (1d + $growth))
        }
        if ($period -eq 6) {
            $beforeFade = @{ EBIT=$operatingProfit/$sales; DA=$da/$sales; Capex=$capex/$sales
                AR=$ar/$sales; Inventory=$stock/$sales; Payable=$payable/$sales; Prepayment=$prepayment/$sales }
        }
        if (($test -eq 'OriginalHold' -and $period -ge 7) -or ($test -eq 'Hold' -and $period -ge 9)) {
            $operatingProfit = $sales * $beforeFade.EBIT
            $da = $sales * $beforeFade.DA
            $capex = $sales * $beforeFade.Capex
            $ar = $sales * $beforeFade.AR
            $stock = $sales * $beforeFade.Inventory
            $payable = $sales * $beforeFade.Payable
            $prepayment = $sales * $beforeFade.Prepayment
            $netTrade = $ar + $stock + $prepayment - $payable
        }
        $interest = $debt * $case.DebtRate
        $preTax = $operatingProfit - $interest
        $cashTax = [math]::Max(0d, $preTax * $case.Tax - $credit[$i] * $changes.CreditWeight)
        $netIncome = $preTax - $cashTax
        $pension = 0d
        if ($period -le 5) { $pension = 6d }
        $tradeSpend = $netTrade - $workingCapital
        $netInvestment = $capex - $da + $tradeSpend + $pension
        $newDebt = $loanShare * $netInvestment
        if ($test -eq 'NoDebt') { $newDebt = [math]::Min(0d, $newDebt) }
        $fcfe = $netIncome - $case.CashExit[$i] - $netInvestment + $newDebt
        $debt += $newDebt
        $workingCapital = $netTrade
        $longCapital += $capex - $da
        $otherCapital += $pension
        $bookEquity += $netIncome - $case.CashExit[$i] - $fcfe
        $invested = $minimumCash + $workingCapital + $longCapital + $otherCapital
        if ([math]::Abs($invested - $debt - $bookEquity) -gt 0.000001d) { throw "Balance failed $($case.Id) P$period" }
        $discountFactor *= 1d + $rate
        $pvYears += $fcfe / $discountFactor
        $annual.Add([pscustomobject]@{ ID=$case.Id; P=$period; W=$w; Retail=$retail; Revenue=$sales; EBIT=$operatingProfit
            Margin=$operatingProfit/$sales; SBC=$stockComp; Interest=$interest; Tax=$cashTax; NI=$netIncome; DA=$da; Capex=$capex
            WCSpend=$tradeSpend; OtherSpend=$pension; NewDebt=$newDebt; FCFE=$fcfe; WorkingCapital=$netTrade
            Invested=$invested; Debt=$debt; BookEquity=$bookEquity; Disc=$discountFactor })
    }
    $terminalEbit = $operatingProfit * (1d + $growth)
    $terminalIncome = ($terminalEbit - $debt * $case.DebtRate) * (1d - $case.Tax)
    $terminalNopat = $terminalEbit * (1d - $case.Tax)
    $terminalInvestment = $terminalNopat * $growth / $return
    $terminalBorrowing = $loanShare * $terminalInvestment
    if ($test -eq 'NoDebt') { $terminalBorrowing = 0d }
    $terminalFcf = $terminalIncome - $terminalInvestment + $terminalBorrowing
    $pvTerminal = $terminalFcf / ($rate - $growth) / $discountFactor
    $excess = $latestCash - $minimumCash - $dividend + 35d + $changes.Refund
    $raw = ($pvYears + $pvTerminal + $excess) / $changes.Shares
    [pscustomobject]@{ ID=$case.Id; Name=$case.Name; Probability=$case.Probability; Value=[math]::Max(0d,$raw); Raw=$raw
        PVExplicit=$pvYears; PVTerminal=$pvTerminal; TerminalNopat=$terminalNopat; TerminalInvestment=$terminalInvestment
        TerminalNI=$terminalIncome; TerminalBorrowing=$terminalBorrowing; TerminalFCFE=$terminalFcf; P10Debt=$debt
        Gap5=$annual[4].Revenue/$case.Size5-1d; Gap10=$annual[9].Revenue/$case.Size10-1d; Annual=$annual }
}

function Measure-Recovery ([decimal]$rate, $changes) {
    $sale = $latestCash - $dividend + .75d * $tradeAr + .47d * ($inventory - 30d) + .60d * $ownedPpe + 1100d + 35d
    $claims = $openingDebt + $changes.DebtAdd + 300d + 1250d + 160d
    $raw = ($sale - $claims) / ((1d + $rate) * (1d + $rate)) / $changes.Shares
    [pscustomobject]@{ ID='E'; Name='Distressed Restructuring'; Probability=.05d; Raw=$raw; Value=[math]::Max(0d,$raw) }
}

function Measure-Cases ([decimal]$rate, [string]$test, $changes) {
    foreach ($case in $outcomes) { Measure-OperatingCase $case $rate $test $changes }
    Measure-Recovery $rate $changes
}

function Measure-Weighted ($rows) {
    $sum = 0d
    foreach ($row in $rows) { $sum += $row.Probability * $row.Value }
    $sum
}

$rate = $treasury + $premium
if (121d / (1.1d * 1.1d) -ne 100d) { throw 'Discounting check failed' }
$original = @{ CreditWeight=1d; Refund=14d; DebtAdd=0d; CapitalAdd=0d; Shares=$shareCount; StubReclass=0d }
$shareOnly = $original.Clone()
$shareOnly.Shares = 185.203126d + 0.033d
$corrected = $shareOnly.Clone()
$corrected.StubReclass = $q4OperatingReclass
$baseline = @(Measure-Cases $rate Base $original)
$afterShares = @(Measure-Cases $rate Base $shareOnly)
$final = @(Measure-Cases $rate Base $corrected)
$minus = @(Measure-Cases ($rate-.01d) Base $corrected)
$plus = @(Measure-Cases ($rate+.01d) Base $corrected)
$noDebt = @(Measure-Cases $rate NoDebt $corrected)
$hold = @(Measure-Cases $rate Hold $corrected)
$originalHold = @(Measure-Cases $rate OriginalHold $original)

$reported = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv'))
for ($i = 0; $i -lt $baseline.Count; $i++) {
    if ([math]::Abs($baseline[$i].Raw - [decimal]$reported[$i].Raw) -gt 0.00001d) { throw "Rebuild does not match $($baseline[$i].ID)" }
}
$comparison = for ($i = 0; $i -lt $baseline.Count; $i++) {
    [pscustomobject]@{ ID=$baseline[$i].ID; Name=$final[$i].Name; Probability=$final[$i].Probability; Original=$baseline[$i].Value
        AfterShares=$afterShares[$i].Value; Corrected=$final[$i].Value; Raw=$final[$i].Raw
        Minus100=$minus[$i].Value; Plus100=$plus[$i].Value; NoNewDebt=$noDebt[$i].Value; Hold=$hold[$i].Value; OriginalHold=$originalHold[$i].Value }
}
$comparison | Format-Table
'Original weighted: {0:N8}; after shares: {1:N8}; corrected weighted: {2:N8}; stub EBIT delta: {3:N8}' -f (Measure-Weighted $baseline),(Measure-Weighted $afterShares),(Measure-Weighted $final),($q4OperatingReclass*$q4TimeFraction)
$comparison | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed.csv') -NoTypeInformation
$final | ForEach-Object { $_.Annual } | Where-Object { $_ } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv') -NoTypeInformation
$final | Select-Object * -ExcludeProperty Annual | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
