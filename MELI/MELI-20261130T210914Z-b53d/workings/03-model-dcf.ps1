param([ValidateSet('Summary','All','Arguments')][string]$Output='All')
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

$r = $treasury + $erp
$knownFactor = 1d
for ($i=1; $i -le 2; $i++) { $knownFactor *= 1.10d }
if (121d / $knownFactor -ne 100d) { throw 'Decimal discount check failed.' }

function Get-Total([decimal[]]$Numbers) {
    $total = 0d
    foreach ($number in $Numbers) { $total += $number }
    return $total
}

function Get-StreamTotals([decimal[]]$Streams) {
    return [pscustomobject]@{
        Revenue=(Get-Total $Streams)
        Commerce=(Get-Total $Streams[0,3,6,9])
        Payments=(Get-Total $Streams[1,4,7,10])
        Credit=(Get-Total $Streams[2,5,8,11])
        Brazil=(Get-Total $Streams[0,1,2])
        Mexico=(Get-Total $Streams[3,4,5])
        Argentina=(Get-Total $Streams[6,7,8])
        Other=(Get-Total $Streams[9,10,11])
    }
}

function Get-Phase([object[]]$Vectors, [int]$Year) {
    for ($phase=1; $phase -lt $phaseYears.Count; $phase++) {
        if ($Year -le $phaseYears[$phase]) {
            $low = $phaseYears[$phase - 1]
            $weight = [decimal]($Year - $low) / [decimal]($phaseYears[$phase] - $low)
            $from = [decimal[]]@($Vectors[$phase - 1])
            $to = [decimal[]]@($Vectors[$phase])
            $result = for ($position=0; $position -lt $from.Count; $position++) {
                $from[$position] + $weight * ($to[$position] - $from[$position])
            }
            return ,([decimal[]]$result)
        }
    }
    throw "Year out of range: $Year."
}

function Get-MinCash([decimal]$Revenue) {
    return $fixedMinCash + $variableMinCash * $Revenue / $oldRevenue
}

function Get-Income([object]$Volumes, [decimal[]]$Ratios, [decimal]$OpenDebt, [decimal]$Coupon, [decimal]$FXRate, [decimal]$TaxRate, [decimal]$TaxBenefit, [Nullable[decimal]]$FixedMargin) {
    $gross = $Volumes.Revenue * $Ratios[0]
    $selling = $Volumes.Revenue * $Ratios[1]
    $tech = $Volumes.Revenue * $Ratios[2]
    $sharePay = $oldEquitySBC * $Volumes.Revenue / $oldRevenue
    $adminExcludingSharePay = $Volumes.Revenue * $Ratios[3] - $sharePay
    $admin = $adminExcludingSharePay + $sharePay
    $creditCost = $Volumes.Credit * $Ratios[4] + $Volumes.Revenue * $Ratios[5]
    if ($null -ne $FixedMargin) { $gross = $Volumes.Revenue * $FixedMargin + $selling + $tech + $admin + $creditCost }
    $ebit = $gross - $selling - $tech - $adminExcludingSharePay - $sharePay - $creditCost
    $interest = $OpenDebt * $Coupon
    $fx = $Volumes.Revenue * $FXRate
    $pretax = $ebit - $interest - $fx
    $tax = [math]::Max(0d, $pretax * $TaxRate - $TaxBenefit)
    return [pscustomobject]@{
        Gross=$gross; Selling=$selling; Tech=$tech; Admin=$admin; SharePay=$sharePay; Losses=$creditCost
        EBIT=$ebit; Margin=($ebit / $Volumes.Revenue); Interest=$interest; FX=$fx
        Tax=$tax; NI=($pretax - $tax); NOPAT=($ebit - [math]::Max(0d, $ebit * $TaxRate - $TaxBenefit))
    }
}

function Get-OperatingState([object]$Streams, [decimal]$OrdinaryNet, [decimal]$SettlementNet, [decimal]$NetLoans, [decimal]$LinkedFunding, [decimal]$BankCash, [decimal]$FixedAssets, [decimal]$FinanceDebt, [decimal]$BookEquity) {
    $coreAsset = $Streams.Revenue * $coreAssetIntensity
    $settleAsset = $Streams.Payments * $grossSettlementIntensity
    $leaseLiability = $sept.LeaseLiab * $Streams.Revenue / $oldRevenue
    $leaseAsset = $leaseLiability + $operatingLeaseNet
    $minCash = Get-MinCash $Streams.Revenue
    $operatingAsset = $minCash + $coreAsset + $settleAsset + $NetLoans + $BankCash + $FixedAssets + $sept.Goodwill + $sept.OtherAsset + $sept.TaxAsset + $leaseAsset
    $operatingLiab = ($coreAsset - $OrdinaryNet) + ($settleAsset - $SettlementNet) + $LinkedFunding + $sept.OtherLiab + $sept.TaxLiab + $leaseLiability
    return [pscustomobject]@{
        MinimumCash=$minCash; OrdinaryNet=$OrdinaryNet; SettlementNet=$SettlementNet
        NetLoans=$NetLoans; LinkedFunding=$LinkedFunding; LoanCapital=($NetLoans - $LinkedFunding + $BankCash)
        BankCash=$BankCash; FixedAssets=$FixedAssets; OperatingAssets=$operatingAsset; OperatingLiabs=$operatingLiab
        FinanceDebt=$FinanceDebt; Equity=$BookEquity; IC=($operatingAsset - $operatingLiab)
        Check=($operatingAsset - $operatingLiab - $FinanceDebt - $BookEquity)
    }
}

function Get-Growth([object]$Case, [int]$Year) {
    $all = ,([decimal[]]$Case.OneGrowth)
    for ($phase=0; $phase -lt $tiltFade.Count; $phase++) {
        $growth = for ($region=0; $region -lt 4; $region++) {
            for ($channel=0; $channel -lt 3; $channel++) {
                $Case.LaterGrowth[$phase][$channel] + $geographyTilts[$region] * $tiltFade[$phase]
            }
        }
        $all += ,([decimal[]]$growth)
    }
    return ,(Get-Phase $all $Year)
}

$quarterPast = $pastQuarterMonths / $monthsInQuarter
$quarterFuture = 1d - $quarterPast
$old = for ($i=0; $i -lt $fy25.Count; $i++) { $fy25[$i] + $nine26[$i] - $nine25[$i] }
$q425 = for ($i=0; $i -lt $fy25.Count; $i++) { $fy25[$i] - $nine25[$i] }
$q426 = for ($i=0; $i -lt $fy25.Count; $i++) { $q425[$i] * (1d + $q426Growth[$i]) }
$runNov = for ($i=0; $i -lt $fy25.Count; $i++) { $old[$i] + ($q426[$i] - $q425[$i]) * $quarterPast }
$stub = for ($i=0; $i -lt $fy25.Count; $i++) { $q426[$i] * $quarterPast }
$oldTotals = Get-StreamTotals $old
$runTotals = Get-StreamTotals $runNov
$stubTotals = Get-StreamTotals $stub
$q426Totals = Get-StreamTotals $q426
if ($oldTotals.Revenue -ne $oldRevenue -or (Get-Total $third26) -ne 10750d -or (Get-Total $q425) -ne 8759d) { throw 'Reported revenue bridge does not reconcile.' }
$availableSept = $sept.UsableCash + $sept.UsableNear + $sept.UsableLong
$excessSept = $availableSept - $restrictedSpeInsideAvailable - (Get-MinCash $oldRevenue)
$ordinarySept = $sept.AR+$sept.Inventory+$sept.OtherCurrentAsset-$sept.AP-$sept.Wages-$sept.TaxPayable-$sept.OtherCurrentLiab
$settleGross = $sept.CardAR + $sept.RestrictedCash + $sept.NearInvestments + $sept.LongInvestments - $sept.UsableNear - $sept.UsableLong + $sept.Cash - $sept.UsableCash + $restrictedSpeInsideAvailable
$settleSept = $settleGross - $sept.CustomerFunds - $sept.CardPayable
$linkSept = $sept.Securitization + $sept.FinancialBillsAndCertificates
$financeSept = $sept.FinancialDebt - $linkSept
$fixedSept = $sept.PPE + $sept.Intangible
$coreAssetIntensity = ($sept.AR + $sept.Inventory + $sept.OtherCurrentAsset) / $oldRevenue
$grossSettlementIntensity = $settleGross / $oldTotals.Payments
$septState = Get-OperatingState $oldTotals $ordinarySept $settleSept $sept.LoanAsset $linkSept 0d $fixedSept $financeSept ($sept.Equity - $excessSept)
$L = $financeSept / $septState.IC
if ([math]::Abs($septState.Check) -gt .000001d -or [math]::Abs($septState.OperatingAssets + $excessSept - $sept.GAAPAssets) -gt .000001d -or [math]::Abs($septState.OperatingLiabs + $financeSept - $sept.GAAPLiabs) -gt .000001d -or $sept.OtherAsset - $sept.OtherLiab -ne $ordinaryPermanentNet) { throw 'September balance sheet does not tie.' }

# Pre-valuation cash movement is estimated using only the forecast portion already elapsed.
$stubWC = $ordinarySept * $runTotals.Revenue / $oldTotals.Revenue
$stubSettle = $settleSept * $runTotals.Payments / $oldTotals.Payments
$stubLoan = $sept.LoanAsset * $runTotals.Credit / $oldTotals.Credit
$stubLink = $stubLoan * $linkSept / $sept.LoanAsset
$stubCapex = $q426Capex * $quarterPast
$stubDA = $q426DA * $quarterPast
$stubIncome = Get-Income $stubTotals $q426PnL $financeSept ($debtCouponStub * $pastQuarterMonths / 12d) $q426FXRate $q426TaxRate ($knowledgeBenefitYear * $pastQuarterMonths / 12d) $null
$stubWorkingInvestment = $stubWC - $ordinarySept + $stubSettle - $settleSept + (Get-MinCash $runTotals.Revenue) - $septState.MinimumCash
$stubOtherInvestment = ($stubLoan - $stubLink) - $septState.LoanCapital
$stubInvestment = $stubCapex - $stubDA + $stubWorkingInvestment + $stubOtherInvestment
$stubNewDebt = $L * $stubInvestment
$stubOwner = $stubIncome.NI - $stubInvestment + $stubNewDebt
$excess = $excessSept + $stubOwner
$opening = Get-OperatingState $runTotals $stubWC $stubSettle $stubLoan $stubLink 0d ($fixedSept+$stubCapex-$stubDA) ($financeSept+$stubNewDebt) ($sept.Equity + $stubIncome.NI - $excess)
if ([math]::Abs($opening.Check) -gt .000001d) { throw 'Valuation date opening balance sheet does not balance.' }
if ($excess -lt 0d) { throw 'Opening excess cash bridge depleted.' }

function Get-Case([object]$Case, [decimal]$DiscountRate, [decimal]$BorrowShare, [switch]$HoldRatios) {
    $streams = [decimal[]]$runNov
    $previousVolumes = $runTotals
    $balance = $opening
    $pv = 0d
    $denominator = 1d
    $anchorMargin = $null
    $anchorRatios = $null
    $rows = for ($year=1; $year -le 10; $year++) {
        $growth = Get-Growth $Case $year
        $units = Get-Phase $Case.Unit $year
        $streams = for ($j=0; $j -lt $streams.Count; $j++) {
            $channel = $j % 3
            $realizedGrowth = (1d + $growth[$j]) * (1d + $units[$channel])
            if ($year -eq 1) {
                ($nine26[$j] + $q426[$j] * $quarterPast) * $realizedGrowth + $q426[$j] * $quarterFuture
            } else {
                $streams[$j] * $realizedGrowth
            }
        }
        $volumes = Get-StreamTotals $streams
        $ratios = Get-Phase $Case.Profit $year
        $intensity = Get-Phase $Case.Intensity $year
        $fx = (Get-Phase $fxRates $year)[0]
        $coupon = (Get-Phase $Case.Coupon $year)[0]
        $tax = (Get-Phase $Case.Tax $year)[0]
        $taxBonus = $knowledgeBenefitYear * $knowledgeMonths[$year - 1] / 12d
        $margin = $null
        if ($HoldRatios -and $year -gt $continuousCapacityYears) {
            $margin = $anchorMargin
            for ($policy=0; $policy -le 3; $policy++) { $intensity[$policy] = $anchorRatios[$policy] }
        }
        $income = Get-Income $volumes $ratios $balance.FinanceDebt $coupon $fx $tax $taxBonus $margin
        if ($year -eq $continuousCapacityYears) {
            $anchorMargin = $income.Margin
            $anchorRatios = $intensity.Clone()
        }
        $capex = $volumes.Revenue * $intensity[0]
        $da = $volumes.Revenue * $intensity[1]
        $newWC = $volumes.Revenue * $intensity[2]
        $newSettle = $volumes.Payments * $intensity[3]
        $loans = $volumes.Credit * $intensity[4]
        $creditFunding = $loans * $intensity[5]
        $bankCash = $loans * $intensity[6]
        $wc = $newWC - $balance.OrdinaryNet + $newSettle - $balance.SettlementNet + (Get-MinCash $volumes.Revenue) - $balance.MinimumCash
        $other = $loans - $creditFunding + $bankCash - $balance.LoanCapital
        $netInvestment = $capex - $da + $wc + $other
        $borrowing = $BorrowShare * $netInvestment
        $ownerCash = $income.NI - $netInvestment + $borrowing
        $nextState = Get-OperatingState $volumes $newWC $newSettle $loans $creditFunding $bankCash ($balance.FixedAssets + $capex - $da) ($balance.FinanceDebt + $borrowing) ($balance.Equity + $income.NI - $ownerCash)
        if ([math]::Abs($nextState.Check) -gt .000001d -or [math]::Abs($nextState.IC - $balance.IC - $netInvestment) -gt .000001d -or $nextState.FinanceDebt -lt 0d) { throw "Balance, investment or debt check failed for $($Case.Name), Year $year." }
        $denominator *= 1d + $DiscountRate
        $discounted = $ownerCash / $denominator
        $pv += $discounted
        [pscustomobject]@{
            Year=$year; End=$valuationDate.AddYears($year); Growth=($volumes.Revenue / $previousVolumes.Revenue - 1d)
            Revenue=$volumes.Revenue; Brazil=$volumes.Brazil; Mexico=$volumes.Mexico; Argentina=$volumes.Argentina; Other=$volumes.Other
            Commerce=$volumes.Commerce; Payments=$volumes.Payments; Credit=$volumes.Credit
            Gross=$income.Gross; Selling=$income.Selling; Tech=$income.Tech; Admin=$income.Admin; SharePay=$income.SharePay; Losses=$income.Losses
            Margin=$income.Margin; EBIT=$income.EBIT; Interest=$income.Interest; FX=$income.FX; Taxes=$income.Tax; NI=$income.NI; NOPAT=$income.NOPAT
            DA=$da; Capex=$capex; WC=$wc; OtherInvestment=$other; NetInvestment=$netInvestment; Borrow=$borrowing; Owner=$ownerCash; PV=$discounted
            MinCash=$nextState.MinimumCash; OrdinaryWC=$nextState.OrdinaryNet; NetSettlement=$nextState.SettlementNet; Loans=$loans; OpFunding=$creditFunding; BankCash=$bankCash
            PPE=$nextState.FixedAssets; Assets=$nextState.OperatingAssets; OpLiabs=$nextState.OperatingLiabs; Capital=$nextState.IC
            Debt=$nextState.FinanceDebt; Equity=$nextState.Equity; Check=$nextState.Check
        }
        $previousVolumes = $volumes
        $balance = $nextState
    }
    $last = $rows[-1]
    $g = $Case.TerminalGrowth
    $newReturn = $Case.MarginalReturn
    if ($null -eq $newReturn) { $newReturn = $DiscountRate }
    if ([math]::Abs($last.Growth - $g) -gt .02d -or $g -ge $DiscountRate -or $newReturn -le $g) { throw "Terminal inputs invalid for $($Case.Name)." }
    $terminalVolumes = Get-StreamTotals ([decimal[]]@($streams | ForEach-Object { $_ * (1d + $g) }))
    $terminalIncome = Get-Income $terminalVolumes (Get-Phase $Case.Profit 10) $balance.FinanceDebt $coupon $fx $tax 0d $last.Margin
    $terminalInvestment = $g / $newReturn * $terminalIncome.NOPAT
    $terminalBorrow = $BorrowShare * $terminalInvestment
    $terminalFCFE = $terminalIncome.NI - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalFCFE / ($DiscountRate - $g)
    $terminalPV = $terminalValue / $denominator
    $value = ($pv + $terminalPV + $excess) / $shares
    return [pscustomobject]@{
        Name=$Case.Name; Probability=$Case.Probability; Rows=$rows; Rate=$DiscountRate; R=$newReturn; g=$g; ShareReinvested=($g/$newReturn); PV10=$pv; TerminalPV=$terminalPV
        TerminalRevenue=$terminalVolumes.Revenue; TerminalEBIT=$terminalIncome.EBIT; TerminalInterest=$terminalIncome.Interest; TerminalTax=$terminalIncome.Tax
        TerminalNI=$terminalIncome.NI; TerminalNOPAT=$terminalIncome.NOPAT; TerminalInvestment=$terminalInvestment; TerminalBorrowing=$terminalBorrow; TerminalFCFE=$terminalFCFE
        UndiscountedTV=$terminalValue; Unfloored=$value; PerShare=[math]::Max(0d,$value)
        HistoricRatioReinvestment=(($last.Capex-$last.DA) * (1d + $g) + $g * ($last.MinCash-$fixedMinCash + $last.OrdinaryWC + $last.NetSettlement + $last.Loans - $last.OpFunding + $last.BankCash))
    }
}

function Get-History {
    $previousCapital = 0d
    foreach ($record in $history) {
        $year, $sales, $op, $pre, $tax, $book, $grossDebt, $collat, $banks, $cash = $record
        'FY{0} cash tax to pretax {1:P2}' -f $year,($historicalCashTaxes[[int]($year-2023d)] / $pre)
        $available = [math]::Max(0d, $cash - (Get-MinCash $sales))
        $capital = $book + $grossDebt - $collat - $banks - $available
        $nopat = $op * (1d - $tax / $pre)
        if ($previousCapital -gt 0d) {
            $return = $nopat / (($previousCapital + $capital) / 2d)
            'Historical FY{0} IC {1:F2}, NOPAT {2:F2}, ROIC {3:P2}' -f $year, $capital, $nopat, $return
        } else {
            'Historical FY{0} IC {1:F2}, NOPAT {2:F2}' -f $year, $capital, $nopat
        }
        $previousCapital = $capital
    }
}

function Get-Recovery([decimal]$DiscountRate) {
    $recoverableInputs = ($sept.Cash+$sept.RestrictedCash), ($sept.NearInvestments+$sept.LongInvestments), $sept.CardAR, $sept.LoanAsset, $sept.AR, $sept.Inventory, $sept.PPE, ($sept.OtherAsset+$sept.OtherCurrentAsset)
    $recovered = 0d
    for ($asset=0; $asset -lt $recoverableInputs.Count; $asset++) { $recovered += $recoverableInputs[$asset] * $recovery[$asset] }
    $recoveryDenom = 1d
    for ($year=1; $year -le $defaultResolutionYear; $year++) { $recoveryDenom *= 1d + $DiscountRate }
    $surplus = $recovered - $sept.GAAPLiabs - $defaultCosts
    return [pscustomobject]@{ Recovered=$recovered; Claims=$sept.GAAPLiabs; Costs=$defaultCosts; Surplus=$surplus; Unfloored=($surplus / $recoveryDenom / $shares); PerShare=[math]::Max(0d, $surplus / $recoveryDenom / $shares) }
}

function Write-Fields([object[]]$Rows, [string[]]$Fields) {
    $Fields -join '|'
    foreach ($row in $Rows) {
        $cells = foreach ($field in $Fields) {
            $value = $row.$field
            if ($field -in @('Growth','Margin')) { '{0:P2}' -f $value }
            elseif ($field -eq 'Check') { '{0:F6}' -f $value }
            elseif ($field -in @('Year','End')) { $value }
            else { '{0:F0}' -f $value }
        }
        $cells -join '|'
    }
}
'Constants: r={0}, Treasury={1}, ERP={2}, shares={3}, excess={4:F4}, L={5:F12}' -f $r, $treasury, $erp, $shares, $excess, $L
'Sept IC {0:F4}, finance debt {1:F4}, owner equity {2:F4}, excess {3:F4}' -f $septState.IC,$financeSept,$septState.Equity,$excessSept
'Q4 2026 sales {0:F2}, prevaluation Oct-Nov sales {1:F2}, November trailing run rate {2:F2}' -f $q426Totals.Revenue,$stubTotals.Revenue,$runTotals.Revenue
'Oct-Nov: EBIT {0:F2}, interest {1:F2}, FX {2:F2}, tax {3:F2}, NI {4:F2}, capex {5:F2}, DA {6:F2}, WK {7:F2}, loan capital {8:F2}, incremental debt {9:F2}, owner cash {10:F2}' -f $stubIncome.EBIT,$stubIncome.Interest,$stubIncome.FX,$stubIncome.Tax,$stubIncome.NI,$stubCapex,$stubDA,$stubWorkingInvestment,$stubOtherInvestment,$stubNewDebt,$stubOwner
'November Opening: assets {0:F2}, operating liabilities {1:F2}, debt {2:F2}, equity {3:F2}, IC {4:F2}; minimum cash {5:F2}, ordinary WC {6:F2}, settlement net {7:F2}, net loans {8:F2}, linked funding {9:F2}, PPE & intangibles {10:F2}' -f $opening.OperatingAssets,$opening.OperatingLiabs,$opening.FinanceDebt,$opening.Equity,$opening.IC,$opening.MinimumCash,$opening.OrdinaryNet,$opening.SettlementNet,$opening.NetLoans,$opening.LinkedFunding,$opening.FixedAssets
Get-History
$weighted = 0d
$probabilities = $defaultProbability
foreach ($scenario in $scenarios.GetEnumerator()) {
    $id = $scenario.Key
    $case = $scenario.Value
    $base = Get-Case $case $r $L
    $lower = Get-Case $case ($r - $shock) $L
    $upper = Get-Case $case ($r + $shock) $L
    $noDebt = Get-Case $case $r 0d
    $held = Get-Case $case $r $L -HoldRatios
    $weighted += $base.PerShare * $base.Probability
    $probabilities += $base.Probability
    ''
    '{0} - {1}; Probability {2:F2}; EPS-value {3:F2}, Unfloored {4:F2}; less 100 bp {5:F2}; plus 100 bp {6:F2}; no new debt {7:F2}; ratios held {8:F2}' -f $id,$base.Name,$base.Probability,$base.PerShare,$base.Unfloored,$lower.PerShare,$upper.PerShare,$noDebt.PerShare,$held.PerShare
    'PV10 {0:F2}, terminal PV {1:F2}, undisc TV {2:F2}, g {3:P2}, R {4:P2}, reinvested {5:P2}, period 10 growth {6:P2}, margin {7:P2}' -f $base.PV10,$base.TerminalPV,$base.UndiscountedTV,$base.g,$base.R,$base.ShareReinvested,$base.Rows[-1].Growth,$base.Rows[-1].Margin
    'P11 sales {0:F2}, EBIT {1:F2}, interest {2:F2}, taxes {3:F2}, NI {4:F2}, NOPAT {5:F2}, reinvestment {6:F2}, borrowing {7:F2}, FCFE {8:F2}' -f $base.TerminalRevenue,$base.TerminalEBIT,$base.TerminalInterest,$base.TerminalTax,$base.TerminalNI,$base.TerminalNOPAT,$base.TerminalInvestment,$base.TerminalBorrowing,$base.TerminalFCFE
    'P11 ratio-based investment {0:F2}; period-4 EBIT margin {1:P2}; minimum EBIT / financing interest {2:F2}' -f $base.HistoricRatioReinvestment,$base.Rows[3].Margin,(($base.Rows | ForEach-Object { $_.EBIT / $_.Interest } | Measure-Object -Minimum).Minimum)
    if ($Output -eq 'All') {
        Write-Fields $base.Rows @('Year','Revenue','Brazil','Mexico','Argentina','Other','Commerce','Payments','Credit','Growth','Margin','Gross','Selling','Tech','Admin','SharePay','Losses','EBIT','Interest','FX','Taxes','NI')
        Write-Fields $base.Rows @('Year','NI','DA','Capex','WC','OtherInvestment','NetInvestment','Borrow','Owner','PV')
        Write-Fields $base.Rows @('Year','MinCash','OrdinaryWC','NetSettlement','Loans','OpFunding','BankCash','PPE','Assets','OpLiabs','Capital','Debt','Equity','Check')
    }
    if ($Output -eq 'Arguments') {
        for ($i=0; $i -lt $fy25.Count; $i++) {
            'Stream {0} FY25 {1} 9M25 {2} 9M26 {3} 3Q26 {4} 4Q25 {5} 4Q26 {6:F2}' -f $i,$fy25[$i],$nine25[$i],$nine26[$i],$third26[$i],$q425[$i],$q426[$i]
        }
    }
}
if ($probabilities -ne 1d) { throw 'Scenario weights must sum to exactly 1.' }
$loss = Get-Recovery $r
' E - Funding Restructuring; Probability {0:F2}; stressed asset recoveries {1:F2}; claims {2:F2}; costs {3:F2}; deficit {4:F2}; unfloored / share {5:F2}; per share {6:F2}' -f $defaultProbability,$loss.Recovered,$loss.Claims,$loss.Costs,$loss.Surplus,$loss.Unfloored,$loss.PerShare
'Probability-weighted per-share value {0:F2}' -f ($weighted + $loss.PerShare * $defaultProbability)




